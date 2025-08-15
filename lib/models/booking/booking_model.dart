class Booking {
  final int id;
  final int userId;
  final int lapId;
  final String tanggalPesanan;
  final int jamMain;
  final int totalHarga;
  final String status;

  var lap;

  Booking({
    required this.id,
    required this.userId,
    required this.lapId,
    required this.tanggalPesanan,
    required this.jamMain,
    required this.totalHarga,
    required this.status,
  });

  factory Booking.fromJson(Map<String, dynamic> json) => Booking(
        id: json['id'],
        userId: json['user_id'],
        lapId: json['lap_id'],
        tanggalPesanan: json['tanggal_pesanan'],
        jamMain: json['jam_main'],
        totalHarga: json['total_harga'],
        status: json['status'],
      );

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'lap_id': lapId,
        'tanggal_pesanan': tanggalPesanan,
        'jam_main': jamMain,
        'total_harga': totalHarga,
        'status': status,
      };
}
