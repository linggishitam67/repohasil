import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../theme/warna_zerokan.dart';
import '../utils/helper.dart';
import '../widgets/logo_studio.dart';
import '../widgets/tombol_ink.dart';

class FormStudio extends StatefulWidget {
  const FormStudio({super.key});

  @override
  State<FormStudio> createState() => _FormStudioState();
}

class _FormStudioState extends State<FormStudio> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _nama;
  late final TextEditingController _deskripsi;
  late final bool _modeUbah;
  String? _logoLama;
  String? _pathLogo;
  bool _logoKosong = false;

  @override
  void initState() {
    super.initState();
    final studio = context.read<AuthProvider>().akun?.studio;
    _modeUbah = studio != null;
    _logoLama = studio?.logo;
    _nama = TextEditingController(text: studio?.nama ?? '');
    _deskripsi = TextEditingController(text: studio?.deskripsi ?? '');
  }

  @override
  void dispose() {
    _nama.dispose();
    _deskripsi.dispose();
    super.dispose();
  }

  Future<void> _pilihLogo() async {
    final berkas = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1080,
      imageQuality: 85,
    );
    if (berkas == null) return;
    setState(() {
      _pathLogo = berkas.path;
      _logoKosong = false;
    });
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_modeUbah && _pathLogo == null) {
      setState(() {
        _logoKosong = true;
      });
      return;
    }

    final navigator = Navigator.of(context);
    final auth = context.read<AuthProvider>();

    tampilkanLoading(context);
    final hasil = await auth.simpanStudio(
      nama: _nama.text.trim(),
      deskripsi: _deskripsi.text.trim(),
      pathLogo: _pathLogo,
    );
    navigator.pop();

    if (hasil.berhasil) {
      tampilkanPesan(
        _modeUbah ? 'Profil studio berhasil diubah!' : 'Studio berhasil didaftarkan!',
      );
      if (!_modeUbah) auth.setModeDeveloper(true);
      navigator.pop();
    } else {
      tampilkanPesan(hasil.pesan.isEmpty ? 'Studio gagal disimpan!' : hasil.pesan);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_modeUbah ? 'UBAH STUDIO' : 'DAFTAR STUDIO')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: LogoStudio(
                  nama: _nama.text,
                  path: _logoLama,
                  pathLokal: _pathLogo,
                  ukuran: 128,
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: TombolInk(
                  label: _pathLogo == null && _logoLama == null
                      ? 'Pilih logo studio'
                      : 'Ganti logo',
                  ikon: Icons.image,
                  kecil: true,
                  bayangan: false,
                  warna: WarnaZeroKan.jadePop,
                  warnaTeks: WarnaZeroKan.voidEmerald,
                  onPressed: () {
                    _pilihLogo();
                  },
                ),
              ),
              if (_logoKosong)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Center(
                    child: Text(
                      'Logo studio wajib dipilih.',
                      style: TeksZeroKan.bodySm.copyWith(
                        color: WarnaZeroKan.crimsonRush,
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _nama,
                maxLength: 60,
                style: TeksZeroKan.bodyMd,
                decoration: const InputDecoration(labelText: 'Nama studio'),
                onChanged: (nilai) {
                  setState(() {});
                },
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama studio tidak boleh kosong!';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _deskripsi,
                maxLines: 4,
                maxLength: 500,
                style: TeksZeroKan.bodyMd,
                decoration: const InputDecoration(
                  labelText: 'Tentang studio (opsional)',
                ),
              ),
              const SizedBox(height: 16),
              TombolInk(
                label: _modeUbah ? 'Simpan profil' : 'Daftarkan studio',
                ikon: _modeUbah ? Icons.save : Icons.storefront,
                penuh: true,
                onPressed: () {
                  _simpan();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
