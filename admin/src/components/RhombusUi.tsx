import { useEffect, type ReactNode } from 'react';
import { AlertCircle, Inbox, Loader2, X } from 'lucide-react';

export function RhombusLogo({ size = 28, subtitle = false }: { size?: number; subtitle?: boolean }) {
  return (
    <div className="flex items-center gap-2.5 select-none">
      <svg width={size} height={size} viewBox="0 0 32 32" fill="none" aria-hidden="true">
        <rect
          x="16"
          y="2"
          width="19.8"
          height="19.8"
          rx="4"
          transform="rotate(45 16 2)"
          fill="#775da6"
        />
        <rect
          x="16"
          y="8.5"
          width="10.6"
          height="10.6"
          rx="2"
          transform="rotate(45 16 8.5)"
          fill="#ffffff"
          fillOpacity="0.92"
        />
      </svg>
      <div className="leading-none">
        <span className="text-lg font-bold tracking-tight text-ink">Scrybl</span>
        {subtitle && <span className="ml-1.5 text-xs font-medium text-primary">Admin</span>}
      </div>
    </div>
  );
}

type AccentTone = 'primary' | 'secondary' | 'info' | 'warning';

const toneText: Record<AccentTone, string> = {
  primary: 'text-primary',
  secondary: 'text-secondary',
  info: 'text-info',
  warning: 'text-warning-dark',
};

const toneBar: Record<AccentTone, string> = {
  primary: 'bg-primary',
  secondary: 'bg-secondary',
  info: 'bg-info',
  warning: 'bg-warning',
};

const toneBadge: Record<AccentTone, string> = {
  primary: 'bg-primary-lighter text-primary-darker',
  secondary: 'bg-secondary-lighter text-secondary-darker',
  info: 'bg-info-lighter text-info-darker',
  warning: 'bg-warning-lighter text-warning-darker',
};

export function Badge({
  children,
  tone = 'primary',
}: {
  children: ReactNode;
  tone?: AccentTone;
}) {
  return (
    <span className={`inline-flex items-center rounded-md px-2.5 py-0.5 text-xs font-medium ${toneBadge[tone]}`}>
      {children}
    </span>
  );
}

export function StatCard({
  value,
  label,
  percent,
  tone = 'primary',
  icon,
}: {
  value: string | number;
  label: string;
  percent: number;
  tone?: AccentTone;
  icon: ReactNode;
}) {
  const clamped = Math.max(0, Math.min(100, Math.round(percent)));
  return (
    <div className="rh-card p-6">
      <div className="flex items-start justify-between gap-2">
        <div>
          <p className="mb-1 text-2xl leading-tight font-bold text-ink">{value}</p>
          <p className="text-sm text-ink-muted">{label}</p>
        </div>
        <div className={`shrink-0 ${toneText[tone]}`}>{icon}</div>
      </div>
      <div className="mt-5 flex items-center gap-4">
        <div
          className="rh-progress-track grow"
          role="progressbar"
          aria-label={label}
          aria-valuenow={clamped}
          aria-valuemin={0}
          aria-valuemax={100}
        >
          <div className={`rh-progress-fill ${toneBar[tone]}`} style={{ width: `${clamped}%` }} />
        </div>
        <span className="text-xs text-ink-muted">{clamped}%</span>
      </div>
    </div>
  );
}

export function RateRing({ value }: { value: number }) {
  const clamped = Math.max(0, Math.min(100, Math.round(value)));
  return (
    <svg
      width="18"
      height="18"
      viewBox="0 0 18 18"
      className={`-rotate-90 ${clamped >= 80 ? 'text-primary' : 'text-info'}`}
      aria-hidden="true"
    >
      <circle cx="9" cy="9" r="7.5" fill="none" stroke="#ececec" strokeWidth="1.75" />
      <circle
        cx="9"
        cy="9"
        r="7.5"
        fill="none"
        stroke="currentColor"
        strokeWidth="1.75"
        pathLength={100}
        strokeDasharray={`${clamped} 100`}
      />
    </svg>
  );
}

export function Modal({
  open,
  title,
  subtitle,
  onClose,
  children,
}: {
  open: boolean;
  title: string;
  subtitle?: string;
  onClose: () => void;
  children: ReactNode;
}) {
  useEffect(() => {
    if (!open) return;
    const onKey = (e: KeyboardEvent) => {
      if (e.key === 'Escape') onClose();
    };
    window.addEventListener('keydown', onKey);
    return () => window.removeEventListener('keydown', onKey);
  }, [open, onClose]);

  if (!open) return null;

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-black/40 p-4 backdrop-blur-[1px]"
      role="dialog"
      aria-modal="true"
      aria-labelledby="rh-modal-title"
      onMouseDown={(e) => {
        if (e.target === e.currentTarget) onClose();
      }}
    >
      <div className="rh-card max-h-[90dvh] w-full max-w-xl overflow-y-auto p-4 sm:p-6">
        <div className="mb-5 flex items-start justify-between gap-4 border-b border-border-subtle pb-4">
          <div>
            <h3 id="rh-modal-title" className="text-lg font-semibold text-ink">
              {title}
            </h3>
            {subtitle && <p className="mt-0.5 text-xs text-ink-muted">{subtitle}</p>}
          </div>
          <button
            type="button"
            onClick={onClose}
            aria-label="Tutup dialog"
            className="rounded-lg p-1.5 text-ink-muted hover:bg-subtle hover:text-ink"
          >
            <X className="size-5" />
          </button>
        </div>
        {children}
      </div>
    </div>
  );
}

export function LoadingState({ label = 'Memuat data dari Cloudflare D1...' }: { label?: string }) {
  return (
    <div className="rh-card flex flex-col items-center justify-center gap-3 py-16 text-ink-muted">
      <Loader2 className="size-7 animate-spin text-primary" />
      <p className="text-sm">{label}</p>
    </div>
  );
}

export function ErrorBanner({ message, onRetry }: { message: string; onRetry?: () => void }) {
  return (
    <div className="flex flex-wrap items-center justify-between gap-3 rounded-lg border border-secondary-light bg-secondary-lighter px-4 py-3 text-sm text-secondary-darker">
      <div className="flex items-center gap-2.5">
        <AlertCircle className="size-4 shrink-0" />
        <span>{message}</span>
      </div>
      {onRetry && (
        <button type="button" onClick={onRetry} className="font-medium underline underline-offset-2">
          Coba Lagi
        </button>
      )}
    </div>
  );
}

export function EmptyState({ title, description }: { title: string; description: string }) {
  return (
    <div className="flex flex-col items-center justify-center py-12 text-center">
      <div className="mb-3 flex size-12 items-center justify-center rounded-full bg-primary-lighter text-primary">
        <Inbox className="size-6" />
      </div>
      <p className="text-base font-semibold text-ink">{title}</p>
      <p className="mt-1 max-w-sm text-sm text-ink-muted">{description}</p>
    </div>
  );
}

export function initialsOf(name: string): string {
  const parts = name.trim().split(/\s+/).filter(Boolean);
  if (parts.length === 0) return 'SC';
  if (parts.length === 1) return parts[0].slice(0, 2).toUpperCase();
  return `${parts[0][0]}${parts[parts.length - 1][0]}`.toUpperCase();
}
