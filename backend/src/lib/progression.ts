export interface LevelInfo {
  level: number;
  rankTitle: string;
  xpPerLevel: number;
  xpInCurrentLevel: number;
  xpForNextLevel: number;
  levelProgress: number;
}

export interface ProgressionSnapshot extends LevelInfo {
  xpEarned: number;
  xpTotal: number;
  xpToday: number;
  xpWeekly: number;
  xpMonthly: number;
  leveledUp: boolean;
  previousLevel: number;
  dailyCompleted: number;
  dailyTarget: number;
  streakDays: number;
  accuracyPercent: number;
  unlockedCertificate: string | null;
}

export const XP_PER_LEVEL = 250;

/**
 * Menghitung level numerik & gelar rank (selaras 100% dengan Flutter ProfileScreen).
 */
export function computeLevelInfo(xpTotal: number): LevelInfo {
  const safeXp = Math.max(0, Math.floor(Number(xpTotal) || 0));
  const level = Math.floor(safeXp / XP_PER_LEVEL) + 1;
  const xpInCurrentLevel = safeXp % XP_PER_LEVEL;
  const xpForNextLevel = XP_PER_LEVEL - xpInCurrentLevel;
  const levelProgress = Number((xpInCurrentLevel / XP_PER_LEVEL).toFixed(2));

  let rankTitle = 'Bronze';
  if (safeXp >= 3000) rankTitle = 'Grandmaster';
  else if (safeXp >= 1800) rankTitle = 'Diamond';
  else if (safeXp >= 1000) rankTitle = 'Platinum';
  else if (safeXp >= 500) rankTitle = 'Gold';
  else if (safeXp >= 200) rankTitle = 'Silver';

  return {
    level,
    rankTitle,
    xpPerLevel: XP_PER_LEVEL,
    xpInCurrentLevel,
    xpForNextLevel,
    levelProgress,
  };
}

/**
 * Tanggal hari ini dalam zona waktu WIB (UTC+7), format YYYY-MM-DD.
 */
export function getWibDateString(offsetDays = 0): string {
  const now = new Date(Date.now() + (7 * 60 * 60 * 1000) + offsetDays * 86400 * 1000);
  const y = now.getUTCFullYear();
  const m = String(now.getUTCMonth() + 1).padStart(2, '0');
  const d = String(now.getUTCDate()).padStart(2, '0');
  return `${y}-${m}-${d}`;
}

export type ActivityKind = 'lesson' | 'feynman' | 'exam' | 'focus' | 'quest' | 'buddy';

