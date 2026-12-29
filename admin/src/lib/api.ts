import type { AdminSession } from './auth';

export interface AdminStats {
  totalUsers: number;
  totalCourses: number;
  publishedCourses: number;
  totalLessons: number;
  textLessons: number;
  videoLessons: number;
  totalExams: number;
  totalExamAttempts: number;
  averageExamScore: number;
  totalMistakes: number;
  resolvedMistakes: number;
  dueMistakes: number;
  totalFocusSessions: number;
  totalFocusMinutes: number;
  totalBookmarks: number;
  courseBreakdown: Array<{
    id: string;
    title: string;
    aruPose: string;
    isPublished: boolean;
    lessonCount: number;
  }>;
  topStudents: Array<{
    id: string;
    displayName: string;
    email: string;
    role: string;
    xpWeekly: number;
    xpMonthly: number;
    xpTotal: number;
    streakDays: number;
    lessonsDone: number;
    examsTaken: number;
  }>;
  recentAttempts: Array<{
    id: string;
    score: number;
    correct_count: number;
    total_questions: number;
    weak_topic: string;
    created_at: string;
    user_name: string;
    exam_title: string;
  }>;
}

export interface AdminUser {
  id: string;
  email: string;
  display_name: string;
  study_goal: string;
  role: 'student' | 'admin';
  xp_weekly: number;
  xp_monthly: number;
  xp_total: number;
  streak_days: number;
  streak_freeze_remaining: number;
  created_at: string;
  exam_count: number;
  active_mistakes: number;
}

export interface AdminCourse {
  id: string;
  title: string;
  subtitle: string;
  aruPose: string;
  sortOrder: number;
  isPublished: boolean;
  lessonCount: number;
  createdAt: string;
}

export interface AdminLesson {
  id: string;
  courseId: string;
  courseTitle: string;
  title: string;
  subtitle: string;
  type: 'text' | 'video';
  bodyMarkdown: string;
  formula: string;
  highlightText: string;
  tapExplainAnalogy: string;
  aruHint: string;
  videoUrl: string;
  sortOrder: number;
  xpReward: number;
  createdAt: string;
}

export interface AdminExam {
  id: string;
  courseId: string | null;
  courseTitle: string | null;
  title: string;
  description: string;
  durationMinutes: number;
  questionCount: number;
  attemptCount: number;
  avgScore: number;
  createdAt: string;
}

export interface AdminExamQuestion {
  id: string;
  examId: string;
  questionNumber: number;
  topic: string;
  question: string;
  options: string[];
  correctIndex: number;
  explanation: string;
}

export interface AdminMistake {
  id: string;
  subject: string;
  chapter: string;
  question_preview: string;
  user_answer: string;
  correct_answer: string;
  aru_explanation: string;
  review_label: string;
  is_due_today: number;
  is_resolved: number;
  created_at: string;
  user_name: string;
  user_email: string;
}

export interface AdminActivity {
  examAttempts: Array<{
    id: string;
    score: number;
    correct_count: number;
    total_questions: number;
    duration_seconds: number;
    weak_topic: string;
    created_at: string;
    user_name: string;
    exam_title: string;
  }>;
  focusSessions: Array<{
    id: string;
    duration_minutes: number;
    break_minutes: number;
    topic: string;
    completed: number;
    xp_earned: number;
    created_at: string;
    user_name: string;
  }>;
  studyBuddyChallenges: Array<{
    id: string;
    opponent_name: string;
    topic: string;
    challenger_score: number;
    opponent_score: number;
    status: string;
    xp_reward: number;
    created_at: string;
    challenger_name: string;
  }>;
}

export interface AdminFormula {
  id: string;
  category: string;
  title: string;
  formula: string;
  note: string;
  sortOrder: number;
}

export interface AdminQuest {
  id: string;
  title: string;
  subtitle: string;
  target: number;
  rewardXp: number;
  sortOrder: number;
  isActive: boolean;
}

export interface AdminShopItem {
  id: string;
  itemType: 'theme' | 'frame' | 'freeze';
  name: string;
  costXp: number;
  colorHex: string;
  description: string;
  sortOrder: number;
}

export interface AdminCertificateUser {
  id: string;
  displayName: string;
  email: string;
  xpTotal: number;
  completedSubjects: string[];
}

export interface AdminStudyGroup {
  code: string;
  name: string;
  subject: string;
  memberCount: number;
  createdAt: string;
}

export class ApiError extends Error {
  status: number;
  constructor(message: string, status: number) {
    super(message);
    this.status = status;
  }
}

