import 'package:flutter/material.dart';

enum JenisPerhitungan {
  zakatPenghasilan,
  zakatEmas,
  zakatMaal,
  fidyah,
}

enum FilterRiwayat {
  semua,
  zakatPenghasilan,
  zakatEmas,
  zakatMaal,
  fidyah,
}

extension FilterRiwayatExt on FilterRiwayat {
  String get label {
    switch (this) {
      case FilterRiwayat.semua:
        return 'Semua';
      case FilterRiwayat.zakatPenghasilan:
        return 'Penghasilan';
      case FilterRiwayat.zakatEmas:
        return 'Emas';
      case FilterRiwayat.zakatMaal:
        return 'Maal';
      case FilterRiwayat.fidyah:
        return 'Fidyah';
    }
  }

  JenisPerhitungan? get jenisTerkait {
    switch (this) {
      case FilterRiwayat.semua:
        return null;
      case FilterRiwayat.zakatPenghasilan:
        return JenisPerhitungan.zakatPenghasilan;
      case FilterRiwayat.zakatEmas:
        return JenisPerhitungan.zakatEmas;
      case FilterRiwayat.zakatMaal:
        return JenisPerhitungan.zakatMaal;
      case FilterRiwayat.fidyah:
        return JenisPerhitungan.fidyah;
    }
  }
}

extension JenisPerhitunganExt on JenisPerhitungan {
  String get judul {
    switch (this) {
      case JenisPerhitungan.zakatPenghasilan:
        return 'Zakat Penghasilan';
      case JenisPerhitungan.zakatEmas:
        return 'Zakat Emas';
      case JenisPerhitungan.zakatMaal:
        return 'Zakat Maal / Tabungan';
      case JenisPerhitungan.fidyah:
        return 'Fidyah Puasa';
    }
  }

  String get deskripsi {
    switch (this) {
      case JenisPerhitungan.zakatPenghasilan:
        return '2,5% dari penghasilan bulanan jika mencapai nishab setara 85 gram emas per tahun.';
      case JenisPerhitungan.zakatEmas:
        return '2,5% dari total nilai emas jika kepemilikan mencapai nishab 85 gram.';
      case JenisPerhitungan.zakatMaal:
        return '2,5% dari harta bersih (aset dikurangi utang jatuh tempo) yang telah mencapai haul 1 tahun dan nishab 85 gram emas.';
      case JenisPerhitungan.fidyah:
        return 'Jumlah hari puasa yang ditinggalkan dikalikan tarif makan harian.';
    }
  }

  String get labelInputUtama {
    switch (this) {
      case JenisPerhitungan.zakatPenghasilan:
        return 'Total Penghasilan Bulanan';
      case JenisPerhitungan.zakatEmas:
        return 'Berat Emas';
      case JenisPerhitungan.zakatMaal:
        return 'Total Harta / Tabungan / Investasi';
      case JenisPerhitungan.fidyah:
        return 'Jumlah Hari Puasa';
    }
  }

  String get hintInputUtama {
    switch (this) {
      case JenisPerhitungan.zakatPenghasilan:
        return 'Contoh: 10000000';
      case JenisPerhitungan.zakatEmas:
        return 'Contoh: 90';
      case JenisPerhitungan.zakatMaal:
        return 'Contoh: 150000000';
      case JenisPerhitungan.fidyah:
        return 'Contoh: 5';
    }
  }

  String get suffixInputUtama {
    switch (this) {
      case JenisPerhitungan.zakatPenghasilan:
      case JenisPerhitungan.zakatMaal:
        return 'Rp';
      case JenisPerhitungan.zakatEmas:
        return 'gram';
      case JenisPerhitungan.fidyah:
        return 'hari';
    }
  }

  String get labelInputKedua {
    switch (this) {
      case JenisPerhitungan.zakatPenghasilan:
      case JenisPerhitungan.zakatEmas:
      case JenisPerhitungan.zakatMaal:
        return 'Harga Emas per Gram';
      case JenisPerhitungan.fidyah:
        return 'Tarif Makan per Hari';
    }
  }

  String get hintInputKedua {
    switch (this) {
      case JenisPerhitungan.zakatPenghasilan:
      case JenisPerhitungan.zakatEmas:
      case JenisPerhitungan.zakatMaal:
        return 'Contoh: 1400000';
      case JenisPerhitungan.fidyah:
        return 'Contoh: 45000';
    }
  }

