// Exercise 4: Intro OOP
// Tạo classes, constructors, inheritance, và method overriding

void main() {
  print('=== CLASS & CONSTRUCTOR ===');

  // Tạo đối tượng với default constructor
  var person1 = Person('Nguyen Van A', 20);
  person1.introduce();

  // Tạo đối tượng với named constructor
  var person2 = Person.withEmail('Tran Thi B', 21, 'b@example.com');
  person2.introduce();

  print('\n=== GETTERS & SETTERS ===');

  var student = Student('Le Van C', 19, 'SV001');
  print('Sinh viên: ${student.name}');
  print('Mã SV: ${student.studentId}');
  print('Thông tin đầy đủ: ${student.fullInfo}'); // Getter

  student.age = 20; // Setter
  print('Tuổi mới: ${student.age}');

  print('\n=== INHERITANCE ===');

  // Lớp con kế thừa từ lớp cha
  var teacher = Teacher('Pham Thi D', 35, 'Toán học');
  teacher.introduce(); // Method từ Person
  teacher.teach(); // Method riêng của Teacher

  print('\n=== METHOD OVERRIDING ===');

  // Override method từ lớp cha
  var employee = Employee('Hoang Van E', 28, 'IT Department');
  employee.introduce(); // Method đã được override

  print('\n=== ABSTRACT CLASS ===');

  // Không thể tạo instance của abstract class
  // var shape = Shape(); // Lỗi!

  var circle = Circle(5.0);
  print('Hình tròn:');
  print('Diện tích: ${circle.area()}');
  print('Chu vi: ${circle.perimeter()}');
  circle.draw();

  var rectangle = Rectangle(4.0, 6.0);
  print('\nHình chữ nhật:');
  print('Diện tích: ${rectangle.area()}');
  print('Chu vi: ${rectangle.perimeter()}');
  rectangle.draw();

  print('\n=== INTERFACE ===');

  var dog = Dog('Buddy');
  dog.eat();
  dog.makeSound();
  dog.sleep();

  var cat = Cat('Kitty');
  cat.eat();
  cat.makeSound();
  cat.sleep();

  print('\n=== MIXIN ===');

  var dolphin = Dolphin('Flipper');
  dolphin.swim();
  dolphin.dive();

  var eagle = Eagle('Sky');
  eagle.fly();
  eagle.soar();

  print('\n=== STATIC MEMBERS ===');

  print('Số lượng tài khoản: ${BankAccount.accountCount}');

  var account1 = BankAccount('ACC001', 1000);
  var account2 = BankAccount('ACC002', 2000);

  print('Số lượng tài khoản: ${BankAccount.accountCount}');

  account1.deposit(500);
  account1.withdraw(200);
  account1.showBalance();

  print('Lãi suất: ${BankAccount.interestRate}%');

  print('\n=== CASCADE NOTATION ===');

  var car = Car('Toyota', 'Camry')
    ..start()
    ..accelerate(60)
    ..brake()
    ..stop();
}

// 1. CLASS Cơ BẢN
class Person {
  // Properties (thuộc tính)
  String name;
  int age;
  String? email; // Nullable property

  // Default constructor
  Person(this.name, this.age);

  // Named constructor
  Person.withEmail(this.name, this.age, this.email);

  // Method
  void introduce() {
    print(
      'Xin chào, tôi là $name, $age tuổi${email != null ? ', Email: $email' : ''}',
    );
  }
}

// 2. GETTERS & SETTERS
class Student extends Person {
  String studentId;
  double _gpa = 0.0; // Private property (bắt đầu bằng _)

  Student(String name, int age, this.studentId) : super(name, age);

  // Getter
  String get fullInfo => 'SV: $studentId - $name ($age tuổi)';

  // Getter cho private property
  double get gpa => _gpa;

  // Setter cho private property
  set gpa(double value) {
    if (value >= 0 && value <= 4.0) {
      _gpa = value;
    } else {
      print('GPA phải từ 0 đến 4.0');
    }
  }
}

// 3. INHERITANCE (Kế thừa)
class Teacher extends Person {
  String subject;

