#!/usr/bin/env node
import { spawn } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const backendDir = path.resolve(__dirname, '..');
const repoDir = path.resolve(backendDir, '..');
const videoDir = path.join(repoDir, 'mobile', 'assets', 'video');
const mathDir = path.join(repoDir, 'materi', 'matematika');
const BUCKET = 'scrybl-media';
const CONCURRENCY = Number(process.env.R2_CONCURRENCY || 8);

function walkFiles(dir, extFilter, baseDir = dir) {
  const out = [];
  if (!fs.existsSync(dir)) return out;
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    const full = path.join(dir, entry.name);
    if (entry.isDirectory()) {
      out.push(...walkFiles(full, extFilter, baseDir));
    } else if (entry.isFile() && entry.name.toLowerCase().endsWith(extFilter)) {
      const rel = path.relative(baseDir, full).split(path.sep).join('/');
      out.push({ full, rel });
    }
  }
  return out;
}

function putObject(key, filePath, contentType) {
  return new Promise((resolve, reject) => {
    const args = [
      'wrangler',
      'r2',
      'object',
      'put',
      `${BUCKET}/${key}`,
      '--file',
      filePath,
      '--content-type',
      contentType,
      '--cache-control',
      'public, max-age=31536000, immutable',
      '--remote',
    ];
    const proc = spawn('npx', args, {
      cwd: backendDir,
      env: { ...process.env, WRANGLER_HIDE_BANNER: 'true' },
      stdio: ['ignore', 'pipe', 'pipe'],
    });
    let stderr = '';
    proc.stderr.on('data', (d) => {
      stderr += d.toString();
    });
    proc.on('close', (code) => {
      if (code === 0) resolve();
      else reject(new Error(`wrangler exit ${code} for ${key}: ${stderr.trim().slice(-240)}`));
    });
    proc.on('error', reject);
  });
}

async function putWithRetry(item, retries = 3) {
  let lastErr;
  for (let attempt = 1; attempt <= retries; attempt++) {
    try {
      await putObject(item.key, item.filePath, item.contentType);
      return;
    } catch (err) {
      lastErr = err;
      if (attempt < retries) {
        await new Promise((r) => setTimeout(r, 1000 * attempt));
      }
    }
  }
  throw lastErr;
}

async function main() {
  const onlyVideos = process.argv.includes('--videos-only');
  const onlyImages = process.argv.includes('--images-only');

  const items = [];
  if (!onlyImages) {
    const videos = walkFiles(videoDir, '.mp4');
    for (const v of videos) {
      items.push({
        key: `videos/${v.rel}`,
        filePath: v.full,
        contentType: 'video/mp4',
      });
    }
  }
  if (!onlyVideos) {
    const images = walkFiles(mathDir, '.webp');
    for (const img of images) {
      items.push({
        key: `matematika/${img.rel}`,
        filePath: img.full,
        contentType: 'image/webp',
      });
    }
  }

  console.log(`Uploading ${items.length} files to R2 bucket "${BUCKET}" (concurrency=${CONCURRENCY})...`);
  let done = 0;
  const failed = [];
  let cursor = 0;

  async function worker() {
    while (true) {
      const idx = cursor++;
      if (idx >= items.length) return;
      const item = items[idx];
      try {
        await putWithRetry(item);
        done++;
        if (done % 25 === 0 || done === items.length || item.contentType === 'video/mp4') {
          console.log(`[${done}/${items.length}] Uploaded ${item.key}`);
        }
      } catch (err) {
        console.error(`[FAIL] ${item.key}: ${err.message}`);
        failed.push({ key: item.key, error: err.message });
      }
    }
  }

  await Promise.all(Array.from({ length: CONCURRENCY }, () => worker()));
  console.log(`\nSummary: ${done}/${items.length} uploaded, ${failed.length} failed.`);
  if (failed.length > 0) {
    process.exitCode = 1;
  }
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
