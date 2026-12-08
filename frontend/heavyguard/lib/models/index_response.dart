// class IndexResponse {
//   final double hpi;
//   final double hmpi;
//   final double hei;
//   final double wqi;
//   final String waterQuality;
//   final String riskLevel;

//   IndexResponse({
//     required this.hpi,
//     required this.hmpi,
//     required this.hei,
//     required this.wqi,
//     required this.waterQuality,
//     required this.riskLevel,
//   });

//   factory IndexResponse.fromJson(Map<String, dynamic> json) {
//     return IndexResponse(
//       hpi: (json['hpi'] as num).toDouble(),
//       hmpi: (json['hmpi'] as num).toDouble(),
//       hei: (json['hei'] as num).toDouble(),
//       wqi: (json['wqi'] as num).toDouble(),
//       waterQuality: json['waterQuality'],
//       riskLevel: json['riskLevel'],
//     );
//   }
// }

class IndexResponse {
  final double hpi;
  final double hmpi;
  final double hei;
  final double wqi;

  final String waterQuality;
  final String riskLevel;
  final String selectedStandard;

  final List<MetalResult> metalResults;
  final List<String> recommendations;

  IndexResponse({
    required this.hpi,
    required this.hmpi,
    required this.hei,
    required this.wqi,
    required this.waterQuality,
    required this.riskLevel,
    required this.selectedStandard,
    required this.metalResults,
    required this.recommendations,
  });

  factory IndexResponse.fromJson(Map<String, dynamic> json) {
    return IndexResponse(
      hpi: (json['hpi'] ?? 0).toDouble(),
      hmpi: (json['hmpi'] ?? 0).toDouble(),
      hei: (json['hei'] ?? 0).toDouble(),
      wqi: (json['wqi'] ?? 0).toDouble(),

      waterQuality:
          json['waterQuality'] ?? 'Unknown',

      riskLevel:
          json['riskLevel'] ?? 'Unknown',

      selectedStandard:
          json['selectedStandard'] ?? 'BIS',

      metalResults:
          (json['metalResults'] as List<dynamic>? ?? [])
              .map(
                (item) => MetalResult.fromJson(
                  item as Map<String, dynamic>,
                ),
              )
              .toList(),

      recommendations:
          (json['recommendations'] as List<dynamic>? ?? [])
              .map(
                (item) => item.toString(),
              )
              .toList(),
    );
  }
}

class MetalResult {
  final String metal;
  final String symbol;
  final double measuredValue;
  final double permissibleLimit;
  final String unit;
  final bool exceeded;
  final double exceedanceRatio;
  final String status;

  MetalResult({
    required this.metal,
    required this.symbol,
    required this.measuredValue,
    required this.permissibleLimit,
    required this.unit,
    required this.exceeded,
    required this.exceedanceRatio,
    required this.status,
  });

  factory MetalResult.fromJson(
      Map<String, dynamic> json) {
    return MetalResult(
      metal: json['metal'] ?? '',
      symbol: json['symbol'] ?? '',
      measuredValue:
          (json['measuredValue'] ?? 0).toDouble(),
      permissibleLimit:
          (json['permissibleLimit'] ?? 0).toDouble(),
      unit: json['unit'] ?? 'mg/L',
      exceeded:
          json['exceeded'] ?? false,
      exceedanceRatio:
          (json['exceedanceRatio'] ?? 0).toDouble(),
      status:
          json['status'] ?? '',
    );
  }
}