// ============================================================
// Lab 4 – Flutter UI Fundamentals
// Tổng hợp 5 bài tập trong một file duy nhất
// Chạy file này bằng cách set main() gọi đến bài muốn chạy
// ============================================================

import 'package:flutter/material.dart';

// ============================================================
// MAIN – Chuyển sang bài khác bằng cách thay widget bên dưới
// ============================================================
void main() {
  runApp(const LabApp());
}

class LabApp extends StatelessWidget {
  const LabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 4 – Flutter UI Fundamentals',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      // -------------------------------------------------------
      // Đổi home: thành bài bạn muốn chạy:
      //   Exercise1CoreWidgets()
      //   Exercise2InputControls()
      //   Exercise3LayoutBasics()
      //   Exercise4ScaffoldTheme()
      //   Exercise5DebugFix()
      // -------------------------------------------------------
      home: const MainMenu(),
    );
  }
}

// ============================================================
// MAIN MENU – Màn hình chọn bài
// ============================================================
class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    // Danh sách các bài tập
    final exercises = [
      _ExerciseItem(
        title: 'Exercise 1',
        subtitle: 'Core Widgets: Text, Image, Icon, Card, ListTile',
        icon: Icons.widgets,
        color: Colors.indigo,
        page: const Exercise1CoreWidgets(),
      ),
      _ExerciseItem(
        title: 'Exercise 2',
        subtitle: 'Input Widgets: Slider, Switch, RadioListTile, DatePicker',
        icon: Icons.tune,
        color: Colors.teal,
        page: const Exercise2InputControls(),
      ),
      _ExerciseItem(
        title: 'Exercise 3',
        subtitle: 'Layout Basics: Column, Row, Padding, ListView',
        icon: Icons.view_column,
        color: Colors.orange,
        page: const Exercise3LayoutBasics(),
      ),
      _ExerciseItem(
        title: 'Exercise 4',
        subtitle: 'Scaffold, AppBar, FAB & ThemeData (Dark Mode)',
        icon: Icons.phone_android,
        color: Colors.purple,
        page: const Exercise4ScaffoldTheme(),
      ),
      _ExerciseItem(
        title: 'Exercise 5',
        subtitle: 'Debug & Fix Common UI Errors',
        icon: Icons.bug_report,
        color: Colors.red,
        page: const Exercise5DebugFix(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 4 – Flutter UI Fundamentals'),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: exercises.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final ex = exercises[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: ex.color,
                child: Icon(ex.icon, color: Colors.white),
              ),
              title: Text(
                ex.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(ex.subtitle),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ex.page),
              ),
            ),
          );
        },
      ),
    );
  }
}

// Model phụ trợ cho menu
class _ExerciseItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Widget page;

  const _ExerciseItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.page,
  });
}

