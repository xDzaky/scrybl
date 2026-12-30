import { useState, type FormEvent } from 'react';
import { Eye, EyeOff, KeyRound, Lock, ShieldCheck } from 'lucide-react';
import { DEFAULT_API_BASE_URL, type AdminSession } from '../lib/auth';
import { createAdminClient, loginAdminWithPassword } from '../lib/api';
import { ErrorBanner, RhombusLogo } from '../components/RhombusUi';

export function SignInPage({ onAuthenticated }: { onAuthenticated: (session: AdminSession) => void }) {
  const [authMode, setAuthMode] = useState<'apiKey' | 'jwt'>('apiKey');
  const [apiBaseUrl, setApiBaseUrl] = useState(DEFAULT_API_BASE_URL);
  const [apiKey, setApiKey] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [showSecret, setShowSecret] = useState(false);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  async function handleSubmit(e: FormEvent) {
    e.preventDefault();
    setError(null);
    setLoading(true);
    try {
      const cleanUrl = apiBaseUrl.trim().replace(/\/+$/, '');
      if (!cleanUrl.startsWith('http')) {
        throw new Error('URL API harus diawali https:// atau http://');
      }

      if (authMode === 'apiKey') {
        if (!apiKey.trim()) throw new Error('Masukkan Admin API Key terlebih dahulu.');
        const candidate: AdminSession = {
          apiBaseUrl: cleanUrl,
          authMode: 'apiKey',
          credential: apiKey.trim(),
          adminName: 'Admin Scrybl',
          adminEmail: 'admin@scrybl.app',
        };
        const client = createAdminClient(candidate);
        await client.getStats();
        onAuthenticated(candidate);
      } else {
        if (!email.trim() || !password) throw new Error('Email dan password admin wajib diisi.');
        const { token, user } = await loginAdminWithPassword(cleanUrl, email.trim(), password);
        onAuthenticated({
          apiBaseUrl: cleanUrl,
          authMode: 'jwt',
          credential: token,
          adminName: user.displayName,
          adminEmail: user.email,
        });
      }
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Gagal terhubung ke server Scrybl.');
    } finally {
      setLoading(false);
    }
  }

  return (
    <main className="mx-auto grid min-h-dvh max-w-[886px] content-center items-center gap-10 px-4 py-12 lg:grid-cols-[1fr_390px] lg:gap-16">
      {/* Left Brand Column (Rhombus Sign In pattern) */}
      <div className="text-center lg:text-left">
        <div className="mb-6 flex justify-center lg:mb-10 lg:justify-start">
          <RhombusLogo size={34} subtitle />
        </div>
        <h1 className="mb-4 text-3xl leading-[1.3] font-bold text-ink lg:text-[2rem]">
          Selamat datang di
          <br />
          Scrybl Admin
        </h1>
        <p className="mx-auto max-w-sm leading-relaxed text-ink-muted lg:mx-0">
          Kelola mata pelajaran, materi teks &amp; video, paket simulasi ujian, akun pengguna, dan broadcast notifikasi
          secara real-time ke database Cloudflare D1.
        </p>

        <div className="mt-8 hidden items-center gap-3 rounded-lg border border-border-subtle bg-surface p-4 text-left text-xs text-ink-muted lg:flex">
          <ShieldCheck className="size-5 shrink-0 text-primary" />
          <span>
            Kredensial hanya disimpan di <code className="font-mono text-ink">sessionStorage</code> browser dan
            diverifikasi langsung ke Worker sebelum sesi dimulai.
          </span>
        </div>
      </div>

      {/* Right Sign In Card */}
      <div className="rh-card mx-auto w-full max-w-[390px] overflow-hidden">
        <div className="p-6">
          <h2 className="mb-1.5 text-[22px] font-semibold text-ink">Masuk Admin</h2>
          <p className="mb-5 text-sm text-ink-muted">Pilih metode autentikasi yang terdaftar di Worker.</p>

          {/* Mode Tabs */}
          <div className="mb-5 grid grid-cols-2 gap-1 rounded-lg bg-subtle p-1">
            <button
              type="button"
              onClick={() => {
                setAuthMode('apiKey');
                setError(null);
              }}
              className={`flex items-center justify-center gap-1.5 rounded-md py-2 text-xs font-medium transition-colors ${
                authMode === 'apiKey' ? 'bg-surface text-ink shadow-xs' : 'text-ink-muted hover:text-ink'
              }`}
            >
              <KeyRound className="size-3.5" />
              Admin API Key
            </button>
            <button
              type="button"
              onClick={() => {
                setAuthMode('jwt');
                setError(null);
              }}
              className={`flex items-center justify-center gap-1.5 rounded-md py-2 text-xs font-medium transition-colors ${
                authMode === 'jwt' ? 'bg-surface text-ink shadow-xs' : 'text-ink-muted hover:text-ink'
              }`}
            >
              <Lock className="size-3.5" />
              Email Admin
            </button>
          </div>

          {error && (
            <div className="mb-4">
              <ErrorBanner message={error} />
            </div>
          )}

          <form onSubmit={handleSubmit} className="flex flex-col gap-4">
            <div>
              <label htmlFor="api-url" className="mb-1.5 block text-xs font-medium text-ink-muted">
                Backend API Base URL
              </label>
              <input
                id="api-url"
                type="url"
                value={apiBaseUrl}
                onChange={(e) => setApiBaseUrl(e.target.value)}
                className="rh-input"
                placeholder="https://scrybl-api.rt-market.workers.dev"
                required
              />
            </div>

            {authMode === 'apiKey' ? (
              <div>
                <label htmlFor="admin-key" className="mb-1.5 block text-xs font-medium text-ink-muted">
                  X-Admin-Key (Wrangler Secret)
                </label>
                <div className="relative">
                  <input
                    id="admin-key"
                    type={showSecret ? 'text' : 'password'}
                    value={apiKey}
                    onChange={(e) => setApiKey(e.target.value)}
                    className="rh-input !pr-10"
                    placeholder="Masukkan ADMIN_API_KEY"
                    autoComplete="off"
                    required
                  />
                  <button
                    type="button"
                    onClick={() => setShowSecret((v) => !v)}
                    className="absolute top-1/2 right-2.5 -translate-y-1/2 text-ink-muted hover:text-ink"
                    aria-label={showSecret ? 'Sembunyikan key' : 'Tampilkan key'}
                  >
                    {showSecret ? <EyeOff className="size-4" /> : <Eye className="size-4" />}
                  </button>
                </div>
              </div>
            ) : (
              <>
                <div>
                  <label htmlFor="admin-email" className="mb-1.5 block text-xs font-medium text-ink-muted">
                    Email Admin
                  </label>
                  <input
                    id="admin-email"
                    type="email"
                    value={email}
                    onChange={(e) => setEmail(e.target.value)}
                    className="rh-input"
                    placeholder="admin@scrybl.app"
                    autoComplete="email"
                    required
                  />
                </div>
                <div>
                  <label htmlFor="admin-pass" className="mb-1.5 block text-xs font-medium text-ink-muted">
                    Password
                  </label>
                  <div className="relative">
                    <input
                      id="admin-pass"
                      type={showSecret ? 'text' : 'password'}
                      value={password}
                      onChange={(e) => setPassword(e.target.value)}
                      className="rh-input !pr-10"
                      placeholder="Password akun admin"
                      autoComplete="current-password"
                      required
                    />
                    <button
                      type="button"
                      onClick={() => setShowSecret((v) => !v)}
                      className="absolute top-1/2 right-2.5 -translate-y-1/2 text-ink-muted hover:text-ink"
                      aria-label={showSecret ? 'Sembunyikan password' : 'Tampilkan password'}
                    >
                      {showSecret ? <EyeOff className="size-4" /> : <Eye className="size-4" />}
                    </button>
                  </div>
                </div>
              </>
            )}

            <button type="submit" disabled={loading} className="rh-btn rh-btn-primary mt-2 w-full">
              {loading ? 'Memverifikasi...' : 'Masuk ke Dashboard'}
            </button>
          </form>
        </div>

        <div className="border-t border-border-default bg-subtle/60 px-6 py-3.5 text-[11px] leading-relaxed text-ink-muted">
          Belum tahu <code className="font-mono text-ink">ADMIN_API_KEY</code>? Setel ulang kapan saja via{' '}
          <code className="font-mono text-ink">cd backend &amp;&amp; wrangler secret put ADMIN_API_KEY</code>.
        </div>
      </div>
    </main>
  );
}
