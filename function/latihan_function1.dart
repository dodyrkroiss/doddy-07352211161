void main() {
  perkenalanDiri("Alice");
  perkenalanDiri("Bob", 25);
  perkenalanDiri("Charlie", 30, "Programmer");

  hitungLuas(10, 5);
  hitungLuas(10); // menggunakan default value
}

// Optional positional parameters
void perkenalanDiri(String nama, [int? usia, String? pekerjaan]) {
  print("Nama: $nama");
  if (usia != null) print("Usia: $usia tahun");
  if (pekerjaan != null) print("Pekerjaan: $pekerjaan");
  print("---");
}

// Optional parameters dengan default value
double hitungLuas(double panjang, [double lebar = 1.0]) {
  double luas = panjang * lebar;
  print("Luas persegi panjang: $panjang x $lebar = $luas");
  return luas;
}
