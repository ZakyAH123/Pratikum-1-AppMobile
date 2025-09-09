import 'dart:io';

void main() {
  print("=== Mini Laundry ===");
  stdout.write("Masukkan total berat baju (kg): ");
  double berat = double.parse(stdin.readLineSync()!);

  print("\nPilih paket:");
  print("1. Cuci & Setrika (Rp6000/kg)");
  print("2. Cuci saja (Rp4000/kg)");
  print("3. Setrika saja (Rp3000/kg)");
  stdout.write("Masukkan pilihan paket (1/2/3): ");
  int pilihan = int.parse(stdin.readLineSync()!);

  double hargaPerKg;
  String namaPaket;

  switch (pilihan) {
    case 1:
      hargaPerKg = 6000;
      namaPaket = "Cuci & Setrika";
      break;
    case 2:
      hargaPerKg = 4000;
      namaPaket = "Cuci saja";
      break;
    case 3:
      hargaPerKg = 3000;
      namaPaket = "Setrika saja";
      break;
    default:
      print("Pilihan tidak valid!");
      return;
  }

  double totalHarga = berat * hargaPerKg;
  double diskon = 0;

  if (totalHarga > 100000) {
    diskon = 0.10; // 10%
  } else if (totalHarga > 50000) {
    diskon = 0.05; // 5%
  }

  double potongan = totalHarga * diskon;
  double totalBayar = totalHarga - potongan;

  print("\n=== Ringkasan Transaksi ===");
  print("Paket       : $namaPaket");
  print("Berat       : ${berat.toStringAsFixed(2)} kg");
  print("Harga/kg    : Rp$hargaPerKg");
  print("Total awal  : Rp$totalHarga");
  print("Diskon      : ${diskon * 100}% (Rp$potongan)");
  print("Total Bayar : Rp$totalBayar");
}