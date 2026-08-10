class IndexResponse {
  final double hpi;
  final double hmpi;
  final double hei;
  final double wqi;
  final String waterQuality;
  final String riskLevel;

  IndexResponse({
    required this.hpi,
    required this.hmpi,
    required this.hei,
    required this.wqi,
    required this.waterQuality,
    required this.riskLevel,
  });

  factory IndexResponse.fromJson(Map<String, dynamic> json) {
    return IndexResponse(
      hpi: (json['hpi'] as num).toDouble(),
      hmpi: (json['hmpi'] as num).toDouble(),
      hei: (json['hei'] as num).toDouble(),
      wqi: (json['wqi'] as num).toDouble(),
      waterQuality: json['waterQuality'],
      riskLevel: json['riskLevel'],
    );
  }
}