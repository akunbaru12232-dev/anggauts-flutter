import 'package:flutter/material.dart';

// ================== MODEL MENU ==================
class Menu {
  final String nama;
  final String gambar;
  final int harga;

  Menu({
    required this.nama,
    required this.gambar,
    required this.harga,
  });
}

// ================== MODEL PESANAN ==================
class Pesanan {
  final Menu menu;
  int jumlah;

  Pesanan({
    required this.menu,
    this.jumlah = 0,
  });

  int get totalHarga => menu.harga * jumlah;
}

// ================== MAIN APP ==================
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final List<Menu> daftarMenu = [
    Menu(nama: 'Nasi Goreng', gambar: 'assets/nasgor.webp', harga: 10000),
    Menu(nama: 'rendang', gambar: 'assets/rendang.jpg', harga: 12000),
    Menu(nama: 'Gado-Gado', gambar: 'assets/gadogado.jpg', harga: 10000),
    Menu(nama: 'Sate Ayam', gambar: 'assets/sate.jpg', harga: 13000),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Pemesanan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.deepOrange),
      home: MenuView(daftarMenu: daftarMenu),
    );
  }
}

// ================== VIEW MENU ==================
class MenuView extends StatefulWidget {
  final List<Menu> daftarMenu;

  MenuView({required this.daftarMenu});

  @override
  _MenuViewState createState() => _MenuViewState();
}

class _MenuViewState extends State<MenuView> {
  List<Pesanan> keranjang = [];

  void tambahPesanan(Menu menu) {
    setState(() {
      final existing = keranjang.firstWhere((p) => p.menu.nama == menu.nama,
          orElse: () => Pesanan(menu: menu, jumlah: 0));
      if (existing.jumlah == 0) {
        keranjang.add(Pesanan(menu: menu, jumlah: 1));
      } else {
        existing.jumlah++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Menu Makanan'),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PesananView(keranjang: keranjang),
                ),
              );
            },
          )
        ],
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(10),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 3 / 4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: widget.daftarMenu.length,
        itemBuilder: (context, index) {
          final menu = widget.daftarMenu[index];
          return Card(
            elevation: 4,
            child: Column(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(4)),
                    child: Image.asset(menu.gambar, fit: BoxFit.cover),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Text(menu.nama,
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('Rp ${menu.harga}'),
                      SizedBox(height: 5),
                      ElevatedButton(
                        onPressed: () => tambahPesanan(menu),
                        child: Text('Tambah'),
                      )
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}

// ================== VIEW PESANAN ==================
class PesananView extends StatelessWidget {
  final List<Pesanan> keranjang;

  PesananView({required this.keranjang});

  int get totalJumlahMenu => keranjang.length;
  int get totalJumlahSemuaMenu =>
      keranjang.fold(0, (sum, item) => sum + item.jumlah);
  int get totalHargaPesanan =>
      keranjang.fold(0, (sum, item) => sum + item.totalHarga);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pesanan')),
      body: keranjang.isEmpty
          ? Center(child: Text('Belum ada pesanan'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: keranjang.length,
                    itemBuilder: (context, index) {
                      final p = keranjang[index];
                      return ListTile(
                        leading: Image.asset(p.menu.gambar,
                            width: 50, height: 50, fit: BoxFit.cover),
                        title: Text(p.menu.nama),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Harga: Rp ${p.menu.harga}'),
                            Text('Jumlah: ${p.jumlah}'),
                            Text('Total: Rp ${p.totalHarga}'),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Divider(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Text('Total Jumlah Menu: $totalJumlahMenu'),
                      Text('Total Semua Item: $totalJumlahSemuaMenu'),
                      Text('Total Harga Pesanan: Rp $totalHargaPesanan'),
                    ],
                  ),
                )
              ],
            ),
    );
  }
}
