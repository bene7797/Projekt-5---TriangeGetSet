import 'triangle.dart';

void main() {
  var t1 = Triangle.mm(10.5, 20.2);
  var t2 = Triangle.cm(1.5, 2.5);
  var t3 = Triangle.dm(0.5, 0.8);
  var t4 = Triangle.m(0.01, 0.02);
  var t5 = Triangle.inch(1.0, 2.0);
  var t6 = Triangle.feet(0.5, 1.0);
  var t7 = Triangle.dynamic(100.0, 50.0, Groessenangabe.mm);

  var all = [t1, t2, t3, t4, t5, t6, t7];

  for (var t in all) {
    print(t);
  }
}
