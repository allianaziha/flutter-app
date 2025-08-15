class Payment {
  final int id;
  final int bookingId;
  final String metodePembayaran;
  final String statusPembayaran;
  final double jumlah;

  Payment({
    required this.id,
    required this.bookingId,
    required this.metodePembayaran,
    required this.statusPembayaran,
    required this.jumlah,
  });

  factory Payment.fromJson(Map<String, dynamic> json) => Payment(
        id: json['id'],
        bookingId: json['booking_id'],
        metodePembayaran: json['metode_pembayaran'],
        statusPembayaran: json['status_pembayaran'],
        jumlah: (json['jumlah'] as num).toDouble(),
      );

  Map<String, dynamic> toJson() => {
        'booking_id': bookingId,
        'metode_pembayaran': metodePembayaran,
        'status_pembayaran': statusPembayaran,
        'jumlah': jumlah,
      };
}
