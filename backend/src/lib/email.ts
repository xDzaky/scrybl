import { timingSafeEqual } from './crypto';

const encoder = new TextEncoder();

export type OtpPurpose = 'reset_password' | 'email_verify' | 'two_factor';

export function generateNumericOtp(digits = 6): string {
  const arr = new Uint32Array(digits);
  crypto.getRandomValues(arr);
  let out = '';
  for (let i = 0; i < digits; i++) {
    out += (arr[i] % 10).toString();
  }
  return out;
}

export function generateSaltHex(bytesLen = 16): string {
  const bytes = crypto.getRandomValues(new Uint8Array(bytesLen));
  return Array.from(bytes, (b) => b.toString(16).padStart(2, '0')).join('');
}

export async function hashOtp(otp: string, salt: string): Promise<string> {
  const data = encoder.encode(`${salt}:${otp}`);
  const digest = await crypto.subtle.digest('SHA-256', data);
  return Array.from(new Uint8Array(digest), (b) => b.toString(16).padStart(2, '0')).join('');
}

export async function verifyOtpHash(otp: string, salt: string, expectedHash: string): Promise<boolean> {
  const actualHash = await hashOtp(otp, salt);
  return timingSafeEqual(actualHash, expectedHash);
}

const PURPOSE_META: Record<OtpPurpose, { subject: string; heading: string; intro: string }> = {
  reset_password: {
    subject: 'Kode OTP Reset Password — Scrybl',
    heading: 'Reset Kata Sandi',
    intro: 'Gunakan kode OTP di bawah ini untuk memverifikasi permintaan reset kata sandi akun Scrybl kamu.',
  },
  email_verify: {
    subject: 'Kode Verifikasi Email — Scrybl',
    heading: 'Verifikasi Email Kamu',
    intro: 'Masukkan kode OTP berikut untuk mengonfirmasi alamat email akun Scrybl kamu.',
  },
  two_factor: {
    subject: 'Kode Verifikasi 2FA — Scrybl',
    heading: 'Verifikasi Dua Langkah',
    intro: 'Gunakan kode OTP berikut untuk menyelesaikan proses masuk ke akun Scrybl kamu.',
  },
};

export interface SendOtpEmailResult {
  ok: boolean;
  status: number;
  messageId?: string;
  error?: string;
}

export async function sendBrevoOtpEmail(params: {
  apiKey: string;
  senderEmail: string;
  senderName?: string;
  toEmail: string;
  otp: string;
  purpose: OtpPurpose;
  ttlMinutes?: number;
}): Promise<SendOtpEmailResult> {
  const ttl = params.ttlMinutes ?? 10;
  const meta = PURPOSE_META[params.purpose];
  const senderName = params.senderName?.trim() || 'Scrybl';

  const htmlContent = `
<!doctype html>
<html lang="id">
  <body style="margin:0;padding:24px;background:#F4F7FC;font-family:Inter,Arial,sans-serif;color:#0F172A;">
    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="max-width:480px;margin:0 auto;background:#FFFFFF;border-radius:16px;border:1px solid #E2E8F0;overflow:hidden;">
      <tr>
        <td style="background:linear-gradient(135deg,#1D4ED8,#4F46E5);padding:20px 24px;color:#FFFFFF;">
          <strong style="font-size:20px;letter-spacing:-0.3px;">Scrybl</strong>
        </td>
      </tr>
      <tr>
        <td style="padding:28px 24px;">
          <h1 style="margin:0 0 10px;font-size:20px;color:#0F172A;">${meta.heading}</h1>
          <p style="margin:0 0 20px;font-size:14px;line-height:1.6;color:#475569;">${meta.intro}</p>
          <div style="background:#EFF6FF;border:1px solid #BFDBFE;border-radius:12px;padding:18px;text-align:center;margin-bottom:20px;">
            <span style="font-size:32px;font-weight:800;letter-spacing:10px;color:#1D4ED8;font-family:monospace;">${params.otp}</span>
          </div>
          <p style="margin:0 0 8px;font-size:12.5px;color:#64748B;">Kode ini berlaku selama <strong>${ttl} menit</strong> dan hanya dapat digunakan satu kali.</p>
          <p style="margin:0;font-size:12px;color:#94A3B8;">Jika kamu tidak merasa meminta kode ini, abaikan email ini dengan aman.</p>
        </td>
      </tr>
      <tr>
        <td style="padding:14px 24px;background:#F8FAFC;border-top:1px solid #E2E8F0;font-size:11px;color:#94A3B8;text-align:center;">
          Email otomatis dari Scrybl Learning App
        </td>
      </tr>
    </table>
  </body>
</html>`.trim();

  const textContent = `${meta.heading}\n\n${meta.intro}\n\nKode OTP: ${params.otp}\nBerlaku selama ${ttl} menit.\n\nJika kamu tidak meminta kode ini, abaikan email ini.`;

  const res = await fetch('https://api.brevo.com/v3/smtp/email', {
    method: 'POST',
    headers: {
      'api-key': params.apiKey,
      'Content-Type': 'application/json',
      Accept: 'application/json',
    },
    body: JSON.stringify({
      sender: { name: senderName, email: params.senderEmail },
      to: [{ email: params.toEmail }],
      subject: meta.subject,
      htmlContent,
      textContent,
    }),
  });

  const raw = await res.text();
  let parsed: { messageId?: string; message?: string; code?: string } | null = null;
  try {
    parsed = raw ? JSON.parse(raw) : null;
  } catch {
    parsed = null;
  }

  if (!res.ok) {
    return {
      ok: false,
      status: res.status,
      error: parsed?.message || raw || `Brevo HTTP ${res.status}`,
    };
  }

  return {
    ok: true,
    status: res.status,
    messageId: parsed?.messageId,
  };
}
