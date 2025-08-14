import 'package:flutter/material.dart';

class Menu {
  final String nama;
  final String gambar;
  final double harga;

  Menu({required this.nama, required this.gambar, required this.harga});
}

class MenuView extends StatelessWidget {
  final List<Menu> menuList = [
    Menu(nama: 'Nasi Goreng', gambar: 'assets/nasgor.jpg', harga: 10000),
    Menu(nama: 'Mie Ayam', gambar: 'assets/miayam.jpg', harga: 12000),
    Menu(nama: 'Gado-Gado', gambar: 'assets/gadogado.jpg', harga: 10000),
    Menu(nama: 'Soto Ayam', gambar: 'assets/sotoayam.jpg', harga: 14000),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Menu Makanan")),
      body: GridView.builder(
        padding: EdgeInsets.all(8),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // dua kolom
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 0.8,
        ),
        itemCount: menuList.length,
        itemBuilder: (context, index) {
          final menu = menuList[index];
          return Card(
            elevation: 3,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                  child: Image.asset(
                    menu.gambar,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(menu.nama,
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text("Rp ${menu.harga.toStringAsFixed(0)}"),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