  String get suffixInputKedua {
    switch (this) {
      case JenisPerhitungan.zakatPenghasilan:
      case JenisPerhitungan.zakatEmas:
      case JenisPerhitungan.zakatMaal:
        return 'Rp/gr';
      case JenisPerhitungan.fidyah:
        return 'Rp/hari';
    }
  }

  String get nilaiDefaultKedua {
    switch (this) {
      case JenisPerhitungan.zakatPenghasilan:
      case JenisPerhitungan.zakatEmas:
      case JenisPerhitungan.zakatMaal:
        return '1400000';
      case JenisPerhitungan.fidyah:
        return '45000';
    }
  }

  bool get pakaiInputKetiga {
    return this == JenisPerhitungan.zakatMaal;
  }

  bool get pakaiSwitchHaul {
    return this == JenisPerhitungan.zakatMaal;
  }

  bool get inputUtamaBolehDesimal {
    return this == JenisPerhitungan.zakatEmas;
  }

  IconData get ikon {
    switch (this) {
      case JenisPerhitungan.zakatPenghasilan:
        return Icons.account_balance_wallet_outlined;
      case JenisPerhitungan.zakatEmas:
        return Icons.workspace_premium_outlined;
      case JenisPerhitungan.zakatMaal:
        return Icons.savings_outlined;
      case JenisPerhitungan.fidyah:
        return Icons.restaurant_outlined;
    }
  }
}

class RincianBaris {
  final String label;
  final String nilai;

  const RincianBaris({
    required this.label,
    required this.nilai,
  });
}

class RiwayatItem {
  final String id;
  final JenisPerhitungan jenis;
  final String ringkasanInput;
  final double nominalHasil;
  final String statusKewajiban;
  final bool wajibBayar;
  final DateTime waktu;
  final List<RincianBaris> rincian;

  const RiwayatItem({
    required this.id,
    required this.jenis,
    required this.ringkasanInput,
    required this.nominalHasil,
    required this.statusKewajiban,
    required this.wajibBayar,
    required this.waktu,
    required this.rincian,
  });
}

class HasilKalkulasi {
  final double nominal;
  final String status;
  final bool wajibBayar;
  final String ringkasanInput;
  final List<RincianBaris> rincian;

  const HasilKalkulasi({
    required this.nominal,
    required this.status,
    required this.wajibBayar,
    required this.ringkasanInput,
    required this.rincian,
  });
}

class RiwayatStore {
  static final List<RiwayatItem> items = [];

  static List<RiwayatItem> byFilter(FilterRiwayat filter) {
    final target = filter.jenisTerkait;
    if (target == null) return List.unmodifiable(items);
    return List.unmodifiable(items.where((item) => item.jenis == target));
  }

  static double totalByFilter(FilterRiwayat filter) {
    return byFilter(filter).fold(0.0, (sum, item) => sum + item.nominalHasil);
  }

  static void tambah(RiwayatItem item) {
    items.insert(0, item);
  }

  static void hapus(String id) {
    items.removeWhere((item) => item.id == id);
  }

  static void hapusSemua() {
    items.clear();
  }
}

