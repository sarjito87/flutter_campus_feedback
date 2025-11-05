enum FeedbackType { Saran, Keluhan, Apresiasi }

class FeedbackItem {
  final String nama;
  final String nim;
  final String fakultas;
  final List<String> fasilitas;
  final int nilai;
  final FeedbackType jenis;
  final String tambahan;
  final bool setuju;

  FeedbackItem({
    required this.nama,
    required this.nim,
    required this.fakultas,
    required this.fasilitas,
    required this.nilai,
    required this.jenis,
    required this.tambahan,
    required this.setuju,
  });
}
