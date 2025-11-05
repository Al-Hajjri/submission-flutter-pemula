import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'model/movie_list.dart';

class DetailScreen extends StatelessWidget {
  final Movie movie;

  const DetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (constraints.maxWidth > 800) {
          return DetailWebPage(movie: movie);
        } else {
          return DetailMobilePage(movie: movie);
        }
      },
    );
  }
}

class FavoriteButton extends StatefulWidget {
  const FavoriteButton({super.key});

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: Colors.black54,
      child: IconButton(
        icon: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          color: Colors.white,
        ),
        onPressed: () {
          setState(() {
            isFavorite = !isFavorite;
          });
        },
      ),
    );
  }
}

// Mendefinisikan kelas DetailMobilePage sebagai StatelessWidget, artinya UI-nya tidak akan berubah setelah dibuat (immutable).
class DetailMobilePage extends StatelessWidget {
  // Properti final untuk menyimpan data film yang akan ditampilkan.
  final Movie movie;

  // Konstruktor untuk DetailMobilePage.
  // Menerima objek 'movie' yang wajib diisi (required).
  // 'super.key' meneruskan key ke konstruktor kelas induk.
  const DetailMobilePage({super.key, required this.movie});

  @override // Menandakan bahwa metode ini meng-override metode dari kelas induk (StatelessWidget).
  Widget build(BuildContext context) {
    // Metode build dipanggil oleh Flutter untuk membangun UI widget ini.
    // 'context' menyediakan informasi tentang lokasi widget dalam pohon widget.
    return Scaffold(
      // Menyediakan struktur dasar untuk halaman Material Design (seperti AppBar, body, dll.).
      body: SafeArea(
        // Memastikan konten tidak tumpang tindih dengan area sistem (seperti status bar atau notch).
        child: SingleChildScrollView(
          // Memungkinkan konten untuk di-scroll jika melebihi tinggi layar.
          child: Column(
            // Menyusun widget anak secara vertikal.
            crossAxisAlignment: CrossAxisAlignment
                .stretch, // Membuat anak-anak Column mengisi lebar horizontal yang tersedia.
            children: <Widget>[
              // Daftar widget anak yang akan ditampilkan di dalam Column.
              Stack(
                // Menumpuk widget di atas satu sama lain. Berguna untuk overlay.
                children: [
                  SizedBox(
                    // Widget untuk memberikan ukuran tertentu pada anaknya.
                    height: 400, // Mengatur tinggi SizedBox menjadi 400.
                    width: double
                        .infinity, // Mengatur lebar SizedBox agar mengisi seluruh lebar yang tersedia.
                    child: Image.asset(
                      movie.posterAsset,
                      fit: BoxFit.fill,
                    ), // Menampilkan gambar poster film dari aset.
                    // 'BoxFit.fill' mengisi seluruh ruang, mungkin mengubah rasio aspek.
                  ),
                  Padding(
                    // Memberikan padding di sekitar tombol kembali dan favorit.
                    padding: const EdgeInsets.all(
                      16.0,
                    ), // Padding sebesar 16.0 di semua sisi.
                    child: Row(
                      // Menyusun widget anak secara horizontal.
                      mainAxisAlignment: MainAxisAlignment
                          .spaceBetween, // Menyebarkan ruang kosong secara merata di antara anak-anak.
                      children: [
                        CircleAvatar(
                          // Menampilkan widget berbentuk lingkaran, biasanya untuk avatar atau ikon.
                          backgroundColor: Colors
                              .black54, // Mengatur warna latar belakang avatar menjadi hitam semi-transparan.
                          child: IconButton(
                            // Tombol dengan ikon.
                            icon: const Icon(
                              // Ikon panah kembali.
                              Icons.arrow_back,
                              color: Colors.white, // Warna ikon menjadi putih.
                            ),
                            onPressed: () {
                              // Fungsi yang dieksekusi saat tombol ditekan.
                              Navigator.pop(
                                context,
                              ); // Menghapus (pop) route saat ini dari tumpukan navigasi, kembali ke layar sebelumnya.
                            },
                          ),
                        ),
                        const FavoriteButton(), // Menampilkan widget FavoriteButton (diasumsikan ini adalah widget kustom).
                      ],
                    ),
                  ),
                ],
              ),
              Container(
                // Widget generik untuk styling, padding, margin, dll.
                margin: const EdgeInsets.only(
                  top: 16.0,
                ), // Memberikan margin atas sebesar 16.0.
                child: Text(
                  // Menampilkan judul film.
                  movie.title,
                  textAlign: TextAlign.center, // Menyelaraskan teks ke tengah.
                  style: const TextStyle(
                    // Mengatur gaya teks.
                    fontSize: 24.0, // Ukuran font 24.0.
                    fontWeight: FontWeight.bold, // Ketebalan font tebal.
                  ),
                ),
              ),
              Text(
                // Menampilkan genre film.
                movie.genre,
                textAlign: TextAlign.center, // Menyelaraskan teks ke tengah.
                style: const TextStyle(fontSize: 16.0), // Ukuran font 16.0.
              ),
              Container(
                // Widget untuk mengelompokkan informasi rating, durasi, tanggal rilis, dan sutradara.
                margin: const EdgeInsets.only(
                  top: 16.0,
                ), // Margin atas sebesar 16.0.
                child: Row(
                  // Menyusun informasi ini secara horizontal.
                  mainAxisAlignment: MainAxisAlignment
                      .spaceEvenly, // Menyebarkan ruang kosong secara merata di sekitar anak-anak.
                  children: <Widget>[
                    // Daftar kolom untuk setiap informasi.
                    // Kolom untuk Rating
                    Column(
                      children: <Widget>[
                        const Icon(Icons.star), // Ikon bintang.
                        const SizedBox(height: 10), // Spasi vertikal.
                        Text(movie.rating.toString()), // Teks rating film.
                      ],
                    ),
                    // Kolom untuk Durasi
                    Column(
                      children: <Widget>[
                        const Icon(Icons.timer), // Ikon timer.
                        const SizedBox(height: 10), // Spasi vertikal.
                        Text(movie.duration), // Teks durasi film.
                      ],
                    ),
                    // Kolom untuk Tanggal Rilis
                    Column(
                      children: <Widget>[
                        const Icon(Icons.calendar_month), // Ikon kalender.
                        const SizedBox(height: 10), // Spasi vertikal.
                        Text(movie.releaseDate), // Teks tanggal rilis film.
                      ],
                    ),
                    // Kolom untuk Sutradara
                    Column(
                      children: <Widget>[
                        const Icon(
                          Icons.movie_filter,
                        ), // Ikon filter film (mungkin untuk sutradara).
                        const SizedBox(height: 10), // Spasi vertikal.
                        Text(movie.director), // Teks nama sutradara.
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                // Widget untuk menampilkan deskripsi film.
                padding: const EdgeInsets.all(
                  16.0,
                ), // Padding di sekitar teks deskripsi.
                child: Text(
                  // Menampilkan deskripsi film.
                  movie.description,
                  textAlign: TextAlign.center, // Menyelaraskan teks ke tengah.
                  style: const TextStyle(fontSize: 16.0), // Ukuran font 16.0.
                ),
              ),
              Center(
                // Menyelaraskan widget anaknya (SizedBox) ke tengah secara horizontal.
                child: SizedBox(
                  // Memberikan ukuran tetap pada ListView.
                  height: 150, // Tinggi ListView untuk daftar pemain.
                  child: ListView(
                    // Widget untuk menampilkan daftar item yang dapat di-scroll.
                    scrollDirection: Axis
                        .horizontal, // Mengatur arah scroll menjadi horizontal.
                    children: // Daftar widget anak yang akan ditampilkan di dalam ListView.
                    movie.cast.map((castMember) {
                      // Mengubah setiap item dalam 'movie.cast' menjadi widget.
                      // 'castMember' diasumsikan adalah Map<String, String>.
                      return Padding(
                        // Memberikan padding di sekitar setiap item pemain.
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          // Menyusun foto dan nama pemain secara vertikal.
                          children: [
                            CircleAvatar(
                              // Menampilkan foto pemain dalam bentuk lingkaran.
                              radius: 40, // Radius avatar.
                              backgroundImage: NetworkImage(
                                castMember['photo']!,
                              ), // Mengambil URL foto dari 'castMember' dan menampilkannya.
                              // Tanda seru (!) adalah null assertion operator.
                            ),
                            const SizedBox(height: 8), // Spasi vertikal.
                            Text(
                              castMember['name']!,
                            ), // Menampilkan nama pemain.
                          ],
                        ),
                      );
                    }).toList(), // Mengubah hasil map menjadi List<Widget>.
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DetailWebPage extends StatefulWidget {
  final Movie movie;

  const DetailWebPage({super.key, required this.movie});

  @override
  _DetailWebPageState createState() => _DetailWebPageState();
}

class _DetailWebPageState extends State<DetailWebPage> {
  final _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: kIsWeb ? null : AppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 64),
        child: Center(
          child: SizedBox(
            width: screenWidth <= 1200 ? 800 : 1200,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SizedBox(height: 32),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(widget.movie.posterAsset),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            height: 170,
                            child: ListView(
                              scrollDirection: Axis.horizontal,
                              children: widget.movie.cast.map((actor) {
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      ClipOval(
                                        child: Image.network(
                                          actor['photo']!,
                                          width: 80,
                                          height: 80,
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                                return Container(
                                                  width: 80,
                                                  height: 80,
                                                  color: Colors.grey,
                                                  child: const Icon(
                                                    Icons.person,
                                                    size: 40,
                                                  ),
                                                );
                                              },
                                        ),
                                      ),

                                      const SizedBox(height: 8),
                                      Text(
                                        actor['name']!,
                                        style: const TextStyle(fontSize: 14),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 32),
                    Expanded(
                      child: Card(
                        elevation: 3,
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: <Widget>[
                              Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              widget.movie.title,
                                              style: const TextStyle(
                                                fontSize: 24,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              widget.movie.genre,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.normal,
                                                color: Colors.grey,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const FavoriteButton(),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: <Widget>[
                                  _buildIconInfo(
                                    Icons.star,
                                    widget.movie.rating.toString(),
                                  ),
                                  _buildIconInfo(
                                    Icons.timer,
                                    widget.movie.duration,
                                  ),
                                  _buildIconInfo(
                                    Icons.calendar_month,
                                    widget.movie.releaseDate,
                                  ),
                                  _buildIconInfo(
                                    Icons.movie_filter,
                                    widget.movie.director,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                widget.movie.description,
                                textAlign: TextAlign.justify,
                                style: const TextStyle(fontSize: 16.0),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIconInfo(IconData icon, String label) {
    return Column(
      children: <Widget>[
        Icon(icon),
        const SizedBox(height: 10),
        Text(label, textAlign: TextAlign.center),
      ],
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
