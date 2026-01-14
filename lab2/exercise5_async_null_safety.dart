// Exercise 5: Async & Null Safety
// Làm việc với async/await, Futures, và các toán tử null-safety

void main() async {
  print('=== NULL SAFETY ===');

  // 1. Nullable vs Non-nullable
  String nonNullable = 'Không thể null';
  String? nullable; // Có thể null

  print('Non-nullable: $nonNullable');
  print('Nullable: $nullable');

  // 2. Null-aware operators
  String? name;

  // Toán tử ?? (null-coalescing)
  String displayName = name ?? 'Khách';
  print('Tên hiển thị: $displayName');

  // Toán tử ??= (null-aware assignment)
  name ??= 'Người dùng mặc định';
  print('Tên sau khi gán: $name');

  // Toán tử ?. (null-aware access)
  String? email;
  int? emailLength = email?.length;
  print('Độ dài email: $emailLength');

  email = 'user@example.com';
  emailLength = email.length; // Không cần ?. vì email không null
  print('Độ dài email: $emailLength');

  // 3. Toán tử ! (null assertion)
  String? possiblyNull = 'Có giá trị';
  String definitelyNotNull = possiblyNull!; // Khẳng định không null
  print('Giá trị: $definitelyNotNull');

  // 4. Late keyword
  late String lateVariable;
  // print(lateVariable); // Lỗi nếu chưa khởi tạo
  lateVariable = 'Khởi tạo sau';
  print('Late variable: $lateVariable');

  print('\n=== FUTURE & ASYNC/AWAIT ===');

  // 5. Future cơ bản
  print('Bắt đầu tải dữ liệu...');
  String data = await fetchData();
  print('Dữ liệu: $data');

  // 6. Future với error handling
  print('\nTải dữ liệu người dùng...');
  try {
    var user = await fetchUserData(1);
    print('Người dùng: $user');
  } catch (e) {
    print('Lỗi: $e');
  }

  // 7. Multiple futures
  print('\n=== MULTIPLE FUTURES ===');
  await loadMultipleData();

  // 8. Future.wait - Chờ nhiều futures cùng lúc
  print('\n=== FUTURE.WAIT ===');
  await loadDataParallel();

  // 9. Future.delayed
  print('\n=== FUTURE.DELAYED ===');
  await delayedExecution();

  // 10. Future với timeout
  print('\n=== TIMEOUT ===');
  await fetchWithTimeout();

  // 11. Async function trả về Future
  print('\n=== ASYNC FUNCTIONS ===');
  int sum = await calculateSum(5, 3);
  print('Tổng: $sum');

  double average = await calculateAverage([1, 2, 3, 4, 5]);
  print('Trung bình: $average');

  // 12. Stream
  print('\n=== STREAM ===');
  await processStream();

  // 13. Stream với async*
  print('\n=== STREAM GENERATOR ===');
  await countdownStream();

  // 14. Stream transformation
  print('\n=== STREAM TRANSFORMATION ===');
  await transformStream();

  // 15. Stream với error handling
  print('\n=== STREAM ERROR HANDLING ===');
  await streamWithError();

  print('\n=== HOÀN THÀNH ===');
}

// 1. Future cơ bản - Giả lập tải dữ liệu
Future<String> fetchData() async {
  // Giả lập delay network
  await Future.delayed(Duration(seconds: 2));
  return 'Dữ liệu từ server';
}

// 2. Future với error handling
Future<Map<String, dynamic>> fetchUserData(int userId) async {
  await Future.delayed(Duration(seconds: 1));

  if (userId <= 0) {
    throw Exception('User ID không hợp lệ');
  }

  return {'id': userId, 'name': 'Nguyen Van A', 'email': 'a@example.com'};
}

// 3. Multiple futures - Tải dữ liệu tuần tự
Future<void> loadMultipleData() async {
  print('Tải dữ liệu 1...');
  String data1 = await fetchData();
  print('Dữ liệu 1: $data1');

  print('Tải dữ liệu 2...');
  String data2 = await fetchData();
  print('Dữ liệu 2: $data2');
}

