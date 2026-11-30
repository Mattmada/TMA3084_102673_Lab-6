class Room {
  Room({
    required this.name,
    required this.type,
    required this.pricePerNight,
    required this.imagePath,
    required this.shortDescription,
    required this.fullDetails,
    required this.facilities,
    this.isExpanded = false,
  });

  final String name;
  final String type;
  final double pricePerNight;
  final String imagePath;
  final String shortDescription;
  final String fullDetails;
  final List<String> facilities;
  bool isExpanded;
}

List<Room> getSampleRooms() {
  return [
    Room(
      name: 'Standard City Room',
      type: 'Standard',
      pricePerNight: 180,
      imagePath: 'assets/images/standard_room.jpg',
      shortDescription: 'Cozy queen room with city skyline view.',
      fullDetails:
          '28 sqm room with a queen-sized bed, work desk, rain shower, and smart TV. Suitable for solo travelers or couples.',
      facilities: ['Free Wi-Fi', 'Air Conditioning', 'Coffee Maker'],
    ),
    Room(
      name: 'Deluxe Waterfront Room',
      type: 'Deluxe',
      pricePerNight: 320,
      imagePath: 'assets/images/deluxe_room.jpg',
      shortDescription: 'Spacious king room with private balcony.',
      fullDetails:
          '40 sqm room featuring a king-sized bed, waterfront balcony, seating area, and complimentary breakfast buffet.',
      facilities: ['Free Wi-Fi', 'Breakfast Included', 'Balcony', 'Mini Bar'],
    ),
    Room(
      name: 'Executive Family Suite',
      type: 'Suite',
      pricePerNight: 550,
      imagePath: 'assets/images/suite_room.jpg',
      shortDescription: 'Two-bedroom suite for up to 4 guests.',
      fullDetails:
          '68 sqm corner suite with separate living area, bathtub, king and twin beds, plus direct lounge and pool access.',
      facilities: [
        'Free Wi-Fi',
        'Breakfast Included',
        'Free Parking',
        'Swimming Pool Access',
      ],
    ),
  ];
}
