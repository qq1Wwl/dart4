class Mug {
  int volume = 100;
  
  int drink(int amount) {
    int drank = amount > volume ? volume : amount;
    volume -= drank;
    return drank;
  }
}

class Person {
  String name;
  Person(this.name);
  
  void drinkFrom(Mug mug) {
    int drank = mug.drink(20);
    print('$name выпил $drank мл. Осталось: ${mug.volume} мл');
  }
}

class Wardrobe {
  List<String> shelf = [];
  List<String> drawer = [];
  
  void put(String place, String item) {
    if (place == 'полка') shelf.add(item);
    else if (place == 'ящик') drawer.add(item);
    print('$item помещен на $place');
  }
  
  String? take(String place, String item) {
    List<String> target = place == 'полка' ? shelf : drawer;
    if (target.remove(item)) {
      print('$item забран с $place');
      return item;
    }
    return null;
  }
}

class Plate {
  double weight;
  Plate(this.weight);
}

class Barbell {
  double maxWeight;
  List<Plate> left = [];
  List<Plate> right = [];
  
  Barbell(this.maxWeight);
  
  double get totalWeight => 
      (left.fold(0.0, (s, p) => s + p.weight) + 
       right.fold(0.0, (s, p) => s + p.weight));
  
  bool addPlate(Plate plate, String side) {
    if (totalWeight + plate.weight > maxWeight) {
      print('Перегруз! Максимум: $maxWeight кг');
      return false;
    }
    side == 'left' ? left.add(plate) : right.add(plate);
    print('Блин ${plate.weight} кг добавлен. Вес: $totalWeight кг');
    return true;
  }
}

class MoneyConverter {
  static const rates = {'USD': 1.0, 'EUR': 0.92, 'RUB': 90.0};
  
  static double convert(double amount, String from, String to) {
    double inUSD = amount / rates[from]!;
    return inUSD * rates[to]!;
  }
}

class Garage<T> {
  List<T> _items = [];
  
  void park(T item) => _items.add(item);
  T? take(int index) => index < _items.length ? _items.removeAt(index) : null;
  void showAll() => _items.forEach(print);
}

class Vector {
  double x, y;
  Vector(this.x, this.y);
  
  Vector operator +(Vector v) => Vector(x + v.x, y + v.y);
  Vector operator -(Vector v) => Vector(x - v.x, y - v.y);
  Vector operator *(double n) => Vector(x * n, y * n);
  
  @override
  String toString() => '($x, $y)';
}

enum CarState { STOP, MOVE, TURN }

class Car {
  CarState state = CarState.STOP;
  
  void start() {
    state = CarState.MOVE;
    print('Машина едет');
  }
  
  void stop() {
    state = CarState.STOP;
    print('Машина стоит');
  }
  
  void turn() {
    if (state == CarState.MOVE) {
      state = CarState.TURN;
      print('Машина поворачивает');
      state = CarState.MOVE;
    }
  }
}

abstract class Shape {
  double area();
}

class Rectangle extends Shape {
  double w, h;
  Rectangle(this.w, this.h);
  @override double area() => w * h;
}

class Circle extends Shape {
  double r;
  Circle(this.r);
  @override double area() => 3.14 * r * r;
}

class Triangle extends Shape {
  double a, b, c;
  Triangle(this.a, this.b, this.c);
  @override double area() {
    double p = (a + b + c) / 2;
    return (p * (p - a) * (p - b) * (p - c)).abs().sqrt();
  }
}

class NumConverter {
  static String convert(String num, int from, int to) {
    return int.parse(num, radix: from).toRadixString(to).toUpperCase();
  }
}

class ShapeList {
  List<Shape> shapes = [];
  
  void add(Shape s) => shapes.add(s);
  
  Shape? maxArea() {
    if (shapes.isEmpty) return null;
    return shapes.reduce((a, b) => a.area() > b.area() ? a : b);
  }
}

abstract class Tableware {
  String name;
  Tableware(this.name);
}

class Fork extends Tableware {
  Fork() : super('Вилка');
}

class Spoon extends Tableware {
  Spoon() : super('Ложка');
}

class Table {
  List<Tableware> items = [];
  
  void place(Tableware item) {
    items.add(item);
    print('${item.name} на столе');
  }
  
  Tableware? pickUp(String type) {
    int index = items.indexWhere((i) => i.name == type);
    if (index != -1) {
      var item = items.removeAt(index);
      print('${item.name} убрана со стола');
      return item;
    }
    return null;
  }
}

void main() {
  print('\n1. КРУЖКА');
  var mug = Mug();
  var person = Person('Иван');
  person.drinkFrom(mug);
  
  print('\n2. ШКАФ');
  var wardrobe = Wardrobe();
  wardrobe.put('полка', 'Книга');
  wardrobe.take('полка', 'Книга');
  
  print('\n3. ГРИФ');
  var bar = Barbell(100);
  bar.addPlate(Plate(20), 'left');
  bar.addPlate(Plate(20), 'right');
  
  print('\n4. ВАЛЮТА');
  print('100 RUB = ${MoneyConverter.convert(100, 'RUB', 'USD').toStringAsFixed(2)} USD');
  
  print('\n5. ГАРАЖ');
  var garage = Garage<String>();
  garage.park('Toyota');
  garage.park('BMW');
  garage.showAll();
  
  print('\n6. ВЕКТОР');
  var v1 = Vector(2, 3);
  var v2 = Vector(1, 4);
  print('v1 + v2 = ${v1 + v2}');
  print('v1 * 3 = ${v1 * 3}');
  
  print('\n7. МАШИНА');
  var car = Car();
  car.start();
  car.turn();
  car.stop();
  
  print('\n8. ФИГУРЫ');
  var shapes = ShapeList();
  shapes.add(Rectangle(4, 5));
  shapes.add(Circle(3));
  shapes.add(Triangle(3, 4, 5));
  print('Макс. площадь: ${shapes.maxArea()?.area().toStringAsFixed(2)}');
  
  print('\n9. СЧИСЛЕНИЯ');
  print('FF(16) в 2: ${NumConverter.convert('FF', 16, 2)}');
  print('42(10) в 16: ${NumConverter.convert('42', 10, 16)}');
  
  print('\n11. СТОЛ');
  var table = Table();
  table.place(Fork());
  table.place(Spoon());
  table.pickUp('Вилка');
}

extension on num {
  double sqrt() => this < 0 ? 0 : _sqrt(this.toDouble());
  double _sqrt(double x) {
    double guess = x;
    for (int i = 0; i < 10; i++) {
      guess = (guess + x / guess) / 2;
    }
    return guess;
  }
}