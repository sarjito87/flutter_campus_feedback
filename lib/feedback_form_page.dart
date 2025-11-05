import 'package:flutter/material.dart';
import '../models/feedback_item.dart';

class FeedbackFormPage extends StatefulWidget {
  const FeedbackFormPage({super.key});

  @override
  State<FeedbackFormPage> createState() => _FeedbackFormPageState();
}

class _FeedbackFormPageState extends State<FeedbackFormPage> {
  final _formKey = GlobalKey<FormState>();
  final namaController = TextEditingController();
  final nimController = TextEditingController();
  String? fakultas;
  Map<String, bool> fasilitas = {
    'Perpustakaan': false,
    'Kantin': false,
    'Ruang Kelas': false,
    'Toilet': false,
    'Laboratorium': false,
  };
  double nilai = 3;
  FeedbackType jenis = FeedbackType.Saran;
  bool agree = false;
  final tambahanController = TextEditingController();

  @override
  void dispose() {
    namaController.dispose();
    nimController.dispose();
    tambahanController.dispose();
    super.dispose();
  }

  void onSave() {
    if (!_formKey.currentState!.validate()) return;
    if (!agree) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          backgroundColor: Theme.of(context).dialogBackgroundColor,
          title: const Text(
            'Perhatian',
            style: TextStyle(
              color: Color(0xFF415A77),
              fontWeight: FontWeight.bold,
            ),
          ),
          content: const Text(
              'Kamu harus menyetujui syarat & ketentuan sebelum menyimpan.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Oke',
                style: TextStyle(
                  color: Color(0xFF415A77),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      );
      return;
    }

    final selectedFasilitas =
    fasilitas.entries.where((e) => e.value).map((e) => e.key).toList();

    final item = FeedbackItem(
      nama: namaController.text.trim(),
      nim: nimController.text.trim(),
      fakultas: fakultas ?? '',
      fasilitas: selectedFasilitas,
      nilai: nilai.round(),
      jenis: jenis,
      tambahan: tambahanController.text.trim(),
      setuju: agree,
    );

    Navigator.pop(context, item);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const primaryColor = Color(0xFF415A77);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text(
          'Form Feedback Mahasiswa',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 3,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: isDark
                ? []
                : [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: DefaultTextStyle(
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Column(
                      children: [
                        const Icon(Icons.feedback_outlined,
                            size: 60, color: primaryColor),
                        const SizedBox(height: 10),
                        const Text(
                          'Isi Formulir Berikut',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: primaryColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Berikan pendapat dan saran terbaikmu untuk kampus 💬',
                          style: TextStyle(
                            fontSize: 14,
                            color: isDark ? Colors.white70 : Colors.black54,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Nama Mahasiswa
                  TextFormField(
                    controller: namaController,
                    style: TextStyle(color: isDark ? Colors.white : Colors.black),
                    decoration: InputDecoration(
                      labelText: 'Nama Mahasiswa',
                      labelStyle:
                      TextStyle(color: isDark ? Colors.white70 : Colors.black54),
                      prefixIcon: Icon(Icons.person_outline,
                          color: isDark ? Colors.white70 : Colors.black54),
                      filled: true,
                      fillColor: isDark
                          ? const Color(0xFF2C2C2C)
                          : Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Nama wajib diisi' : null,
                  ),
                  const SizedBox(height: 16),

                  // NIM
                  TextFormField(
                    controller: nimController,
                    style: TextStyle(color: isDark ? Colors.white : Colors.black),
                    decoration: InputDecoration(
                      labelText: 'NIM',
                      labelStyle:
                      TextStyle(color: isDark ? Colors.white70 : Colors.black54),
                      prefixIcon: Icon(Icons.badge_outlined,
                          color: isDark ? Colors.white70 : Colors.black54),
                      filled: true,
                      fillColor: isDark
                          ? const Color(0xFF2C2C2C)
                          : Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'NIM wajib diisi';
                      }
                      if (!RegExp(r'^[0-9]+$').hasMatch(v.trim())) {
                        return 'NIM hanya boleh berisi angka';
                      }
                      if (v.trim().length < 8 || v.trim().length > 12) {
                        return 'NIM harus 8–12 digit';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Fakultas
                  DropdownButtonFormField<String>(
                    value: fakultas,
                    isExpanded: true,
                    dropdownColor:
                    isDark ? const Color(0xFF2C2C2C) : Colors.blue[50],
                    style: TextStyle(
                      fontSize: 16,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                    items: const [
                      DropdownMenuItem(
                          value: 'Fakultas Syariah', child: Text('Fakultas Syariah')),
                      DropdownMenuItem(
                          value: 'Fakultas Ekonomi Bisnis Islam',
                          child: Text('Fakultas Ekonomi Bisnis Islam')),
                      DropdownMenuItem(
                          value: 'Fakultas Tarbiyah dan Keguruan',
                          child: Text('Fakultas Tarbiyah dan Keguruan')),
                      DropdownMenuItem(
                          value: 'Fakultas Dakwah', child: Text('Fakultas Dakwah')),
                      DropdownMenuItem(
                          value: 'Fakultas Adab dan Humaniora',
                          child: Text('Fakultas Adab dan Humaniora')),
                      DropdownMenuItem(
                          value: 'Fakultas Ushuluddin',
                          child: Text('Fakultas Ushuluddin dan Studi Agama')),
                      DropdownMenuItem(
                          value: 'Fakultas Sains dan Teknologi',
                          child: Text('Fakultas Sains dan Teknologi')),
                    ],
                    onChanged: (v) => setState(() => fakultas = v),
                    decoration: InputDecoration(
                      labelText: 'Fakultas',
                      labelStyle:
                      TextStyle(color: isDark ? Colors.white70 : Colors.black54),
                      prefixIcon: Icon(Icons.school_outlined,
                          color: isDark ? Colors.white70 : Colors.black54),
                      filled: true,
                      fillColor: isDark
                          ? const Color(0xFF2C2C2C)
                          : Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    validator: (v) =>
                    (v == null || v.isEmpty) ? 'Pilih fakultas' : null,
                  ),
                  const SizedBox(height: 20),

                  const Text('Fasilitas yang Dinilai',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  ...fasilitas.keys.map((k) => CheckboxListTile(
                    title: Text(k,
                        style: TextStyle(
                            color: isDark ? Colors.white : Colors.black)),
                    value: fasilitas[k],
                    onChanged: (v) =>
                        setState(() => fasilitas[k] = v ?? false),
                    activeColor: primaryColor,
                    controlAffinity: ListTileControlAffinity.leading,
                  )),
                  const Divider(height: 20),

                  const Text('Nilai Kepuasan (1 - 5)',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Slider(
                    activeColor: primaryColor,
                    value: nilai,
                    min: 1,
                    max: 5,
                    divisions: 4,
                    label: nilai.round().toString(),
                    onChanged: (v) => setState(() => nilai = v),
                  ),
                  const SizedBox(height: 10),

                  const Text('Jenis Feedback',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  ...FeedbackType.values.map((type) => RadioListTile<FeedbackType>(
                    title: Text(type.name,
                        style: TextStyle(
                            color: isDark ? Colors.white : Colors.black)),
                    value: type,
                    groupValue: jenis,
                    activeColor: primaryColor,
                    onChanged: (v) => setState(() => jenis = v!),
                  )),
                  const Divider(height: 24),

                  SwitchListTile(
                    title: Text('Setuju Syarat & Ketentuan',
                        style: TextStyle(
                            color: isDark ? Colors.white : Colors.black)),
                    value: agree,
                    activeColor: primaryColor,
                    onChanged: (v) => setState(() => agree = v),
                  ),
                  const SizedBox(height: 10),

                  TextFormField(
                    controller: tambahanController,
                    style: TextStyle(color: isDark ? Colors.white : Colors.black),
                    decoration: InputDecoration(
                      labelText: 'Pesan (opsional)',
                      labelStyle:
                      TextStyle(color: isDark ? Colors.white70 : Colors.black54),
                      prefixIcon: Icon(Icons.message_outlined,
                          color: isDark ? Colors.white70 : Colors.black54),
                      filled: true,
                      fillColor: isDark
                          ? const Color(0xFF2C2C2C)
                          : Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 25),

                  Center(
                    child: ElevatedButton.icon(
                      onPressed: onSave,
                      icon: const Icon(Icons.save_rounded),
                      label: const Text('Simpan Feedback'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(200, 55),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 5,
                      ).copyWith(
                        overlayColor: WidgetStateProperty.all(
                          primaryColor.withOpacity(0.2),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