// 4. Future.wait - Tải dữ liệu song song
Future<void> loadDataParallel() async {
  print('Tải nhiều dữ liệu cùng lúc...');

  var results = await Future.wait([fetchData(), fetchData(), fetchUserData(1)]);

  print('Kết quả 1: ${results[0]}');
  print('Kết quả 2: ${results[1]}');
  print('Kết quả 3: ${results[2]}');
}

// 5. Future.delayed - Thực thi sau delay
Future<void> delayedExecution() async {
  print('Bắt đầu đếm ngược...');

  for (int i = 3; i > 0; i--) {
    await Future.delayed(Duration(seconds: 1));
    print('$i...');
  }

  print('Hoàn thành!');
}

// 6. Future với timeout
Future<void> fetchWithTimeout() async {
  try {
    var data = await fetchData().timeout(
      Duration(seconds: 1),
      onTimeout: () {
        throw TimeoutException('Quá thời gian chờ');
      },
    );
    print('Dữ liệu: $data');
  } catch (e) {
    print('Lỗi timeout: $e');
  }
}

// 7. Async function tính tổng
Future<int> calculateSum(int a, int b) async {
  await Future.delayed(Duration(milliseconds: 500));
  return a + b;
}

// 8. Async function tính trung bình
Future<double> calculateAverage(List<int> numbers) async {
  await Future.delayed(Duration(milliseconds: 500));

  if (numbers.isEmpty) {
    throw Exception('Danh sách rỗng');
  }

  int sum = numbers.reduce((a, b) => a + b);
  return sum / numbers.length;
}

// 9. Stream cơ bản
Future<void> processStream() async {
  // Tạo stream từ list
  var stream = Stream.fromIterable([1, 2, 3, 4, 5]);

  print('Xử lý stream:');
  await for (var value in stream) {
    print('Giá trị: $value');
  }
}

// 10. Stream generator với async*
Stream<int> countdownGenerator(int start) async* {
  for (int i = start; i > 0; i--) {
    await Future.delayed(Duration(seconds: 1));
    yield i; // Phát ra giá trị
  }
}

Future<void> countdownStream() async {
  print('Đếm ngược từ 5:');
  await for (var value in countdownGenerator(5)) {
    print(value);
  }
  print('Hết!');
}

// 11. Stream transformation
Future<void> transformStream() async {
  var numbers = Stream.fromIterable([1, 2, 3, 4, 5]);

  // Map: Nhân đôi mỗi số
  var doubled = numbers.map((n) => n * 2);

  print('Số nhân đôi:');
  await for (var value in doubled) {
    print(value);
  }

  // Where: Lọc số chẵn
  var evenNumbers = Stream.fromIterable([
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
  ]).where((n) => n % 2 == 0);

  print('\nSố chẵn:');
  await for (var value in evenNumbers) {
    print(value);
  }
}

// 12. Stream với error handling
Stream<int> numberStreamWithError() async* {
  for (int i = 1; i <= 5; i++) {
    if (i == 3) {
      throw Exception('Lỗi tại số 3');
    }
    await Future.delayed(Duration(milliseconds: 500));
    yield i;
  }
}

Future<void> streamWithError() async {
  try {
    await for (var value in numberStreamWithError()) {
      print('Giá trị: $value');
    }
  } catch (e) {
    print('Bắt lỗi: $e');
  }
}

// 13. Null-safe function
String? findUser(int id, List<Map<String, dynamic>> users) {
  for (var user in users) {
    if (user['id'] == id) {
      return user['name'] as String?;
    }
  }
  return null; // Không tìm thấy
}

// 14. Late initialization trong class
class UserProfile {
  late String username;
  late int age;
  String? bio;

  void initialize(String name, int userAge) {
    username = name;
    age = userAge;
  }

  void display() {
    print('Username: $username');
    print('Age: $age');
    print('Bio: ${bio ?? "Chưa có thông tin"}');
  }
}

// Exception class
class TimeoutException implements Exception {
  final String message;
  TimeoutException(this.message);

  @override
  String toString() => message;
}
