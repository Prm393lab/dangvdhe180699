// Exercise 2: Collections & Operators
// Thao tác với lists, sets, và maps sử dụng các toán tử Dart

void main() {
  // 1. LIST - Danh sách có thứ tự, cho phép trùng lặp
  print('=== LIST ===');

  // Tạo list
  List<int> numbers = [1, 2, 3, 4, 5];
  var fruits = ['Táo', 'Chuối', 'Cam', 'Xoài'];
  List<dynamic> mixed = [1, 'Hai', 3.0, true];

  print('Danh sách số: $numbers');
  print('Danh sách trái cây: $fruits');
  print('Danh sách hỗn hợp: $mixed');

  // Thao tác với list
  fruits.add('Dưa hấu'); // Thêm phần tử
  print('Sau khi thêm: $fruits');

  fruits.insert(1, 'Dâu'); // Thêm vào vị trí
  print('Sau khi insert: $fruits');

  fruits.remove('Cam'); // Xóa theo giá trị
  print('Sau khi xóa Cam: $fruits');

  fruits.removeAt(0); // Xóa theo index
  print('Sau khi xóa index 0: $fruits');

  // Truy cập phần tử
  print('Phần tử đầu: ${fruits.first}');
  print('Phần tử cuối: ${fruits.last}');
  print('Phần tử index 1: ${fruits[1]}');
  print('Độ dài: ${fruits.length}');

  // List operators
  List<int> list1 = [1, 2, 3];
  List<int> list2 = [4, 5, 6];
  List<int> combined = [...list1, ...list2]; // Spread operator
  print('\nKết hợp list: $combined');

  // List methods
  var evenNumbers = numbers.where((n) => n % 2 == 0).toList();
  print('Số chẵn: $evenNumbers');

  var doubled = numbers.map((n) => n * 2).toList();
  print('Nhân đôi: $doubled');

  // 2. SET - Tập hợp không có thứ tự, không trùng lặp
  print('\n=== SET ===');

  Set<String> colors = {'Đỏ', 'Xanh', 'Vàng'};
  print('Tập hợp màu: $colors');

  colors.add('Đỏ'); // Thêm trùng lặp sẽ không có hiệu lực
  print('Sau khi thêm Đỏ lại: $colors');

  colors.add('Tím');
  print('Sau khi thêm Tím: $colors');

  // Set operations
  Set<int> setA = {1, 2, 3, 4, 5};
  Set<int> setB = {4, 5, 6, 7, 8};

  print('\nSet A: $setA');
  print('Set B: $setB');
  print('Hợp (union): ${setA.union(setB)}');
  print('Giao (intersection): ${setA.intersection(setB)}');
  print('Hiệu (difference): ${setA.difference(setB)}');

  // 3. MAP - Cặp key-value
  print('\n=== MAP ===');

  Map<String, int> scores = {'Toán': 9, 'Văn': 8, 'Anh': 7};

  print('Điểm số: $scores');
  print('Điểm Toán: ${scores['Toán']}');

  // Thêm/sửa
  scores['Lý'] = 10;
  print('Sau khi thêm Lý: $scores');

  scores['Toán'] = 10;
  print('Sau khi sửa Toán: $scores');

  // Xóa
  scores.remove('Anh');
  print('Sau khi xóa Anh: $scores');

  // Duyệt map
  print('\nDuyệt map:');
  scores.forEach((subject, score) {
    print('$subject: $score điểm');
  });

  print('Các môn: ${scores.keys}');
  print('Các điểm: ${scores.values}');

  // Map với kiểu phức tạp
  Map<String, Map<String, dynamic>> students = {
    'SV001': {'name': 'Nguyen Van A', 'age': 20, 'gpa': 3.5},
    'SV002': {'name': 'Tran Thi B', 'age': 21, 'gpa': 3.8},
  };

  print('\n=== MAP PHỨC TẠP ===');
  students.forEach((id, info) {
    print('$id: ${info['name']}, ${info['age']} tuổi, GPA: ${info['gpa']}');
  });

  // 4. OPERATORS - Các toán tử
  print('\n=== OPERATORS ===');

  // Toán tử so sánh
  int x = 10, y = 20;
  print('$x == $y: ${x == y}');
  print('$x != $y: ${x != y}');
  print('$x > $y: ${x > y}');
  print('$x < $y: ${x < y}');
  print('$x >= $y: ${x >= y}');
  print('$x <= $y: ${x <= y}');

  // Toán tử logic
  bool a = true, b = false;
  print('\n$a && $b: ${a && b}'); // AND
  print('$a || $b: ${a || b}'); // OR
  print('!$a: ${!a}'); // NOT

  // Toán tử gán
  int num = 5;
  print('\nGiá trị ban đầu: $num');
  num += 3; // num = num + 3
  print('Sau += 3: $num');
  num *= 2; // num = num * 2
  print('Sau *= 2: $num');

  // Toán tử điều kiện
  int age = 18;
  String status = age >= 18 ? 'Người lớn' : 'Trẻ em';
  print('\nTuổi $age: $status');

  // Null-aware operators
  String? nullableStr;
  String result = nullableStr ?? 'Giá trị mặc định';
  print('Null-coalescing: $result');

  // Cascade notation
  print('\n=== CASCADE NOTATION ===');
  var numbersList = <int>[]
    ..add(1)
    ..add(2)
    ..add(3)
    ..addAll([4, 5]);
  print('List với cascade: $numbersList');

  // Collection if và for
  print('\n=== COLLECTION IF & FOR ===');
  bool includeZero = true;
  var listWithIf = [if (includeZero) 0, 1, 2, 3];
  print('List với if: $listWithIf');

  var listWithFor = [for (var i = 1; i <= 5; i++) i * i];
  print('List với for (bình phương): $listWithFor');
}
