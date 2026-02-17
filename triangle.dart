enum Groessenangabe {
  mm(1.0),
  cm(10.0),
  dm(100.0),
  m(1000.0),
  inch(25.4),
  feet(304.8);

  final double _conversionFactor;
  const Groessenangabe(this._conversionFactor);
  double get factor => _conversionFactor;
}

class Triangle {
  double _width;
  double _height;

  Triangle(this._width, this._height);

  Triangle.mm(double w, double h) : this(w, h);

  Triangle.cm(double w, double h)
    : this(
        w * Groessenangabe.cm._conversionFactor,
        h * Groessenangabe.cm._conversionFactor,
      );

  Triangle.dm(double w, double h)
    : this(
        w * Groessenangabe.dm._conversionFactor,
        h * Groessenangabe.dm._conversionFactor,
      );

  Triangle.m(double w, double h)
    : this(
        w * Groessenangabe.m._conversionFactor,
        h * Groessenangabe.m._conversionFactor,
      );

  Triangle.inch(double w, double h)
    : this(
        w * Groessenangabe.inch._conversionFactor,
        h * Groessenangabe.inch._conversionFactor,
      );

  Triangle.feet(double w, double h)
    : this(
        w * Groessenangabe.feet._conversionFactor,
        h * Groessenangabe.feet._conversionFactor,
      );

  //Reminder an mich: factory lässt mich Entscheidungen treffen, bevor das Objekt existiert
  factory Triangle.dynamic(double w, double h, Groessenangabe g) {
    return switch (g) {
      Groessenangabe.mm => Triangle.mm(w, h),
      Groessenangabe.cm => Triangle.cm(w, h),
      Groessenangabe.dm => Triangle.dm(w, h),
      Groessenangabe.m => Triangle.m(w, h),
      Groessenangabe.inch => Triangle.inch(w, h),
      Groessenangabe.feet => Triangle.feet(w, h),
    };
  }

  double get area => (this._width * this._height) / 2;
  void setHeightInMm(double d) {
    this._height = d;
  }

  @override
  String toString() =>
      'Triangle(w: $_width mm, h: $_height mm, area: $area mm²)';

  // Getter

  double get widthInMm => _width / Groessenangabe.mm._conversionFactor;
  double get heightInMm => _height / Groessenangabe.mm._conversionFactor;

  double get widthInCm => _width / Groessenangabe.cm._conversionFactor;
  double get heightInCm => _height / Groessenangabe.cm._conversionFactor;

  double get widthInMeters => _width / Groessenangabe.m._conversionFactor;
  double get heightInMeters => _height / Groessenangabe.m._conversionFactor;

  double get widthInInch => _width / Groessenangabe.inch._conversionFactor;
  double get heightInInch => _height / Groessenangabe.inch._conversionFactor;

  double get widthInFeet => _width / Groessenangabe.feet._conversionFactor;
  double get heightInFeet => _height / Groessenangabe.feet._conversionFactor;

  // Setter

  set widthInMm(double val) =>
      _width = val * Groessenangabe.mm._conversionFactor;
  set heightInMm(double val) =>
      _height = val * Groessenangabe.mm._conversionFactor;

  set widthInCm(double val) =>
      _width = val * Groessenangabe.cm._conversionFactor;
  set heightInCm(double val) =>
      _height = val * Groessenangabe.cm._conversionFactor;

  set widthInMeters(double val) =>
      _width = val * Groessenangabe.m._conversionFactor;
  set heightInMeters(double val) =>
      _height = val * Groessenangabe.m._conversionFactor;

  set widthInInch(double val) =>
      _width = val * Groessenangabe.inch._conversionFactor;
  set heightInInch(double val) =>
      _height = val * Groessenangabe.inch._conversionFactor;

  set widthInFeet(double val) =>
      _width = val * Groessenangabe.feet._conversionFactor;
  set heightInFeet(double val) =>
      _height = val * Groessenangabe.feet._conversionFactor;
}
