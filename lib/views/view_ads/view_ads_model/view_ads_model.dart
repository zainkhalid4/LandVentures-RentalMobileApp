class ViewAdsModel {
  final List<String> images;
  final String priceRange;
  final String locationText;
  final String rentText;
  final String rooms;
  final String bath;
  final String areaSize;final String? description;

  ViewAdsModel({
    required this.images,
    required this.priceRange,
    required this.locationText,
    required this.rentText,
    required this.rooms,
    required this.bath,
    required this.areaSize,this.description,
  });
}
