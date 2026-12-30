import { useState, type FormEvent } from 'react';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { Bell, CheckCircle2, Clock, Send, Trash2, Users } from 'lucide-react';
import type { createAdminClient } from '../lib/api';
import { Badge, EmptyState, ErrorBanner, LoadingState } from '../components/RhombusUi';

type Client = ReturnType<typeof createAdminClient>;

export function ActivityPage({ client }: { client: Client }) {
  const qc = useQueryClient();
  const [tab, setTab] = useState<'mistakes' | 'exams' | 'focus' | 'buddy'>('mistakes');
  const [title, setTitle] = useState('');
  const [body, setBody] = useState('');
  const [targetUserId, setTargetUserId] = useState('');
  const [sentBanner, setSentBanner] = useState<string | null>(null);

  const mistakesQuery = useQuery({
    queryKey: ['admin-mistakes'],
    queryFn: () => client.getMistakes(),
  });

  const activityQuery = useQuery({
    queryKey: ['admin-activity'],
    queryFn: () => client.getActivity(),
  });

  const usersQuery = useQuery({
    queryKey: ['admin-users'],
    queryFn: () => client.getUsers(),
  });

  const deleteMistake = useMutation({
    mutationFn: (id: string) => client.deleteMistake(id),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['admin-mistakes'] });
      qc.invalidateQueries({ queryKey: ['admin-stats'] });
    },
  });

  const broadcastMutation = useMutation({
    mutationFn: () =>
      client.broadcastNotification({
        title: title.trim(),
        body: body.trim(),
        userId: targetUserId || undefined,
      }),
    onSuccess: (res) => {
      setSentBanner(`Notifikasi berhasil dikirim ke ${res.sentCount} pengguna.`);
      setTitle('');
      setBody('');
      setTargetUserId('');
    },
  });

  function handleBroadcast(e: FormEvent) {
    e.preventDefault();
    setSentBanner(null);
    if (!title.trim() || !body.trim()) return;
    broadcastMutation.mutate();
  }

  return (
    <div className="space-y-5">
      <div>
        <h2 className="text-2xl font-bold text-ink">Aktivitas Belajar &amp; Broadcast</h2>
        <p className="mt-1 text-sm text-ink-muted">
          Pantau Mistake Vault, riwayat ujian, Focus Mode 25/5, tantangan Study Buddy, dan kirim notifikasi ke siswa.
        </p>
      </div>

      {/* Broadcast Card */}
      <div className="rh-card p-6">
        <div className="mb-4 flex items-center gap-2.5">
          <div className="flex size-9 items-center justify-center rounded-lg bg-primary-lighter text-primary">
            <Bell className="size-4" />
          </div>
          <div>
            <h3 className="text-base font-semibold text-ink">Broadcast Notifikasi ke Aplikasi Mobile</h3>
            <p className="text-xs text-ink-muted">Pesan akan langsung masuk ke halaman Notifikasi siswa di Scrybl.</p>
          </div>
        </div>

        {broadcastMutation.isError && <ErrorBanner message={broadcastMutation.error.message} />}
        {sentBanner && (
          <div className="mb-3 flex items-center gap-2 rounded-lg bg-info-lighter px-4 py-2.5 text-sm text-info-darker">
            <CheckCircle2 className="size-4" />
            <span>{sentBanner}</span>
          </div>
        )}

        <form onSubmit={handleBroadcast} className="grid gap-3 md:grid-cols-12">
          <div className="md:col-span-3">
            <select
              value={targetUserId}
              onChange={(e) => setTargetUserId(e.target.value)}
              aria-label="Target penerima notifikasi"
              className="rh-input"
            >
              <option value="">Semua Pengguna</option>
              {(usersQuery.data?.users ?? []).map((u) => (
                <option key={u.id} value={u.id}>
                  {u.display_name} ({u.email})
                </option>
              ))}
            </select>
          </div>
          <div className="md:col-span-3">
            <input
              type="text"
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              placeholder="Judul notifikasi..."
              className="rh-input"
              required
            />
          </div>
          <div className="md:col-span-4">
            <input
              type="text"
              value={body}
              onChange={(e) => setBody(e.target.value)}
              placeholder="Isi pesan pengumuman..."
              className="rh-input"
              required
            />
          </div>
          <div className="md:col-span-2">
            <button type="submit" disabled={broadcastMutation.isPending} className="rh-btn rh-btn-primary w-full">
              <Send className="size-4" />
              Kirim
            </button>
          </div>
        </form>
      </div>

      {/* Tabs */}
      <div className="flex flex-wrap gap-2">
        {(
          [
            ['mistakes', `Mistake Vault (${mistakesQuery.data?.mistakes.length ?? 0})`],
            ['exams', `Riwayat Ujian (${activityQuery.data?.examAttempts.length ?? 0})`],
            ['focus', `Focus Mode (${activityQuery.data?.focusSessions.length ?? 0})`],
            ['buddy', `Study Buddy (${activityQuery.data?.studyBuddyChallenges.length ?? 0})`],
          ] as const
        ).map(([key, label]) => (
          <button
            key={key}
            type="button"
            onClick={() => setTab(key)}
            className={`rh-btn !h-9 text-xs ${tab === key ? 'rh-btn-primary' : 'rh-btn-outline'}`}
          >
            {label}
          </button>
        ))}
      </div>

      {/* Tab Content */}
      {tab === 'mistakes' && (
        <div className="rh-card p-6">
          {mistakesQuery.isLoading ? (
            <LoadingState />
          ) : (mistakesQuery.data?.mistakes.length ?? 0) === 0 ? (
            <EmptyState title="Mistake Vault kosong" description="Belum ada catatan kesalahan soal dari siswa." />
          ) : (
            <div className="overflow-x-auto">
              <table className="rh-table">
                <thead>
                  <tr>
                    <th>Siswa</th>
                    <th>Mapel / Bab</th>
                    <th>Soal &amp; Jawaban</th>
                    <th>Status</th>
                    <th className="text-right">Aksi</th>
                  </tr>
                </thead>
                <tbody>
                  {mistakesQuery.data?.mistakes.map((m) => (
                    <tr key={m.id}>
                      <td>
                        <p className="font-medium text-ink">{m.user_name}</p>
                        <p className="text-xs text-ink-muted">{m.user_email}</p>
                      </td>
                      <td>
                        <p className="font-medium text-ink">{m.subject}</p>
                        <p className="text-xs text-ink-muted">{m.chapter}</p>
                      </td>
                      <td className="max-w-xs">
                        <p className="truncate text-ink">{m.question_preview}</p>
                        <p className="text-xs text-ink-muted">Jawab: {m.user_answer}</p>
                      </td>
                      <td>
                        <Badge tone={m.is_resolved ? 'info' : m.is_due_today ? 'secondary' : 'warning'}>
                          {m.is_resolved ? 'Selesai' : m.review_label}
                        </Badge>
                      </td>
                      <td className="text-right">
                        <button
                          type="button"
                          onClick={() => deleteMistake.mutate(m.id)}
                          className="rh-btn rh-btn-danger !h-8 !px-2.5 text-xs"
                          aria-label="Hapus item mistake"
                        >
                          <Trash2 className="size-3.5" />
                        </button>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          )}
        </div>
      )}

      {tab === 'exams' && (
        <div className="rh-card p-6">
          {activityQuery.isLoading ? (
            <LoadingState />
          ) : (activityQuery.data?.examAttempts.length ?? 0) === 0 ? (
            <EmptyState title="Belum ada sesi ujian" description="Riwayat Exam Simulator siswa akan muncul di sini." />
          ) : (
            <div className="overflow-x-auto">
              <table className="rh-table">
                <thead>
                  <tr>
                    <th>Siswa</th>
                    <th>Paket Ujian</th>
                    <th>Skor</th>
                    <th>Topik Lemah</th>
                    <th>Waktu</th>
                  </tr>
                </thead>
                <tbody>
                  {activityQuery.data?.examAttempts.map((a) => (
                    <tr key={a.id}>
                      <td className="font-medium text-ink">{a.user_name}</td>
                      <td>{a.exam_title}</td>
                      <td>
                        <Badge tone={a.score >= 80 ? 'info' : 'warning'}>
                          {a.score} ({a.correct_count}/{a.total_questions})
                        </Badge>
                      </td>
                      <td className="text-xs text-ink-muted">{a.weak_topic}</td>
                      <td className="text-xs text-ink-muted">{a.created_at}</td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          )}
        </div>
      )}

      {tab === 'focus' && (
        <div className="rh-card p-6">
          {activityQuery.isLoading ? (
            <LoadingState />
          ) : (activityQuery.data?.focusSessions.length ?? 0) === 0 ? (
            <EmptyState title="Belum ada sesi Focus Mode" description="Sesi Pomodoro 25/5 siswa akan tercatat di sini." />
          ) : (
            <div className="overflow-x-auto">
              <table className="rh-table">
                <thead>
                  <tr>
                    <th>Siswa</th>
                    <th>Topik</th>
                    <th>Durasi</th>
                    <th>XP</th>
                    <th>Tanggal</th>
                  </tr>
                </thead>
                <tbody>
                  {activityQuery.data?.focusSessions.map((f) => (
                    <tr key={f.id}>
                      <td className="font-medium text-ink">{f.user_name}</td>
                      <td>{f.topic}</td>
                      <td>
                        <span className="inline-flex items-center gap-1 text-xs">
                          <Clock className="size-3.5 text-info" />
                          {f.duration_minutes}m / {f.break_minutes}m
                        </span>
                      </td>
                      <td className="font-medium text-primary">+{f.xp_earned} XP</td>
                      <td className="text-xs text-ink-muted">{f.created_at}</td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          )}
        </div>
      )}

      {tab === 'buddy' && (
        <div className="rh-card p-6">
          {activityQuery.isLoading ? (
            <LoadingState />
          ) : (activityQuery.data?.studyBuddyChallenges.length ?? 0) === 0 ? (
            <EmptyState title="Belum ada tantangan Study Buddy" description="Tantangan 1v1 antar siswa akan muncul di sini." />
          ) : (
            <div className="overflow-x-auto">
              <table className="rh-table">
                <thead>
                  <tr>
                    <th>Penantang</th>
                    <th>Lawan</th>
                    <th>Topik</th>
                    <th>Skor</th>
                    <th>Status</th>
                  </tr>
                </thead>
                <tbody>
                  {activityQuery.data?.studyBuddyChallenges.map((ch) => (
                    <tr key={ch.id}>
                      <td className="font-medium text-ink">
                        <span className="inline-flex items-center gap-1.5">
                          <Users className="size-3.5 text-primary" />
                          {ch.challenger_name}
                        </span>
                      </td>
                      <td>{ch.opponent_name}</td>
                      <td>{ch.topic}</td>
                      <td>
                        {ch.challenger_score} vs {ch.opponent_score}
                      </td>
                      <td>
                        <Badge tone={ch.status === 'completed' ? 'info' : 'warning'}>{ch.status}</Badge>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          )}
        </div>
      )}
    </div>
  );
}
