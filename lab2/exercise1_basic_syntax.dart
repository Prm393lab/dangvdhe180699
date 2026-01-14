// Exercise 1: Basic Syntax & Data Types
// Thực hành in output và sử dụng các kiểu dữ liệu cốt lõi

void main() {
  // 1. String - Chuỗi ký tự
  String name = 'Nguyen Van A';
  String greeting = "Xin chào";
  String multiLine = '''
  Đây là chuỗi
  nhiều dòng
  ''';
  
  print('=== STRING ===');
  print('Tên: $name');
  print('$greeting $name');
  print('Độ dài tên: ${name.length}');
  print('Chữ hoa: ${name.toUpperCase()}');
  print(multiLine);
  
  // 2. Numbers - Số
  int age = 20;
  double height = 1.75;
  num weight = 65.5; // num có thể là int hoặc double
  
  print('\n=== NUMBERS ===');
  print('Tuổi: $age');
  print('Chiều cao: $height m');
  print('Cân nặng: $weight kg');
  print('BMI: ${(weight / (height * height)).toStringAsFixed(2)}');
  
  // 3. Boolean - Giá trị logic
  bool isStudent = true;
  bool hasGraduated = false;
  
  print('\n=== BOOLEAN ===');
  print('Là sinh viên: $isStudent');
  print('Đã tốt nghiệp: $hasGraduated');
  print('Đang học: ${isStudent && !hasGraduated}');
  
  // 4. Dynamic - Kiểu động
  dynamic variable = 'Ban đầu là String';
  print('\n=== DYNAMIC ===');
  print('Giá trị: $variable (${variable.runtimeType})');
  
  variable = 100;
  print('Giá trị mới: $variable (${variable.runtimeType})');
  
  variable = true;
  print('Giá trị mới: $variable (${variable.runtimeType})');
  
  // 5. Var - Suy luận kiểu tự động
  var city = 'Hà Nội'; // Dart tự suy luận là String
  var year = 2024; // Dart tự suy luận là int
  
  print('\n=== VAR ===');
  print('Thành phố: $city');
  print('Năm: $year');
  
  // 6. Const và Final - Hằng số
  const pi = 3.14159; // Hằng số compile-time
  final currentTime = DateTime.now(); // Hằng số runtime
  
  print('\n=== CONST & FINAL ===');
  print('Số PI: $pi');
  print('Thời gian hiện tại: $currentTime');
  
  // 7. Runes và Symbols
  var heart = '\u2665'; // Unicode
  var smile = '😊';
  
  print('\n=== RUNES & UNICODE ===');
  print('Trái tim: $heart');
  print('Mặt cười: $smile');
  
  // 8. Type conversion - Chuyển đổi kiểu
  String numberStr = '123';
  int numberInt = int.parse(numberStr);
  double numberDouble = double.parse('45.67');
  String backToStr = numberInt.toString();
  
  print('\n=== TYPE CONVERSION ===');
  print('String "$numberStr" -> int: $numberInt');
  print('String "45.67" -> double: $numberDouble');
  print('int $numberInt -> String: "$backToStr"');
  
  // 9. String interpolation và concatenation
  String firstName = 'Nguyen';
  String lastName = 'Van A';
  String fullName = firstName + ' ' + lastName; // Concatenation
  String fullNameInterpolation = '$firstName $lastName'; // Interpolation
  
  print('\n=== STRING OPERATIONS ===');
  print('Concatenation: $fullName');
  print('Interpolation: $fullNameInterpolation');
  print('Expression: ${firstName.length + lastName.length} ký tự');
  
  // 10. Arithmetic operations - Phép toán số học
  int a = 10;
  int b = 3;
  
  print('\n=== ARITHMETIC OPERATIONS ===');
  print('$a + $b = ${a + b}');
  print('$a - $b = ${a - b}');
  print('$a * $b = ${a * b}');
  print('$a / $b = ${a / b}'); // Chia thực
  print('$a ~/ $b = ${a ~/ b}'); // Chia nguyên
  print('$a % $b = ${a % b}'); // Chia lấy dư
}
