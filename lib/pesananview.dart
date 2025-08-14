import 'package:flutter/material.dart';

class Pesanan {
  final String nama;
  final String gambar;
  final int jumlah;
  final double harga;

  Pesanan({
    required this.nama,
    required this.gambar,
    required this.jumlah,
    required this.harga,
  });
}

class PesananView extends StatelessWidget {
  final List<Pesanan> pesananList = [
    Pesanan(
        nama: 'Nasi Goreng',
        gambar: 'assets/nasgor.jpg',
        jumlah: 2,
        harga: 15000),
    Pesanan(
        nama: 'Mie Ayam', gambar: 'assets/miayam.jpg', jumlah: 1, harga: 12000),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pesanan Anda")),
      body: ListView.builder(
        padding: EdgeInsets.all(8),
        itemCount: pesananList.length,
        itemBuilder: (context, index) {
          final pesanan = pesananList[index];
          return Card(
            elevation: 2,
            margin: EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  pesanan.gambar,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(pesanan.nama),
              subtitle: Text("Jumlah: ${pesanan.jumlah}"),
              trailing: Text(
                  "Rp ${(pesanan.harga * pesanan.jumlah).toStringAsFixed(0)}"),
            ),
          );
        },
      ),
    );
  }
}
