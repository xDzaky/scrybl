import { useState, type FormEvent } from 'react';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { Pencil, Plus, Trash2 } from 'lucide-react';
import type { AdminCourse, createAdminClient } from '../lib/api';
import { Badge, EmptyState, ErrorBanner, LoadingState, Modal } from '../components/RhombusUi';

const ARU_POSES = [
  'defaultPose',
  'math',
  'science',
  'language',
  'cs',
  'economics',
  'art',
  'history',
  'hint',
  'complete',
];

type Client = ReturnType<typeof createAdminClient>;

export function CoursesPage({ client, searchQuery }: { client: Client; searchQuery: string }) {
  const qc = useQueryClient();
  const [modalOpen, setModalOpen] = useState(false);
  const [editing, setEditing] = useState<AdminCourse | null>(null);
  const [title, setTitle] = useState('');
  const [subtitle, setSubtitle] = useState('');
  const [aruPose, setAruPose] = useState('math');
  const [sortOrder, setSortOrder] = useState(1);
  const [isPublished, setIsPublished] = useState(true);
  const [formError, setFormError] = useState<string | null>(null);

  const query = useQuery({
    queryKey: ['admin-courses'],
    queryFn: () => client.getCourses(),
  });

  const saveMutation = useMutation({
    mutationFn: async () => {
      if (editing) {
        return client.updateCourse(editing.id, { title, subtitle, aruPose, sortOrder, isPublished });
      }
      return client.createCourse({ title, subtitle, aruPose, sortOrder, isPublished });
    },
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['admin-courses'] });
      qc.invalidateQueries({ queryKey: ['admin-stats'] });
      setModalOpen(false);
    },
    onError: (err) => setFormError(err instanceof Error ? err.message : 'Gagal menyimpan mapel.'),
  });

  const deleteMutation = useMutation({
    mutationFn: (id: string) => client.deleteCourse(id),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['admin-courses'] });
      qc.invalidateQueries({ queryKey: ['admin-stats'] });
    },
  });

  function openCreate() {
    setEditing(null);
    setTitle('');
    setSubtitle('');
    setAruPose('defaultPose');
    setSortOrder((query.data?.courses.length ?? 0) + 1);
    setIsPublished(true);
    setFormError(null);
    setModalOpen(true);
  }

  function openEdit(c: AdminCourse) {
    setEditing(c);
    setTitle(c.title);
    setSubtitle(c.subtitle);
    setAruPose(c.aruPose);
    setSortOrder(c.sortOrder);
    setIsPublished(c.isPublished);
    setFormError(null);
    setModalOpen(true);
  }

  function handleSubmit(e: FormEvent) {
    e.preventDefault();
    setFormError(null);
    if (!title.trim() || !subtitle.trim()) {
      setFormError('Judul dan subjudul mata pelajaran wajib diisi.');
      return;
    }
    saveMutation.mutate();
  }

  const courses = (query.data?.courses ?? []).filter((c) => {
    const q = searchQuery.trim().toLowerCase();
    if (!q) return true;
    return c.title.toLowerCase().includes(q) || c.subtitle.toLowerCase().includes(q) || c.id.toLowerCase().includes(q);
  });

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap items-start justify-between gap-4">
        <div>
          <h2 className="text-2xl font-bold text-ink">Mata Pelajaran</h2>
          <p className="mt-1 text-sm text-ink-muted">
            Tambah, edit, urutkan, atau sembunyikan mata pelajaran yang tampil di aplikasi Flutter Scrybl.
          </p>
        </div>
        <button type="button" onClick={openCreate} className="rh-btn rh-btn-primary">
          <Plus className="size-4" />
          Tambah Mapel
        </button>
      </div>

      {query.isError && (
        <ErrorBanner message={query.error.message} onRetry={() => query.refetch()} />
      )}

      {query.isLoading ? (
        <LoadingState />
      ) : (
        <div className="rh-card overflow-hidden p-4 sm:p-6">
          {courses.length === 0 ? (
            <EmptyState title="Belum ada mata pelajaran" description="Tambahkan mata pelajaran pertama atau ubah kata kunci pencarian." />
          ) : (
            <div className="overflow-x-auto">
              <table className="rh-table">
                <thead>
                  <tr>
                    <th className="w-14">Urut</th>
                    <th>Mata Pelajaran</th>
                    <th>Pose Aru</th>
                    <th>Materi</th>
                    <th>Status</th>
                    <th className="text-right">Aksi</th>
                  </tr>
                </thead>
                <tbody>
                  {courses.map((c) => (
                    <tr key={c.id}>
                      <td className="font-mono text-xs text-ink-muted">#{c.sortOrder}</td>
                      <td>
                        <p className="font-medium text-ink">{c.title}</p>
                        <p className="text-xs text-ink-muted">{c.subtitle}</p>
                      </td>
                      <td>
                        <Badge tone="primary">{c.aruPose}</Badge>
                      </td>
                      <td>{c.lessonCount} lesson</td>
                      <td>
                        <Badge tone={c.isPublished ? 'info' : 'warning'}>
                          {c.isPublished ? 'Published' : 'Draft'}
                        </Badge>
                      </td>
                      <td className="text-right">
                        <div className="inline-flex items-center gap-2">
                          <button
                            type="button"
                            onClick={() => openEdit(c)}
                            className="rh-btn rh-btn-outline !h-8 !px-2.5 text-xs"
                          >
                            <Pencil className="size-3.5" />
                            Edit
                          </button>
                          <button
                            type="button"
                            disabled={deleteMutation.isPending}
                            onClick={() => {
                              if (confirm(`Hapus mata pelajaran "${c.title}" beserta seluruh materinya?`)) {
                                deleteMutation.mutate(c.id);
                              }
                            }}
                            className="rh-btn rh-btn-danger !h-8 !px-2.5 text-xs"
                            aria-label={`Hapus ${c.title}`}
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
        open={modalOpen}
        title={editing ? `Edit Mapel: ${editing.title}` : 'Tambah Mata Pelajaran Baru'}
        subtitle="Perubahan langsung tersimpan ke Cloudflare D1 dan muncul di aplikasi mobile."
        onClose={() => setModalOpen(false)}
      >
        <form onSubmit={handleSubmit} className="space-y-4">
          {formError && <ErrorBanner message={formError} />}
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Nama Mata Pelajaran</label>
            <input
              type="text"
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              className="rh-input"
              placeholder="Contoh: Matematika"
              required
            />
          </div>
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Subjudul / Cakupan Topik</label>
            <input
              type="text"
              value={subtitle}
              onChange={(e) => setSubtitle(e.target.value)}
              className="rh-input"
              placeholder="Contoh: Persamaan Kuadrat & Fungsi"
              required
            />
          </div>
          <div className="grid gap-4 sm:grid-cols-2">
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Pose Maskot Aru</label>
              <select value={aruPose} onChange={(e) => setAruPose(e.target.value)} className="rh-input">
                {ARU_POSES.map((p) => (
                  <option key={p} value={p}>
                    {p}
                  </option>
                ))}
              </select>
            </div>
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Urutan Tampil</label>
              <input
                type="number"
                min={0}
                value={sortOrder}
                onChange={(e) => setSortOrder(Number(e.target.value))}
                className="rh-input"
              />
            </div>
          </div>
          <label className="flex items-center gap-2.5 text-sm text-ink">
            <input
              type="checkbox"
              checked={isPublished}
              onChange={(e) => setIsPublished(e.target.checked)}
              className="size-4 accent-primary"
            />
            Publikasikan ke aplikasi siswa
          </label>
          <div className="flex justify-end gap-2.5 border-t border-border-subtle pt-4">
            <button type="button" onClick={() => setModalOpen(false)} className="rh-btn rh-btn-outline">
              Batal
            </button>
            <button type="submit" disabled={saveMutation.isPending} className="rh-btn rh-btn-primary">
              {saveMutation.isPending ? 'Menyimpan...' : editing ? 'Simpan Perubahan' : 'Buat Mapel'}
            </button>
          </div>
        </form>
      </Modal>
    </div>
  );
}
