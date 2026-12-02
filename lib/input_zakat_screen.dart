import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'models_zakat.dart';

class InputZakatScreen extends StatefulWidget {
  final JenisPerhitungan jenis;

  const InputZakatScreen({super.key, required this.jenis});

  @override
  State<InputZakatScreen> createState() => _InputZakatScreenState();
}

class _InputZakatScreenState extends State<InputZakatScreen> {
  final _formKey = GlobalKey<FormState>();
  final _utamaController = TextEditingController();
  final _keduaController = TextEditingController();
  final _ketigaController = TextEditingController(text: '0');

  bool _terpenuhiHaul = true;
  HasilKalkulasi? _hasil;

  @override
  void initState() {
    super.initState();
    _keduaController.text = widget.jenis.nilaiDefaultKedua;
  }

  @override
  void dispose() {
    _utamaController.dispose();
    _keduaController.dispose();
    _ketigaController.dispose();
    super.dispose();
  }

  double? _parseAngka(String? teks) {
    if (teks == null) return null;
    return double.tryParse(teks.trim().replaceAll(',', '.'));
  }

  String? _validasiUtama(String? value) {
    if (value == null || value.trim().isEmpty) {
      return '${widget.jenis.labelInputUtama} wajib diisi';
    }
    final angka = _parseAngka(value);
    if (angka == null || angka.isNaN || angka.isInfinite) {
      return 'Masukkan angka yang valid';
    }
    if (angka <= 0) {
      return '${widget.jenis.labelInputUtama} harus lebih dari 0';
    }
    if (widget.jenis == JenisPerhitungan.fidyah && angka % 1 != 0) {
      return 'Jumlah hari harus berupa bilangan bulat';
    }
    return null;
  }

  String? _validasiKedua(String? value) {
    if (value == null || value.trim().isEmpty) {
      return '${widget.jenis.labelInputKedua} wajib diisi';
    }
    final angka = _parseAngka(value);
    if (angka == null || angka.isNaN || angka.isInfinite) {
      return 'Masukkan angka yang valid';
    }
    if (angka <= 0) {
      return '${widget.jenis.labelInputKedua} harus lebih dari 0';
    }
    return null;
  }

  String? _validasiKetiga(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Utang jatuh tempo wajib diisi (0 jika tidak ada)';
    }
    final angka = _parseAngka(value);
    if (angka == null || angka.isNaN || angka.isInfinite) {
      return 'Masukkan angka yang valid';
    }
    if (angka < 0) {
      return 'Utang jatuh tempo tidak boleh negatif';
    }
    return null;
  }

  void _hitungDanSimpan() {
    FocusScope.of(context).unfocus();
    final valid = _formKey.currentState?.validate() ?? false;
    if (!valid) return;

    final nilaiUtama = _parseAngka(_utamaController.text)!;
    final nilaiKedua = _parseAngka(_keduaController.text)!;
    final nilaiKetiga = widget.jenis.pakaiInputKetiga
        ? (_parseAngka(_ketigaController.text) ?? 0.0)
        : 0.0;

    final hasil = hitungZakat(
      jenis: widget.jenis,
      nilaiUtama: nilaiUtama,
      nilaiKedua: nilaiKedua,
      nilaiKetiga: nilaiKetiga,
      terpenuhiHaul: _terpenuhiHaul,
    );

    RiwayatStore.tambah(
      RiwayatItem(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        jenis: widget.jenis,
        ringkasanInput: hasil.ringkasanInput,
        nominalHasil: hasil.nominal,
        statusKewajiban: hasil.status,
        wajibBayar: hasil.wajibBayar,
        waktu: DateTime.now(),
        rincian: hasil.rincian,
      ),
    );

    setState(() {
      _hasil = hasil;
    });
  }

  void _reset() {
    FocusScope.of(context).unfocus();
    _utamaController.clear();
    _keduaController.text = widget.jenis.nilaiDefaultKedua;
    _ketigaController.text = '0';
    _formKey.currentState?.reset();
    setState(() {
      _terpenuhiHaul = true;
      _hasil = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bolehDesimal = widget.jenis.inputUtamaBolehDesimal;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.jenis.judul),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  widget.jenis.deskripsi,
                  style: const TextStyle(fontSize: 13),
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _utamaController,
                keyboardType: TextInputType.numberWithOptions(decimal: bolehDesimal),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                    bolehDesimal ? RegExp(r'[0-9.,]') : RegExp(r'[0-9]'),
                  ),
                ],
                decoration: InputDecoration(
                  labelText: widget.jenis.labelInputUtama,
                  hintText: widget.jenis.hintInputUtama,
                  suffixText: widget.jenis.suffixInputUtama,
                ),
                validator: _validasiUtama,
              ),
              if (widget.jenis.pakaiInputKetiga) ...[
                const SizedBox(height: 16),
                TextFormField(
                  controller: _ketigaController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Utang Jatuh Tempo',
                    hintText: 'Contoh: 0',
                    suffixText: 'Rp',
                  ),
                  validator: _validasiKetiga,
                ),
              ],
              const SizedBox(height: 16),
              TextFormField(
                controller: _keduaController,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                decoration: InputDecoration(
                  labelText: widget.jenis.labelInputKedua,
                  hintText: widget.jenis.hintInputKedua,
                  suffixText: widget.jenis.suffixInputKedua,
                ),
                validator: _validasiKedua,
              ),
              if (widget.jenis.pakaiSwitchHaul) ...[
                const SizedBox(height: 14),
                Container(
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: colorScheme.outlineVariant),
                  ),
                  child: SwitchListTile(
                    title: const Text(
                      'Sudah Mencapai Haul (1 Tahun)',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                    subtitle: const Text(
                      'Kepemilikan harta telah bertahan selama 1 tahun hijriah.',
                      style: TextStyle(fontSize: 11),
                    ),
                    value: _terpenuhiHaul,
                    onChanged: (val) {
                      setState(() {
                        _terpenuhiHaul = val;
                      });
                    },
                  ),
                ),
              ],
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _reset,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Reset'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: FilledButton(
                      onPressed: _hitungDanSimpan,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Hitung dan Simpan',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
              if (_hasil != null) ...[
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: colorScheme.primary),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Hasil Perhitungan',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        formatRupiah(_hasil!.nominal),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _hasil!.status,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Divider(height: 24),
                      const Text(
                        'Rincian Perhitungan',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ..._hasil!.rincian.map(
                        (baris) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  baris.label,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                baris.nilai,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Tersimpan otomatis ke riwayat.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}