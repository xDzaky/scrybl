import { useMemo, useState } from 'react';
import { QueryClient, QueryClientProvider, useQuery } from '@tanstack/react-query';
import { clearSession, loadSession, saveSession, type AdminSession } from './lib/auth';
import { createAdminClient } from './lib/api';
import { AppLayout, type NavKey } from './components/AppLayout';
import { ErrorBanner, LoadingState } from './components/RhombusUi';
import { SignInPage } from './pages/SignInPage';
import { OverviewPage } from './pages/OverviewPage';
import { CoursesPage } from './pages/CoursesPage';
import { LessonsPage } from './pages/LessonsPage';
import { ExamsPage } from './pages/ExamsPage';
import { UsersPage } from './pages/UsersPage';
import { ActivityPage } from './pages/ActivityPage';
import { ContentShopPage } from './pages/ContentShopPage';
import { CertificatesGroupsPage } from './pages/CertificatesGroupsPage';

const queryClient = new QueryClient({
  defaultOptions: {
    queries: {
      staleTime: 20_000,
      retry: 1,
    },
  },
});

function DashboardShell({
  session,
  onSignOut,
}: {
  session: AdminSession;
  onSignOut: () => void;
}) {
  const [activeNav, setActiveNav] = useState<NavKey>('overview');
  const [searchQuery, setSearchQuery] = useState('');
  const client = useMemo(() => createAdminClient(session), [session]);

  const statsQuery = useQuery({
    queryKey: ['admin-stats'],
    queryFn: () => client.getStats(),
  });

  return (
    <AppLayout
      session={session}
      activeNav={activeNav}
      onSelectNav={setActiveNav}
      searchQuery={searchQuery}
      onSearchChange={setSearchQuery}
      onSignOut={onSignOut}
      dueMistakesCount={statsQuery.data?.dueMistakes ?? 0}
      apiOnline={!statsQuery.isError}
    >
      {activeNav === 'overview' && (
        <>
          {statsQuery.isError && (
            <div className="mb-4">
              <ErrorBanner message={statsQuery.error.message} onRetry={() => statsQuery.refetch()} />
            </div>
          )}
          {statsQuery.isLoading || !statsQuery.data ? (
            <LoadingState />
          ) : (
            <OverviewPage
              adminName={session.adminName}
              stats={statsQuery.data}
              onNavigate={setActiveNav}
              onBroadcast={async (title, body) => {
                const res = await client.broadcastNotification({ title, body });
                return res.sentCount;
              }}
            />
          )}
        </>
      )}

      {activeNav === 'courses' && <CoursesPage client={client} searchQuery={searchQuery} />}
      {activeNav === 'lessons' && <LessonsPage client={client} searchQuery={searchQuery} />}
      {activeNav === 'exams' && <ExamsPage client={client} searchQuery={searchQuery} />}
      {activeNav === 'contentShop' && <ContentShopPage client={client} searchQuery={searchQuery} />}
      {activeNav === 'certsGroups' && <CertificatesGroupsPage client={client} searchQuery={searchQuery} />}
      {activeNav === 'users' && <UsersPage client={client} searchQuery={searchQuery} />}
      {activeNav === 'activity' && <ActivityPage client={client} />}
    </AppLayout>
  );
}

export default function App() {
  const [session, setSession] = useState<AdminSession | null>(() => loadSession());

  function handleAuthenticated(next: AdminSession) {
    saveSession(next);
    queryClient.clear();
    setSession(next);
  }

  function handleSignOut() {
    clearSession();
    queryClient.clear();
    setSession(null);
  }

  return (
    <QueryClientProvider client={queryClient}>
      {session ? (
        <DashboardShell session={session} onSignOut={handleSignOut} />
      ) : (
        <SignInPage onAuthenticated={handleAuthenticated} />
      )}
    </QueryClientProvider>
  );
}