String formatRupiah(double angka) {
  final bulat = angka.round().abs();
  final teks = bulat.toString();
  final buffer = StringBuffer();

  for (int i = 0; i < teks.length; i++) {
    if (i > 0 && (teks.length - i) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(teks[i]);
  }

  final prefix = angka < 0 ? '-Rp ' : 'Rp ';
  return '$prefix${buffer.toString()}';
}

String formatWaktu(DateTime waktu) {
  final tgl = waktu.day.toString().padLeft(2, '0');
  final bln = waktu.month.toString().padLeft(2, '0');
  final jam = waktu.hour.toString().padLeft(2, '0');
  final mnt = waktu.minute.toString().padLeft(2, '0');
  return '$tgl/$bln/${waktu.year} $jam:$mnt';
}

String formatGram(double gram) {
  if (gram == gram.roundToDouble()) {
    return '${gram.toInt()} gr';
  }
  return '${gram.toStringAsFixed(2)} gr';
}

HasilKalkulasi hitungZakat({
  required JenisPerhitungan jenis,
  required double nilaiUtama,
  required double nilaiKedua,
  double nilaiKetiga = 0,
  bool terpenuhiHaul = true,
}) {
  const double nishabGram = 85.0;
  const double tarif = 0.025;

  switch (jenis) {
    case JenisPerhitungan.zakatPenghasilan:
      final nishabBulanan = (nishabGram * nilaiKedua) / 12;
      final wajib = nilaiUtama >= nishabBulanan;
      final nominal = wajib ? nilaiUtama * tarif : 0.0;
      return HasilKalkulasi(
        nominal: nominal,
        wajibBayar: wajib,
        status: wajib
            ? 'Wajib Zakat (Mencapai nishab bulanan)'
            : 'Belum Wajib Zakat (Di bawah nishab bulanan)',
        ringkasanInput:
            'Penghasilan ${formatRupiah(nilaiUtama)} | Emas ${formatRupiah(nilaiKedua)}/gr',
        rincian: [
          RincianBaris(
            label: 'Penghasilan Bulanan',
            nilai: formatRupiah(nilaiUtama),
          ),
          RincianBaris(
            label: 'Nishab Bulanan (85 gr / 12)',
            nilai: formatRupiah(nishabBulanan),
          ),
          RincianBaris(
            label: 'Tarif Zakat',
            nilai: '2,5%',
          ),
        ],
      );

    case JenisPerhitungan.zakatEmas:
      final nishabRupiah = nishabGram * nilaiKedua;
      final nilaiEmas = nilaiUtama * nilaiKedua;
      final wajib = nilaiUtama >= nishabGram;
      final nominal = wajib ? nilaiEmas * tarif : 0.0;
      return HasilKalkulasi(
        nominal: nominal,
        wajibBayar: wajib,
        status: wajib
            ? 'Wajib Zakat (Mencapai nishab 85 gram)'
            : 'Belum Wajib Zakat (Kurang dari 85 gram)',
        ringkasanInput:
            'Berat ${formatGram(nilaiUtama)} | Harga ${formatRupiah(nilaiKedua)}/gr',
        rincian: [
          RincianBaris(
            label: 'Berat Emas',
            nilai: formatGram(nilaiUtama),
          ),
          RincianBaris(
            label: 'Nilai Total Emas',
            nilai: formatRupiah(nilaiEmas),
          ),
          RincianBaris(
            label: 'Nishab (85 gram)',
            nilai: formatRupiah(nishabRupiah),
          ),
          RincianBaris(
            label: 'Tarif Zakat',
            nilai: '2,5%',
          ),
        ],
      );

    case JenisPerhitungan.zakatMaal:
      final nishabTahunan = nishabGram * nilaiKedua;
      final hartaBersih = (nilaiUtama - nilaiKetiga).clamp(0.0, double.infinity);
      final cukupNishab = hartaBersih >= nishabTahunan;
      final wajib = cukupNishab && terpenuhiHaul;
      final nominal = wajib ? hartaBersih * tarif : 0.0;

      String statusText;
      if (!terpenuhiHaul) {
        statusText = 'Belum Wajib Zakat (Haul 1 tahun belum terpenuhi)';
      } else if (!cukupNishab) {
        statusText = 'Belum Wajib Zakat (Harta bersih di bawah nishab)';
      } else {
        statusText = 'Wajib Zakat Maal (Nishab & haul terpenuhi)';
      }

      return HasilKalkulasi(
        nominal: nominal,
        wajibBayar: wajib,
        status: statusText,
        ringkasanInput:
            'Bersih ${formatRupiah(hartaBersih)} | Haul ${terpenuhiHaul ? "Ya" : "Tidak"}',
        rincian: [
          RincianBaris(
            label: 'Total Harta / Tabungan',
            nilai: formatRupiah(nilaiUtama),
          ),
          RincianBaris(
            label: 'Utang Jatuh Tempo',
            nilai: formatRupiah(nilaiKetiga),
          ),
          RincianBaris(
            label: 'Harta Bersih',
            nilai: formatRupiah(hartaBersih),
          ),
          RincianBaris(
            label: 'Nishab Tahunan (85 gr)',
            nilai: formatRupiah(nishabTahunan),
          ),
          RincianBaris(
            label: 'Status Haul (1 Tahun)',
            nilai: terpenuhiHaul ? 'Terpenuhi' : 'Belum Terpenuhi',
          ),
          RincianBaris(
            label: 'Tarif Zakat',
            nilai: '2,5%',
          ),
        ],
      );

    case JenisPerhitungan.fidyah:
      final hari = nilaiUtama.round();
      final nominal = hari * nilaiKedua;
      return HasilKalkulasi(
        nominal: nominal,
        wajibBayar: true,
        status: 'Wajib Fidyah ($hari hari)',
        ringkasanInput: '$hari hari x ${formatRupiah(nilaiKedua)}/hari',
        rincian: [
          RincianBaris(
            label: 'Jumlah Hari Puasa',
            nilai: '$hari hari',
          ),
          RincianBaris(
            label: 'Tarif Makan per Hari',
            nilai: formatRupiah(nilaiKedua),
          ),
        ],
      );
  }
}