// ============================================================
// EXERCISE 1 – Core Widgets: Text, Image, Icon, Card, ListTile
// File gốc: core_widgets_demo.dart
// ============================================================
class Exercise1CoreWidgets extends StatelessWidget {
  const Exercise1CoreWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 1 – Core Widgets')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Text widget: headline ---
            const Text(
              'Flutter Core Widgets Demo',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Demonstrating Text, Icon, Image, Card, and ListTile.',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),

            const SizedBox(height: 16),

            // --- Icon widget: Material Icons ---
            Row(
              children: const [
                Icon(Icons.star, color: Colors.amber, size: 32),
                SizedBox(width: 8),
                Icon(Icons.favorite, color: Colors.red, size: 32),
                SizedBox(width: 8),
                Icon(Icons.thumb_up, color: Colors.blue, size: 32),
                SizedBox(width: 8),
                Icon(Icons.share, color: Colors.green, size: 32),
              ],
            ),

            const SizedBox(height: 16),

            // --- Image.network widget ---
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                'https://picsum.photos/seed/flutter/600/300',
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                // Hiện loading spinner trong khi tải
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const SizedBox(
                    height: 180,
                    child: Center(child: CircularProgressIndicator()),
                  );
                },
                errorBuilder: (context, error, _) => const SizedBox(
                  height: 180,
                  child: Center(child: Icon(Icons.broken_image, size: 48)),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // --- Card + ListTile ---
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: const [
                  ListTile(
                    leading: CircleAvatar(child: Icon(Icons.person)),
                    title: Text('Alice Nguyen'),
                    subtitle: Text('Flutter Developer'),
                    trailing: Icon(Icons.more_vert),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.teal,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    title: Text('Bob Tran'),
                    subtitle: Text('UI/UX Designer'),
                    trailing: Icon(Icons.more_vert),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.orange,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    title: Text('Charlie Le'),
                    subtitle: Text('Backend Engineer'),
                    trailing: Icon(Icons.more_vert),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// EXERCISE 2 – Input Widgets: Slider, Switch, RadioListTile, DatePicker
// ============================================================
class Exercise2InputControls extends StatefulWidget {
  const Exercise2InputControls({super.key});

  @override
  State<Exercise2InputControls> createState() => _Exercise2State();
}

class _Exercise2State extends State<Exercise2InputControls> {
  // --- State cho từng input ---
  double _sliderValue = 50;           // Slider (0–100)
  bool _switchValue = false;          // Switch
  String _radioValue = 'Option A';    // RadioListTile
  DateTime? _selectedDate;            // DatePicker

  // Mở DatePicker dialog
  Future<void> _showDatePicker() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    // Cập nhật state nếu user chọn ngày
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 2 – Input Widgets')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // --- Slider ---
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Slider – Value: ${_sliderValue.toStringAsFixed(0)}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Slider(
                    value: _sliderValue,
                    min: 0,
                    max: 100,
                    divisions: 20,
                    label: _sliderValue.toStringAsFixed(0),
                    // Gọi setState để rebuild UI khi kéo slider
                    onChanged: (val) => setState(() => _sliderValue = val),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          // --- Switch ---
          Card(
            child: SwitchListTile(
              title: const Text('Switch'),
              subtitle: Text(_switchValue ? 'Đang BẬT' : 'Đang TẮT'),
              value: _switchValue,
              // Gọi setState khi người dùng bật/tắt
              onChanged: (val) => setState(() => _switchValue = val),
            ),
          ),

          const SizedBox(height: 12),

          // --- RadioListTile ---
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    child: Text(
                      'RadioListTile – Chọn một tùy chọn:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  for (final option in ['Option A', 'Option B', 'Option C'])
                    RadioListTile<String>(
                      title: Text(option),
                      value: option,
                      groupValue: _radioValue,
                      // Cập nhật lựa chọn khi user bấm
                      onChanged: (val) => setState(() => _radioValue = val!),
                    ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Đã chọn: $_radioValue',
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          // --- DatePicker ---
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'DatePicker',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _selectedDate == null
                        ? 'Chưa chọn ngày'
                        : 'Ngày đã chọn: '
                        '${_selectedDate!.day}/'
                        '${_selectedDate!.month}/'
                        '${_selectedDate!.year}',
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: _showDatePicker,
                    icon: const Icon(Icons.calendar_today),
                    label: const Text('Chọn ngày'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// EXERCISE 3 – Layout Basics: Column, Row, Padding, ListView
// ============================================================
class Exercise3LayoutBasics extends StatelessWidget {
  const Exercise3LayoutBasics({super.key});

  // Dữ liệu mẫu cho ListView
  static const List<Map<String, String>> _movies = [
    {'title': 'Inception', 'genre': 'Sci-Fi / Thriller'},
    {'title': 'The Dark Knight', 'genre': 'Action / Drama'},
    {'title': 'Interstellar', 'genre': 'Sci-Fi / Adventure'},
    {'title': 'Parasite', 'genre': 'Thriller / Drama'},
    {'title': 'Spirited Away', 'genre': 'Animation / Fantasy'},
    {'title': 'The Matrix', 'genre': 'Sci-Fi / Action'},
    {'title': 'Avengers: Endgame', 'genre': 'Action / Superhero'},
    {'title': 'Your Name', 'genre': 'Animation / Romance'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 3 – Layout Basics')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Section 1: tiêu đề + dùng Padding ---
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Top Movies 🎬',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // --- Section 2: Row chip thể loại ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _GenreChip(label: 'All', selected: true),
                const SizedBox(width: 8),
                _GenreChip(label: 'Sci-Fi'),
                const SizedBox(width: 8),
                _GenreChip(label: 'Action'),
                const SizedBox(width: 8),
                _GenreChip(label: 'Drama'),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // --- Section 3: ListView.builder (chiếm phần còn lại) ---
          // Dùng Expanded để ListView không gây lỗi "unbounded height"
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _movies.length,
              itemBuilder: (context, index) {
                final movie = _movies[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.orange.shade100,
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            color: Colors.orange.shade800,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      title: Text(
                        movie['title']!,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(movie['genre']!),
                      trailing: const Icon(Icons.star, color: Colors.amber),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Widget chip phụ trợ cho Exercise 3
class _GenreChip extends StatelessWidget {
  final String label;
  final bool selected;
  const _GenreChip({required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) {},
    );
  }
}

// ============================================================
// EXERCISE 4 – Scaffold, AppBar, FAB & ThemeData (Dark Mode toggle)
// ============================================================
class Exercise4ScaffoldTheme extends StatefulWidget {
  const Exercise4ScaffoldTheme({super.key});

  @override
  State<Exercise4ScaffoldTheme> createState() => _Exercise4State();
}

class _Exercise4State extends State<Exercise4ScaffoldTheme> {
  // Quản lý trạng thái Dark / Light mode
  ThemeMode _themeMode = ThemeMode.light;
  int _counter = 0;

  void _toggleTheme() {
    setState(() {
      _themeMode =
      _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Bọc trong MaterialApp riêng để áp dụng themeMode cục bộ
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      // ThemeData sáng
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.light,
        useMaterial3: true,
      ),
      // ThemeData tối
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      home: Scaffold(
        // --- AppBar ---
        appBar: AppBar(
          title: const Text('Exercise 4 – Scaffold & Theme'),
          actions: [
            // Nút quay lại menu
            IconButton(
              icon: const Icon(Icons.arrow_back),
              tooltip: 'Back to Menu',
              onPressed: () => Navigator.of(context).pop(),
            ),
            // Nút toggle Dark/Light mode
            IconButton(
              icon: Icon(
                _themeMode == ThemeMode.light
                    ? Icons.dark_mode
                    : Icons.light_mode,
              ),
              tooltip: 'Toggle Dark Mode',
              onPressed: _toggleTheme,
            ),
          ],
        ),

        // --- Body ---
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.phone_android, size: 64),
              const SizedBox(height: 16),
              Text(
                'Theme hiện tại:',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                _themeMode == ThemeMode.light ? '☀️ Light Mode' : '🌙 Dark Mode',
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              Text(
                'FAB đã bấm: $_counter lần',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),

        // --- FloatingActionButton ---
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => setState(() => _counter++),
          icon: const Icon(Icons.add),
          label: const Text('Bấm tôi'),
        ),
      ),
    );
  }
}

// ============================================================
// EXERCISE 5 – Debug & Fix Common UI Errors
// Mỗi fix đều có section giải thích lỗi & cách sửa
// ============================================================
class Exercise5DebugFix extends StatefulWidget {
  const Exercise5DebugFix({super.key});

  @override
  State<Exercise5DebugFix> createState() => _Exercise5State();
}

class _Exercise5State extends State<Exercise5DebugFix> {
  // State cho fix #3 (setState demo)
  int _tapCount = 0;
  DateTime? _pickedDate;

  // Fix #4 – DatePicker gọi đúng từ widget tree hiện tại
  Future<void> _openDatePicker() async {
    final result = await showDatePicker(
      context: context,            // context hợp lệ từ State
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (result != null) {
      setState(() => _pickedDate = result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 5 – Debug & Fix')),
      // Fix #2 – SingleChildScrollView: tránh overflow trên màn nhỏ
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // -----------------------------------------------
            // FIX 1: ListView bên trong Column → dùng Expanded
            // -----------------------------------------------
            _SectionHeader(
              number: '1',
              title: 'Fix: ListView inside Column',
              error:
              'Lỗi: "Vertical viewport was given unbounded height"\n'
                  'Nguyên nhân: ListView mặc định mở rộng vô hạn theo chiều dọc, '
                  'trong khi Column không có chiều cao xác định.',
              fix:
              'Giải pháp: Bọc ListView trong Expanded hoặc đặt '
                  'shrinkWrap: true kết hợp physics: NeverScrollableScrollPhysics().',
            ),
            // Ví dụ ĐÚNG: dùng shrinkWrap + NeverScrollableScrollPhysics
            // vì chúng ta đã có SingleChildScrollView bên ngoài
            ListView.builder(
              shrinkWrap: true,                            // ← fix key
              physics: const NeverScrollableScrollPhysics(), // ← không scroll riêng
              itemCount: 4,
              itemBuilder: (_, i) => ListTile(
                leading: const Icon(Icons.check_circle, color: Colors.green),
                title: Text('List item ${i + 1}'),
              ),
            ),

            const Divider(height: 32),

            // -----------------------------------------------
            // FIX 2: Overflow trên màn nhỏ → SingleChildScrollView
            // -----------------------------------------------
            _SectionHeader(
              number: '2',
              title: 'Fix: Overflow trên màn nhỏ',
              error:
              'Lỗi: "A RenderFlex overflowed by XX pixels"\n'
                  'Nguyên nhân: Column/Row chứa nội dung dài hơn màn hình.',
              fix:
              'Giải pháp: Bọc toàn bộ body trong SingleChildScrollView. '
                  'Đã áp dụng ở chính màn hình này.',
            ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green),
              ),
              child: const Text(
                '✅ Màn hình này đã dùng SingleChildScrollView ở ngoài cùng '
                    '→ không bao giờ overflow.',
              ),
            ),

            const Divider(height: 32),

            // -----------------------------------------------
            // FIX 3: State không cập nhật → thêm setState()
            // -----------------------------------------------
            _SectionHeader(
              number: '3',
              title: 'Fix: State không cập nhật (thiếu setState)',
              error:
              'Lỗi: Bấm nút nhưng UI không thay đổi.\n'
                  'Nguyên nhân: Quên gọi setState() khi thay đổi biến state.',
              fix: 'Giải pháp: Luôn bọc thay đổi state trong setState(() { ... }).',
            ),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () => setState(() => _tapCount++), // ← setState
                  icon: const Icon(Icons.touch_app),
                  label: const Text('Bấm tôi'),
                ),
                const SizedBox(width: 16),
                Text(
                  'Đã bấm: $_tapCount lần',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),

            const Divider(height: 32),

            // -----------------------------------------------
            // FIX 4: DatePicker context error
            // -----------------------------------------------
            _SectionHeader(
              number: '4',
              title: 'Fix: DatePicker BuildContext error',
              error:
              'Lỗi: "Looking up a deactivated widget\'s ancestor is unsafe"\n'
                  'Nguyên nhân: Gọi showDatePicker với context không còn '
                  'tồn tại trong widget tree (ví dụ: từ initState, async sau dispose).',
              fix:
              'Giải pháp: Gọi showDatePicker trực tiếp từ callback của '
                  'widget còn sống (onPressed). Kiểm tra mounted trước khi '
                  'setState sau async.',
            ),
            ElevatedButton.icon(
              onPressed: _openDatePicker, // ← context an toàn từ State
              icon: const Icon(Icons.calendar_month),
              label: const Text('Mở DatePicker (đúng cách)'),
            ),
            if (_pickedDate != null) ...[
              const SizedBox(height: 8),
              Text(
                '📅 Ngày chọn: '
                    '${_pickedDate!.day}/${_pickedDate!.month}/${_pickedDate!.year}',
                style: const TextStyle(fontSize: 15),
              ),
            ],

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// Widget tiêu đề section cho Exercise 5
class _SectionHeader extends StatelessWidget {
  final String number;
  final String title;
  final String error;
  final String fix;

  const _SectionHeader({
    required this.number,
    required this.title,
    required this.error,
    required this.fix,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: Colors.red.shade400,
              child: Text(
                number,
                style:
                const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        // Khung lỗi
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.red.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.red.shade200),
          ),
          child: Text('🐛 $error',
              style: TextStyle(color: Colors.red.shade800, fontSize: 12)),
        ),
        const SizedBox(height: 6),
        // Khung fix
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.green.shade200),
          ),
          child: Text('✅ $fix',
              style:
              TextStyle(color: Colors.green.shade800, fontSize: 12)),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}