export async function awardXpAndProgress(
  db: D1Database,
  userId: string,
  opts: {
    xpDelta: number;
    incrementDaily?: boolean;
    activity: ActivityKind;
    courseId?: string;
    examScore?: number;
  }
): Promise<ProgressionSnapshot | null> {
  const user = await db
    .prepare(
      `SELECT xp_total, xp_weekly, xp_monthly, xp_today, xp_today_date,
              daily_completed, daily_target, streak_days, streak_protected,
              last_active_date, accuracy_percent, completed_subjects_json
       FROM users WHERE id = ?`
    )
    .bind(userId)
    .first<{
      xp_total: number;
      xp_weekly: number;
      xp_monthly: number;
      xp_today: number;
      xp_today_date: string;
      daily_completed: number;
      daily_target: number;
      streak_days: number;
      streak_protected: number;
      last_active_date: string;
      accuracy_percent: number;
      completed_subjects_json: string;
    }>();

  if (!user) return null;

  const today = getWibDateString(0);
  const yesterday = getWibDateString(-1);
  const xpDelta = Math.max(0, Math.round(opts.xpDelta));

  const isSameDay = user.xp_today_date === today;
  const baseXpToday = isSameDay ? user.xp_today : 0;
  const baseDailyCompleted = isSameDay ? user.daily_completed : 0;

  const newXpTotal = user.xp_total + xpDelta;
  const newXpWeekly = user.xp_weekly + xpDelta;
  const newXpMonthly = user.xp_monthly + xpDelta;
  const newXpToday = baseXpToday + xpDelta;
  const newDailyCompleted = opts.incrementDaily
    ? Math.min(user.daily_target, baseDailyCompleted + 1)
    : baseDailyCompleted;

  // Perhitungan streak harian otomatis
  let newStreakDays = user.streak_days;
  let newStreakProtected = user.streak_protected;
  if (user.last_active_date !== today) {
    if (!user.last_active_date) {
      newStreakDays = Math.max(1, user.streak_days);
    } else if (user.last_active_date === yesterday) {
      newStreakDays = user.streak_days + 1;
    } else if (user.streak_protected === 1) {
      // Streak Freeze menyelamatkan streak
      newStreakDays = Math.max(1, user.streak_days);
      newStreakProtected = 0;
    } else {
      newStreakDays = 1;
    }
  }

  // Perhitungan akurasi jika baru saja menyelesaikan ujian
  let newAccuracy = user.accuracy_percent;
  if (typeof opts.examScore === 'number' && Number.isFinite(opts.examScore)) {
    const clamped = Math.max(0, Math.min(100, Math.round(opts.examScore)));
    newAccuracy = user.accuracy_percent > 0
      ? Math.round((user.accuracy_percent * 0.6) + (clamped * 0.4))
      : clamped;
  }

  const prevLevelInfo = computeLevelInfo(user.xp_total);
  const nextLevelInfo = computeLevelInfo(newXpTotal);
  const leveledUp = nextLevelInfo.level > prevLevelInfo.level;

  const batchStmts: D1PreparedStatement[] = [
    db
      .prepare(
        `UPDATE users
         SET xp_total = ?, xp_weekly = ?, xp_monthly = ?, xp_today = ?, xp_today_date = ?,
             daily_completed = ?, streak_days = ?, streak_protected = ?, last_active_date = ?,
             accuracy_percent = ?, updated_at = datetime('now')
         WHERE id = ?`
      )
      .bind(
        newXpTotal,
        newXpWeekly,
        newXpMonthly,
        newXpToday,
        today,
        newDailyCompleted,
        newStreakDays,
        newStreakProtected,
        today,
        newAccuracy,
        userId
      ),
  ];

  // Notifikasi otomatis saat naik level
  if (leveledUp) {
    batchStmts.push(
      db
        .prepare(
          `INSERT INTO notifications (id, user_id, title, body, type)
           VALUES (?, ?, ?, ?, 'level_up')`
        )
        .bind(
          crypto.randomUUID(),
          userId,
          `Naik ke Level ${nextLevelInfo.level} (${nextLevelInfo.rankTitle})!`,
          `Selamat! Total XP kamu sekarang ${newXpTotal} XP. Teruskan semangat belajarmu bersama Scrybl.`
        )
    );
  }

  // Sinkronisasi progres Weekly Quests otomatis
  const questIncrements: Array<{ id: string; mode: 'inc' | 'set'; value: number }> = [
    { id: 'q3', mode: 'set', value: Math.min(7, newStreakDays) },
  ];
  if (opts.activity === 'lesson' && opts.courseId === 'course-science') {
    questIncrements.push({ id: 'q1', mode: 'inc', value: 1 });
  }
  if (opts.activity === 'feynman') {
    questIncrements.push({ id: 'q2', mode: 'inc', value: 1 });
  }
  if (opts.activity === 'exam') {
    questIncrements.push({ id: 'q4', mode: 'inc', value: 1 });
  }

  for (const qi of questIncrements) {
    if (qi.mode === 'inc') {
      batchStmts.push(
        db
          .prepare(
            `INSERT INTO user_weekly_quests (user_id, quest_id, progress, updated_at)
             VALUES (?, ?, ?, datetime('now'))
             ON CONFLICT(user_id, quest_id) DO UPDATE
             SET progress = MIN(
               COALESCE((SELECT target FROM weekly_quests WHERE id = ?), 99),
               user_weekly_quests.progress + ?
             ),
             updated_at = datetime('now')`
          )
          .bind(userId, qi.id, qi.value, qi.id, qi.value)
      );
    } else {
      batchStmts.push(
        db
          .prepare(
            `INSERT INTO user_weekly_quests (user_id, quest_id, progress, updated_at)
             VALUES (?, ?, ?, datetime('now'))
             ON CONFLICT(user_id, quest_id) DO UPDATE
             SET progress = MAX(user_weekly_quests.progress, ?),
                 updated_at = datetime('now')`
          )
          .bind(userId, qi.id, qi.value, qi.value)
      );
    }
  }

  // Cek apakah seluruh materi pada course sudah tuntas -> buka sertifikat
  let unlockedCertificate: string | null = null;
  if (opts.activity === 'lesson' && opts.courseId) {
    const courseStat = await db
      .prepare(
        `SELECT c.title,
                (SELECT COUNT(*) FROM lessons l WHERE l.course_id = c.id) AS total_lessons,
                (SELECT COUNT(*) FROM user_lesson_progress p JOIN lessons l ON l.id = p.lesson_id
                 WHERE p.user_id = ? AND l.course_id = c.id AND p.status = 'mastered') AS done_lessons
         FROM courses c WHERE c.id = ?`
      )
      .bind(userId, opts.courseId)
      .first<{ title: string; total_lessons: number; done_lessons: number }>();

    if (courseStat && courseStat.total_lessons > 0 && courseStat.done_lessons >= courseStat.total_lessons) {
      const completedSet = new Set<string>(JSON.parse(user.completed_subjects_json || '[]') as string[]);
      if (!completedSet.has(courseStat.title)) {
        completedSet.add(courseStat.title);
        unlockedCertificate = courseStat.title;
        batchStmts.push(
          db
            .prepare(`UPDATE users SET completed_subjects_json = ? WHERE id = ?`)
            .bind(JSON.stringify([...completedSet]), userId),
          db
            .prepare(
              `INSERT INTO notifications (id, user_id, title, body, type)
               VALUES (?, ?, ?, ?, 'certificate')`
            )
            .bind(
              crypto.randomUUID(),
              userId,
              `Sertifikat ${courseStat.title} Terbuka!`,
              `Luar biasa! Kamu telah menuntaskan semua materi pada mata pelajaran ${courseStat.title}.`
            )
        );
      }
    }
  }

  await db.batch(batchStmts);

  return {
    ...nextLevelInfo,
    xpEarned: xpDelta,
    xpTotal: newXpTotal,
    xpToday: newXpToday,
    xpWeekly: newXpWeekly,
    xpMonthly: newXpMonthly,
    leveledUp,
    previousLevel: prevLevelInfo.level,
    dailyCompleted: newDailyCompleted,
    dailyTarget: user.daily_target,
    streakDays: newStreakDays,
    accuracyPercent: newAccuracy,
    unlockedCertificate,
  };
}
