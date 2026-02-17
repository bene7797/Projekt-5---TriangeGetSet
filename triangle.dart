enum Groessenangabe { mm, cm, dm, m, inch, feet }

class Triangle {
  double _width;
  double _height;

  Triangle(this._width, this._height);

  Triangle.mm(double w, double h) : this(w, h);

  Triangle.cm(double w, double h) : this(w * 10, h * 10);

  Triangle.dm(double w, double h) : this(w * 100, h * 100);

  Triangle.m(double w, double h) : this(w * 1000, h * 1000);

  Triangle.inch(double w, double h) : this(w * 25.4, h * 25.4);

  Triangle.feet(double w, double h) : this(w * 304.8, h * 304.8);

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
}
