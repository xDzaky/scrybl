import { useState, type FormEvent } from 'react';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { CheckCircle2, ChevronRight, Pencil, Plus, Trash2 } from 'lucide-react';
import type { AdminExam, AdminExamQuestion, createAdminClient } from '../lib/api';
import { Badge, EmptyState, ErrorBanner, LoadingState, Modal } from '../components/RhombusUi';

type Client = ReturnType<typeof createAdminClient>;

export function ExamsPage({ client, searchQuery }: { client: Client; searchQuery: string }) {
  const qc = useQueryClient();
  const [selectedExam, setSelectedExam] = useState<AdminExam | null>(null);

  // Exam modal state
  const [examModalOpen, setExamModalOpen] = useState(false);
  const [editingExam, setEditingExam] = useState<AdminExam | null>(null);
  const [examCourseId, setExamCourseId] = useState('');
  const [examTitle, setExamTitle] = useState('');
  const [examDesc, setExamDesc] = useState('');
  const [examDuration, setExamDuration] = useState(20);

  // Question modal state
  const [qModalOpen, setQModalOpen] = useState(false);
  const [editingQ, setEditingQ] = useState<AdminExamQuestion | null>(null);
  const [qNum, setQNum] = useState(1);
  const [qTopic, setQTopic] = useState('');
  const [qText, setQText] = useState('');
  const [qOptions, setQOptions] = useState(['', '', '', '']);
  const [qCorrect, setQCorrect] = useState(0);
  const [qExplanation, setQExplanation] = useState('');
  const [formError, setFormError] = useState<string | null>(null);

  const coursesQuery = useQuery({
    queryKey: ['admin-courses'],
    queryFn: () => client.getCourses(),
  });

  const examsQuery = useQuery({
    queryKey: ['admin-exams'],
    queryFn: () => client.getExams(),
  });

  const activeExamId = selectedExam?.id ?? examsQuery.data?.exams[0]?.id ?? '';
  const activeExam = examsQuery.data?.exams.find((e) => e.id === activeExamId) ?? null;

  const questionsQuery = useQuery({
    queryKey: ['admin-exam-questions', activeExamId],
    queryFn: () => client.getExamQuestions(activeExamId),
    enabled: Boolean(activeExamId),
  });

  const saveExamMutation = useMutation({
    mutationFn: async () => {
      const payload = {
        courseId: examCourseId || undefined,
        title: examTitle.trim(),
        description: examDesc.trim(),
        durationMinutes: examDuration,
      };
      if (editingExam) return client.updateExam(editingExam.id, payload);
      return client.createExam(payload);
    },
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['admin-exams'] });
      qc.invalidateQueries({ queryKey: ['admin-stats'] });
      setExamModalOpen(false);
    },
    onError: (err) => setFormError(err instanceof Error ? err.message : 'Gagal menyimpan paket ujian.'),
  });

  const deleteExamMutation = useMutation({
    mutationFn: (id: string) => client.deleteExam(id),
    onSuccess: () => {
      setSelectedExam(null);
      qc.invalidateQueries({ queryKey: ['admin-exams'] });
      qc.invalidateQueries({ queryKey: ['admin-stats'] });
    },
  });

  const saveQMutation = useMutation({
    mutationFn: async () => {
      const payload = {
        questionNumber: qNum,
        topic: qTopic.trim(),
        question: qText.trim(),
        options: qOptions.map((o) => o.trim()),
        correctIndex: qCorrect,
        explanation: qExplanation.trim(),
      };
      if (editingQ) return client.updateQuestion(editingQ.id, payload);
      return client.createQuestion(activeExamId, payload);
    },
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['admin-exam-questions', activeExamId] });
      qc.invalidateQueries({ queryKey: ['admin-exams'] });
      setQModalOpen(false);
    },
    onError: (err) => setFormError(err instanceof Error ? err.message : 'Gagal menyimpan soal.'),
  });

  const deleteQMutation = useMutation({
    mutationFn: (id: string) => client.deleteQuestion(id),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['admin-exam-questions', activeExamId] });
      qc.invalidateQueries({ queryKey: ['admin-exams'] });
    },
  });

  function openCreateExam() {
    setEditingExam(null);
    setExamCourseId(coursesQuery.data?.courses[0]?.id ?? '');
    setExamTitle('');
    setExamDesc('Simulasi ujian fokus penuh tanpa maskot Aru.');
    setExamDuration(20);
    setFormError(null);
    setExamModalOpen(true);
  }

  function openEditExam(exam: AdminExam) {
    setEditingExam(exam);
    setExamCourseId(exam.courseId ?? '');
    setExamTitle(exam.title);
    setExamDesc(exam.description);
    setExamDuration(exam.durationMinutes);
    setFormError(null);
    setExamModalOpen(true);
  }

  function openCreateQuestion() {
    setEditingQ(null);
    setQNum((questionsQuery.data?.questions.length ?? 0) + 1);
    setQTopic('');
    setQText('');
    setQOptions(['', '', '', '']);
    setQCorrect(0);
    setQExplanation('');
    setFormError(null);
    setQModalOpen(true);
  }

  function openEditQuestion(q: AdminExamQuestion) {
    setEditingQ(q);
    setQNum(q.questionNumber);
    setQTopic(q.topic);
    setQText(q.question);
    const padded = [...q.options, '', '', '', ''].slice(0, 4);
    setQOptions(padded);
    setQCorrect(q.correctIndex);
    setQExplanation(q.explanation);
    setFormError(null);
    setQModalOpen(true);
  }

  function submitExam(e: FormEvent) {
    e.preventDefault();
    if (!examTitle.trim()) {
      setFormError('Judul paket ujian wajib diisi.');
      return;
    }
    saveExamMutation.mutate();
  }

  function submitQuestion(e: FormEvent) {
    e.preventDefault();
    if (!qTopic.trim() || !qText.trim() || qOptions.some((o) => !o.trim())) {
      setFormError('Topik, pertanyaan, dan keempat pilihan jawaban wajib diisi.');
      return;
    }
    saveQMutation.mutate();
  }

  const exams = (examsQuery.data?.exams ?? []).filter((e) => {
    const q = searchQuery.trim().toLowerCase();
    if (!q) return true;
    return e.title.toLowerCase().includes(q) || (e.courseTitle ?? '').toLowerCase().includes(q);
  });

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap items-start justify-between gap-4">
        <div>
          <h2 className="text-2xl font-bold text-ink">Simulasi Ujian &amp; Bank Soal</h2>
          <p className="mt-1 text-sm text-ink-muted">
            Kelola paket ujian beserta soal pilihan ganda &amp; pembahasan otomatis ke Mistake Vault.
          </p>
        </div>
        <button type="button" onClick={openCreateExam} className="rh-btn rh-btn-primary">
          <Plus className="size-4" />
          Buat Paket Ujian
        </button>
      </div>

      {examsQuery.isError && <ErrorBanner message={examsQuery.error.message} onRetry={() => examsQuery.refetch()} />}

      {examsQuery.isLoading ? (
        <LoadingState />
      ) : (
        <div className="grid gap-4 lg:grid-cols-12">
          {/* Left: Exam List */}
          <div className="min-w-0 space-y-2.5 lg:col-span-5">
            {exams.length === 0 ? (
              <div className="rh-card p-6">
                <EmptyState title="Belum ada paket ujian" description="Buat paket ujian pertama untuk Exam Simulator." />
              </div>
            ) : (
              exams.map((exam) => {
                const isSelected = activeExam?.id === exam.id;
                return (
                  <div
                    key={exam.id}
                    onClick={() => setSelectedExam(exam)}
                    className={`rh-card cursor-pointer border p-4 transition-colors ${
                      isSelected ? 'border-primary bg-primary-lighter/35' : 'border-transparent hover:border-border-default'
                    }`}
                  >
                    <div className="flex items-start justify-between gap-2">
                      <div>
                        <p className="font-semibold text-ink">{exam.title}</p>
                        <p className="mt-0.5 text-xs text-ink-muted">
                          {exam.courseTitle || 'Umum'} • {exam.durationMinutes} menit • {exam.questionCount} soal
                        </p>
                      </div>
                      <ChevronRight className={`size-4 shrink-0 ${isSelected ? 'text-primary' : 'text-ink-muted'}`} />
                    </div>
                    <div className="mt-3 flex items-center justify-between">
                      <div className="flex items-center gap-2">
                        <Badge tone="info">{exam.attemptCount} sesi</Badge>
                        {exam.attemptCount > 0 && <Badge tone="primary">Avg {exam.avgScore}</Badge>}
                      </div>
                      <div className="flex items-center gap-1.5" onClick={(e) => e.stopPropagation()}>
                        <button
                          type="button"
                          onClick={() => openEditExam(exam)}
                          className="rounded-md p-1.5 text-ink-muted hover:bg-surface hover:text-ink"
                          aria-label="Edit ujian"
                        >
                          <Pencil className="size-3.5" />
                        </button>
                        <button
                          type="button"
                          onClick={() => {
                            if (confirm(`Hapus paket ujian "${exam.title}" beserta semua soalnya?`)) {
                              deleteExamMutation.mutate(exam.id);
                            }
                          }}
                          className="rounded-md p-1.5 text-secondary-darker hover:bg-secondary-lighter"
                          aria-label="Hapus ujian"
                        >
                          <Trash2 className="size-3.5" />
                        </button>
                      </div>
                    </div>
                  </div>
                );
              })
            )}
          </div>

          {/* Right: Questions of Selected Exam */}
          <div className="rh-card min-w-0 p-4 sm:p-6 lg:col-span-7">
            {!activeExam ? (
              <EmptyState title="Pilih Paket Ujian" description="Klik salah satu paket ujian di kiri untuk mengelola butir soalnya." />
            ) : (
              <div>
                <div className="mb-5 flex flex-wrap items-start justify-between gap-3 border-b border-border-subtle pb-4">
                  <div>
                    <h3 className="text-lg font-semibold text-ink">{activeExam.title}</h3>
                    <p className="text-xs text-ink-muted">{activeExam.description || 'Mode ujian fokus tanpa maskot Aru.'}</p>
                  </div>
                  <button type="button" onClick={openCreateQuestion} className="rh-btn rh-btn-primary !h-9 text-xs">
                    <Plus className="size-3.5" />
                    Tambah Soal
                  </button>
                </div>

                {questionsQuery.isLoading ? (
                  <LoadingState label="Memuat daftar soal..." />
                ) : (questionsQuery.data?.questions.length ?? 0) === 0 ? (
                  <EmptyState title="Belum ada soal" description="Tambahkan butir soal pilihan ganda untuk paket ujian ini." />
                ) : (
                  <div className="space-y-3">
                    {questionsQuery.data?.questions.map((q) => (
                      <div key={q.id} className="rounded-lg border border-border-subtle bg-subtle/50 p-4">
                        <div className="mb-2 flex items-start justify-between gap-2">
                          <div className="flex items-center gap-2">
                            <Badge tone="primary">Soal #{q.questionNumber}</Badge>
                            <Badge tone="info">{q.topic}</Badge>
                          </div>
                          <div className="flex items-center gap-1">
                            <button
                              type="button"
                              onClick={() => openEditQuestion(q)}
                              className="rounded-md p-1.5 text-ink-muted hover:bg-surface hover:text-ink"
                              aria-label="Edit soal"
                            >
                              <Pencil className="size-3.5" />
                            </button>
                            <button
                              type="button"
                              onClick={() => {
                                if (confirm(`Hapus Soal #${q.questionNumber}?`)) deleteQMutation.mutate(q.id);
                              }}
                              className="rounded-md p-1.5 text-secondary-darker hover:bg-secondary-lighter"
                              aria-label="Hapus soal"
                            >
                              <Trash2 className="size-3.5" />
                            </button>
                          </div>
                        </div>
                        <p className="mb-3 font-medium text-ink">{q.question}</p>
                        <div className="grid gap-1.5 sm:grid-cols-2">
                          {q.options.map((opt, idx) => (
                            <div
                              key={idx}
                              className={`flex items-center gap-2 rounded-md border px-3 py-1.5 text-xs ${
                                idx === q.correctIndex
                                  ? 'border-info bg-info-lighter font-medium text-info-darker'
                                  : 'border-border-subtle bg-surface text-ink-muted'
                              }`}
                            >
                              {idx === q.correctIndex && <CheckCircle2 className="size-3.5 shrink-0" />}
                              <span>
                                {String.fromCharCode(65 + idx)}. {opt}
                              </span>
                            </div>
                          ))}
                        </div>
                        {q.explanation && (
                          <p className="mt-2.5 text-xs text-ink-muted">
                            <strong className="text-ink">Pembahasan:</strong> {q.explanation}
                          </p>
                        )}
                      </div>
                    ))}
                  </div>
                )}
              </div>
            )}
          </div>
        </div>
      )}

      {/* Exam Modal */}
      <Modal
        open={examModalOpen}
        title={editingExam ? 'Edit Paket Ujian' : 'Buat Paket Ujian Baru'}
        onClose={() => setExamModalOpen(false)}
      >
        <form onSubmit={submitExam} className="space-y-4">
          {formError && <ErrorBanner message={formError} />}
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Mata Pelajaran</label>
            <select value={examCourseId} onChange={(e) => setExamCourseId(e.target.value)} className="rh-input">
              <option value="">Umum / Lintas Mapel</option>
              {(coursesQuery.data?.courses ?? []).map((c) => (
                <option key={c.id} value={c.id}>
                  {c.title}
                </option>
              ))}
            </select>
          </div>
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Judul Paket Ujian</label>
            <input
              type="text"
              value={examTitle}
              onChange={(e) => setExamTitle(e.target.value)}
              className="rh-input"
              placeholder="Tryout Matematika — Bab Aljabar"
              required
            />
          </div>
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Deskripsi</label>
            <textarea
              rows={2}
              value={examDesc}
              onChange={(e) => setExamDesc(e.target.value)}
              className="rh-input"
            />
          </div>
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Durasi (menit)</label>
            <input
              type="number"
              min={5}
              max={180}
              value={examDuration}
              onChange={(e) => setExamDuration(Number(e.target.value))}
              className="rh-input"
            />
          </div>
          <div className="flex justify-end gap-2.5 border-t border-border-subtle pt-4">
            <button type="button" onClick={() => setExamModalOpen(false)} className="rh-btn rh-btn-outline">
              Batal
            </button>
            <button type="submit" disabled={saveExamMutation.isPending} className="rh-btn rh-btn-primary">
              {saveExamMutation.isPending ? 'Menyimpan...' : 'Simpan Paket'}
            </button>
          </div>
        </form>
      </Modal>

      {/* Question Modal */}
      <Modal
        open={qModalOpen}
        title={editingQ ? `Edit Soal #${editingQ.questionNumber}` : 'Tambah Soal Pilihan Ganda'}
        onClose={() => setQModalOpen(false)}
      >
        <form onSubmit={submitQuestion} className="space-y-4">
          {formError && <ErrorBanner message={formError} />}
          <div className="grid gap-4 sm:grid-cols-3">
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Nomor Soal</label>
              <input
                type="number"
                min={1}
                value={qNum}
                onChange={(e) => setQNum(Number(e.target.value))}
                className="rh-input"
              />
            </div>
            <div className="sm:col-span-2">
              <label className="mb-1 block text-xs font-medium text-ink-muted">Topik / Bab</label>
              <input
                type="text"
                value={qTopic}
                onChange={(e) => setQTopic(e.target.value)}
                className="rh-input"
                placeholder="Aljabar Dasar"
                required
              />
            </div>
          </div>
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Pertanyaan</label>
            <textarea
              rows={2}
              value={qText}
              onChange={(e) => setQText(e.target.value)}
              className="rh-input"
              placeholder="Jika 3x − 5 = 10, maka nilai dari 2x + 1 adalah..."
              required
            />
          </div>
          <div className="space-y-2">
            <label className="block text-xs font-medium text-ink-muted">Pilihan Jawaban (pilih kunci jawaban)</label>
            {qOptions.map((opt, idx) => (
              <div key={idx} className="flex items-center gap-2.5">
                <input
                  type="radio"
                  name="correctIndex"
                  checked={qCorrect === idx}
                  onChange={() => setQCorrect(idx)}
                  aria-label={`Kunci jawaban ${String.fromCharCode(65 + idx)}`}
                  className="size-4 accent-primary"
                />
                <span className="w-5 text-xs font-semibold text-ink-muted">{String.fromCharCode(65 + idx)}.</span>
                <input
                  type="text"
                  value={opt}
                  onChange={(e) =>
                    setQOptions((prev) => prev.map((v, i) => (i === idx ? e.target.value : v)))
                  }
                  className="rh-input"
                  placeholder={`Pilihan ${String.fromCharCode(65 + idx)}`}
                  required
                />
              </div>
            ))}
          </div>
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Pembahasan (untuk Mistake Vault)</label>
            <textarea
              rows={2}
              value={qExplanation}
              onChange={(e) => setQExplanation(e.target.value)}
              className="rh-input"
              placeholder="3x = 15 → x = 5, sehingga 2(5) + 1 = 11."
            />
          </div>
          <div className="flex justify-end gap-2.5 border-t border-border-subtle pt-4">
            <button type="button" onClick={() => setQModalOpen(false)} className="rh-btn rh-btn-outline">
              Batal
            </button>
            <button type="submit" disabled={saveQMutation.isPending} className="rh-btn rh-btn-primary">
              {saveQMutation.isPending ? 'Menyimpan...' : 'Simpan Soal'}
            </button>
          </div>
        </form>
      </Modal>
    </div>
  );
}
