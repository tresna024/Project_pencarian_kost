class Space {
  final int id;
  final String name;
  final String imageUrl;
  final int price;
  final String city;
  final String country;
  final int rating;
  final String address;
  final String phone;
  final String mapUrl;
  final List<String> photos;
  final int numberOfKitchens;
  final int numberOfBedrooms;
  final int numberOfCupboards;

  const Space({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.city,
    required this.country,
    required this.rating,
    required this.address,
    required this.phone,
    required this.mapUrl,
    required this.photos,
    required this.numberOfBedrooms,
    required this.numberOfCupboards,
    required this.numberOfKitchens,
  });

  factory Space.fromJson(Map<String, dynamic> json) {
    return Space(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      city: json['city'] ?? '',
      country: json['country'] ?? '',
      imageUrl: json['image_url'] ?? '',
      price: json['price'] ?? 0,
      rating: json['rating'] ?? 0,
      address: json['address'] ?? '',
      phone: json['phone'] ?? '',
      mapUrl: json['map_url'] ?? '',
      photos: List<String>.from(json['photos'] ?? []),
      numberOfBedrooms: json['number_of_bedrooms'] ?? 0,
      numberOfCupboards: json['number_of_cupboards'] ?? 0,
      numberOfKitchens: json['number_of_kitchens'] ?? 0,
    );
  }
}
