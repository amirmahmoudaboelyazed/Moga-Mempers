class SpriteData {
  final String imageName;
  final double x;
  final double y;
  final double width;
  final double height;

  SpriteData({
    required this.imageName,
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });

  factory SpriteData.fromJson(Map<String, dynamic> json) {
    return SpriteData(
      imageName: json['ImageName'],
      x: (json['X'] as num).toDouble(),
      y: (json['Y'] as num).toDouble(),
      width: (json['Width'] as num).toDouble(),
      height: (json['Height'] as num).toDouble(),
    );
  }
}