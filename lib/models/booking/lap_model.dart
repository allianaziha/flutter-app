class Lap {
  final int id;
  final String nama;
  final String alamat;
  final String tipe;
  final int rating;
  final int harga;
  final String deskripsi;
  final String? image;

  Lap({
    required this.id,
    required this.nama,
    required this.alamat,
    required this.tipe,
    required this.rating,
    required this.harga,
    required this.deskripsi,
    this.image,
  });

  factory Lap.fromJson(Map<String, dynamic> json) => Lap(
        id: json['id'],
        nama: json['nama'],
        alamat: json['alamat'],
        tipe: json['tipe'],
        rating: json['rating'],
        harga: json['harga'],
        deskripsi: json['deskripsi'],
        image: json['image'],
      );

  Map<String, dynamic> toJson() => {
        'nama': nama,
        'alamat': alamat,
        'tipe': tipe,
        'rating': rating,
        'harga': harga,
        'deskripsi': deskripsi,
      };
}
