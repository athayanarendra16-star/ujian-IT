import 'package:flutter/material.dart';

enum JenisPerhitungan {
  zakatPenghasilan,
  zakatEmas,
  fidyah,
}

extension JenisPerhitunganExt on JenisPerhitungan {
  String get judul {
    switch (this) {
      case JenisPerhitungan.zakatPenghasilan:
        return 'Zakat Penghasilan';
      case JenisPerhitungan.zakatEmas:
        return 'Zakat Emas';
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
      case JenisPerhitungan.fidyah:
        return 'Contoh: 5';
    }
  }

  String get suffixInputUtama {
    switch (this) {
      case JenisPerhitungan.zakatPenghasilan:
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
        return 'Harga Emas per Gram';
      case JenisPerhitungan.fidyah:
        return 'Tarif Makan per Hari';
    }
  }

  String get hintInputKedua {
    switch (this) {
      case JenisPerhitungan.zakatPenghasilan:
      case JenisPerhitungan.zakatEmas:
        return 'Contoh: 1400000';
      case JenisPerhitungan.fidyah:
        return 'Contoh: 45000';
    }
  }

  String get suffixInputKedua {
    switch (this) {
      case JenisPerhitungan.zakatPenghasilan:
      case JenisPerhitungan.zakatEmas:
        return 'Rp/gr';
      case JenisPerhitungan.fidyah:
        return 'Rp/hari';
    }
  }

  String get nilaiDefaultKedua {
    switch (this) {
      case JenisPerhitungan.zakatPenghasilan:
      case JenisPerhitungan.zakatEmas:
        return '1400000';
      case JenisPerhitungan.fidyah:
        return '45000';
    }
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
      case JenisPerhitungan.fidyah:
        return Icons.restaurant_outlined;
    }
  }
}

class RiwayatItem {
  final String id;
  final JenisPerhitungan jenis;
  final String ringkasanInput;
  final double nominalHasil;
  final String statusKewajiban;
  final bool wajibBayar;
  final DateTime waktu;

  const RiwayatItem({
    required this.id,
    required this.jenis,
    required this.ringkasanInput,
    required this.nominalHasil,
    required this.statusKewajiban,
    required this.wajibBayar,
    required this.waktu,
  });
}

class HasilKalkulasi {
  final double nominal;
  final String status;
  final bool wajibBayar;
  final String ringkasanInput;

  const HasilKalkulasi({
    required this.nominal,
    required this.status,
    required this.wajibBayar,
    required this.ringkasanInput,
  });
}

class RiwayatStore {
  static final List<RiwayatItem> items = [];

  static double get totalNominal {
    return items.fold(0.0, (sum, item) => sum + item.nominalHasil);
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
            ? 'Wajib Zakat (Nishab ${formatRupiah(nishabBulanan)}/bln)'
            : 'Belum Wajib Zakat (Nishab ${formatRupiah(nishabBulanan)}/bln)',
        ringkasanInput:
            'Penghasilan ${formatRupiah(nilaiUtama)} | Emas ${formatRupiah(nilaiKedua)}/gr',
      );

    case JenisPerhitungan.zakatEmas:
      final wajib = nilaiUtama >= nishabGram;
      final nominal = wajib ? (nilaiUtama * nilaiKedua) * tarif : 0.0;
      return HasilKalkulasi(
        nominal: nominal,
        wajibBayar: wajib,
        status: wajib
            ? 'Wajib Zakat (Mencapai nishab 85 gram)'
            : 'Belum Wajib Zakat (Kurang dari 85 gram)',
        ringkasanInput:
            'Berat ${formatGram(nilaiUtama)} | Harga ${formatRupiah(nilaiKedua)}/gr',
      );

    case JenisPerhitungan.fidyah:
      final hari = nilaiUtama.round();
      final nominal = hari * nilaiKedua;
      return HasilKalkulasi(
        nominal: nominal,
        wajibBayar: true,
        status: 'Wajib Fidyah ($hari hari)',
        ringkasanInput: '$hari hari x ${formatRupiah(nilaiKedua)}/hari',
      );
  }
}