  Teacher(String name, int age, this.subject) : super(name, age);

  void teach() {
    print('$name đang dạy môn $subject');
  }
}

// 4. METHOD OVERRIDING (Ghi đè phương thức)
class Employee extends Person {
  String department;

  Employee(String name, int age, this.department) : super(name, age);

  // Override method introduce từ Person
  @override
  void introduce() {
    print('Xin chào, tôi là $name, làm việc tại phòng $department');
  }
}

// 5. ABSTRACT CLASS (Lớp trừu tượng)
abstract class Shape {
  // Abstract method (không có implementation)
  double area();
  double perimeter();

  // Concrete method (có implementation)
  void draw() {
    print('Vẽ hình');
  }
}

class Circle extends Shape {
  double radius;

  Circle(this.radius);

  @override
  double area() {
    return 3.14159 * radius * radius;
  }

  @override
  double perimeter() {
    return 2 * 3.14159 * radius;
  }

  @override
  void draw() {
    print('Vẽ hình tròn bán kính $radius');
  }
}

class Rectangle extends Shape {
  double width;
  double height;

  Rectangle(this.width, this.height);

  @override
  double area() {
    return width * height;
  }

  @override
  double perimeter() {
    return 2 * (width + height);
  }

  @override
  void draw() {
    print('Vẽ hình chữ nhật ${width}x$height');
  }
}

// 6. INTERFACE (Dart không có từ khóa interface, dùng abstract class)
abstract class Animal {
  String name;

  Animal(this.name);

  void eat();
  void makeSound();
  void sleep();
}

class Dog implements Animal {
  @override
  String name;

  Dog(this.name);

  @override
  void eat() {
    print('$name đang ăn thức ăn cho chó');
  }

  @override
  void makeSound() {
    print('$name: Gâu gâu!');
  }

  @override
  void sleep() {
    print('$name đang ngủ');
  }
}

class Cat implements Animal {
  @override
  String name;

  Cat(this.name);

  @override
  void eat() {
    print('$name đang ăn thức ăn cho mèo');
  }

  @override
  void makeSound() {
    print('$name: Meo meo!');
  }

  @override
  void sleep() {
    print('$name đang ngủ');
  }
}

// 7. MIXIN (Trộn các tính năng vào class)
mixin Swimming {
  void swim() {
    print('Đang bơi');
  }

  void dive() {
    print('Đang lặn');
  }
}

mixin Flying {
  void fly() {
    print('Đang bay');
  }

  void soar() {
    print('Đang bay lượn');
  }
}

class Dolphin with Swimming {
  String name;
  Dolphin(this.name);
}

class Eagle with Flying {
  String name;
  Eagle(this.name);
}

// 8. STATIC MEMBERS (Thành viên tĩnh)
class BankAccount {
  String accountNumber;
  double balance;

  // Static property
  static int accountCount = 0;
  static double interestRate = 5.5;

  BankAccount(this.accountNumber, this.balance) {
    accountCount++; // Tăng số lượng tài khoản
  }

  void deposit(double amount) {
    balance += amount;
    print('Nạp $amount vào tài khoản $accountNumber');
  }

  void withdraw(double amount) {
    if (balance >= amount) {
      balance -= amount;
      print('Rút $amount từ tài khoản $accountNumber');
    } else {
      print('Số dư không đủ');
    }
  }

  void showBalance() {
    print('Số dư tài khoản $accountNumber: $balance');
  }

  // Static method
  static void changeInterestRate(double newRate) {
    interestRate = newRate;
  }
}

// 9. CASCADE NOTATION
class Car {
  String brand;
  String model;
  int speed = 0;

  Car(this.brand, this.model);

  void start() {
    print('$brand $model khởi động');
  }

  void accelerate(int speedIncrease) {
    speed += speedIncrease;
    print('Tăng tốc lên $speed km/h');
  }

  void brake() {
    speed = 0;
    print('Phanh xe, tốc độ về 0');
  }

  void stop() {
    print('$brand $model dừng lại');
  }
}
