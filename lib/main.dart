import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Buttons & Input Demo',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const ButtonsInputScreen(),
    );
  }
}

class ButtonsInputScreen extends StatefulWidget {
  const ButtonsInputScreen({super.key});

  @override
  State<ButtonsInputScreen> createState() => _ButtonsInputScreenState();
}

class _ButtonsInputScreenState extends State<ButtonsInputScreen> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isSwitched = false;
  bool _isChecked = false;
  int _radioValue = 0;
  double _sliderValue = 50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buttons & Input Widgets'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. ElevatedButton
            const Text(
              '1. ElevatedButton',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ElevatedButton(
              onPressed: () {
                print('ElevatedButton được nhấn');
              },
              child: const Text('Elevated Button'),
            ),
            const SizedBox(height: 20),
            // 2. TextButton
            const Text(
              '2. TextButton',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () {
                print('TextButton được nhấn');
              },
              child: const Text('Text Button'),
            ),
            const SizedBox(height: 20),
            // 3. OutlinedButton
            const Text(
              '3. OutlinedButton',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            OutlinedButton(
              onPressed: () {
                print('OutlinedButton được nhấn');
              },
              child: const Text('Outlined Button'),
            ),
            const SizedBox(height: 20),
            // 4. IconButton
            const Text(
              '4. IconButton',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    print('IconButton Favorite được nhấn');
                  },
                  icon: const Icon(Icons.favorite, color: Colors.red),
                ),
                IconButton(
                  onPressed: () {
                    print('IconButton Share được nhấn');
                  },
                  icon: const Icon(Icons.share, color: Colors.blue),
                ),
                IconButton(
                  onPressed: () {
                    print('IconButton Delete được nhấn');
                  },
                  icon: const Icon(Icons.delete),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 5. FloatingActionButton và variants
            const Text(
              '5. FloatingActionButton và các variants',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 16,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    print('FloatingActionButton mặc định được nhấn');
                  },
                  child: const Icon(Icons.add),
                ),
                FloatingActionButton.small(
                  onPressed: () {
                    print('FloatingActionButton nhỏ được nhấn');
                  },
                  child: const Icon(Icons.star),
                ),
                FloatingActionButton.large(
                  onPressed: () {
                    print('FloatingActionButton lớn được nhấn');
                  },
                  child: const Icon(Icons.thumb_up),
                ),
                FloatingActionButton.extended(
                  onPressed: () {
                    print('FloatingActionButton mở rộng được nhấn');
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Thêm'),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // 6. TextField với validation
            const Text(
              '6. TextField với controller và validation',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Form(
              key: _formKey,
              child: TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập email';
                  }
                  if (!value.contains('@')) {
                    return 'Email không hợp lệ';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  print('Email hợp lệ: ${_emailController.text}');
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Email hợp lệ!')),
                  );
                } else {
                  print('Email không hợp lệ hoặc chưa nhập');
                }
              },
              child: const Text('Kiểm tra Email'),
            ),
            const SizedBox(height: 20),

            // 7. Switch
            const Text(
              '7. Switch',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SwitchListTile(
              title: const Text('Bật/Tắt chế độ'),
              subtitle: Text(_isSwitched ? 'Đang bật' : 'Đang tắt'),
              value: _isSwitched,
              onChanged: (bool value) {
                setState(() {
                  _isSwitched = value;
                });
                print('Switch thay đổi: ${_isSwitched ? "Bật" : "Tắt"}');
              },
            ),
            const SizedBox(height: 20),

            // 8. Checkbox
            const Text(
              '8. Checkbox',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            CheckboxListTile(
              title: const Text('Tôi đồng ý với điều khoản sử dụng'),
              subtitle: const Text('Bắt buộc để tiếp tục'),
              value: _isChecked,
              onChanged: (bool? value) {
                setState(() {
                  _isChecked = value ?? false;
                });
                print('Checkbox: ${_isChecked ? "Đã chọn" : "Bỏ chọn"}');
              },
              controlAffinity: ListTileControlAffinity.leading,
            ),
            const SizedBox(height: 20),

            // 9. Radio
            const Text(
              '9. Radio',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Column(
              children: [
                RadioListTile<int>(
                  title: const Text('Lựa chọn 1'),
                  value: 0,
                  groupValue: _radioValue,
                  onChanged: (int? value) {
                    setState(() {
                      _radioValue = value!;
                    });
                    print('Radio chọn: Lựa chọn 1');
                  },
                ),
                RadioListTile<int>(
                  title: const Text('Lựa chọn 2'),
                  value: 1,
                  groupValue: _radioValue,
                  onChanged: (int? value) {
                    setState(() {
                      _radioValue = value!;
                    });
                    print('Radio chọn: Lựa chọn 2');
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 10. Slider
            const Text(
              '10. Slider',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Slider(
              value: _sliderValue,
              min: 0,
              max: 100,
              divisions: 10,
              label: _sliderValue.round().toString(),
              onChanged: (double value) {
                setState(() {
                  _sliderValue = value;
                });
                print('Giá trị Slider: $_sliderValue');
              },
            ),
            Text('Giá trị hiện tại: ${_sliderValue.toStringAsFixed(1)}'),
            const SizedBox(height: 20),

            // 11. GestureDetector
            const Text(
              '11. GestureDetector',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            GestureDetector(
              onTap: () {
                print('GestureDetector được nhấn');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('GestureDetector nhấn!')),
                );

              },
              onPanUpdate: (details) {
                print('Đang kéo: ${details.delta}');
              },
              onDoubleTap:  () {
                print('GestureDetector được nhấn Double');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text(' GestureDetector nhấn Double!')),
                );
              },
              child: Container(
                color: Colors.blue,
                height: 80,
                child: const Center(
                  child: Text(
                    'Nhấn vào tôi (GestureDetector)',
                    style: TextStyle(color: Colors.white,
                        fontSize: 18),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            /// 12. InkWell
            const Text(
              '12. InkWell',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            InkWell(
              onTap: () {
                print(' InkWell được nhấn ');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('InkWell nhấn!')),
                );
              },
              onDoubleTap:  () {
                print(' InkWell được nhấn Double ');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text(' InkWell nhấn Double!')),
                );
              },
              onLongPress: () {
                print(' InkWell đang giữ ');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text(' InkWell Đang giữ')),
                );
              },

              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 150,vertical: 10),
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.blue)),
                child:  Text('Nhấn Vào (InkWell)',
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
            SizedBox(height: 50,),
          ],
        ),
      ),
    );
  }
  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }
}