class Laptop {
  String id;
  String nama;
  int harga;
  int stok;
  String foto;

  Laptop({
    required this.id,
    required this.nama,
    required this.harga,
    required this.stok,
    required this.foto,
  });

  factory Laptop.fromJson(Map<String, dynamic> json) => Laptop(
    id: json['kd_laptop'] ?? '',
    nama: json['nama'] ?? '',
    harga: int.tryParse(json['harga'].toString()) ?? 0,
    stok: int.tryParse(json['stok'].toString()) ?? 0,
    foto: json['foto'] ?? '',
  );

  Map<String, String> toForm() => {
    'kd_laptop': id,
    'nama': nama,
    'harga': harga.toString(),
    'stok': stok.toString(),
    'foto': foto,
  };
}
