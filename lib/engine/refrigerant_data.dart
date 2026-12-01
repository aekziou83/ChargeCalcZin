class RefrigerantSpec {
  final String code;
  final String safetyClass;
  final double liquidDensityAt40C; // kg/L عند Tk = 40°C
  final double densitySlopePerC;   // معامل التغير الحراري kg/(L·°C)
  final double avgVaporDensity;    // متوسط كثافة البخار kg/L
  final double defaultSubcoolingK; // التبريد التحتي الموصى به (K)

  const RefrigerantSpec({
    required this.code,
    required this.safetyClass,
    required this.liquidDensityAt40C,
    required this.densitySlopePerC,
    required this.avgVaporDensity,
    this.defaultSubcoolingK = 5.0,
  });

  /// حساب كثافة السائل (kg/L) عند درجة حرارة محددة (°C)
  double liquidDensityAt(double tempC) {
    final calculated = liquidDensityAt40C + (40.0 - tempC) * densitySlopePerC;
    return calculated.clamp(0.30, 1.60);
  }
}

class CopperPipeSize {
  final String labelInch;      // القياس التجاري بالبوصة
  final double innerDiameterMm; // القطر الداخلي التقريبي لأنبوب ACR (مم)

  const CopperPipeSize({
    required this.labelInch,
    required this.innerDiameterMm,
  });
}

class RefrigerantDatabase {
  static const List<RefrigerantSpec> refrigerants = [
    RefrigerantSpec(
      code: 'R404A',
      safetyClass: 'A1',
      liquidDensityAt40C: 0.968,
      densitySlopePerC: 0.00445,
      avgVaporDensity: 0.045,
    ),
    RefrigerantSpec(
      code: 'R134a',
      safetyClass: 'A1',
      liquidDensityAt40C: 1.147,
      densitySlopePerC: 0.00362,
      avgVaporDensity: 0.025,
    ),
    RefrigerantSpec(
      code: 'R410A',
      safetyClass: 'A1',
      liquidDensityAt40C: 0.980,
      densitySlopePerC: 0.00467,
      avgVaporDensity: 0.055,
    ),
    RefrigerantSpec(
      code: 'R32',
      safetyClass: 'A2L',
      liquidDensityAt40C: 0.893,
      densitySlopePerC: 0.00393,
      avgVaporDensity: 0.045,
    ),
    RefrigerantSpec(
      code: 'R22',
      safetyClass: 'A1',
      liquidDensityAt40C: 1.128,
      densitySlopePerC: 0.00382,
      avgVaporDensity: 0.035,
    ),
    RefrigerantSpec(
      code: 'R449A',
      safetyClass: 'A1',
      liquidDensityAt40C: 1.010,
      densitySlopePerC: 0.00444,
      avgVaporDensity: 0.040,
    ),
    RefrigerantSpec(
      code: 'R507A',
      safetyClass: 'A1',
      liquidDensityAt40C: 0.965,
      densitySlopePerC: 0.00451,
      avgVaporDensity: 0.046,
    ),
    RefrigerantSpec(
      code: 'R290',
      safetyClass: 'A3',
      liquidDensityAt40C: 0.467,
      densitySlopePerC: 0.00151,
      avgVaporDensity: 0.018,
    ),
  ];

  static const List<CopperPipeSize> standardPipes = [
    CopperPipeSize(labelInch: '1/4"', innerDiameterMm: 4.83),
    CopperPipeSize(labelInch: '3/8"', innerDiameterMm: 7.90),
    CopperPipeSize(labelInch: '1/2"', innerDiameterMm: 10.92),
    CopperPipeSize(labelInch: '5/8"', innerDiameterMm: 13.84),
    CopperPipeSize(labelInch: '3/4"', innerDiameterMm: 16.92),
    CopperPipeSize(labelInch: '7/8"', innerDiameterMm: 19.94),
    CopperPipeSize(labelInch: '1-1/8"', innerDiameterMm: 26.04),
  ];

  /// معاملات الامتلاء القياسية حسب نوع المبادل
  static const Map<String, double> condenserFillPresets = {
    'air_cooled': 0.35,    // مكثف هوائي قياسي
    'water_cooled': 0.50,  // مكثف مائي
    'microchannel': 0.25,  // مكثف قنوات دقيقة
  };

  static const Map<String, double> evaporatorFillPresets = {
    'dx': 0.25,            // تمدد مباشر DX
    'flooded': 0.70,       // مبخر مغمور
  };

  static RefrigerantSpec? findByCode(String code) {
    for (final r in refrigerants) {
      if (r.code == code) return r;
    }
    return null;
  }
}
