import { useState, type ReactNode } from 'react';
import {
  Activity,
  Award,
  Bell,
  BookOpen,
  ClipboardCheck,
  FileText,
  LayoutDashboard,
  LogOut,
  Menu,
  Search,
  Sparkles,
  Users,
  X,
} from 'lucide-react';
import type { AdminSession } from '../lib/auth';
import { RhombusLogo, initialsOf } from './RhombusUi';

export type NavKey =
  | 'overview'
  | 'courses'
  | 'lessons'
  | 'exams'
  | 'contentShop'
  | 'certsGroups'
  | 'users'
  | 'activity';

interface AppLayoutProps {
  session: AdminSession;
  activeNav: NavKey;
  onSelectNav: (key: NavKey) => void;
  searchQuery: string;
  onSearchChange: (q: string) => void;
  onSignOut: () => void;
  dueMistakesCount?: number;
  apiOnline?: boolean;
  children: ReactNode;
}

const navItems: Array<{ key: NavKey; label: string; icon: typeof LayoutDashboard }> = [
  { key: 'overview', label: 'Overview', icon: LayoutDashboard },
  { key: 'courses', label: 'Mata Pelajaran', icon: BookOpen },
  { key: 'lessons', label: 'Materi & Video', icon: FileText },
  { key: 'exams', label: 'Ujian & Soal', icon: ClipboardCheck },
  { key: 'contentShop', label: 'Rumus, Misi & Toko', icon: Sparkles },
  { key: 'certsGroups', label: 'Sertifikat & Grup', icon: Award },
  { key: 'users', label: 'Akun Pengguna', icon: Users },
  { key: 'activity', label: 'Aktivitas & Broadcast', icon: Activity },
];

