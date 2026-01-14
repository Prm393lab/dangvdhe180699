// Exercise 3: Control Flow & Functions
// Triển khai logic sử dụng if/else, switch, loops, và functions

void main() {
  print('=== IF/ELSE ===');
  checkAge(15);
  checkAge(18);
  checkAge(25);

  print('\n=== SWITCH ===');
  checkGrade('A');
  checkGrade('B');
  checkGrade('C');
  checkGrade('F');

  print('\n=== FOR LOOP ===');
  printNumbers(5);

  print('\n=== WHILE LOOP ===');
  countdown(5);

  print('\n=== DO-WHILE LOOP ===');
  printEvenNumbers(10);

  print('\n=== FOR-IN LOOP ===');
  var fruits = ['Táo', 'Chuối', 'Cam', 'Xoài'];
  printList(fruits);

  print('\n=== BREAK & CONTINUE ===');
  findFirstEven([1, 3, 5, 7, 8, 9, 10]);
  printOddNumbers(10);

  print('\n=== FUNCTIONS ===');

  // Function với return value
  int sum = add(5, 3);
  print('5 + 3 = $sum');

  // Function với named parameters
  printInfo(name: 'Nguyen Van A', age: 20);
  printInfo(name: 'Tran Thi B', age: 21, city: 'Hà Nội');

  // Function với optional parameters
  greet('An');
  greet('Bình', 'Xin chào');

  // Function với default parameters
  calculateArea(5);
  calculateArea(5, 10);

  // Arrow function
  print('\n=== ARROW FUNCTIONS ===');
  print('Bình phương của 5: ${square(5)}');
  print('7 là số chẵn: ${isEven(7)}');
  print('8 là số chẵn: ${isEven(8)}');

  // Anonymous function
  print('\n=== ANONYMOUS FUNCTIONS ===');
  var numbers = [1, 2, 3, 4, 5];
  numbers.forEach((number) {
    print('Số: $number, Bình phương: ${number * number}');
  });

  // Higher-order function
  print('\n=== HIGHER-ORDER FUNCTIONS ===');
  var doubled = applyOperation(numbers, (n) => n * 2);
  print('Nhân đôi: $doubled');

  var squared = applyOperation(numbers, (n) => n * n);
  print('Bình phương: $squared');

  // Recursive function
  print('\n=== RECURSIVE FUNCTIONS ===');
  print('Giai thừa của 5: ${factorial(5)}');
  print('Fibonacci thứ 7: ${fibonacci(7)}');

  // Nested function
  print('\n=== NESTED FUNCTIONS ===');
  print(createMessage('Nguyen Van A'));
}

// 1. IF/ELSE - Kiểm tra tuổi
void checkAge(int age) {
  if (age < 18) {
    print('Tuổi $age: Trẻ em');
  } else if (age >= 18 && age < 60) {
    print('Tuổi $age: Người lớn');
  } else {
    print('Tuổi $age: Người cao tuổi');
  }
}

// 2. SWITCH - Kiểm tra điểm
void checkGrade(String grade) {
  switch (grade) {
    case 'A':
      print('Điểm $grade: Xuất sắc');
      break;
    case 'B':
      print('Điểm $grade: Giỏi');
      break;
    case 'C':
      print('Điểm $grade: Khá');
      break;
    case 'D':
      print('Điểm $grade: Trung bình');
      break;
    case 'F':
      print('Điểm $grade: Không đạt');
      break;
    default:
      print('Điểm $grade: Không hợp lệ');
  }
}

// 3. FOR LOOP - In số từ 1 đến n
void printNumbers(int n) {
  print('Các số từ 1 đến $n:');
  for (int i = 1; i <= n; i++) {
    print('Số $i');
  }
}

// 4. WHILE LOOP - Đếm ngược
void countdown(int n) {
  print('Đếm ngược từ $n:');
  int i = n;
  while (i > 0) {
    print(i);
    i--;
  }
  print('Hết!');
}

// 5. DO-WHILE LOOP - In số chẵn
void printEvenNumbers(int max) {
  print('Số chẵn từ 0 đến $max:');
  int i = 0;
  do {
    if (i % 2 == 0) {
      print(i);
    }
    i++;
  } while (i <= max);
}

// 6. FOR-IN LOOP - Duyệt danh sách
void printList(List<String> items) {
  print('Danh sách:');
  for (var item in items) {
    print('- $item');
  }
}

// 7. BREAK - Tìm số chẵn đầu tiên
void findFirstEven(List<int> numbers) {
  print('Tìm số chẵn đầu tiên trong $numbers:');
  for (var num in numbers) {
    if (num % 2 == 0) {
      print('Số chẵn đầu tiên: $num');
      break;
    }
  }
}

// 8. CONTINUE - In số lẻ
void printOddNumbers(int max) {
  print('Số lẻ từ 1 đến $max:');
  for (int i = 1; i <= max; i++) {
    if (i % 2 == 0) {
      continue; // Bỏ qua số chẵn
    }
    print(i);
  }
}

// 9. Function với return value
int add(int a, int b) {
  return a + b;
}

// 10. Function với named parameters
void printInfo({required String name, required int age, String? city}) {
  print('Tên: $name, Tuổi: $age${city != null ? ', Thành phố: $city' : ''}');
}

// 11. Function với optional positional parameters
void greet(String name, [String greeting = 'Chào']) {
  print('$greeting $name!');
}

// 12. Function với default parameters
void calculateArea(double width, [double height = 1.0]) {
  double area = width * height;
  print('Diện tích (${width}x$height): $area');
}

// 13. Arrow function - Bình phương
int square(int n) => n * n;

// 14. Arrow function - Kiểm tra số chẵn
bool isEven(int n) => n % 2 == 0;

// 15. Higher-order function
List<int> applyOperation(List<int> numbers, int Function(int) operation) {
  return numbers.map(operation).toList();
}

// 16. Recursive function - Giai thừa
int factorial(int n) {
  if (n <= 1) return 1;
  return n * factorial(n - 1);
}

// 17. Recursive function - Fibonacci
int fibonacci(int n) {
  if (n <= 1) return n;
  return fibonacci(n - 1) + fibonacci(n - 2);
}

// 18. Nested function
String createMessage(String name) {
  // Function lồng nhau
  String formatName(String n) {
    return n.toUpperCase();
  }

  String createGreeting(String formattedName) {
    return 'Xin chào, $formattedName!';
  }

  return createGreeting(formatName(name));
}
