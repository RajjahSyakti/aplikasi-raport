import 'dart:io';

class Mahasiswa {
  String nama;
  int nim;
  double nilaiAkhir;
  String status;

  Mahasiswa(this.nama, this.nim, this.nilaiAkhir, this.status);
}

List<Mahasiswa> data = [];

void startOption() {
  print("Selamat Datang di Aplikasi Raport");
  print("1. masukan data mahasiswa");
  print("2. cek status");
  print("3. hapus history");
  print("4. update data");
  print("5. keluar");
}

void main() {
  while (true) {
    startOption();
    stdout.write("pilih opsi yang ada di atas! ");
    String opsiStart = stdin.readLineSync()!;

    switch (opsiStart) {
      case "1":
        inputData();
        break;
      case "2":
        cekData();
        break;
      case "3":
        hapusHistory();
        break;
      case "4":
        updateData();
        break;
      case "5":
        print("terima kasih sudah berkunjung");
        exit(0);
    }
  }
}

void inputData() {
  stdout.write("masukan nama kamu: ");
  String nama = stdin.readLineSync()!;

  stdout.write("masukan nim kamu: ");
  int? nim = int.tryParse(stdin.readLineSync()!);

  if (nim == null) {
    print("masukan nim dengan format angka! ");
    return;
  }

  stdout.write("masukan nilai kamu: ");
  double? nilaiAkhir = double.tryParse(stdin.readLineSync()!);

  if (nilaiAkhir == null) {
    print("masukan dengan format angka ya kidz! ");
    return;
  }

  String status = "";
  double kkm = 75.00;
  if (nilaiAkhir >= kkm) {
    status = "lulus";
  } else if (nilaiAkhir < kkm) {
    status = "tidak lulus";
  }

  data.add(Mahasiswa(nama, nim, nilaiAkhir, status));
}

void cekData() {
  print("ini adalah daftar nilai mahasiswa Uniga");
  if (data.isEmpty) {
    print("data tidak temukan!");
  } else {
    for (var item in data) {
      print(
        "nama: ${item.nama} , nim: ${item.nim}, nilai akhir: ${item.nilaiAkhir}, status: ${item.status} ",
      );
    }
  }
}

void hapusHistory() {
  print("history telah dihapus!");
  data.clear();
}

void updateData() {
  stdout.write("masukan nim: ");
  int? nimCari = int.tryParse(stdin.readLineSync()!);

  if (nimCari == null) {
    print("masukan nim dengan benar dan menggunakan format angka");
  }

  bool found = false;
  for (var item in data) {
    if (item.nim == nimCari) {
      stdout.write("masukan nilai terbaru! ");
      item.nilaiAkhir = double.parse(stdin.readLineSync()!);

      double kkm = 75.00;
      item.status = (item.nilaiAkhir >= kkm) ? "lulus" : "tidak lulus";

      found = true;
      stdout.write("apakah kamu mau mengganti namanya juga?");
      String gantiNama = stdin.readLineSync()!;

      if (gantiNama == "ya") {
        stdout.write("masukan nama terbaru: ");
        item.nama = stdin.readLineSync()!;
      }
      break;
    }
  }
  if (!found) {
    print("nim yang kamu cari tidak ada");
  }
}
