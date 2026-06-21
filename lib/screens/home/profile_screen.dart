import 'package:flutter/material.dart';
import 'package:spacenews_core/services/auth_service.dart';
import 'package:spacenews_core/services/firestore_service.dart';
import 'package:spacenews_core/screens/auth/register_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _auth = AuthService();
  final _firestore = FirestoreService();
  final _igCtrl = TextEditingController();

  Map<String, dynamic>? _profile;
  bool _isLoading = true;
  bool _isEditingIg = false;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  void dispose() {
    _igCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    final data = await _firestore.getUserProfile();
    if (mounted) {
      setState(() {
        _profile = data;
        _igCtrl.text = data?['instagram'] as String? ?? '';
        _isLoading = false;
      });
    }
  }

  Future<void> _saveInstagram() async {
    setState(() => _isSaving = true);
    try {
      final uid = _auth.currentUser!.uid;
      await _firestore.saveUserProfile(
        uid: uid,
        name: _profile?['name'] as String? ?? '',
        email: _profile?['email'] as String? ?? '',
        instagram: _igCtrl.text.trim(),
        photoUrl: _profile?['photoUrl'] as String? ?? '',
      );
      if (mounted) {
        setState(() {
          _profile?['instagram'] = _igCtrl.text.trim();
          _isEditingIg = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Instagram berhasil disimpan!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal menyimpan: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _logout() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A2A3A),
        title: const Text('Log Out', style: TextStyle(color: Colors.white)),
        content: const Text('Apakah Anda yakin ingin keluar?',
            style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Batal')),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Keluar',
                  style: TextStyle(color: Colors.red))),
        ],
      ),
    );
    if (confirm != true) return;
    await _auth.logout();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const RegisterScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
            child: CircularProgressIndicator(color: Color(0xFF1E88E5))),
      );
    }

    final name = _profile?['name'] as String? ?? '-';
    final email = _profile?['email'] as String? ?? '-';
    final photoUrl = _profile?['photoUrl'] as String? ?? '';

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 32),
            Center(
              child: CircleAvatar(
                radius: 56,
                backgroundColor: const Color(0xFF1A2A3A),
                backgroundImage:
                    photoUrl.isNotEmpty ? NetworkImage(photoUrl) : null,
                child: photoUrl.isEmpty
                    ? const Icon(Icons.person, size: 56, color: Colors.white54)
                    : null,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              name,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            _buildInfoTile(Icons.email, 'Email', email),
            _buildInfoTile(Icons.person, 'Nama Lengkap', name),
            _buildInstagramTile(),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _logout,
                  icon: const Icon(Icons.logout, color: Colors.white),
                  label: const Text('Log Out',
                      style: TextStyle(fontSize: 16, color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade700,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildInstagramTile() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2A3A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.camera_alt, color: Color(0xFF1E88E5), size: 20),
          const SizedBox(width: 14),
          Expanded(
            child: _isEditingIg
                ? TextField(
                    controller: _igCtrl,
                    autofocus: true,
                    style:
                        const TextStyle(color: Colors.white, fontSize: 14),
                    decoration: const InputDecoration(
                      labelText: 'Instagram',
                      labelStyle:
                          TextStyle(color: Colors.white38, fontSize: 11),
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 4),
                      border: InputBorder.none,
                      prefixText: '@',
                      prefixStyle: TextStyle(color: Colors.white70),
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Instagram',
                          style: TextStyle(
                              color: Colors.white38, fontSize: 11)),
                      const SizedBox(height: 2),
                      Text(
                        '@${_profile?['instagram'] ?? ''}',
                        style: const TextStyle(
                            color: Colors.white, fontSize: 14),
                      ),
                    ],
                  ),
          ),
          const SizedBox(width: 8),
          _isEditingIg
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close,
                          color: Colors.white38, size: 20),
                      onPressed: () {
                        setState(() {
                          _igCtrl.text =
                              _profile?['instagram'] as String? ?? '';
                          _isEditingIg = false;
                        });
                      },
                    ),
                    _isSaving
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Color(0xFF1E88E5)))
                        : IconButton(
                            icon: const Icon(Icons.check,
                                color: Color(0xFF1E88E5), size: 20),
                            onPressed: _saveInstagram,
                          ),
                  ],
                )
              : IconButton(
                  icon: const Icon(Icons.edit,
                      color: Colors.white54, size: 20),
                  onPressed: () => setState(() => _isEditingIg = true),
                ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String label, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2A3A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF1E88E5), size: 20),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(
                      color: Colors.white38, fontSize: 11)),
              const SizedBox(height: 2),
              Text(value,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }
}