export function AppLayout({
  session,
  activeNav,
  onSelectNav,
  searchQuery,
  onSearchChange,
  onSignOut,
  dueMistakesCount = 0,
  apiOnline = true,
  children,
}: AppLayoutProps) {
  const [drawerOpen, setDrawerOpen] = useState(false);

  const sidebarContent = (
    <div className="flex h-full flex-col">
      <div className="flex h-[72px] shrink-0 items-center justify-between px-6">
        <RhombusLogo subtitle />
        <button
          type="button"
          onClick={() => setDrawerOpen(false)}
          className="rounded-lg p-1.5 text-ink-muted hover:bg-subtle lg:hidden"
          aria-label="Tutup navigasi"
        >
          <X className="size-5" />
        </button>
      </div>

      <nav className="grow overflow-y-auto px-3 pt-2" aria-label="Navigasi utama">
        <div className="flex flex-col gap-0.5">
          {navItems.map((item) => {
            const Icon = item.icon;
            const active = activeNav === item.key;
            const showBadge = item.key === 'activity' && dueMistakesCount > 0;
            return (
              <button
                key={item.key}
                type="button"
                onClick={() => {
                  onSelectNav(item.key);
                  setDrawerOpen(false);
                }}
                aria-current={active ? 'page' : undefined}
                className={`flex h-[52px] w-full items-center gap-3 rounded-[10px] px-4 text-left text-[15px] transition-colors ${
                  active
                    ? 'bg-primary-lighter font-medium text-ink'
                    : 'text-ink hover:bg-subtle'
                }`}
              >
                <Icon className={`size-5 shrink-0 ${active ? 'text-primary' : 'text-ink-muted'}`} />
                <span className="grow truncate">{item.label}</span>
                {showBadge && (
                  <span className="flex size-6 items-center justify-center rounded-full bg-secondary text-xs font-medium text-white">
                    {dueMistakesCount > 99 ? '99+' : dueMistakesCount}
                  </span>
                )}
              </button>
            );
          })}
        </div>
      </nav>

      <div className="border-t border-border-subtle px-6 py-5">
        <div className="mb-1.5 flex items-center gap-2 text-xs font-medium text-ink">
          <span
            className={`size-2 rounded-full ${apiOnline ? 'bg-info' : 'bg-secondary'}`}
            aria-hidden="true"
          />
          <span>Cloudflare Workers 24/7</span>
        </div>
        <p className="truncate text-xs text-ink-muted" title={session.apiBaseUrl}>
          {session.apiBaseUrl.replace(/^https?:\/\//, '')}
        </p>
      </div>
    </div>
  );

  return (
    <div className="flex min-h-dvh overflow-x-hidden bg-subtle text-ink">
      {/* Desktop Sticky Sidebar */}
      <aside className="hidden w-[250px] shrink-0 border-r border-border-default bg-surface lg:sticky lg:top-0 lg:block lg:h-dvh">
        {sidebarContent}
      </aside>

      {/* Mobile Drawer */}
      {drawerOpen && (
        <div className="fixed inset-0 z-40 flex lg:hidden">
          <div
            className="fixed inset-0 bg-black/40"
            onClick={() => setDrawerOpen(false)}
            aria-hidden="true"
          />
          <aside className="relative z-50 h-full w-[min(280px,85vw)] bg-surface shadow-xl">
            {sidebarContent}
          </aside>
        </div>
      )}

      {/* Main Column */}
      <div className="flex min-w-0 grow flex-col">
        {/* Sticky Topbar (72px Rhombus) */}
        <header className="sticky top-0 z-20 flex h-[64px] items-center gap-3 border-b border-border-default bg-surface px-4 sm:h-[72px] sm:gap-4 sm:px-6 lg:px-8">
          <button
            type="button"
            onClick={() => setDrawerOpen(true)}
            className="rounded-lg p-1.5 text-ink-muted hover:bg-subtle lg:hidden"
            aria-label="Buka navigasi"
          >
            <Menu className="size-5" />
          </button>

          <div className="flex items-center lg:hidden">
            <RhombusLogo size={24} subtitle />
          </div>

          <div className="relative hidden w-full max-w-[300px] md:block">
            <Search className="pointer-events-none absolute top-1/2 left-3 size-4 -translate-y-1/2 text-ink-muted" />
            <input
              type="search"
              value={searchQuery}
              onChange={(e) => onSearchChange(e.target.value)}
              placeholder="Cari mapel, materi, user..."
              aria-label="Pencarian cepat"
              className="rh-input rh-input-subtle !min-h-[36px] !py-1.5 !pl-9"
            />
          </div>

          <div className="ml-auto flex items-center gap-2 sm:gap-4">
            <button
              type="button"
              onClick={() => onSelectNav('activity')}
              className="relative rounded-lg p-2 text-ink-muted hover:bg-subtle hover:text-ink"
              title="Aktivitas & Broadcast Notifikasi"
              aria-label="Notifikasi"
            >
              <Bell className="size-5" />
              {dueMistakesCount > 0 && (
                <span className="absolute top-1.5 right-1.5 size-2 rounded-full bg-secondary ring-2 ring-white" />
              )}
            </button>

            <div className="flex items-center gap-2 border-l border-border-subtle pl-2.5 sm:gap-2.5 sm:pl-4">
              <div className="flex size-8 shrink-0 items-center justify-center rounded-full bg-primary text-xs font-semibold text-white">
                {initialsOf(session.adminName)}
              </div>
              <div className="hidden leading-tight sm:block">
                <p className="text-sm font-medium text-ink">{session.adminName}</p>
                <p className="text-xs text-ink-muted">
                  {session.authMode === 'apiKey' ? 'API Key Admin' : 'Admin Account'}
                </p>
              </div>
              <button
                type="button"
                onClick={onSignOut}
                className="ml-0.5 rounded-lg p-2 text-ink-muted hover:bg-secondary-lighter hover:text-secondary-darker"
                title="Keluar"
                aria-label="Keluar dari Admin Dashboard"
              >
                <LogOut className="size-4" />
              </button>
            </div>
          </div>
        </header>

        {/* Mobile Search Bar (< md) */}
        <div className="border-b border-border-subtle bg-surface px-4 py-2.5 md:hidden">
          <div className="relative">
            <Search className="pointer-events-none absolute top-1/2 left-3 size-4 -translate-y-1/2 text-ink-muted" />
            <input
              type="search"
              value={searchQuery}
              onChange={(e) => onSearchChange(e.target.value)}
              placeholder="Cari mapel, materi, user..."
              aria-label="Pencarian cepat"
              className="rh-input rh-input-subtle !min-h-[36px] !py-1.5 !pl-9"
            />
          </div>
        </div>

        {/* Page Content */}
        <main className="mx-auto w-full max-w-[1440px] grow px-4 py-5 sm:px-6 sm:py-6 lg:px-8 lg:py-8">
          {children}
        </main>
      </div>
    </div>
  );
}
