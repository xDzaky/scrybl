import { useState, type FormEvent } from 'react';
import {
  BookOpen,
  ClipboardCheck,
  Download,
  FileText,
  Plus,
  Send,
  TrendingUp,
  Users,
} from 'lucide-react';
import type { AdminStats } from '../lib/api';
import type { NavKey } from '../components/AppLayout';
import { Badge, RateRing, StatCard, initialsOf } from '../components/RhombusUi';

interface OverviewPageProps {
  adminName: string;
  stats: AdminStats;
  onNavigate: (nav: NavKey) => void;
  onBroadcast: (title: string, body: string) => Promise<number>;
}

export function OverviewPage({ adminName, stats, onNavigate, onBroadcast }: OverviewPageProps) {
  const [tasks, setTasks] = useState([
    { id: 't1', label: 'Review materi teks & hint maskot Aru', done: true },
    { id: 't2', label: 'Pastikan seluruh video lesson bebas maskot Aru', done: true },
    { id: 't3', label: 'Tambah paket soal Tryout Matematika bab baru', done: false },
    { id: 't4', label: 'Cek laporan Mistake Vault siswa minggu ini', done: false },
  ]);
  const [newTask, setNewTask] = useState('');
  const [notifTitle, setNotifTitle] = useState('');
  const [notifBody, setNotifBody] = useState('');
  const [notifStatus, setNotifStatus] = useState<string | null>(null);
  const [sending, setSending] = useState(false);

  const remainingTasks = tasks.filter((t) => !t.done).length;
  const maxLessons = Math.max(1, ...stats.courseBreakdown.map((c) => c.lessonCount));
  const totalContent = Math.max(1, stats.textLessons + stats.videoLessons + stats.totalExams);
  const textPct = Math.round((stats.textLessons / totalContent) * 100);
  const videoPct = Math.round((stats.videoLessons / totalContent) * 100);
  const examPct = Math.max(0, 100 - textPct - videoPct);

  function exportReport() {
    const blob = new Blob([JSON.stringify(stats, null, 2)], { type: 'application/json' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = `scrybl-admin-report-${new Date().toISOString().slice(0, 10)}.json`;
    a.click();
    URL.revokeObjectURL(url);
  }

  function addTask(e: FormEvent) {
    e.preventDefault();
    if (!newTask.trim()) return;
    setTasks((prev) => [...prev, { id: crypto.randomUUID(), label: newTask.trim(), done: false }]);
    setNewTask('');
  }

  async function handleQuickBroadcast(e: FormEvent) {
    e.preventDefault();
    if (!notifTitle.trim() || !notifBody.trim()) return;
    setSending(true);
    setNotifStatus(null);
    try {
      const count = await onBroadcast(notifTitle.trim(), notifBody.trim());
      setNotifStatus(`Terkirim ke ${count} pengguna.`);
      setNotifTitle('');
      setNotifBody('');
    } catch (err) {
      setNotifStatus(err instanceof Error ? err.message : 'Gagal mengirim notifikasi.');
    } finally {
      setSending(false);
    }
  }

  return (
    <div className="space-y-4">
      {/* Header (Rhombus Welcome Pattern) */}
      <div className="mb-6 flex flex-wrap items-start justify-between gap-4">
        <div>
          <h2 className="mb-1.5 text-2xl leading-tight font-bold text-ink sm:text-3xl">Hi {adminName}</h2>
          <p className="text-sm text-ink-muted">
            Ringkasan operasional &amp; kurikulum Scrybl dari Cloudflare D1 secara real-time.
          </p>
        </div>
        <div className="flex flex-wrap gap-3 pt-1">
          <button type="button" onClick={exportReport} className="rh-btn rh-btn-outline">
            <Download className="size-4 text-ink-muted" />
            Export JSON
          </button>
          <button type="button" onClick={() => onNavigate('courses')} className="rh-btn rh-btn-primary">
            <Plus className="size-4" />
            Kelola Mapel
          </button>
        </div>
      </div>

      {/* 4 Rhombus Stat Cards */}
      <div className="grid gap-3.5 sm:grid-cols-2 xl:grid-cols-4">
        <StatCard
          value={stats.totalUsers}
          label="Total Akun Siswa"
          percent={Math.min(100, stats.totalUsers * 10)}
          tone="primary"
          icon={<Users className="size-6" />}
        />
        <StatCard
          value={`${stats.publishedCourses} / ${stats.totalCourses}`}
          label="Mata Pelajaran Aktif"
          percent={stats.totalCourses > 0 ? (stats.publishedCourses / stats.totalCourses) * 100 : 0}
          tone="info"
          icon={<BookOpen className="size-6" />}
        />
        <StatCard
          value={stats.totalLessons}
          label="Total Materi (Teks & Video)"
          percent={Math.min(100, stats.totalLessons * 8)}
          tone="warning"
          icon={<FileText className="size-6" />}
        />
        <StatCard
          value={`${stats.averageExamScore}%`}
          label={`Rata-rata Ujian (${stats.totalExamAttempts} sesi)`}
          percent={stats.averageExamScore || (stats.totalExams > 0 ? 100 : 0)}
          tone="secondary"
          icon={<ClipboardCheck className="size-6" />}
        />
      </div>

      {/* 3 Rhombus Analytics Cards */}
      <div className="grid gap-3.5 md:grid-cols-2 xl:grid-cols-3">
        {/* Card 1: Multi-Ring Content Composition */}
        <div className="rh-card flex flex-col p-6">
          <div className="mb-4">
            <h3 className="text-lg font-semibold text-ink">Komposisi Konten</h3>
            <p className="text-xs text-ink-muted">Distribusi materi teks, video, dan ujian</p>
          </div>
          <div className="my-auto flex items-center justify-center py-4">
            <svg width="180" height="180" viewBox="0 0 180 180" aria-label="Komposisi konten belajar">
              {/* Outer ring: Text */}
              <circle cx="90" cy="90" r="72" fill="none" stroke="#efecf4" strokeWidth="10" />
              <circle
                cx="90"
                cy="90"
                r="72"
                fill="none"
                stroke="#775da6"
                strokeWidth="10"
                strokeLinecap="round"
                pathLength={100}
                strokeDasharray={`${Math.max(6, textPct)} 100`}
                transform="rotate(-90 90 90)"
              />
              {/* Middle ring: Video */}
              <circle cx="90" cy="90" r="54" fill="none" stroke="#eaf5f7" strokeWidth="10" />
              <circle
                cx="90"
                cy="90"
                r="54"
                fill="none"
                stroke="#70b6c1"
                strokeWidth="10"
                strokeLinecap="round"
                pathLength={100}
                strokeDasharray={`${Math.max(6, videoPct)} 100`}
                transform="rotate(-90 90 90)"
              />
              {/* Inner ring: Exams */}
              <circle cx="90" cy="90" r="36" fill="none" stroke="#feeeed" strokeWidth="10" />
              <circle
                cx="90"
                cy="90"
                r="36"
                fill="none"
                stroke="#f9837c"
                strokeWidth="10"
                strokeLinecap="round"
                pathLength={100}
                strokeDasharray={`${Math.max(6, examPct)} 100`}
                transform="rotate(-90 90 90)"
              />
              <text x="90" y="88" textAnchor="middle" className="fill-ink text-xl font-bold">
                {stats.totalLessons + stats.totalExams}
              </text>
              <text x="90" y="105" textAnchor="middle" className="fill-ink-muted text-[11px]">
                Item Konten
              </text>
            </svg>
          </div>
          <ul className="mt-4 flex flex-wrap justify-center gap-x-5 gap-y-2 text-xs text-ink">
            <li className="flex items-center gap-1.5">
              <span className="size-2 rounded-full bg-primary" />
              {stats.textLessons} Teks
            </li>
            <li className="flex items-center gap-1.5">
              <span className="size-2 rounded-full bg-info" />
              {stats.videoLessons} Video
            </li>
            <li className="flex items-center gap-1.5">
              <span className="size-2 rounded-full bg-secondary" />
              {stats.totalExams} Ujian
            </li>
          </ul>
        </div>

        {/* Card 2: Lessons per Course Vertical Bar Chart */}
        <div className="rh-card flex flex-col p-6">
          <div className="mb-4 flex items-start justify-between">
            <div>
              <h3 className="text-lg font-semibold text-ink">Materi per Mapel</h3>
              <p className="text-xs text-ink-muted">Jumlah lesson terdaftar di D1</p>
            </div>
            <button
              type="button"
              onClick={() => onNavigate('lessons')}
              className="text-xs font-medium text-primary hover:underline"
            >
              Lihat semua
            </button>
          </div>

          <div className="mt-4 mb-5 overflow-x-auto pb-1">
            <div className="flex h-44 min-w-[360px] items-end justify-between gap-1.5 px-1">
              {stats.courseBreakdown.map((c) => {
                const h = Math.max(12, Math.round((c.lessonCount / maxLessons) * 100));
                return (
                  <div key={c.id} className="flex h-full min-w-[26px] flex-1 flex-col items-center justify-end gap-1.5">
                    <span className="text-[11px] font-medium text-ink-muted">{c.lessonCount}</span>
                    <div
                      className="w-2.5 rounded-xs bg-primary transition-colors hover:bg-primary-dark sm:w-3"
                      style={{ height: `${h}%` }}
                      title={`${c.title}: ${c.lessonCount} materi`}
                    />
                    <span className="max-w-[42px] truncate text-[10px] text-ink-muted" title={c.title}>
                      {c.title.split(' ')[0]}
                    </span>
                  </div>
                );
              })}
            </div>
          </div>

          <div className="mt-auto grid grid-cols-3 gap-3 border-t border-border-subtle pt-4 text-xs">
            <div>
              <p className="text-ink-muted">Focus Mode</p>
              <p className="mt-0.5 font-semibold text-info-dark">{stats.totalFocusMinutes} mnt</p>
            </div>
            <div>
              <p className="text-ink-muted">Bookmarks</p>
              <p className="mt-0.5 font-semibold text-primary">{stats.totalBookmarks} item</p>
            </div>
            <div>
              <p className="text-ink-muted">Mistake Due</p>
              <p className="mt-0.5 font-semibold text-secondary-dark">{stats.dueMistakes} soal</p>
            </div>
          </div>
        </div>

        {/* Card 3: Mistake Vault & Retention Summary */}
        <div className="rh-card flex flex-col justify-between p-6 md:col-span-2 xl:col-span-1">
          <div>
            <div className="flex items-start justify-between">
              <h3 className="text-lg font-semibold text-ink">Mistake Vault &amp; Retensi</h3>
              <TrendingUp className="size-5 text-info" />
            </div>
            <p className="mt-5 text-[32px] leading-none font-bold text-ink">{stats.totalMistakes}</p>
            <p className="mt-1.5 text-sm text-ink-muted">
              {stats.resolvedMistakes} terselesaikan • {stats.dueMistakes} jatuh tempo review
            </p>
          </div>

          {/* Rhombus Area Sparkline */}
          <svg viewBox="0 0 300 90" className="my-4 w-full" aria-hidden="true">
            <defs>
              <linearGradient id="rhAreaGrad" x1="0" y1="0" x2="0" y2="1">
                <stop offset="0%" stopColor="#775da6" stopOpacity="0.25" />
                <stop offset="100%" stopColor="#775da6" stopOpacity="0.02" />
              </linearGradient>
            </defs>
            <path
              d="M0 72 C 45 55, 75 64, 120 42 C 165 20, 210 48, 255 24 C 275 14, 290 22, 300 18 L 300 90 L 0 90 Z"
              fill="url(#rhAreaGrad)"
            />
            <path
              d="M0 72 C 45 55, 75 64, 120 42 C 165 20, 210 48, 255 24 C 275 14, 290 22, 300 18"
              fill="none"
              stroke="#775da6"
              strokeWidth="2.5"
              strokeLinecap="round"
            />
          </svg>

          <form onSubmit={handleQuickBroadcast} className="space-y-2 border-t border-border-subtle pt-4">
            <p className="text-xs font-semibold text-ink">Broadcast Notifikasi Cepat</p>
            <input
              type="text"
              value={notifTitle}
              onChange={(e) => setNotifTitle(e.target.value)}
              placeholder="Judul pengumuman..."
              className="rh-input !min-h-[34px] !py-1 text-xs"
            />
            <div className="flex gap-2">
              <input
                type="text"
                value={notifBody}
                onChange={(e) => setNotifBody(e.target.value)}
                placeholder="Isi pesan ke semua siswa..."
                className="rh-input !min-h-[34px] !py-1 text-xs"
              />
              <button
                type="submit"
                disabled={sending}
                className="rh-btn rh-btn-primary !h-[34px] !px-3 text-xs"
                title="Kirim broadcast"
              >
                <Send className="size-3.5" />
              </button>
            </div>
            {notifStatus && <p className="text-xs text-primary">{notifStatus}</p>}
          </form>
        </div>
      </div>

      {/* Bottom 2:1 Row: Top Students Table + Admin Tasks */}
      <div className="grid gap-3.5 xl:grid-cols-3">
        <div className="rh-card p-6 xl:col-span-2">
          <div className="mb-4 flex items-start justify-between">
            <div>
              <h3 className="text-lg font-semibold text-ink">Top Learners (Liga Cobalt)</h3>
              <p className="text-xs text-ink-muted">Siswa dengan XP &amp; streak tertinggi di database</p>
            </div>
            <button
              type="button"
              onClick={() => onNavigate('users')}
              className="text-xs font-medium text-primary hover:underline"
            >
              Kelola Akun →
            </button>
          </div>

          <div className="overflow-x-auto">
            <table className="rh-table">
              <thead>
                <tr>
                  <th className="w-10">No</th>
                  <th>Siswa</th>
                  <th>Role</th>
                  <th>Streak</th>
                  <th>Total XP</th>
                  <th className="text-right">Aktivitas</th>
                </tr>
              </thead>
              <tbody>
                {stats.topStudents.map((u, i) => {
                  const rate = Math.min(100, Math.max(25, Math.round((u.xpTotal / Math.max(1, stats.topStudents[0]?.xpTotal || 1)) * 100)));
                  return (
                    <tr key={u.id}>
                      <td className="text-ink-muted">{i + 1}.</td>
                      <td>
                        <div className="flex items-center gap-3">
                          <div className="flex size-9 shrink-0 items-center justify-center rounded-full bg-primary-lighter text-xs font-semibold text-primary-darker">
                            {initialsOf(u.displayName)}
                          </div>
                          <div className="leading-tight">
                            <p className="font-medium text-ink">{u.displayName}</p>
                            <p className="text-xs text-ink-muted">{u.email}</p>
                          </div>
                        </div>
                      </td>
                      <td>
                        <Badge tone={u.role === 'admin' ? 'secondary' : 'primary'}>{u.role}</Badge>
                      </td>
                      <td>{u.streakDays} hari</td>
                      <td className="font-medium text-ink">{u.xpTotal.toLocaleString('id-ID')} XP</td>
                      <td className="text-right">
                        <span className="inline-flex items-center gap-2 text-xs font-medium">
                          <RateRing value={rate} />
                          {rate}%
                        </span>
                      </td>
                    </tr>
                  );
                })}
              </tbody>
            </table>
          </div>
        </div>

        {/* Rhombus Tasks Card */}
        <div className="rh-card flex flex-col p-6">
          <div className="mb-4">
            <h3 className="text-lg font-semibold text-ink">Operasional Admin</h3>
            <p className="text-xs text-ink-muted">
              {remainingTasks} dari {tasks.length} tugas tersisa
            </p>
          </div>

          <ul className="mb-6 flex grow flex-col gap-3">
            {tasks.map((t) => (
              <li key={t.id} className="flex items-start gap-2.5">
                <input
                  id={`task-${t.id}`}
                  type="checkbox"
                  checked={t.done}
                  onChange={() =>
                    setTasks((prev) => prev.map((x) => (x.id === t.id ? { ...x, done: !x.done } : x)))
                  }
                  className="mt-0.5 size-4 rounded border-border-default accent-info"
                />
                <label
                  htmlFor={`task-${t.id}`}
                  className={`cursor-pointer text-sm ${t.done ? 'text-ink-muted line-through' : 'text-ink'}`}
                >
                  {t.label}
                </label>
              </li>
            ))}
          </ul>

          <form onSubmit={addTask} className="mt-auto flex gap-2">
            <input
              type="text"
              value={newTask}
              onChange={(e) => setNewTask(e.target.value)}
              placeholder="Tambah catatan tugas..."
              className="rh-input"
            />
            <button type="submit" className="rh-btn rh-btn-primary">
              Add
            </button>
          </form>
        </div>
      </div>
    </div>
  );
}
