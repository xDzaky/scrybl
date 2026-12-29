import { useState, type FormEvent } from 'react';
import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query';
import { Award, Pencil, Plus, ShoppingBag, Sigma, Target, Trash2 } from 'lucide-react';
import type { AdminFormula, AdminQuest, AdminShopItem, createAdminClient } from '../lib/api';
import { Badge, EmptyState, ErrorBanner, LoadingState, Modal } from '../components/RhombusUi';

type Client = ReturnType<typeof createAdminClient>;

export function ContentShopPage({ client, searchQuery }: { client: Client; searchQuery: string }) {
  const qc = useQueryClient();
  const [tab, setTab] = useState<'formulas' | 'quests' | 'shop'>('formulas');

  // Formula modal state
  const [fOpen, setFOpen] = useState(false);
  const [editF, setEditF] = useState<AdminFormula | null>(null);
  const [fCat, setFCat] = useState('Matematika');
  const [fTitle, setFTitle] = useState('');
  const [fFormula, setFFormula] = useState('');
  const [fNote, setFNote] = useState('');
  const [fOrder, setFOrder] = useState(1);

  // Quest modal state
  const [qOpen, setQOpen] = useState(false);
  const [editQ, setEditQ] = useState<AdminQuest | null>(null);
  const [qTitle, setQTitle] = useState('');
  const [qSub, setQSub] = useState('');
  const [qTarget, setQTarget] = useState(3);
  const [qReward, setQReward] = useState(150);
  const [qActive, setQActive] = useState(true);

  // Shop modal state
  const [sOpen, setSOpen] = useState(false);
  const [editS, setEditS] = useState<AdminShopItem | null>(null);
  const [sType, setSType] = useState<'theme' | 'frame' | 'freeze'>('theme');
  const [sName, setSName] = useState('');
  const [sCost, setSCost] = useState(250);
  const [sColor, setSColor] = useState('#775da6');
  const [sDesc, setSDesc] = useState('');

  const [formErr, setFormErr] = useState<string | null>(null);

  const formulasQ = useQuery({ queryKey: ['admin-formulas'], queryFn: () => client.getFormulas() });
  const questsQ = useQuery({ queryKey: ['admin-quests'], queryFn: () => client.getQuests() });
  const shopQ = useQuery({ queryKey: ['admin-shop'], queryFn: () => client.getShopItems() });

  const saveFormula = useMutation({
    mutationFn: () =>
      editF
        ? client.updateFormula(editF.id, { category: fCat, title: fTitle, formula: fFormula, note: fNote, sortOrder: fOrder })
        : client.createFormula({ category: fCat, title: fTitle, formula: fFormula, note: fNote, sortOrder: fOrder }),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['admin-formulas'] });
      setFOpen(false);
    },
    onError: (e) => setFormErr(e instanceof Error ? e.message : 'Gagal menyimpan rumus.'),
  });
  const delFormula = useMutation({
    mutationFn: (id: string) => client.deleteFormula(id),
    onSuccess: () => qc.invalidateQueries({ queryKey: ['admin-formulas'] }),
  });

  const saveQuest = useMutation({
    mutationFn: () =>
      editQ
        ? client.updateQuest(editQ.id, { title: qTitle, subtitle: qSub, target: qTarget, rewardXp: qReward, isActive: qActive })
        : client.createQuest({ title: qTitle, subtitle: qSub, target: qTarget, rewardXp: qReward, sortOrder: 99, isActive: qActive }),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['admin-quests'] });
      setQOpen(false);
    },
    onError: (e) => setFormErr(e instanceof Error ? e.message : 'Gagal menyimpan misi.'),
  });
  const delQuest = useMutation({
    mutationFn: (id: string) => client.deleteQuest(id),
    onSuccess: () => qc.invalidateQueries({ queryKey: ['admin-quests'] }),
  });

  const saveShop = useMutation({
    mutationFn: () =>
      editS
        ? client.updateShopItem(editS.id, { itemType: sType, name: sName, costXp: sCost, colorHex: sColor, description: sDesc })
        : client.createShopItem({ itemType: sType, name: sName, costXp: sCost, colorHex: sColor, description: sDesc, sortOrder: 99 }),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: ['admin-shop'] });
      setSOpen(false);
    },
    onError: (e) => setFormErr(e instanceof Error ? e.message : 'Gagal menyimpan item toko.'),
  });
  const delShop = useMutation({
    mutationFn: (id: string) => client.deleteShopItem(id),
    onSuccess: () => qc.invalidateQueries({ queryKey: ['admin-shop'] }),
  });

  const q = searchQuery.trim().toLowerCase();
  const formulas = (formulasQ.data?.formulas ?? []).filter(
    (f) => !q || f.title.toLowerCase().includes(q) || f.category.toLowerCase().includes(q) || f.formula.toLowerCase().includes(q)
  );
  const quests = (questsQ.data?.quests ?? []).filter(
    (x) => !q || x.title.toLowerCase().includes(q) || x.subtitle.toLowerCase().includes(q)
  );
  const shopItems = (shopQ.data?.items ?? []).filter(
    (i) => !q || i.name.toLowerCase().includes(q) || i.itemType.toLowerCase().includes(q)
  );

  function openNewFormula() {
    setEditF(null);
    setFCat('Matematika');
    setFTitle('');
    setFFormula('');
    setFNote('');
    setFOrder((formulasQ.data?.formulas.length ?? 0) + 1);
    setFormErr(null);
    setFOpen(true);
  }
  function openEditFormula(f: AdminFormula) {
    setEditF(f);
    setFCat(f.category);
    setFTitle(f.title);
    setFFormula(f.formula);
    setFNote(f.note);
    setFOrder(f.sortOrder);
    setFormErr(null);
    setFOpen(true);
  }

  function openNewQuest() {
    setEditQ(null);
    setQTitle('');
    setQSub('');
    setQTarget(3);
    setQReward(150);
    setQActive(true);
    setFormErr(null);
    setQOpen(true);
  }
  function openEditQuest(x: AdminQuest) {
    setEditQ(x);
    setQTitle(x.title);
    setQSub(x.subtitle);
    setQTarget(x.target);
    setQReward(x.rewardXp);
    setQActive(x.isActive);
    setFormErr(null);
    setQOpen(true);
  }

  function openNewShop() {
    setEditS(null);
    setSType('theme');
    setSName('');
    setSCost(250);
    setSColor('#775da6');
    setSDesc('');
    setFormErr(null);
    setSOpen(true);
  }
  function openEditShop(i: AdminShopItem) {
    setEditS(i);
    setSType(i.itemType);
    setSName(i.name);
    setSCost(i.costXp);
    setSColor(i.colorHex);
    setSDesc(i.description);
    setFormErr(null);
    setSOpen(true);
  }

  return (
    <div className="space-y-4">
      <div className="flex flex-wrap items-start justify-between gap-4">
        <div>
          <h2 className="text-2xl font-bold text-ink">Bank Rumus, Misi &amp; Toko XP</h2>
          <p className="mt-1 text-sm text-ink-muted">
            Kelola katalog rumus cepat, misi mingguan berhadiah XP, serta tema &amp; bingkai avatar di Toko XP.
          </p>
        </div>
        <button
          type="button"
          onClick={tab === 'formulas' ? openNewFormula : tab === 'quests' ? openNewQuest : openNewShop}
          className="rh-btn rh-btn-primary"
        >
          <Plus className="size-4" />
          {tab === 'formulas' ? 'Tambah Rumus' : tab === 'quests' ? 'Tambah Misi' : 'Tambah Item Toko'}
        </button>
      </div>

      {/* Clean Rhombus Pill Tabs */}
      <div className="flex flex-wrap gap-2">
        <button
          type="button"
          onClick={() => setTab('formulas')}
          className={`rh-btn !h-9 text-xs ${tab === 'formulas' ? 'rh-btn-primary' : 'rh-btn-outline'}`}
        >
          <Sigma className="size-3.5" />
          Bank Rumus ({formulasQ.data?.formulas.length ?? 0})
        </button>
        <button
          type="button"
          onClick={() => setTab('quests')}
          className={`rh-btn !h-9 text-xs ${tab === 'quests' ? 'rh-btn-primary' : 'rh-btn-outline'}`}
        >
          <Target className="size-3.5" />
          Misi Mingguan ({questsQ.data?.quests.length ?? 0})
        </button>
        <button
          type="button"
          onClick={() => setTab('shop')}
          className={`rh-btn !h-9 text-xs ${tab === 'shop' ? 'rh-btn-primary' : 'rh-btn-outline'}`}
        >
          <ShoppingBag className="size-3.5" />
          Toko XP ({shopQ.data?.items.length ?? 0})
        </button>
      </div>

      {/* TAB 1: FORMULAS */}
      {tab === 'formulas' && (
        <div className="rh-card p-4 sm:p-6">
          {formulasQ.isError && <ErrorBanner message={formulasQ.error.message} onRetry={() => formulasQ.refetch()} />}
          {formulasQ.isLoading ? (
            <LoadingState />
          ) : formulas.length === 0 ? (
            <EmptyState title="Belum ada rumus" description="Tambahkan rumus baru agar tampil di Bank Rumus mobile." />
          ) : (
            <div className="overflow-x-auto">
              <table className="rh-table">
                <thead>
                  <tr>
                    <th>Kategori</th>
                    <th>Judul &amp; Catatan</th>
                    <th>Rumus</th>
                    <th className="text-right">Aksi</th>
                  </tr>
                </thead>
                <tbody>
                  {formulas.map((f) => (
                    <tr key={f.id}>
                      <td>
                        <Badge tone="primary">{f.category}</Badge>
                      </td>
                      <td>
                        <p className="font-medium text-ink">{f.title}</p>
                        <p className="text-xs text-ink-muted">{f.note || '—'}</p>
                      </td>
                      <td className="font-mono text-xs text-primary-darker">{f.formula}</td>
                      <td className="text-right">
                        <div className="inline-flex gap-2">
                          <button type="button" onClick={() => openEditFormula(f)} className="rh-btn rh-btn-outline !h-8 !px-2.5 text-xs">
                            <Pencil className="size-3.5" />
                            Edit
                          </button>
                          <button
                            type="button"
                            onClick={() => confirm(`Hapus rumus "${f.title}"?`) && delFormula.mutate(f.id)}
                            className="rh-btn rh-btn-danger !h-8 !px-2.5 text-xs"
                            aria-label={`Hapus ${f.title}`}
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

      {/* TAB 2: WEEKLY QUESTS */}
      {tab === 'quests' && (
        <div className="rh-card p-4 sm:p-6">
          {questsQ.isError && <ErrorBanner message={questsQ.error.message} onRetry={() => questsQ.refetch()} />}
          {questsQ.isLoading ? (
            <LoadingState />
          ) : quests.length === 0 ? (
            <EmptyState title="Belum ada misi mingguan" description="Tambahkan misi mingguan untuk meningkatkan retensi siswa." />
          ) : (
            <div className="overflow-x-auto">
              <table className="rh-table">
                <thead>
                  <tr>
                    <th>Misi</th>
                    <th>Target</th>
                    <th>Reward</th>
                    <th>Status</th>
                    <th className="text-right">Aksi</th>
                  </tr>
                </thead>
                <tbody>
                  {quests.map((item) => (
                    <tr key={item.id}>
                      <td>
                        <p className="font-medium text-ink">{item.title}</p>
                        <p className="text-xs text-ink-muted">{item.subtitle}</p>
                      </td>
                      <td>{item.target}×</td>
                      <td>
                        <Badge tone="warning">
                          <span className="inline-flex items-center gap-1">
                            <Award className="size-3" />+{item.rewardXp} XP
                          </span>
                        </Badge>
                      </td>
                      <td>
                        <Badge tone={item.isActive ? 'info' : 'secondary'}>
                          {item.isActive ? 'Aktif' : 'Nonaktif'}
                        </Badge>
                      </td>
                      <td className="text-right">
                        <div className="inline-flex gap-2">
                          <button type="button" onClick={() => openEditQuest(item)} className="rh-btn rh-btn-outline !h-8 !px-2.5 text-xs">
                            <Pencil className="size-3.5" />
                            Edit
                          </button>
                          <button
                            type="button"
                            onClick={() => confirm(`Hapus misi "${item.title}"?`) && delQuest.mutate(item.id)}
                            className="rh-btn rh-btn-danger !h-8 !px-2.5 text-xs"
                            aria-label={`Hapus ${item.title}`}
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

      {/* TAB 3: XP SHOP */}
      {tab === 'shop' && (
        <div className="rh-card p-4 sm:p-6">
          {shopQ.isError && <ErrorBanner message={shopQ.error.message} onRetry={() => shopQ.refetch()} />}
          {shopQ.isLoading ? (
            <LoadingState />
          ) : shopItems.length === 0 ? (
            <EmptyState title="Toko XP kosong" description="Tambahkan tema, bingkai avatar, atau Streak Freeze." />
          ) : (
            <div className="overflow-x-auto">
              <table className="rh-table">
                <thead>
                  <tr>
                    <th>Item</th>
                    <th>Tipe</th>
                    <th>Warna</th>
                    <th>Harga</th>
                    <th className="text-right">Aksi</th>
                  </tr>
                </thead>
                <tbody>
                  {shopItems.map((i) => (
                    <tr key={i.id}>
                      <td>
                        <p className="font-medium text-ink">{i.name}</p>
                        <p className="text-xs text-ink-muted">{i.description}</p>
                      </td>
                      <td>
                        <Badge tone={i.itemType === 'theme' ? 'primary' : i.itemType === 'frame' ? 'warning' : 'info'}>
                          {i.itemType}
                        </Badge>
                      </td>
                      <td>
                        <span className="inline-flex items-center gap-2 font-mono text-xs text-ink-muted">
                          <span className="size-4 rounded-full border border-border-default" style={{ backgroundColor: i.colorHex }} />
                          {i.colorHex}
                        </span>
                      </td>
                      <td className="font-medium text-ink">{i.costXp === 0 ? 'Gratis' : `${i.costXp} XP`}</td>
                      <td className="text-right">
                        <div className="inline-flex gap-2">
                          <button type="button" onClick={() => openEditShop(i)} className="rh-btn rh-btn-outline !h-8 !px-2.5 text-xs">
                            <Pencil className="size-3.5" />
                            Edit
                          </button>
                          <button
                            type="button"
                            onClick={() => confirm(`Hapus item "${i.name}"?`) && delShop.mutate(i.id)}
                            className="rh-btn rh-btn-danger !h-8 !px-2.5 text-xs"
                            aria-label={`Hapus ${i.name}`}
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

      {/* Formula Modal */}
      <Modal open={fOpen} title={editF ? 'Edit Rumus' : 'Tambah Rumus Baru'} onClose={() => setFOpen(false)}>
        <form
          onSubmit={(e: FormEvent) => {
            e.preventDefault();
            setFormErr(null);
            saveFormula.mutate();
          }}
          className="space-y-4"
        >
          {formErr && <ErrorBanner message={formErr} />}
          <div className="grid gap-4 sm:grid-cols-2">
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Kategori</label>
              <input value={fCat} onChange={(e) => setFCat(e.target.value)} className="rh-input" placeholder="Matematika / Fisika / RPL" required />
            </div>
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Urutan</label>
              <input type="number" value={fOrder} onChange={(e) => setFOrder(Number(e.target.value))} className="rh-input" />
            </div>
          </div>
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Judul Rumus</label>
            <input value={fTitle} onChange={(e) => setFTitle(e.target.value)} className="rh-input" placeholder="Diskriminan Persamaan Kuadrat" required />
          </div>
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Ekspresi Rumus</label>
            <input value={fFormula} onChange={(e) => setFFormula(e.target.value)} className="rh-input font-mono" placeholder="D = b² − 4ac" required />
          </div>
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Catatan Singkat</label>
            <textarea rows={2} value={fNote} onChange={(e) => setFNote(e.target.value)} className="rh-input" />
          </div>
          <div className="flex justify-end gap-2 border-t border-border-subtle pt-4">
            <button type="button" onClick={() => setFOpen(false)} className="rh-btn rh-btn-outline">Batal</button>
            <button type="submit" disabled={saveFormula.isPending} className="rh-btn rh-btn-primary">Simpan</button>
          </div>
        </form>
      </Modal>

      {/* Quest Modal */}
      <Modal open={qOpen} title={editQ ? 'Edit Misi Mingguan' : 'Tambah Misi Mingguan'} onClose={() => setQOpen(false)}>
        <form
          onSubmit={(e: FormEvent) => {
            e.preventDefault();
            setFormErr(null);
            saveQuest.mutate();
          }}
          className="space-y-4"
        >
          {formErr && <ErrorBanner message={formErr} />}
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Judul Misi</label>
            <input value={qTitle} onChange={(e) => setQTitle(e.target.value)} className="rh-input" placeholder="Selesaikan 3 Bab Sains" required />
          </div>
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Deskripsi</label>
            <input value={qSub} onChange={(e) => setQSub(e.target.value)} className="rh-input" />
          </div>
          <div className="grid gap-4 sm:grid-cols-2">
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Target</label>
              <input type="number" min={1} value={qTarget} onChange={(e) => setQTarget(Number(e.target.value))} className="rh-input" />
            </div>
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Reward XP</label>
              <input type="number" min={10} step={10} value={qReward} onChange={(e) => setQReward(Number(e.target.value))} className="rh-input" />
            </div>
          </div>
          <label className="flex items-center gap-2 text-sm">
            <input type="checkbox" checked={qActive} onChange={(e) => setQActive(e.target.checked)} className="size-4 accent-primary" />
            Misi aktif di aplikasi mobile
          </label>
          <div className="flex justify-end gap-2 border-t border-border-subtle pt-4">
            <button type="button" onClick={() => setQOpen(false)} className="rh-btn rh-btn-outline">Batal</button>
            <button type="submit" disabled={saveQuest.isPending} className="rh-btn rh-btn-primary">Simpan</button>
          </div>
        </form>
      </Modal>

      {/* Shop Modal */}
      <Modal open={sOpen} title={editS ? 'Edit Item Toko XP' : 'Tambah Item Toko XP'} onClose={() => setSOpen(false)}>
        <form
          onSubmit={(e: FormEvent) => {
            e.preventDefault();
            setFormErr(null);
            saveShop.mutate();
          }}
          className="space-y-4"
        >
          {formErr && <ErrorBanner message={formErr} />}
          <div className="grid gap-4 sm:grid-cols-2">
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Tipe Item</label>
              <select value={sType} onChange={(e) => setSType(e.target.value as 'theme' | 'frame' | 'freeze')} className="rh-input">
                <option value="theme">Tema Aksen</option>
                <option value="frame">Bingkai Avatar</option>
                <option value="freeze">Streak Freeze</option>
              </select>
            </div>
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Harga XP</label>
              <input type="number" min={0} step={10} value={sCost} onChange={(e) => setSCost(Number(e.target.value))} className="rh-input" />
            </div>
          </div>
          <div className="grid gap-4 sm:grid-cols-2">
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Nama Item</label>
              <input value={sName} onChange={(e) => setSName(e.target.value)} className="rh-input" placeholder="Emerald / Emas Juara" required />
            </div>
            <div>
              <label className="mb-1 block text-xs font-medium text-ink-muted">Warna Aksen (Hex)</label>
              <div className="flex gap-2">
                <input type="color" value={sColor} onChange={(e) => setSColor(e.target.value)} className="h-10 w-12 cursor-pointer rounded-lg border border-border-default p-1" />
                <input value={sColor} onChange={(e) => setSColor(e.target.value)} className="rh-input font-mono" />
              </div>
            </div>
          </div>
          <div>
            <label className="mb-1 block text-xs font-medium text-ink-muted">Deskripsi</label>
            <input value={sDesc} onChange={(e) => setSDesc(e.target.value)} className="rh-input" />
          </div>
          <div className="flex justify-end gap-2 border-t border-border-subtle pt-4">
            <button type="button" onClick={() => setSOpen(false)} className="rh-btn rh-btn-outline">Batal</button>
            <button type="submit" disabled={saveShop.isPending} className="rh-btn rh-btn-primary">Simpan</button>
          </div>
        </form>
      </Modal>
    </div>
  );
}
