void main() {
  int tinggi = 5;

  print("=== SEGITIGA SIKU-SIKU KIRI ===\n");

  for (int i = 1; i <= tinggi; i++) {
    String baris = '';
    for (int j = 1; j <= i; j++) {
      baris += '* ';
    }
    print(baris);
  }
}
