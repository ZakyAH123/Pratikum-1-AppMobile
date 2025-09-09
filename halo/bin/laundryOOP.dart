import 'dart:io';
import 'laundry.dart';

void main() {
  print("=== Mini Laundry OOP ===");
  stdout.write("Masukkan total berat baju (kg): ");
  double berat = double.parse(stdin.readLineSync()!);

  print("\nPilih paket:");
  print("1. Cuci & Setrika (Rp6000/kg)");
  print("2. Cuci saja (Rp4000/kg)");
  print("3. Setrika saja (Rp3000/kg)");
  stdout.write("Masukkan pilihan paket (1/2/3): ");
  int pilihan = int.parse(stdin.readLineSync()!);

  // Membuat objek Laundry
  Laundry laundry = Laundry(berat: berat, paket: pilihan);

  // Cetak hasil
  laundry.cetakStruk();
}
