import { useState, type FormEvent } from 'react';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { Award, Plus, Trash2, Users, X } from 'lucide-react';
import type { createAdminClient } from '../lib/api';
import { Badge, EmptyState, ErrorBanner, LoadingState, Modal, initialsOf } from '../components/RhombusUi';

type Client = ReturnType<typeof createAdminClient>;

export function CertificatesGroupsPage({ client, searchQuery }: { client: Client; searchQuery: string }) {
  const qc = useQueryClient();
  const [tab, setTab] = useState<'certificates' | 'groups'>('certificates');

  // Grant certificate modal
  const [grantOpen, setGrantOpen] = useState(false);
  const [grantUserId, setGrantUserId] = useState('');
  const [grantSubject, setGrantSubject] = useState('');

  // Create group modal
  const [groupOpen, setGroupOpen] = useState(false);
  const [groupCode, setGroupCode] = useState('');
  const [groupName, setGroupName] = useState('');
  const [groupSubject, setGroupSubject] = useState('');
  const [formErr, setFormErr] = useState<string | null>(null);

  const certsQ = useQuery({ queryKey: ['admin-certificates'], queryFn: () => client.getCertificates() });
  const coursesQ = useQuery({ queryKey: ['admin-courses'], queryFn: () => client.getCourses() });
  const groupsQ = useQuery({ queryKey: ['admin-groups'], queryFn: () => client.getStudyGroups() });

  const grantMut = useMutation({
    mutationFn: () => client.grantCertificate(grantUserId, grantSubject),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['admin-certificates'] });
      setGrantOpen(false);
    },
    onError: (e) => setFormErr(e instanceof Error ? e.message : 'Gagal menerbitkan sertifikat.'),
  });

  const revokeMut = useMutation({
    mutationFn: ({ userId, subject }: { userId: string; subject: string }) => client.revokeCertificate(userId, subject),
    onSuccess: () => qc.invalidateQueries({ queryKey: ['admin-certificates'] }),
  });

  const createGroupMut = useMutation({
    mutationFn: () => client.createStudyGroup({ code: groupCode || undefined, name: groupName, subject: groupSubject }),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['admin-groups'] });
      setGroupOpen(false);
    },
    onError: (e) => setFormErr(e instanceof Error ? e.message : 'Gagal membuat grup.'),
  });

  const delGroupMut = useMutation({
    mutationFn: (code: string) => client.deleteStudyGroup(code),
    onSuccess: () => qc.invalidateQueries({ queryKey: ['admin-groups'] }),
  });

  const q = searchQuery.trim().toLowerCase();
  const certUsers = (certsQ.data?.users ?? []).filter(
    (u) => !q || u.displayName.toLowerCase().includes(q) || u.email.toLowerCase().includes(q)
  );
  const groups = (groupsQ.data?.groups ?? []).filter(
    (g) => !q || g.name.toLowerCase().includes(q) || g.code.toLowerCase().includes(q) || g.subject.toLowerCase().includes(q)
  );

  function openGrant(preselectUserId?: string) {
    setGrantUserId(preselectUserId || certsQ.data?.users[0]?.id || '');
    setGrantSubject(coursesQ.data?.courses[0]?.title || 'Matematika');
    setFormErr(null);
    setGrantOpen(true);
  }

  function openNewGroup() {
    setGroupCode('');
    setGroupName('');
    setGroupSubject(coursesQ.data?.courses[0]?.title || 'Matematika');
    setFormErr(null);
    setGroupOpen(true);
  }

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap items-start justify-between gap-4">
        <div>
          <h2 className="text-2xl font-bold text-ink">Sertifikat &amp; Grup Belajar</h2>
          <p className="mt-1 text-sm text-ink-muted">
            Terbitkan atau cabut sertifikat kelulusan per mapel (otomatis kirim notifikasi ke siswa) dan kelola kelas/grup belajar.
          </p>
        </div>
        <button
          type="button"
          onClick={() => (tab === 'certificates' ? openGrant() : openNewGroup())}
          className="rh-btn rh-btn-primary"
        >
          <Plus className="size-4" />
          {tab === 'certificates' ? 'Terbitkan Sertifikat' : 'Buat Grup Kelas'}
        </button>
      </div>

      <div className="flex flex-wrap gap-2">
        <button
          type="button"
          onClick={() => setTab('certificates')}
          className={`rh-btn !h-9 text-xs ${tab === 'certificates' ? 'rh-btn-primary' : 'rh-btn-outline'}`}
        >
          <Award className="size-3.5" />
          Sertifikat Siswa
        </button>
        <button
          type="button"
          onClick={() => setTab('groups')}
          className={`rh-btn !h-9 text-xs ${tab === 'groups' ? 'rh-btn-primary' : 'rh-btn-outline'}`}
        >
          <Users className="size-3.5" />
          Grup Belajar ({groupsQ.data?.groups.length ?? 0})
        </button>
      </div>

      {/* TAB 1: CERTIFICATES */}
      {tab === 'certificates' && (
        <div className="rh-card p-4 sm:p-6">
          {certsQ.isError && <ErrorBanner message={certsQ.error.message} onRetry={() => certsQ.refetch()} />}
          {certsQ.isLoading ? (
            <LoadingState />
          ) : certUsers.length === 0 ? (
            <EmptyState title="Belum ada siswa" description="Belum ada akun siswa yang cocok dengan filter." />
          ) : (
            <div className="overflow-x-auto">
              <table className="rh-table">
                <thead>
                  <tr>
                    <th>Siswa</th>
                    <th>Sertifikat Terbuka (PNG Ready)</th>
                    <th className="text-right">Aksi</th>
                  </tr>
                </thead>
                <tbody>
                  {certUsers.map((u) => (
                    <tr key={u.id}>
                      <td>
                        <div className="flex items-center gap-3">
                          <div className="flex size-9 shrink-0 items-center justify-center rounded-full bg-primary-lighter text-xs font-semibold text-primary-darker">
                            {initialsOf(u.displayName)}
                          </div>
                          <div>
                            <p className="font-medium text-ink">{u.displayName}</p>
                            <p className="text-xs text-ink-muted">{u.email}</p>
                          </div>
                        </div>
                      </td>
                      <td>
                        {u.completedSubjects.length === 0 ? (
                          <span className="text-xs text-ink-muted">Belum ada sertifikat</span>
                        ) : (
                          <div className="flex flex-wrap gap-1.5">
                            {u.completedSubjects.map((subj) => (
                              <span
                                key={subj}
                                className="inline-flex items-center gap-1 rounded-md bg-info-lighter px-2.5 py-1 text-xs font-medium text-info-darker"
                              >
                                <Award className="size-3" />
                                {subj}
                                <button
                                  type="button"
                                  onClick={() =>
                                    confirm(`Cabut sertifikat "${subj}" dari ${u.displayName}?`) &&
                                    revokeMut.mutate({ userId: u.id, subject: subj })
                                  }
                                  className="ml-0.5 rounded hover:text-secondary-darker"
                                  aria-label={`Cabut sertifikat ${subj}`}
                                >
                                  <X className="size-3" />
                                </button>
                              </span>
                            ))}
                          </div>
                        )}
                      </td>
                      <td className="text-right">
                        <button
                          type="button"
                          onClick={() => openGrant(u.id)}
                          className="rh-btn rh-btn-outline !h-8 !px-3 text-xs"
                        >
                          <Plus className="size-3.5" />
                          Beri Sertifikat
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

      {/* TAB 2: STUDY GROUPS */}
      {tab === 'groups' && (
        <div className="rh-card p-4 sm:p-6">
          {groupsQ.isError && <ErrorBanner message={groupsQ.error.message} onRetry={() => groupsQ.refetch()} />}
          {groupsQ.isLoading ? (
            <LoadingState />
          ) : groups.length === 0 ? (
            <EmptyState title="Belum ada grup belajar" description="Buat kode kelas baru agar siswa bisa bergabung dari aplikasi mobile." />
          ) : (
            <div className="overflow-x-auto">
              <table className="rh-table">
                <thead>
                  <tr>
                    <th>Kode Kelas</th>
                    <th>Nama Grup</th>
                    <th>Fokus Mapel</th>
                    <th>Anggota</th>
                    <th className="text-right">Aksi</th>
                  </tr>
                </thead>
                <tbody>
                  {groups.map((g) => (
                    <tr key={g.code}>
                      <td>
                        <Badge tone="primary">{g.code}</Badge>
                      </td>
                      <td className="font-medium text-ink">{g.name}</td>
                      <td className="text-ink-muted">{g.subject}</td>
                      <td>{g.memberCount} anggota</td>
                      <td className="text-right">
                        <button
                          type="button"
                          onClick={() => confirm(`Hapus grup "${g.name}" (${g.code})?`) && delGroupMut.mutate(g.code)}
                          className="rh-btn rh-btn-danger !h-8 !px-2.5 text-xs"
                          aria-label={`Hapus grup ${g.name}`}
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

      {/* Grant Certificate Modal */}
      <Modal
        open={grantOpen}
        title="Terbitkan Sertifikat Kelulusan"
        subtitle="Sertifikat otomatis terbuka di layar Sertifikat mobile & notifikasi dikirim ke siswa."
        onClose={() => setGrantOpen(false)}
      >
        <form
          onSubmit={(e: FormEvent) => {
            e.preventDefault();
            setFormErr(null);
            grantMut.mutate();
          }}
          className="space-y-4"
        >
          {formErr && <ErrorBanner message={formErr} />}
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Pilih Siswa</label>
            <select value={grantUserId} onChange={(e) => setGrantUserId(e.target.value)} className="rh-input" required>
              {(certsQ.data?.users ?? []).map((u) => (
                <option key={u.id} value={u.id}>
                  {u.displayName} ({u.email})
                </option>
              ))}
            </select>
          </div>
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Mata Pelajaran Sertifikat</label>
            <select value={grantSubject} onChange={(e) => setGrantSubject(e.target.value)} className="rh-input" required>
              {(coursesQ.data?.courses ?? []).map((c) => (
                <option key={c.id} value={c.title}>
                  {c.title}
                </option>
              ))}
            </select>
          </div>
          <div className="flex justify-end gap-2 border-t border-border-subtle pt-4">
            <button type="button" onClick={() => setGrantOpen(false)} className="rh-btn rh-btn-outline">Batal</button>
            <button type="submit" disabled={grantMut.isPending} className="rh-btn rh-btn-primary">Terbitkan Sertifikat</button>
          </div>
        </form>
      </Modal>

      {/* Create Study Group Modal */}
      <Modal open={groupOpen} title="Buat Grup Belajar / Kelas Baru" onClose={() => setGroupOpen(false)}>
        <form
          onSubmit={(e: FormEvent) => {
            e.preventDefault();
            setFormErr(null);
            createGroupMut.mutate();
          }}
          className="space-y-4"
        >
          {formErr && <ErrorBanner message={formErr} />}
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Kode Kelas (opsional, otomatis jika kosong)</label>
            <input value={groupCode} onChange={(e) => setGroupCode(e.target.value.toUpperCase())} className="rh-input font-mono uppercase" placeholder="RPL2B" maxLength={10} />
          </div>
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Nama Grup / Kelas</label>
            <input value={groupName} onChange={(e) => setGroupName(e.target.value)} className="rh-input" placeholder="Pejuang UTBK Matematika" required />
          </div>
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Fokus Mata Pelajaran</label>
            <input value={groupSubject} onChange={(e) => setGroupSubject(e.target.value)} className="rh-input" placeholder="Matematika" required />
          </div>
          <div className="flex justify-end gap-2 border-t border-border-subtle pt-4">
            <button type="button" onClick={() => setGroupOpen(false)} className="rh-btn rh-btn-outline">Batal</button>
            <button type="submit" disabled={createGroupMut.isPending} className="rh-btn rh-btn-primary">Buat Grup</button>
          </div>
        </form>
      </Modal>
    </div>
  );
}
