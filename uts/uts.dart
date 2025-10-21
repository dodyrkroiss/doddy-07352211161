import 'dart:math';

// Kelas Abstrak Transportasi
abstract class Transportasi {
  String id;
  String nama;
  double _tarifDasar;
  int kapasitas;

  Transportasi(this.id, this.nama, this._tarifDasar, this.kapasitas);

  // Getter untuk _tarifDasar (Encapsulation)
  double get tarifDasar => _tarifDasar;

  // Method abstrak untuk menghitung biaya perjalanan (Polymorphism)
  double hitungTarif(int jumlahPenumpang);

  // Method untuk menampilkan informasi transportasi
  void tampilInfo() {
    print('ID: $id');
    print('Nama: $nama');
    print('Tarif Dasar: Rp ${_tarifDasar.toStringAsFixed(0)}/hari');
    print('Kapasitas: $kapasitas penumpang');
  }
}

// Kelas Turunan Mobil Ekonomi
class MobilEkonomi extends Transportasi {
  double jarakTempuh;
  bool adaAC;

  MobilEkonomi(
    String id,
    String nama,
    double tarifDasar,
    int kapasitas,
    this.jarakTempuh,
    this.adaAC,
  ) : super(id, nama, tarifDasar, kapasitas);

  @override
  double hitungTarif(int jumlahPenumpang) {
    if (jumlahPenumpang > kapasitas) {
      throw ArgumentError('Jumlah penumpang melebihi kapasitas');
    }
    double tarif = tarifDasar * jumlahPenumpang;
    if (adaAC) tarif += 50000; // Tambahan biaya AC
    return tarif;
  }

  @override
  void tampilInfo() {
    super.tampilInfo();
    print('Jenis: Mobil Ekonomi');
    print('Jarak Tempuh: $jarakTempuh km');
    print('AC: ${adaAC ? "Tersedia" : "Tidak Tersedia"}');
  }
}

// Kelas Turunan Mobil SUV
class MobilSUV extends Transportasi {
  int kapasitasBagasi;
  bool fourWheelDrive;

  MobilSUV(
    String id,
    String nama,
    double tarifDasar,
    int kapasitas,
    this.kapasitasBagasi,
    this.fourWheelDrive,
  ) : super(id, nama, tarifDasar, kapasitas);

  @override
  double hitungTarif(int jumlahPenumpang) {
    if (jumlahPenumpang > kapasitas) {
      throw ArgumentError('Jumlah penumpang melebihi kapasitas');
    }
    double tarif = tarifDasar * jumlahPenumpang * 1.3; // SUV lebih mahal
    if (fourWheelDrive) tarif += 100000; // Tambahan untuk 4WD
    return tarif;
  }

  @override
  void tampilInfo() {
    super.tampilInfo();
    print('Jenis: Mobil SUV');
    print('Kapasitas Bagasi: $kapasitasBagasi liter');
    print('4 Wheel Drive: ${fourWheelDrive ? "Ya" : "Tidak"}');
  }
}

// Kelas Turunan Mobil Luxury
class MobilLuxury extends Transportasi {
  String jenisMesin;
  bool adaSopir;

  MobilLuxury(
    String id,
    String nama,
    double tarifDasar,
    int kapasitas,
    this.jenisMesin,
    this.adaSopir,
  ) : super(id, nama, tarifDasar, kapasitas);

  @override
  double hitungTarif(int jumlahPenumpang) {
    if (jumlahPenumpang > kapasitas) {
      throw ArgumentError('Jumlah penumpang melebihi kapasitas');
    }
    double tarif = tarifDasar * jumlahPenumpang * 2.0; // Luxury lebih mahal
    if (adaSopir) tarif += 200000; // Tambahan biaya sopir
    return tarif;
  }

  @override
  void tampilInfo() {
    super.tampilInfo();
    print('Jenis: Mobil Luxury');
    print('Jenis Mesin: $jenisMesin');
    print('Sopir: ${adaSopir ? "Tersedia" : "Tidak Tersedia"}');
  }
}

// Kelas Pemesanan
class Pemesanan {
  String idPemesanan;
  String namaPelanggan;
  Transportasi transportasi;
  int jumlahPenumpang;
  double totalTarif;
  DateTime tanggalPemesanan;

  Pemesanan(
    this.idPemesanan,
    this.namaPelanggan,
    this.transportasi,
    this.jumlahPenumpang,
    this.totalTarif,
    this.tanggalPemesanan,
  );

