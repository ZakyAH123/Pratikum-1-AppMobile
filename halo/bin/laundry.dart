class Laundry {
  double berat;
  int paket; // 1: Cuci & Setrika, 2: Cuci, 3: Setrika

  Laundry({required this.berat, required this.paket});

  double getHargaPerKg() {
    switch (paket) {
      case 1:
        return 6000;
      case 2:
        return 4000;
      case 3:
        return 3000;
      default:
        return 0;
    }
  }

  String getNamaPaket() {
    switch (paket) {
      case 1:
        return "Cuci & Setrika";
      case 2:
        return "Cuci saja";
      case 3:
        return "Setrika saja";
      default:
        return "Tidak diketahui";
    }
  }

  double hitungTotal() => berat * getHargaPerKg();

  double hitungDiskon() {
    double total = hitungTotal();
    if (total > 100000) return 0.10;
    if (total > 50000) return 0.05;
    return 0;
  }

  double hitungPotongan() => hitungTotal() * hitungDiskon();

  double hitungTotalBayar() => hitungTotal() - hitungPotongan();

  void cetakStruk() {
    print("\n=== Ringkasan Transaksi ===");
    print("Paket       : ${getNamaPaket()}");
    print("Berat       : ${berat.toStringAsFixed(2)} kg");
    print("Harga/kg    : Rp${getHargaPerKg()}");
    print("Total awal  : Rp${hitungTotal()}");
    print("Diskon      : ${hitungDiskon() * 100}% (Rp${hitungPotongan()})");
    print("Total Bayar : Rp${hitungTotalBayar()}");
  }
}
