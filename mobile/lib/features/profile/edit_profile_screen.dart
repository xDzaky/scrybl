import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gal/gal.dart';
import 'package:image_picker/image_picker.dart';
import '../../app/theme/scrybl_colors.dart';
import '../../app/theme/scrybl_typography.dart';
import '../../core/state/scrybl_app_state.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _usernameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _schoolCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _goalCtrl;
  late Set<String> _selectedSubjects;
  Uint8List? _previewBytes;

  static const _allSubjects = [
    'Matematika',
    'Sains',
    'Bahasa Indonesia',
    'Bahasa Inggris',
    'Bahasa Jepang',
    'Informatika',
    'Ekonomi',
    'Seni & Desain',
    'Sejarah',
  ];

  @override
  void initState() {
    super.initState();
    final state = ScryblAppState.instance;
    _nameCtrl = TextEditingController(text: state.displayName);
    _usernameCtrl = TextEditingController(text: state.username);
    _emailCtrl = TextEditingController(text: state.email);
    _schoolCtrl = TextEditingController(text: state.school);
    _phoneCtrl = TextEditingController(text: state.phone);
    _goalCtrl = TextEditingController(text: state.studyGoal);
    _selectedSubjects = Set.of(state.favoriteSubjects);
    _previewBytes = state.avatarBytes;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _usernameCtrl.dispose();
    _emailCtrl.dispose();
    _schoolCtrl.dispose();
    _phoneCtrl.dispose();
    _goalCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    try {
      final hasAccess = await Gal.hasAccess(toAlbum: false);
      if (!hasAccess) {
        if (!mounted) return;
        final allowed = await showDialog<bool>(
          context: context,
          builder: (permCtx) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            title: Text('Izin Akses Galeri', style: ScryblTypography.display(16.5)),
            content: Text(
              'Izinkan Scrybl mengakses Galeri untuk memilih foto profil Anda?',
              style: ScryblTypography.body(13, color: ScryblColors.inkSecondary),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(permCtx, false),
                child: const Text('Tolak'),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: ScryblAppState.instance.accentColor,
                ),
                onPressed: () => Navigator.pop(permCtx, true),
                child: const Text('Izinkan'),
              ),
            ],
          ),
        );
        if (allowed != true) return;
        final granted = await Gal.requestAccess(toAlbum: false);
        if (!granted) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Izin galeri ditolak. Aktifkan di Pengaturan HP.')),
          );
          return;
        }
      }

      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 640,
        maxHeight: 640,
        imageQuality: 85,
      );
      if (picked == null) return;
      final bytes = await picked.readAsBytes();
      if (!mounted) return;
      setState(() => _previewBytes = bytes);
      if (ScryblAppState.instance.hapticFeedback) {
        HapticFeedback.lightImpact();
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Foto profil dipilih! Tekan Simpan Perubahan untuk menerapkan.')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal membuka galeri: $e')),
      );
    }
  }

  void _save() {
    if (_nameCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama lengkap tidak boleh kosong.')),
      );
      return;
    }
    final state = ScryblAppState.instance;
    state.setAvatarBytes(_previewBytes);
    state.updateProfile(
      name: _nameCtrl.text,
      emailAddress: _emailCtrl.text,
      goal: _goalCtrl.text,
      newUsername: _usernameCtrl.text,
      newSchool: _schoolCtrl.text,
      newPhone: _phoneCtrl.text,
      newFavorites: _selectedSubjects.toList(),
    );
    if (state.hapticFeedback) HapticFeedback.mediumImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profil & foto profil berhasil diperbarui di seluruh aplikasi.')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final state = ScryblAppState.instance;
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      appBar: AppBar(title: const Text('Edit Profil')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        children: [
          // Avatar picker dari Galeri
          Center(
            child: Column(
              children: [
                GestureDetector(
                  onTap: _pickPhoto,
                  child: Stack(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [ScryblColors.primary, ScryblColors.indigo],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: ScryblColors.primary.withValues(alpha: 0.25),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 46,
                          backgroundColor: ScryblColors.primary,
                          backgroundImage: _previewBytes != null ? MemoryImage(_previewBytes!) : null,
                          child: _previewBytes == null
                              ? Text(
                                  state.initials,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 28,
                                  ),
                                )
                              : null,
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: ScryblColors.primaryBorder, width: 1.5),
                            boxShadow: [
                              BoxShadow(
                                color: ScryblColors.ink.withValues(alpha: 0.12),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                          child: const Icon(Icons.photo_camera_rounded, size: 17, color: ScryblColors.primary),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton.icon(
                      onPressed: _pickPhoto,
                      icon: const Icon(Icons.photo_library_outlined, size: 16),
                      label: const Text('Pilih dari Galeri'),
                    ),
                    if (_previewBytes != null) ...[
                      const SizedBox(width: 4),
                      TextButton.icon(
                        onPressed: () => setState(() => _previewBytes = null),
                        icon: const Icon(Icons.delete_outline_rounded, size: 16, color: ScryblColors.danger),
                        label: const Text('Hapus', style: TextStyle(color: ScryblColors.danger)),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // Informasi Utama
          _SectionCard(
            title: 'Informasi Akun',
            children: [
              _FieldLabel('Nama Lengkap'),
              const SizedBox(height: 6),
              _ModernField(controller: _nameCtrl, hint: 'Nama lengkap kamu', icon: Icons.person_outline_rounded),
              const SizedBox(height: 12),
              _FieldLabel('Username'),
              const SizedBox(height: 6),
              _ModernField(controller: _usernameCtrl, hint: '@username', icon: Icons.alternate_email_rounded),
              const SizedBox(height: 12),
              _FieldLabel('Email'),
              const SizedBox(height: 6),
              _ModernField(
                controller: _emailCtrl,
                hint: 'nama@email.com',
                icon: Icons.mail_outline_rounded,
                keyboardType: TextInputType.emailAddress,
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Info Sekolah & Kontak
          _SectionCard(
            title: 'Profil Belajar',
            children: [
              _FieldLabel('Sekolah / Kelas'),
              const SizedBox(height: 6),
              _ModernField(controller: _schoolCtrl, hint: 'Contoh: SMK Telkom • RPL', icon: Icons.school_outlined),
              const SizedBox(height: 12),
              _FieldLabel('Nomor WhatsApp / HP'),
              const SizedBox(height: 6),
              _ModernField(
                controller: _phoneCtrl,
                hint: '08xx-xxxx-xxxx',
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 12),
              _FieldLabel('Target Belajar'),
              const SizedBox(height: 6),
              _ModernField(
                controller: _goalCtrl,
                hint: 'Contoh: Siap Ujian Matematika (30 mnt/hari)',
                icon: Icons.flag_outlined,
                maxLines: 2,
              ),
              const SizedBox(height: 14),
              _FieldLabel('Minat Mata Pelajaran'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _allSubjects.map((s) {
                  final selected = _selectedSubjects.contains(s);
                  return FilterChip(
                    label: Text(
                      s,
                      style: ScryblTypography.body(
                        12,
                        weight: FontWeight.w600,
                        color: selected ? Colors.white : ScryblColors.inkSecondary,
                      ),
                    ),
                    selected: selected,
                    showCheckmark: false,
                    selectedColor: ScryblColors.primary,
                    backgroundColor: const Color(0xFFF1F5F9),
                    side: BorderSide(color: selected ? ScryblColors.primary : const Color(0xFFE2E8F0)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                    onSelected: (v) => setState(() {
                      if (v) {
                        _selectedSubjects.add(s);
                      } else {
                        _selectedSubjects.remove(s);
                      }
                    }),
                  );
                }).toList(),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [ScryblColors.primary, ScryblColors.indigo]),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: ScryblColors.primary.withValues(alpha: 0.28),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: _save,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                textStyle: ScryblTypography.body(14.5, weight: FontWeight.w700),
              ),
              child: const Text('Simpan Perubahan'),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE6EBF3)),
        boxShadow: [
          BoxShadow(
            color: ScryblColors.ink.withValues(alpha: 0.03),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: ScryblTypography.display(15)),
          const SizedBox(height: 14),
          ...children,
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: ScryblTypography.body(12, weight: FontWeight.w700, color: ScryblColors.inkSecondary),
    );
  }
}

class _ModernField extends StatelessWidget {
  const _ModernField({
    required this.controller,
    required this.hint,
    required this.icon,
    this.keyboardType,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final TextInputType? keyboardType;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: ScryblTypography.body(13.5, weight: FontWeight.w500, color: ScryblColors.ink),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: ScryblTypography.body(13, color: const Color(0xFF94A3B8)),
        prefixIcon: Icon(icon, size: 19, color: const Color(0xFF64748B)),
        filled: true,
        fillColor: const Color(0xFFF8FAFC),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0), width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: ScryblColors.primary, width: 1.8),
        ),
      ),
    );
  }
}