export function createAdminClient(session: AdminSession) {
  const base = session.apiBaseUrl.replace(/\/+$/, '');

  async function request<T>(path: string, init?: RequestInit): Promise<T> {
    const headers: Record<string, string> = {
      'Content-Type': 'application/json',
      ...(init?.headers as Record<string, string> | undefined),
    };

    if (session.authMode === 'apiKey') {
      headers['X-Admin-Key'] = session.credential;
    } else {
      headers['Authorization'] = `Bearer ${session.credential}`;
    }

    const controller = new AbortController();
    const timer = window.setTimeout(() => controller.abort(), 12_000);
    let res: Response;
    try {
      res = await fetch(`${base}${path}`, { ...init, headers, signal: controller.signal });
    } catch (err) {
      if (err instanceof DOMException && err.name === 'AbortError') {
        throw new ApiError(
          'Koneksi ke server timeout (12 detik). Pastikan Backend API URL dapat diakses dari jaringan Anda.',
          0
        );
      }
      throw new ApiError(
        'Tidak dapat menghubungi Backend API. Coba gunakan https://scrybl-admin.pages.dev/api.',
        0
      );
    } finally {
      window.clearTimeout(timer);
    }
    const text = await res.text();
    let json: unknown = null;
    try {
      json = text ? JSON.parse(text) : null;
    } catch {
      json = { message: text };
    }

    if (!res.ok) {
      const msg =
        (json as { message?: string; error?: string } | null)?.message ||
        (json as { error?: string } | null)?.error ||
        `Request gagal (${res.status})`;
      throw new ApiError(msg, res.status);
    }

    return json as T;
  }

  return {
    getHealth: () => request<{ status: string; db: string; timestamp: string }>('/health'),
    getStats: () => request<AdminStats>('/admin/stats'),

    // Users
    getUsers: () => request<{ users: AdminUser[] }>('/admin/users'),
    updateUser: (
      id: string,
      payload: { displayName?: string; studyGoal?: string; role?: 'student' | 'admin'; xpTotal?: number; streakDays?: number }
    ) => request<{ id: string; ok: boolean }>(`/admin/users/${id}`, { method: 'PATCH', body: JSON.stringify(payload) }),
    deleteUser: (id: string) => request<{ id: string; ok: boolean }>(`/admin/users/${id}`, { method: 'DELETE' }),

    // Courses
    getCourses: () => request<{ courses: AdminCourse[] }>('/admin/courses'),
    createCourse: (payload: {
      id?: string;
      title: string;
      subtitle: string;
      aruPose: string;
      sortOrder: number;
      isPublished: boolean;
    }) => request<{ id: string; ok: boolean }>('/admin/courses', { method: 'POST', body: JSON.stringify(payload) }),
    updateCourse: (
      id: string,
      payload: Partial<{ title: string; subtitle: string; aruPose: string; sortOrder: number; isPublished: boolean }>
    ) => request<{ id: string; ok: boolean }>(`/admin/courses/${id}`, { method: 'PUT', body: JSON.stringify(payload) }),
    deleteCourse: (id: string) => request<{ id: string; ok: boolean }>(`/admin/courses/${id}`, { method: 'DELETE' }),

    // Lessons
    getLessons: (courseId?: string) =>
      request<{ lessons: AdminLesson[] }>(courseId ? `/admin/lessons?courseId=${encodeURIComponent(courseId)}` : '/admin/lessons'),
    createLesson: (payload: Omit<AdminLesson, 'id' | 'courseTitle' | 'createdAt'> & { id?: string }) =>
      request<{ id: string; ok: boolean }>('/admin/lessons', { method: 'POST', body: JSON.stringify(payload) }),
    updateLesson: (id: string, payload: Partial<Omit<AdminLesson, 'id' | 'courseTitle' | 'createdAt'>>) =>
      request<{ id: string; ok: boolean }>(`/admin/lessons/${id}`, { method: 'PUT', body: JSON.stringify(payload) }),
    deleteLesson: (id: string) => request<{ id: string; ok: boolean }>(`/admin/lessons/${id}`, { method: 'DELETE' }),

    // Exams & Questions
    getExams: () => request<{ exams: AdminExam[] }>('/admin/exams'),
    createExam: (payload: { courseId?: string; title: string; description: string; durationMinutes: number }) =>
      request<{ id: string; ok: boolean }>('/admin/exams', { method: 'POST', body: JSON.stringify(payload) }),
    updateExam: (id: string, payload: Partial<{ courseId: string; title: string; description: string; durationMinutes: number }>) =>
      request<{ id: string; ok: boolean }>(`/admin/exams/${id}`, { method: 'PUT', body: JSON.stringify(payload) }),
    deleteExam: (id: string) => request<{ id: string; ok: boolean }>(`/admin/exams/${id}`, { method: 'DELETE' }),

    getExamQuestions: (examId: string) => request<{ questions: AdminExamQuestion[] }>(`/admin/exams/${examId}/questions`),
    createQuestion: (
      examId: string,
      payload: { questionNumber: number; topic: string; question: string; options: string[]; correctIndex: number; explanation: string }
    ) => request<{ id: string; ok: boolean }>(`/admin/exams/${examId}/questions`, { method: 'POST', body: JSON.stringify(payload) }),
    updateQuestion: (
      id: string,
      payload: Partial<{ questionNumber: number; topic: string; question: string; options: string[]; correctIndex: number; explanation: string }>
    ) => request<{ id: string; ok: boolean }>(`/admin/questions/${id}`, { method: 'PUT', body: JSON.stringify(payload) }),
    deleteQuestion: (id: string) => request<{ id: string; ok: boolean }>(`/admin/questions/${id}`, { method: 'DELETE' }),

    // Mistakes & Activity & Notifications
    getMistakes: () => request<{ mistakes: AdminMistake[] }>('/admin/mistakes'),
    deleteMistake: (id: string) => request<{ id: string; ok: boolean }>(`/admin/mistakes/${id}`, { method: 'DELETE' }),
    getActivity: () => request<AdminActivity>('/admin/activity'),
    broadcastNotification: (payload: { title: string; body: string; type?: string; userId?: string }) =>
      request<{ ok: boolean; sentCount: number }>('/admin/notifications/broadcast', {
        method: 'POST',
        body: JSON.stringify(payload),
      }),

    // Formulas
    getFormulas: () => request<{ formulas: AdminFormula[] }>('/admin/formulas'),
    createFormula: (payload: Omit<AdminFormula, 'id'>) =>
      request<{ id: string; ok: boolean }>('/admin/formulas', { method: 'POST', body: JSON.stringify(payload) }),
    updateFormula: (id: string, payload: Partial<Omit<AdminFormula, 'id'>>) =>
      request<{ id: string; ok: boolean }>(`/admin/formulas/${id}`, { method: 'PUT', body: JSON.stringify(payload) }),
    deleteFormula: (id: string) => request<{ id: string; ok: boolean }>(`/admin/formulas/${id}`, { method: 'DELETE' }),

    // Weekly Quests
    getQuests: () => request<{ quests: AdminQuest[] }>('/admin/quests'),
    createQuest: (payload: Omit<AdminQuest, 'id'>) =>
      request<{ id: string; ok: boolean }>('/admin/quests', { method: 'POST', body: JSON.stringify(payload) }),
    updateQuest: (id: string, payload: Partial<Omit<AdminQuest, 'id'>>) =>
      request<{ id: string; ok: boolean }>(`/admin/quests/${id}`, { method: 'PUT', body: JSON.stringify(payload) }),
    deleteQuest: (id: string) => request<{ id: string; ok: boolean }>(`/admin/quests/${id}`, { method: 'DELETE' }),

    // XP Shop
    getShopItems: () => request<{ items: AdminShopItem[] }>('/admin/shop'),
    createShopItem: (payload: Omit<AdminShopItem, 'id'>) =>
      request<{ id: string; ok: boolean }>('/admin/shop', { method: 'POST', body: JSON.stringify(payload) }),
    updateShopItem: (id: string, payload: Partial<Omit<AdminShopItem, 'id'>>) =>
      request<{ id: string; ok: boolean }>(`/admin/shop/${id}`, { method: 'PUT', body: JSON.stringify(payload) }),
    deleteShopItem: (id: string) => request<{ id: string; ok: boolean }>(`/admin/shop/${id}`, { method: 'DELETE' }),

    // Certificates
    getCertificates: () => request<{ users: AdminCertificateUser[] }>('/admin/certificates'),
    grantCertificate: (userId: string, subject: string) =>
      request<{ ok: boolean; completedSubjects: string[] }>('/admin/certificates/grant', {
        method: 'POST',
        body: JSON.stringify({ userId, subject }),
      }),
    revokeCertificate: (userId: string, subject: string) =>
      request<{ ok: boolean; completedSubjects: string[] }>('/admin/certificates/revoke', {
        method: 'POST',
        body: JSON.stringify({ userId, subject }),
      }),

    // Study Groups
    getStudyGroups: () => request<{ groups: AdminStudyGroup[] }>('/admin/study-groups'),
    createStudyGroup: (payload: { code?: string; name: string; subject: string }) =>
      request<{ code: string; ok: boolean }>('/admin/study-groups', { method: 'POST', body: JSON.stringify(payload) }),
    deleteStudyGroup: (code: string) =>
      request<{ code: string; ok: boolean }>(`/admin/study-groups/${encodeURIComponent(code)}`, { method: 'DELETE' }),
  };
}

export async function loginAdminWithPassword(apiBaseUrl: string, email: string, password: string) {
  const base = apiBaseUrl.replace(/\/+$/, '');
  const res = await fetch(`${base}/auth/login`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ email, password }),
  });
  const data = (await res.json()) as {
    token?: string;
    message?: string;
    user?: { email: string; displayName: string; role: string };
  };
  if (!res.ok || !data.token || !data.user) {
    throw new Error(data.message || 'Login gagal. Periksa email & password.');
  }
  if (data.user.role !== 'admin') {
    throw new Error('Akun ini bukan role admin. Gunakan akun admin atau masuk dengan Admin API Key.');
  }
  return {
    token: data.token,
    user: data.user,
  };
}
