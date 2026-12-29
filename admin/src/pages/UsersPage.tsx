import { useState, type FormEvent } from 'react';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { Pencil, Shield, Trash2 } from 'lucide-react';
import type { AdminUser, createAdminClient } from '../lib/api';
import { Badge, EmptyState, ErrorBanner, LoadingState, Modal, initialsOf } from '../components/RhombusUi';

type Client = ReturnType<typeof createAdminClient>;

export function UsersPage({ client, searchQuery }: { client: Client; searchQuery: string }) {
  const qc = useQueryClient();
  const [editing, setEditing] = useState<AdminUser | null>(null);
  const [displayName, setDisplayName] = useState('');
  const [studyGoal, setStudyGoal] = useState('');
  const [role, setRole] = useState<'student' | 'admin'>('student');
  const [xpTotal, setXpTotal] = useState(0);
  const [streakDays, setStreakDays] = useState(1);
  const [formError, setFormError] = useState<string | null>(null);

  const query = useQuery({
    queryKey: ['admin-users'],
    queryFn: () => client.getUsers(),
  });

  const updateMutation = useMutation({
    mutationFn: () =>
      client.updateUser(editing!.id, { displayName, studyGoal, role, xpTotal, streakDays }),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['admin-users'] });
      qc.invalidateQueries({ queryKey: ['admin-stats'] });
      setEditing(null);
    },
    onError: (err) => setFormError(err instanceof Error ? err.message : 'Gagal memperbarui user.'),
  });

  const deleteMutation = useMutation({
    mutationFn: (id: string) => client.deleteUser(id),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['admin-users'] });
      qc.invalidateQueries({ queryKey: ['admin-stats'] });
    },
  });

  function openEdit(u: AdminUser) {
    setEditing(u);
    setDisplayName(u.display_name);
    setStudyGoal(u.study_goal);
    setRole(u.role);
    setXpTotal(u.xp_total);
    setStreakDays(u.streak_days);
    setFormError(null);
  }

  function handleSubmit(e: FormEvent) {
    e.preventDefault();
    if (!editing) return;
    updateMutation.mutate();
  }

  const users = (query.data?.users ?? []).filter((u) => {
    const q = searchQuery.trim().toLowerCase();
    if (!q) return true;
    return (
      u.display_name.toLowerCase().includes(q) ||
      u.email.toLowerCase().includes(q) ||
      u.role.toLowerCase().includes(q)
    );
  });

  return (
    <div className="space-y-4">
      <div>
        <h2 className="text-2xl font-bold text-ink">Akun Pengguna</h2>
        <p className="mt-1 text-sm text-ink-muted">
          Pantau seluruh akun terdaftar, XP, streak, ujian selesai, serta kelola hak akses role admin.
        </p>
      </div>

      {query.isError && <ErrorBanner message={query.error.message} onRetry={() => query.refetch()} />}

      {query.isLoading ? (
        <LoadingState />
      ) : (
        <div className="rh-card overflow-hidden p-4 sm:p-6">
          {users.length === 0 ? (
            <EmptyState title="Tidak ada pengguna" description="Belum ada akun yang cocok dengan filter pencarian." />
          ) : (
            <div className="overflow-x-auto">
              <table className="rh-table">
                <thead>
                  <tr>
                    <th>Pengguna</th>
                    <th>Role</th>
                    <th>Total XP</th>
                    <th>Streak</th>
                    <th>Ujian</th>
                    <th>Mistake Aktif</th>
                    <th className="text-right">Aksi</th>
                  </tr>
                </thead>
                <tbody>
                  {users.map((u) => (
                    <tr key={u.id}>
                      <td>
                        <div className="flex items-center gap-3">
                          <div className="flex size-9 shrink-0 items-center justify-center rounded-full bg-primary-lighter text-xs font-semibold text-primary-darker">
                            {initialsOf(u.display_name)}
                          </div>
                          <div className="leading-tight">
                            <p className="font-medium text-ink">{u.display_name}</p>
                            <p className="text-xs text-ink-muted">{u.email}</p>
                          </div>
                        </div>
                      </td>
                      <td>
                        <Badge tone={u.role === 'admin' ? 'secondary' : 'primary'}>
                          <span className="inline-flex items-center gap-1">
                            {u.role === 'admin' && <Shield className="size-3" />}
                            {u.role}
                          </span>
                        </Badge>
                      </td>
                      <td className="font-medium text-ink">{u.xp_total.toLocaleString('id-ID')} XP</td>
                      <td>{u.streak_days} hari</td>
                      <td>{u.exam_count} sesi</td>
                      <td>
                        <Badge tone={u.active_mistakes > 0 ? 'warning' : 'info'}>
                          {u.active_mistakes} soal
                        </Badge>
                      </td>
                      <td className="text-right">
                        <div className="inline-flex items-center gap-2">
                          <button
                            type="button"
                            onClick={() => openEdit(u)}
                            className="rh-btn rh-btn-outline !h-8 !px-2.5 text-xs"
                          >
                            <Pencil className="size-3.5" />
                            Edit
                          </button>
                          <button
                            type="button"
                            disabled={deleteMutation.isPending}
                            onClick={() => {
                              if (confirm(`Hapus permanen akun "${u.display_name}" (${u.email})?`)) {
                                deleteMutation.mutate(u.id);
                              }
                            }}
                            className="rh-btn rh-btn-danger !h-8 !px-2.5 text-xs"
                            aria-label={`Hapus ${u.display_name}`}
                          >
                            <Trash2 className="size-3.5" />
                          </button>
                        </div>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          )}
        </div>
      )}

      <Modal
        open={Boolean(editing)}
        title={editing ? `Edit Akun: ${editing.display_name}` : ''}
        subtitle={editing?.email}
        onClose={() => setEditing(null)}
      >
        <form onSubmit={handleSubmit} className="space-y-4">
          {formError && <ErrorBanner message={formError} />}
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Nama Tampilan</label>
            <input
              type="text"
              value={displayName}
              onChange={(e) => setDisplayName(e.target.value)}
              className="rh-input"
              required
            />
          </div>
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Target Belajar</label>
            <input
              type="text"
              value={studyGoal}
              onChange={(e) => setStudyGoal(e.target.value)}
              className="rh-input"
            />
          </div>
          <div className="grid gap-4 sm:grid-cols-3">
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Role</label>
              <select
                value={role}
                onChange={(e) => setRole(e.target.value as 'student' | 'admin')}
                className="rh-input"
              >
                <option value="student">student</option>
                <option value="admin">admin</option>
              </select>
            </div>
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Total XP</label>
              <input
                type="number"
                min={0}
                value={xpTotal}
                onChange={(e) => setXpTotal(Number(e.target.value))}
                className="rh-input"
              />
            </div>
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Streak (hari)</label>
              <input
                type="number"
                min={0}
                value={streakDays}
                onChange={(e) => setStreakDays(Number(e.target.value))}
                className="rh-input"
              />
            </div>
          </div>
          <div className="flex justify-end gap-2.5 border-t border-border-subtle pt-4">
            <button type="button" onClick={() => setEditing(null)} className="rh-btn rh-btn-outline">
              Batal
            </button>
            <button type="submit" disabled={updateMutation.isPending} className="rh-btn rh-btn-primary">
              {updateMutation.isPending ? 'Menyimpan...' : 'Simpan Perubahan'}
            </button>
          </div>
        </form>
      </Modal>
    </div>
  );
}