  // Method untuk mencetak struk
  void cetakStruk() {
    print('\n' + '=' * 50);
    print('           STRUK PEMESANAN MOBIL');
    print('=' * 50);
    print('ID Pemesanan: $idPemesanan');
    print('Nama Pelanggan: $namaPelanggan');
    print('Tanggal: ${tanggalPemesanan.toString()}');
    print('---');
    print('Detail Kendaraan:');
    transportasi.tampilInfo();
    print('----');
    print('Jumlah Penumpang: $jumlahPenumpang');
    print('Total Tarif: Rp ${totalTarif.toStringAsFixed(0)}');
    print('=' * 50);
  }

  // Method untuk mengubah data menjadi Map
  Map<String, dynamic> toMap() {
    return {
      'idPemesanan': idPemesanan,
      'namaPelanggan': namaPelanggan,
      'transportasi': transportasi.nama,
      'jenisTransportasi': transportasi.runtimeType.toString(),
      'jumlahPenumpang': jumlahPenumpang,
      'totalTarif': totalTarif,
      'tanggalPemesanan': tanggalPemesanan.toString(),
    };
  }
}

// Fungsi Global untuk membuat pemesanan
Pemesanan buatPemesanan(Transportasi t, String nama, int jumlahPenumpang) {
  double totalTarif = t.hitungTarif(jumlahPenumpang);
  String idPemesanan =
      'PM${Random().nextInt(10000).toString().padLeft(4, '0')}';

  return Pemesanan(
    idPemesanan,
    nama,
    t,
    jumlahPenumpang,
    totalTarif,
    DateTime.now(),
  );
}

// Fungsi Global untuk menampilkan semua pemesanan
void tampilSemuaPemesanan(List<Pemesanan> daftar) {
  if (daftar.isEmpty) {
    print('\nBelum ada pemesanan.');
    return;
  }

  print('\n' + '=' * 60);
  print('           DAFTAR SEMUA PEMESANAN');
  print('=' * 60);

  for (int i = 0; i < daftar.length; i++) {
    print('Pemesanan ${i + 1}:');
    var pemesanan = daftar[i].toMap();
    pemesanan.forEach((key, value) {
      print('  $key: $value');
    });
    print('-' * 40);
  }
}

// Fungsi Main
void main() {
  print('=== SISTEM PEMESANAN SEWA MOBIL ===\n');

  // Membuat beberapa objek transportasi (mobil)
  var mobil1 = MobilEkonomi('ME001', 'Toyota Avanza', 150000, 7, 50000, true);

  var mobil2 = MobilSUV('MS002', 'Toyota Fortuner', 300000, 8, 800, true);

  var mobil3 = MobilLuxury(
    'ML003',
    'Mercedes-Benz S-Class',
    500000,
    4,
    'V8',
    true,
  );

  // Menampilkan informasi kendaraan
  print('Daftar Kendaraan Tersedia:');
  print('\n1. Mobil Ekonomi:');
  mobil1.tampilInfo();

  print('\n2. Mobil SUV:');
  mobil2.tampilInfo();

  print('\n3. Mobil Luxury:');
  mobil3.tampilInfo();

  // Membuat beberapa pemesanan
  List<Pemesanan> daftarPemesanan = [];

  try {
    // Pemesanan 1
    var pesanan1 = buatPemesanan(mobil1, 'Budi Santoso', 4);
    daftarPemesanan.add(pesanan1);
    pesanan1.cetakStruk();

    // Pemesanan 2
    var pesanan2 = buatPemesanan(mobil2, 'Sari Dewi', 6);
    daftarPemesanan.add(pesanan2);
    pesanan2.cetakStruk();

    // Pemesanan 3
    var pesanan3 = buatPemesanan(mobil3, 'Ahmad Wijaya', 3);
    daftarPemesanan.add(pesanan3);
    pesanan3.cetakStruk();
  } catch (e) {
    print('Error dalam pemesanan: $e');
  }

  // Menampilkan semua pemesanan dalam format ringkas
  tampilSemuaPemesanan(daftarPemesanan);

  // Demonstrasi polymorphism
  print('\n=== DEMONSTRASI POLYMORPHISM ===');
  List<Transportasi> semuaMobil = [mobil1, mobil2, mobil3];

  for (var mobil in semuaMobil) {
    print('\nPerhitungan tarif untuk ${mobil.nama}:');
    print(
      'Tarif untuk 2 penumpang: Rp ${mobil.hitungTarif(2).toStringAsFixed(0)}',
    );
    print(
      'Tarif untuk 4 penumpang: Rp ${mobil.hitungTarif(4).toStringAsFixed(0)}',
    );
  }
}
