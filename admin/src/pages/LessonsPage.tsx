import { useState, type FormEvent } from 'react';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { FileText, Pencil, Plus, Trash2, Video } from 'lucide-react';
import type { AdminLesson, createAdminClient } from '../lib/api';
import { Badge, EmptyState, ErrorBanner, LoadingState, Modal } from '../components/RhombusUi';

type Client = ReturnType<typeof createAdminClient>;

export function LessonsPage({ client, searchQuery }: { client: Client; searchQuery: string }) {
  const qc = useQueryClient();
  const [courseFilter, setCourseFilter] = useState('');
  const [modalOpen, setModalOpen] = useState(false);
  const [editing, setEditing] = useState<AdminLesson | null>(null);
  const [formError, setFormError] = useState<string | null>(null);

  const [courseId, setCourseId] = useState('');
  const [title, setTitle] = useState('');
  const [subtitle, setSubtitle] = useState('');
  const [type, setType] = useState<'text' | 'video'>('text');
  const [bodyMarkdown, setBodyMarkdown] = useState('');
  const [formula, setFormula] = useState('');
  const [highlightText, setHighlightText] = useState('');
  const [tapExplainAnalogy, setTapExplainAnalogy] = useState('');
  const [aruHint, setAruHint] = useState('');
  const [videoUrl, setVideoUrl] = useState('');
  const [sortOrder, setSortOrder] = useState(1);
  const [xpReward, setXpReward] = useState(30);

  const coursesQuery = useQuery({
    queryKey: ['admin-courses'],
    queryFn: () => client.getCourses(),
  });

  const lessonsQuery = useQuery({
    queryKey: ['admin-lessons', courseFilter],
    queryFn: () => client.getLessons(courseFilter || undefined),
  });

  const saveMutation = useMutation({
    mutationFn: async () => {
      const payload = {
        courseId,
        title: title.trim(),
        subtitle: subtitle.trim(),
        type,
        bodyMarkdown,
        formula,
        highlightText: type === 'video' ? '' : highlightText,
        tapExplainAnalogy: type === 'video' ? '' : tapExplainAnalogy,
        aruHint: type === 'video' ? '' : aruHint,
        videoUrl: type === 'video' ? videoUrl : '',
        sortOrder,
        xpReward,
      };
      if (editing) return client.updateLesson(editing.id, payload);
      return client.createLesson(payload);
    },
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['admin-lessons'] });
      qc.invalidateQueries({ queryKey: ['admin-courses'] });
      qc.invalidateQueries({ queryKey: ['admin-stats'] });
      setModalOpen(false);
    },
    onError: (err) => setFormError(err instanceof Error ? err.message : 'Gagal menyimpan materi.'),
  });

  const deleteMutation = useMutation({
    mutationFn: (id: string) => client.deleteLesson(id),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['admin-lessons'] });
      qc.invalidateQueries({ queryKey: ['admin-courses'] });
      qc.invalidateQueries({ queryKey: ['admin-stats'] });
    },
  });

  function openCreate() {
    setEditing(null);
    setCourseId(courseFilter || coursesQuery.data?.courses[0]?.id || '');
    setTitle('');
    setSubtitle('');
    setType('text');
    setBodyMarkdown('');
    setFormula('');
    setHighlightText('');
    setTapExplainAnalogy('');
    setAruHint('');
    setVideoUrl('');
    setSortOrder((lessonsQuery.data?.lessons.length ?? 0) + 1);
    setXpReward(30);
    setFormError(null);
    setModalOpen(true);
  }

  function openEdit(l: AdminLesson) {
    setEditing(l);
    setCourseId(l.courseId);
    setTitle(l.title);
    setSubtitle(l.subtitle);
    setType(l.type);
    setBodyMarkdown(l.bodyMarkdown);
    setFormula(l.formula);
    setHighlightText(l.highlightText);
    setTapExplainAnalogy(l.tapExplainAnalogy);
    setAruHint(l.aruHint);
    setVideoUrl(l.videoUrl);
    setSortOrder(l.sortOrder);
    setXpReward(l.xpReward);
    setFormError(null);
    setModalOpen(true);
  }

  function handleSubmit(e: FormEvent) {
    e.preventDefault();
    setFormError(null);
    if (!courseId || !title.trim()) {
      setFormError('Mata pelajaran dan judul materi wajib diisi.');
      return;
    }
    saveMutation.mutate();
  }

  const lessons = (lessonsQuery.data?.lessons ?? []).filter((l) => {
    const q = searchQuery.trim().toLowerCase();
    if (!q) return true;
    return (
      l.title.toLowerCase().includes(q) ||
      l.courseTitle.toLowerCase().includes(q) ||
      l.subtitle.toLowerCase().includes(q)
    );
  });

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap items-start justify-between gap-4">
        <div>
          <h2 className="text-2xl font-bold text-ink">Materi Teks &amp; Video</h2>
          <p className="mt-1 text-sm text-ink-muted">
            Materi teks mendukung highlight Tap-to-Explain &amp; hint Aru; materi video otomatis bebas maskot Aru.
          </p>
        </div>
        <div className="flex flex-wrap items-center gap-3">
          <select
            value={courseFilter}
            onChange={(e) => setCourseFilter(e.target.value)}
            aria-label="Filter mata pelajaran"
            className="rh-input !w-auto min-w-[200px]"
          >
            <option value="">Semua Mata Pelajaran</option>
            {(coursesQuery.data?.courses ?? []).map((c) => (
              <option key={c.id} value={c.id}>
                {c.title}
              </option>
            ))}
          </select>
          <button type="button" onClick={openCreate} className="rh-btn rh-btn-primary">
            <Plus className="size-4" />
            Tambah Materi
          </button>
        </div>
      </div>

      {lessonsQuery.isError && (
        <ErrorBanner message={lessonsQuery.error.message} onRetry={() => lessonsQuery.refetch()} />
      )}

      {lessonsQuery.isLoading ? (
        <LoadingState />
      ) : (
        <div className="rh-card overflow-hidden p-4 sm:p-6">
          {lessons.length === 0 ? (
            <EmptyState title="Belum ada materi" description="Tambahkan materi teks atau video untuk mata pelajaran yang dipilih." />
          ) : (
            <div className="overflow-x-auto">
              <table className="rh-table">
                <thead>
                  <tr>
                    <th className="w-12">#</th>
                    <th>Judul Materi</th>
                    <th>Mapel</th>
                    <th>Tipe</th>
                    <th>XP</th>
                    <th className="text-right">Aksi</th>
                  </tr>
                </thead>
                <tbody>
                  {lessons.map((l) => (
                    <tr key={l.id}>
                      <td className="font-mono text-xs text-ink-muted">{l.sortOrder}</td>
                      <td>
                        <p className="font-medium text-ink">{l.title}</p>
                        <p className="text-xs text-ink-muted">{l.subtitle || l.formula || '—'}</p>
                      </td>
                      <td className="text-sm text-ink">{l.courseTitle}</td>
                      <td>
                        <Badge tone={l.type === 'video' ? 'info' : 'primary'}>
                          <span className="inline-flex items-center gap-1">
                            {l.type === 'video' ? <Video className="size-3" /> : <FileText className="size-3" />}
                            {l.type === 'video' ? 'Video (Fokus)' : 'Teks + Aru'}
                          </span>
                        </Badge>
                      </td>
                      <td className="font-medium text-primary">+{l.xpReward} XP</td>
                      <td className="text-right">
                        <div className="inline-flex items-center gap-2">
                          <button
                            type="button"
                            onClick={() => openEdit(l)}
                            className="rh-btn rh-btn-outline !h-8 !px-2.5 text-xs"
                          >
                            <Pencil className="size-3.5" />
                            Edit
                          </button>
                          <button
                            type="button"
                            disabled={deleteMutation.isPending}
                            onClick={() => {
                              if (confirm(`Hapus materi "${l.title}"?`)) deleteMutation.mutate(l.id);
                            }}
                            className="rh-btn rh-btn-danger !h-8 !px-2.5 text-xs"
                            aria-label={`Hapus ${l.title}`}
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
        title={editing ? `Edit Materi: ${editing.title}` : 'Tambah Materi Baru'}
        subtitle="Pilih tipe Teks (dengan Aru) atau Video (mode fokus bersih tanpa Aru)."
        onClose={() => setModalOpen(false)}
      >
        <form onSubmit={handleSubmit} className="space-y-4">
          {formError && <ErrorBanner message={formError} />}
          <div className="grid gap-4 sm:grid-cols-2">
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Mata Pelajaran</label>
              <select value={courseId} onChange={(e) => setCourseId(e.target.value)} className="rh-input" required>
                <option value="">Pilih mapel...</option>
                {(coursesQuery.data?.courses ?? []).map((c) => (
                  <option key={c.id} value={c.id}>
                    {c.title}
                  </option>
                ))}
              </select>
            </div>
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Tipe Materi</label>
              <select
                value={type}
                onChange={(e) => setType(e.target.value as 'text' | 'video')}
                className="rh-input"
              >
                <option value="text">Materi Teks (Aru Aktif)</option>
                <option value="video">Video Lesson (Tanpa Aru)</option>
              </select>
            </div>
          </div>

          <div className="grid gap-4 sm:grid-cols-2">
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Judul Materi</label>
              <input
                type="text"
                value={title}
                onChange={(e) => setTitle(e.target.value)}
                className="rh-input"
                placeholder="Persamaan Kuadrat"
                required
              />
            </div>
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Subjudul</label>
              <input
                type="text"
                value={subtitle}
                onChange={(e) => setSubtitle(e.target.value)}
                className="rh-input"
                placeholder="Diskriminan & Akar Persamaan"
              />
            </div>
          </div>

          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Ringkasan / Isi Materi</label>
            <textarea
              rows={3}
              value={bodyMarkdown}
              onChange={(e) => setBodyMarkdown(e.target.value)}
              className="rh-input"
              placeholder="Tulis penjelasan inti konsep..."
            />
          </div>

          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Rumus Kunci</label>
            <input
              type="text"
              value={formula}
              onChange={(e) => setFormula(e.target.value)}
              className="rh-input font-mono"
              placeholder="ax² + bx + c = 0 (a ≠ 0)"
            />
          </div>

          {type === 'video' ? (
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">URL Video (MP4 / Stream)</label>
              <input
                type="url"
                value={videoUrl}
                onChange={(e) => setVideoUrl(e.target.value)}
                className="rh-input"
                placeholder="https://..."
              />
            </div>
          ) : (
            <div className="space-y-3 rounded-lg bg-primary-lighter/50 p-4">
              <p className="text-xs font-semibold text-primary-darker">Slot Interaktif Maskot Aru (Khusus Materi Teks)</p>
              <div>
                <label className="mb-1 block text-xs font-medium text-ink-muted">Teks Highlight (Tap-to-Explain)</label>
                <input
                  type="text"
                  value={highlightText}
                  onChange={(e) => setHighlightText(e.target.value)}
                  className="rh-input"
                  placeholder="D = b² − 4ac bernilai nol"
                />
              </div>
              <div>
                <label className="mb-1 block text-xs font-medium text-ink-muted">Analogi Sederhana Aru</label>
                <textarea
                  rows={2}
                  value={tapExplainAnalogy}
                  onChange={(e) => setTapExplainAnalogy(e.target.value)}
                  className="rh-input"
                  placeholder="Bayangkan bola yang memantul tepat menyentuh lantai satu kali..."
                />
              </div>
              <div>
                <label className="mb-1 block text-xs font-medium text-ink-muted">Tips / Hint Aru</label>
                <input
                  type="text"
                  value={aruHint}
                  onChange={(e) => setAruHint(e.target.value)}
                  className="rh-input"
                  placeholder="Selalu kurung bilangan negatif agar tidak salah tanda."
                />
              </div>
            </div>
          )}

          <div className="grid gap-4 sm:grid-cols-2">
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Urutan di Mastery Path</label>
              <input
                type="number"
                min={1}
                value={sortOrder}
                onChange={(e) => setSortOrder(Number(e.target.value))}
                className="rh-input"
              />
            </div>
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Reward XP</label>
              <input
                type="number"
                min={5}
                step={5}
                value={xpReward}
                onChange={(e) => setXpReward(Number(e.target.value))}
                className="rh-input"
              />
            </div>
          </div>

          <div className="flex justify-end gap-2.5 border-t border-border-subtle pt-4">
            <button type="button" onClick={() => setModalOpen(false)} className="rh-btn rh-btn-outline">
              Batal
            </button>
            <button type="submit" disabled={saveMutation.isPending} className="rh-btn rh-btn-primary">
              {saveMutation.isPending ? 'Menyimpan...' : editing ? 'Simpan Perubahan' : 'Buat Materi'}
            </button>
          </div>
        </form>
      </Modal>
    </div>
  );
}
