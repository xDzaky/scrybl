export interface AdminSession {
  apiBaseUrl: string;
  authMode: 'apiKey' | 'jwt';
  credential: string;
  adminName: string;
  adminEmail: string;
}

const STORAGE_KEY = 'scrybl_admin_session_v1';

export const DEFAULT_API_BASE_URL =
  import.meta.env.VITE_API_BASE_URL ||
  (typeof window !== 'undefined' && window.location.hostname.endsWith('.pages.dev')
    ? `${window.location.origin}/api`
    : 'https://scrybl-admin.pages.dev/api');

export function loadSession(): AdminSession | null {
  try {
    const raw = sessionStorage.getItem(STORAGE_KEY);
    if (!raw) return null;
    const parsed = JSON.parse(raw) as Partial<AdminSession>;
    if (!parsed.apiBaseUrl || !parsed.credential || !parsed.authMode) return null;
    return {
      apiBaseUrl: parsed.apiBaseUrl.replace(/\/+$/, ''),
      authMode: parsed.authMode,
      credential: parsed.credential,
      adminName: parsed.adminName || 'Admin Scrybl',
      adminEmail: parsed.adminEmail || 'admin@scrybl.app',
    };
  } catch {
    return null;
  }
}

export function saveSession(session: AdminSession): void {
  sessionStorage.setItem(
    STORAGE_KEY,
    JSON.stringify({
      ...session,
      apiBaseUrl: session.apiBaseUrl.replace(/\/+$/, ''),
    })
  );
}

export function clearSession(): void {
  sessionStorage.removeItem(STORAGE_KEY);
}
