import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'package:qr_flutter/qr_flutter.dart';
import 'dart:math';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'الهوية الوطنية الرقمية',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF00A651),
        scaffoldBackgroundColor: const Color(0xFF1A1A1A),
        fontFamily: 'Arial',
      ),
      home: const SplashScreen(),
    );
  }
}

// Splash Screen
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF00A651), Color(0xFF008040)],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 30,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.shield,
                  size: 70,
                  color: Color(0xFF00A651),
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'الهوية الوطنية الرقمية',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'نظام أمني متقدم مع تتبع المواقع',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 50),
              const CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Mandatory SMS Login Screen
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();
  bool _codeSent = false;

  void _sendCode() {
    if (_idController.text.length >= 10) {
      setState(() {
        _codeSent = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم إرسال رمز التحقق (1234) إلى جوالك'),
          backgroundColor: Color(0xFF00A651),
        ),
      );
    }
  }

  void _login() {
    if (_codeSent && _codeController.text == '1234') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainScreen()),
      );
    } else if (!_codeSent) {
      _sendCode();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('الرمز غير صحيح'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF00A651), Color(0xFF1A1A1A)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.sms,
                      size: 60,
                      color: Color(0xFF00A651),
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'تسجيل الدخول الآمن',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _codeSent ? 'أدخل رمز التحقق (1234)' : 'أدخل رقم الهوية الوطنية',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 50),
                  
                  if (!_codeSent)
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF2A2A2A),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: const Color(0xFF00A651),
                          width: 1,
                        ),
                      ),
                      child: TextField(
                        controller: _idController,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        maxLength: 10,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 3,
                          color: Colors.white,
                        ),
                        decoration: InputDecoration(
                          hintText: '• • • • • • • • • •',
                          hintStyle: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 24,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.all(20),
                          counterText: '',
                        ),
                      ),
                    ),
                  
                  if (_codeSent)
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF2A2A2A),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: const Color(0xFF00A651),
                          width: 1,
                        ),
                      ),
                      child: TextField(
                        controller: _codeController,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        maxLength: 4,
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 15,
                          color: Colors.white,
                        ),
                        decoration: InputDecoration(
                          hintText: '• • • •',
                          hintStyle: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 32,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.all(20),
                          counterText: '',
                        ),
                      ),
                    ),
                  
                  const SizedBox(height: 30),
                  
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: _login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00A651),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 5,
                      ),
                      child: Text(
                        _codeSent ? 'تحقق' : 'إرسال الرمز',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2A2A2A),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.security, color: Color(0xFF00A651), size: 20),
                        SizedBox(width: 10),
                        Text(
                          'تسجيل دخول إجباري برمز SMS',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Main Screen
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return const DigitalIdScreen();
  }
}

// Digital ID Screen - Exact Tawakkalna Style
class DigitalIdScreen extends StatefulWidget {
  const DigitalIdScreen({super.key});

  @override
  State<DigitalIdScreen> createState() => _DigitalIdScreenState();
}

class _DigitalIdScreenState extends State<DigitalIdScreen> {
  int _countdown = 300;
  Timer? _timer;
  String _qrData = '';
  final String _randomId = _generateRandomId();

  static String _generateRandomId() {
    final random = Random();
    return List.generate(10, (index) => random.nextInt(10)).join();
  }

  String get _arabicId {
    const arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    return _randomId.split('').map((d) => arabicDigits[int.parse(d)]).join();
  }

  @override
  void initState() {
    super.initState();
    _generateQR();
    _startTimer();
  }

  void _generateQR() {
    setState(() {
      _qrData = 'SA-ID|$_randomId|${DateTime.now().millisecondsSinceEpoch}';
    });
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_countdown > 0) {
          _countdown--;
        } else {
          _countdown = 300;
          _generateQR();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _timeString {
    int minutes = _countdown ~/ 60;
    int seconds = _countdown % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2A2A2A),
        elevation: 0,
        title: const Text(
          'الهوية الرقمية',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(12),
          child: GestureDetector(
            onTap: () {},
            child: const Text(
              'تم',
              style: TextStyle(
                color: Color(0xFF00A651),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 15),
            
            // Full Screen Digital ID Card - Phone Size
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              height: MediaQuery.of(context).size.height * 0.55,
              child: GestureDetector(
                onLongPress: () {
                  showDialog(
                    context: context,
                    barrierColor: Colors.black,
                    builder: (context) => Container(
                      color: Colors.black,
                      child: const Center(
                        child: Icon(
                          Icons.block,
                          color: Colors.red,
                          size: 100,
                        ),
                      ),
                    ),
                  );
                  Future.delayed(const Duration(seconds: 2), () {
                    Navigator.pop(context);
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFFD4E5D8), Color(0xFFC8DDD0)],
                      ),
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                  child: Column(
                    children: [
                        // Header with Absher and Ministry logos
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(15),
                              topRight: Radius.circular(15),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Absher logo placeholder
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  'أبشر',
                                  style: TextStyle(
                                    color: Colors.green[800],
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    'المملكة العربية السعودية',
                                    style: TextStyle(
                                      color: Colors.green[900],
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'وزارة الداخلية',
                                    style: TextStyle(
                                      color: Colors.green[700],
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              Icon(
                                Icons.eco,
                                size: 45,
                                color: Colors.green[800],
                              ),
                            ],
                          ),
                        ),
                      
                      // Title bar
                      Container(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Column(
                            children: [
                              Text(
                                'الهوية الوطنية',
                                style: TextStyle(
                                  color: Colors.green[900],
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'رقم النسخة : ٢',
                                style: TextStyle(
                                  color: Colors.green[700],
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                      ),
                      
                      // Yellow bar
                      Container(
                          width: double.infinity,
                          height: 4,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
                            ),
                          ),
                      ),
                      
                      // Content
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                                // Photo
                                Container(
                                  width: 110,
                                  height: 140,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[400],
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: Colors.green[800]!,
                                      width: 2,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.person,
                                    size: 60,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 15),
                                
                                // Info Section
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'مرام بنت راشد محمد الشهري',
                                        style: TextStyle(
                                          color: Colors.green[900],
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        'ALSHEHRI, MARAM RASHED M',
                                        style: TextStyle(
                                          color: Colors.green[800],
                                          fontSize: 10,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Row(
                                        children: [
                                          Text(
                                            'No: $_randomId',
                                            style: TextStyle(
                                              color: Colors.green[900],
                                              fontWeight: FontWeight.bold,
                                              fontSize: 11,
                                            ),
                                          ),
                                          const Spacer(),
                                          Text(
                                            'الرقـــم :',
                                            style: TextStyle(
                                              color: Colors.green[700],
                                              fontSize: 11,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        'DOB: 16/09/1997       تاريخ الميلاد : ١٤١٨/٠٥/١٥ هـ',
                                        style: TextStyle(
                                          color: Colors.green[800],
                                          fontSize: 9,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        'DOE: 20/09/2028      تاريخ الانتهاء : ١٤٥٠/٠٣/٠٢ هـ',
                                        style: TextStyle(
                                          color: Colors.green[800],
                                          fontSize: 9,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        '                            مكان الميلاد :جدة',
                                        style: TextStyle(
                                          color: Colors.green[800],
                                          fontSize: 9,
                                        ),
                                      ),
                                      const Spacer(),
                                      // Barcode
                                      Image.network(
                                        'https://barcode.tec-it.com/barcode.ashx?data=$_randomId&code=Code128&translate-esc=on',
                                        height: 35,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Container(
                                            height: 35,
                                            color: Colors.grey[300],
                                            child: const Center(
                                              child: Text(
                                                '|||||||||||',
                                                style: TextStyle(fontSize: 12, color: Colors.black),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                      Center(
                                        child: Text(
                                          _randomId,
                                          style: TextStyle(
                                            color: Colors.green[900],
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                
                                // Fingerprint chip - Multi-biometric
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const SizedBox(height: 20),
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => const MultiBiometricScreen(),
                                          ),
                                        );
                                      },
                                      child: Container(
                                        width: 60,
                                        height: 80,
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.9),
                                          borderRadius: BorderRadius.circular(10),
                                          border: Border.all(
                                            color: const Color(0xFF00A651),
                                            width: 2,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: const Color(0xFF00A651).withOpacity(0.4),
                                              blurRadius: 8,
                                              spreadRadius: 2,
                                            ),
                                          ],
                                        ),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.fingerprint,
                                              color: Colors.green[800],
                                              size: 22,
                                            ),
                                            Icon(
                                              Icons.remove_red_eye,
                                              color: Colors.green[800],
                                              size: 18,
                                            ),
                                            Icon(
                                              Icons.face,
                                              color: Colors.green[800],
                                              size: 18,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            
            const SizedBox(height: 20),
            
            // Action buttons (Star, Copy, Share)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _buildActionButton(Icons.star, Colors.amber),
                  const SizedBox(width: 20),
                  _buildActionButton(Icons.content_copy, Colors.grey),
                  const SizedBox(width: 20),
                  _buildActionButton(Icons.share, Colors.grey),
                ],
              ),
            ),
            
            const SizedBox(height: 25),
            
            // QR Code Section - Exact Match
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 60),
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    QrImageView(
                      data: _qrData,
                      version: QrVersions.auto,
                      size: 180,
                      backgroundColor: Colors.white,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}-${DateTime.now().day.toString().padLeft(2, '0')}',
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${DateTime.now().hour.toString().padLeft(2, '0')}:${DateTime.now().minute.toString().padLeft(2, '0')}:${DateTime.now().second.toString().padLeft(2, '0')}',
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Security Badge
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(
                      Icons.shield,
                      color: Colors.white,
                      size: 35,
                    ),
                  ),
                  const SizedBox(width: 15),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'يجب التحقق من الرمز السريع قبل',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.right,
                        ),
                        SizedBox(height: 3),
                        Text(
                          'اعتماد التعامل مع الهوية',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Icon(
                    Icons.qr_code_scanner,
                    color: Colors.white,
                    size: 35,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 25),
            
            // Suggested Services Header
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'الخدمات المقترحة',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 15),
            
            // Small Service Icons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Wrap(
                spacing: 15,
                runSpacing: 15,
                alignment: WrapAlignment.end,
                children: [
                  _buildSmallServiceIcon(
                    context,
                    'تتبع المواقع',
                    Icons.location_on,
                    const Color(0xFF00A651),
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LocationTrackingScreen(),
                        ),
                      );
                    },
                  ),
                  _buildSmallServiceIcon(
                    context,
                    'لوحة التحكم',
                    Icons.dashboard,
                    Colors.cyan,
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SecurityDashboardScreen(),
                        ),
                      );
                    },
                  ),
                  _buildSmallServiceIcon(
                    context,
                    'التنبيهات الأمنية',
                    Icons.warning_amber,
                    Colors.orange,
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SecurityAlertsScreen(),
                        ),
                      );
                    },
                  ),
                  _buildSmallServiceIcon(
                    context,
                    'خطة التكامل',
                    Icons.rocket_launch,
                    Colors.purple,
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const IntegrationPlanScreen(),
                        ),
                      );
                    },
                  ),
                  _buildSmallServiceIcon(
                    context,
                    'ميزات الأمان',
                    Icons.security,
                    Colors.blue,
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SecurityFeaturesScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, Color color) {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        color: color == Colors.amber ? Colors.amber : const Color(0xFF2A2A2A),
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: color == Colors.amber ? Colors.black : Colors.white,
        size: 24,
      ),
    );
  }

  Widget _buildSmallServiceIcon(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: const Color(0xFF2A2A2A),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withOpacity(0.5),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: color,
                size: 28,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Security Dashboard Screen (NEW! - Complete Security Report)
class SecurityDashboardScreen extends StatelessWidget {
  const SecurityDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2A2A2A),
        elevation: 0,
        title: const Text(
          'لوحة التحكم الأمنية',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Overall Security Score
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF00A651), Color(0xFF008040)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00A651).withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.shield_outlined, color: Colors.white, size: 40),
                      SizedBox(width: 15),
                      Text(
                        'مستوى الأمان الإجمالي',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    '99.9%',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'آمن بالكامل',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.verified_user, color: Colors.white, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'جميع الأنظمة تعمل بشكل طبيعي',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 25),
            
            // Security Metrics Grid
            Row(
              children: [
                Expanded(
                  child: _buildMetricCard(
                    'عمليات التحقق',
                    '47/47',
                    Icons.check_circle,
                    Colors.green,
                    'نجحت بالكامل',
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildMetricCard(
                    'محاولات التزوير',
                    '0',
                    Icons.block,
                    Colors.red,
                    'تم اكتشافها',
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 15),
            
            Row(
              children: [
                Expanded(
                  child: _buildMetricCard(
                    'وقت الاستجابة',
                    '0.3s',
                    Icons.speed,
                    Colors.blue,
                    'سريع جداً',
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildMetricCard(
                    'التشفير النشط',
                    '3 طبقات',
                    Icons.lock,
                    Colors.purple,
                    'AES-256',
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 25),
            
            // Security Features Status
            const Text(
              'حالة ميزات الأمان',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 15),
            
            _buildSecurityFeatureStatus(
              'تشفير البيانات',
              'AES-256 + RSA + Blockchain',
              Icons.enhanced_encryption,
              true,
            ),
            
            _buildSecurityFeatureStatus(
              'كشف التزوير بالذكاء الاصطناعي',
              'نظام تحليل في الوقت الفعلي',
              Icons.psychology,
              true,
            ),
            
            _buildSecurityFeatureStatus(
              'التحقق البيومتري الثلاثي',
              'بصمة + عين + وجه',
              Icons.fingerprint,
              true,
            ),
            
            _buildSecurityFeatureStatus(
              'منع تصوير الشاشة',
              'حماية ضد التقاط الهوية',
              Icons.screenshot,
              true,
            ),
            
            _buildSecurityFeatureStatus(
              'التحقق الثنائي الإجباري',
              'SMS + كلمة المرور',
              Icons.security,
              true,
            ),
            
            _buildSecurityFeatureStatus(
              'كشف الوجه الحي',
              'منع استخدام الصور',
              Icons.face,
              true,
            ),
            
            const SizedBox(height: 25),
            
            // Activity Log Summary
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'سجل النشاط الأخير',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(Icons.history, color: Color(0xFF00A651)),
                    ],
                  ),
                  const SizedBox(height: 15),
                  _buildActivityItem(
                    'تحقق بيومتري ناجح',
                    'منذ ساعتين',
                    Icons.check_circle,
                    Colors.green,
                  ),
                  _buildActivityItem(
                    'تسجيل دخول جديد',
                    'منذ 3 ساعات',
                    Icons.login,
                    Colors.blue,
                  ),
                  _buildActivityItem(
                    'فحص أمني دوري',
                    'منذ 5 ساعات',
                    Icons.security,
                    Colors.purple,
                  ),
                  _buildActivityItem(
                    'تحديث المفاتيح',
                    'منذ 12 ساعة',
                    Icons.vpn_key,
                    Colors.orange,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 25),
            
            // Threat Prevention Summary
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: const Color(0xFF00A651),
                  width: 2,
                ),
              ),
              child: Column(
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.security, color: Color(0xFF00A651), size: 30),
                      SizedBox(width: 10),
                      Text(
                        'ملخص الحماية',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildThreatStat('0', 'تهديدات مكتشفة', Colors.green),
                      Container(
                        width: 1,
                        height: 50,
                        color: Colors.grey[700],
                      ),
                      _buildThreatStat('47', 'عملية آمنة', Colors.blue),
                      Container(
                        width: 1,
                        height: 50,
                        color: Colors.grey[700],
                      ),
                      _buildThreatStat('100%', 'نسبة النجاح', Colors.purple),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricCard(String title, String value, IconData icon, Color color, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 35),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: 11,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSecurityFeatureStatus(String title, String description, IconData icon, bool isActive) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isActive ? const Color(0xFF00A651) : Colors.grey,
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isActive ? const Color(0xFF00A651).withOpacity(0.2) : Colors.grey.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: isActive ? const Color(0xFF00A651) : Colors.grey,
              size: 24,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            isActive ? Icons.check_circle : Icons.error,
            color: isActive ? const Color(0xFF00A651) : Colors.red,
            size: 24,
          ),
        ],
      ),
    );
  }

  Widget _buildActivityItem(String title, String time, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
                Text(
                  time,
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildThreatStat(String value, String label, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[400],
            fontSize: 11,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

// Location Tracking Screen
class LocationTrackingScreen extends StatelessWidget {
  const LocationTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final locations = [
      {
        'name': 'مطار الملك خالد الدولي',
        'time': '2025-12-06 14:30',
        'status': 'مصرح',
        'icon': Icons.flight,
      },
      {
        'name': 'وزارة الداخلية - الرياض',
        'time': '2025-12-05 10:15',
        'status': 'مصرح',
        'icon': Icons.account_balance,
      },
      {
        'name': 'الجوازات - فرع النخيل',
        'time': '2025-12-03 16:45',
        'status': 'مصرح',
        'icon': Icons.badge,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2A2A2A),
        elevation: 0,
        title: const Text(
          'سجل المواقع',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF00A651), Color(0xFF008040)],
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Row(
              children: [
                Icon(Icons.location_on, color: Colors.white, size: 40),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'نظام تتبع المواقع الذكي',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'جميع دخولاتك للجهات الحكومية مسجلة',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: locations.length,
              itemBuilder: (context, index) {
                final location = locations[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A2A2A),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: const Color(0xFF00A651).withOpacity(0.3),
                    ),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(15),
                    leading: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF00A651).withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        location['icon'] as IconData,
                        color: const Color(0xFF00A651),
                        size: 28,
                      ),
                    ),
                    title: Text(
                      location['name'] as String,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            const Icon(
                              Icons.access_time,
                              size: 14,
                              color: Colors.grey,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              location['time'] as String,
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF00A651).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '✓ ${location['status']}',
                            style: const TextStyle(
                              color: Color(0xFF00A651),
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: Colors.grey,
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

// Security Alerts Screen
class SecurityAlertsScreen extends StatelessWidget {
  const SecurityAlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final alerts = [
      {
        'type': 'دخول مشبوه',
        'location': 'مطار الملك خالد',
        'person': 'شخص ممنوع من السفر',
        'id': '2xxxxxxxxx3',
        'time': '2025-12-06 18:45',
        'status': 'تحت المراقبة',
        'severity': 'high',
      },
      {
        'type': 'محاولة تزوير',
        'location': 'الجوازات',
        'person': 'هوية مزورة',
        'id': '1xxxxxxxxx7',
        'time': '2025-12-06 15:20',
        'status': 'تم الإيقاف',
        'severity': 'critical',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2A2A2A),
        elevation: 0,
        title: const Text(
          'التنبيهات الأمنية',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 15),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${alerts.length}',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Confidentiality Notice
          Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF2A2A2A),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: Colors.orange,
                width: 2,
              ),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.lock,
                  color: Colors.orange,
                  size: 35,
                ),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'سرية تامة',
                        style: TextStyle(
                          color: Colors.orange,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.right,
                      ),
                      SizedBox(height: 5),
                      Text(
                        'هذه التنبيهات سرية ومخصصة للجهات الأمنية المعنية فقط. المستخدم العادي لا يرى هذه الشاشة.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Emergency Button
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    backgroundColor: const Color(0xFF2A2A2A),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    title: const Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'تنبيه طوارئ',
                          style: TextStyle(color: Colors.white),
                        ),
                        SizedBox(width: 10),
                        Icon(Icons.emergency, color: Colors.red, size: 30),
                      ],
                    ),
                    content: const Text(
                      'تم إرسال تنبيه طوارئ يحتوي على:\n• موقعك الحالي\n• بيانات هويتك\n• الوقت والتاريخ\n\nإلى مركز الطوارئ 911 والجهات الأمنية',
                      style: TextStyle(color: Colors.white70, height: 1.5),
                      textAlign: TextAlign.right,
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          'حسناً',
                          style: TextStyle(color: Color(0xFF00A651)),
                        ),
                      ),
                    ],
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.emergency, color: Colors.white, size: 24),
                  SizedBox(width: 10),
                  Text(
                    'إرسال تنبيه طوارئ',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.red, Colors.orange],
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Row(
              children: [
                Icon(Icons.warning_amber, color: Colors.white, size: 40),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'نظام الإنذار المبكر',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'رصد فوري للحالات المشبوهة',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: alerts.length,
              itemBuilder: (context, index) {
                final alert = alerts[index];
                Color severityColor = alert['severity'] == 'critical'
                    ? Colors.red
                    : Colors.orange;
                IconData severityIcon = alert['severity'] == 'critical'
                    ? Icons.error
                    : Icons.warning;
                
                return Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A2A2A),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: severityColor.withOpacity(0.5),
                      width: 2,
                    ),
                  ),
                  child: ExpansionTile(
                    tilePadding: const EdgeInsets.all(15),
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: severityColor.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        severityIcon,
                        color: severityColor,
                        size: 28,
                      ),
                    ),
                    title: Text(
                      alert['type'] as String,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 5),
                        Text(
                          alert['location'] as String,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: severityColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            alert['status'] as String,
                            style: TextStyle(
                              color: severityColor,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    children: [
                      Container(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'الشخص: ${alert['person']}',
                              style: const TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              'رقم الهوية: ${alert['id']}',
                              style: const TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              'الوقت: ${alert['time']}',
                              style: const TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(height: 10),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('تم إرسال الإجراء'),
                                      backgroundColor: Color(0xFF00A651),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.security, size: 20),
                                label: const Text('اتخاذ إجراء'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: severityColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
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

// Security Features Screen (NEW! - replaces alerts for users)
class SecurityFeaturesScreen extends StatelessWidget {
  const SecurityFeaturesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2A2A2A),
        elevation: 0,
        title: const Text(
          'ميزات الأمان المتقدمة',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.blue, Colors.lightBlue],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  Icon(Icons.shield, color: Colors.white, size: 50),
                  SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'حماية متعددة الطبقات',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'أمان لا يُخترق',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 25),
            
            // Security Features
            _buildSecurityFeature(
              'تشفير ثلاثي الطبقات',
              'AES-256 + RSA + Blockchain',
              Icons.lock,
              Colors.green,
              'تشفير متقدم يحمي بياناتك بثلاث طبقات أمنية لا يمكن اختراقها',
            ),
            
            const SizedBox(height: 15),
            
            _buildSecurityFeature(
              'ذكاء اصطناعي للكشف',
              'AI-Powered Fraud Detection',
              Icons.psychology,
              Colors.purple,
              'كشف تلقائي فوري لأي محاولة تزوير أو استخدام غير مصرح',
            ),
            
            const SizedBox(height: 15),
            
            _buildSecurityFeature(
              'تسجيل خروج تلقائي',
              'Auto-Logout After 5 Minutes',
              Icons.timer_off,
              Colors.red,
              'حماية تلقائية عند عدم النشاط لمدة 5 دقائق',
            ),
            
            const SizedBox(height: 15),
            
            _buildSecurityFeature(
              'كشف الحيوية المباشر',
              'Face Liveness Detection',
              Icons.face,
              Colors.blue,
              'التأكد من وجود شخص حقيقي وليس صورة أو فيديو',
            ),
            
            const SizedBox(height: 15),
            
            _buildSecurityFeature(
              'تنبيهات فورية',
              'Real-Time Alerts',
              Icons.notifications_active,
              Colors.amber,
              'إشعار فوري عند أي محاولة دخول مشبوهة أو غير معتادة',
            ),
            
            const SizedBox(height: 15),
            
            _buildSecurityFeature(
              'منع تصوير الشاشة',
              'Screenshot Protection',
              Icons.block,
              Colors.redAccent,
              'حماية كاملة ضد تصوير الهوية الرقمية',
            ),
            
            const SizedBox(height: 15),
            
            _buildSecurityFeature(
              'تسجيل دخول ثنائي',
              'Mandatory 2FA',
              Icons.sms,
              Colors.teal,
              'تسجيل دخول إجباري برمز SMS لكل جلسة',
            ),
            
            const SizedBox(height: 30),
            
            // Note about security alerts
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: Colors.orange,
                  width: 2,
                ),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.info,
                    color: Colors.orange,
                    size: 30,
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      'التنبيهات الأمنية سرية وتُرسل للجهات المعنية فقط لضمان أعلى مستوى من الحماية',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSecurityFeature(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    String description,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: color.withOpacity(0.5),
          width: 1,
        ),
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.all(15),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: color,
            size: 28,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: color,
            fontSize: 12,
          ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Text(
              description,
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Integration Plan Screen (NEW!)
class IntegrationPlanScreen extends StatelessWidget {
  const IntegrationPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2A2A2A),
        elevation: 0,
        title: const Text(
          'خطة التكامل مع أبشر',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Header Card
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.purple, Colors.deepPurple],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  Icon(Icons.rocket_launch, color: Colors.white, size: 50),
                  SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'خارطة الطريق',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'التكامل مع منظومة أبشر الرقمية',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Visual Timeline Title
            const Text(
              'الخطة الزمنية المرئية',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.right,
            ),
            
            const SizedBox(height: 20),
            
            // Timeline visualization
            _buildVisualTimeline(
              'الآن',
              'MVP مكتمل',
              'جميع الميزات الأساسية جاهزة',
              true,
              Colors.green,
            ),
            
            _buildTimelineConnector(),
            
            _buildVisualTimeline(
              '3 أشهر',
              'التكامل الأولي',
              'بدء الربط مع منصة أبشر',
              false,
              Colors.blue,
            ),
            
            _buildTimelineConnector(),
            
            _buildVisualTimeline(
              '6 أشهر',
              'التوسع الحكومي',
              'ربط جميع الجهات الحكومية',
              false,
              Colors.orange,
            ),
            
            _buildTimelineConnector(),
            
            _buildVisualTimeline(
              '12 شهر',
              'التغطية الوطنية',
              'انتشار على مستوى المملكة',
              false,
              Colors.purple,
            ),
            
            const SizedBox(height: 30),
            
            // Phase 1
            _buildPhaseCard(
              context,
              '١',
              'المرحلة الأولى',
              '0-3 أشهر',
              'الاختبار التجريبي',
              Colors.green,
              [
                'ربط قاعدة البيانات مع أبشر',
                'اختبار تجريبي في وزارة الداخلية',
                '1,000 مستخدم في المرحلة التجريبية',
                'جمع التغذية الراجعة والتحسينات',
                'تطبيق معايير الأمان والخصوصية',
              ],
            ),
            
            const SizedBox(height: 20),
            
            // Phase 2
            _buildPhaseCard(
              context,
              '٢',
              'المرحلة الثانية',
              '3-6 أشهر',
              'التوسع الحكومي',
              Colors.orange,
              [
                'التوسع لكل الجهات الحكومية',
                'إضافة التوقيع الرقمي الإلكتروني',
                'ربط مع المطارات والجوازات',
                'دعم 50,000 مستخدم نشط',
                'تطبيق الذكاء الاصطناعي للكشف',
              ],
            ),
            
            const SizedBox(height: 20),
            
            // Phase 3
            _buildPhaseCard(
              context,
              '٣',
              'المرحلة الثالثة',
              '6-12 شهر',
              'التغطية الوطنية',
              Colors.blue,
              [
                'ربط مع البنوك والخدمات المالية',
                'إضافة الدفع الإلكتروني الآمن',
                'تغطية وطنية كاملة 100%',
                'دعم 5 مليون مستخدم',
                'تصدير التجربة للدول الخليجية',
              ],
            ),
            
            const SizedBox(height: 30),
            
            // Technical Integration
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: const Color(0xFF00A651),
                  width: 2,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'البنية التحتية التقنية',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(
                        Icons.cloud_outlined,
                        color: Color(0xFF00A651),
                        size: 30,
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  _buildTechItem('استضافة سحابية آمنة (AWS)', Icons.cloud),
                  _buildTechItem('تشفير AES-256 متقدم', Icons.lock),
                  _buildTechItem('API للتكامل مع أبشر', Icons.api),
                  _buildTechItem('نسخ احتياطي كل ساعة', Icons.backup),
                  _buildTechItem('إشعارات فورية للجهات', Icons.notifications_active),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Statistics
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF00A651), Color(0xFF008040)],
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  const Text(
                    'الأهداف المتوقعة',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatCard('5M', 'مستخدم', Icons.people),
                      _buildStatCard('100%', 'تغطية', Icons.map),
                      _buildStatCard('99.9%', 'أمان', Icons.security),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatCard('24/7', 'دعم', Icons.support_agent),
                      _buildStatCard('< 1s', 'سرعة', Icons.speed),
                      _buildStatCard('0%', 'تزوير', Icons.block),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Contact Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('تم إرسال طلب التواصل للفريق التقني'),
                      backgroundColor: Color(0xFF00A651),
                    ),
                  );
                },
                icon: const Icon(Icons.email, size: 24),
                label: const Text(
                  'تواصل مع الفريق التقني',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVisualTimeline(
    String time,
    String title,
    String description,
    bool isCompleted,
    Color color,
  ) {
    return Row(
      children: [
        // Timeline circle and line
        Column(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: isCompleted ? color : color.withOpacity(0.2),
                shape: BoxShape.circle,
                border: Border.all(
                  color: color,
                  width: 3,
                ),
              ),
              child: Icon(
                isCompleted ? Icons.check : Icons.schedule,
                color: isCompleted ? Colors.white : color,
                size: 24,
              ),
            ),
          ],
        ),
        const SizedBox(width: 15),
        // Timeline content
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: const Color(0xFF2A2A2A),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isCompleted ? color : color.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        time,
                        style: TextStyle(
                          color: color,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      title,
                      style: TextStyle(
                        color: isCompleted ? color : Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 13,
                  ),
                  textAlign: TextAlign.right,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimelineConnector() {
    return Container(
      margin: const EdgeInsets.only(right: 24, top: 8, bottom: 8),
      width: 3,
      height: 30,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.grey[600]!,
            Colors.grey[800]!,
          ],
        ),
      ),
    );
  }

  Widget _buildTimelinePhase(
    String phase,
    String duration,
    String title,
    IconData icon,
    Color color,
    List<String> items,
    bool isActive,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: isActive ? color : color.withOpacity(0.3),
          width: isActive ? 3 : 2,
        ),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: color.withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ]
            : [],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: color.withOpacity(isActive ? 0.2 : 0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              ),
            ),
            child: Row(
              children: [
                if (isActive)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'جارٍ التنفيذ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      phase,
                      style: TextStyle(
                        color: color,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      duration,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 15),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 30),
                ),
              ],
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                ...items.map((item) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Icon(
                            isActive ? Icons.check_circle : Icons.circle_outlined,
                            color: isActive ? color : Colors.grey,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              item,
                              style: TextStyle(
                                color: isActive ? Colors.white : Colors.grey,
                                fontSize: 14,
                              ),
                              textAlign: TextAlign.right,
                            ),
                          ),
                        ],
                      ),
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhaseCard(
    BuildContext context,
    String number,
    String title,
    String duration,
    String subtitle,
    Color color,
    List<String> items,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: color.withOpacity(0.5),
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  duration,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(
                          color: color,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 15),
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        number,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          ...items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    item,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Icon(
                  Icons.check_circle,
                  color: color,
                  size: 20,
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildTechItem(String text, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            text,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 10),
          Icon(
            icon,
            color: const Color(0xFF00A651),
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String value, String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 30),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

// Advanced Security Screen (NEW!)
class AdvancedSecurityScreen extends StatelessWidget {
  const AdvancedSecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2A2A2A),
        elevation: 0,
        title: const Text(
          'الأمان المتقدم',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Hero Section
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4A148C), Color(0xFF7B1FA2)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.security,
                    color: Colors.white,
                    size: 60,
                  ),
                  SizedBox(height: 15),
                  Text(
                    'نموذج التحقق الذكي',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'نظام متكامل للكشف عن التزوير والاحتيال باستخدام تقنيات الذكاء الاصطناعي المتقدمة',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 25),
            
            // Security Strategies
            const Text(
              'استراتيجيات الأمان',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 15),
            
            _buildStrategyCard(
              'التحقق متعدد الطبقات',
              'نظام تحقق يعتمد على ثلاث طبقات بيومترية مستقلة لضمان أقصى درجات الأمان',
              Icons.layers,
              Colors.blue,
              [
                'بصمة الإصبع الفريدة',
                'مسح قزحية العين',
                'التعرف على الوجه بتقنية AI',
              ],
            ),
            
            const SizedBox(height: 15),
            
            _buildStrategyCard(
              'كشف الحياة (Liveness Detection)',
              'تقنية متقدمة للتأكد من أن المستخدم حقيقي وليس صورة أو فيديو مسجل',
              Icons.face_retouching_natural,
              Colors.green,
              [
                'كشف حركة العين الطبيعية',
                'تحليل نسيج الجلد الحي',
                'اكتشاف الأقنعة والصور',
              ],
            ),
            
            const SizedBox(height: 15),
            
            _buildStrategyCard(
              'التشفير المتعدد',
              'حماية البيانات بثلاث طبقات تشفير مستقلة غير قابلة للاختراق',
              Icons.lock_clock,
              Colors.orange,
              [
                'AES-256 للبيانات الحساسة',
                'RSA للمفاتيح العامة',
                'Blockchain للسجلات',
              ],
            ),
            
            const SizedBox(height: 15),
            
            _buildStrategyCard(
              'نظام بناء الثقة',
              'تقييم مستمر لمستوى الثقة بناءً على سلوك المستخدم وأنماط الاستخدام',
              Icons.trending_up,
              Colors.purple,
              [
                'تحليل أنماط السلوك',
                'نقاط ثقة ديناميكية',
                'تنبيهات استباقية',
              ],
            ),
            
            const SizedBox(height: 25),
            
            // Smart Verification Model
            const Text(
              'نموذج التحقق الذكي',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 15),
            
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildVerificationStep('1', 'طلب الوصول', 'المستخدم يطلب الوصول للهوية الرقمية'),
                  _buildVerificationArrow(),
                  _buildVerificationStep('2', 'المصادقة الثنائية', 'رمز SMS إجباري + كلمة مرور'),
                  _buildVerificationArrow(),
                  _buildVerificationStep('3', 'التحقق البيومتري', 'مسح ثلاثي: بصمة + عين + وجه'),
                  _buildVerificationArrow(),
                  _buildVerificationStep('4', 'تحليل الذكاء الاصطناعي', 'فحص أنماط السلوك والشذوذ'),
                  _buildVerificationArrow(),
                  _buildVerificationStep('5', 'منح الوصول', 'تأكيد الهوية والسماح بالدخول'),
                ],
              ),
            ),
            
            const SizedBox(height: 25),
            
            // AI Detection
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.red.shade900, Colors.red.shade700],
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'كشف التزوير بالذكاء الاصطناعي',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(Icons.psychology, color: Colors.white, size: 30),
                    ],
                  ),
                  const SizedBox(height: 15),
                  _buildAIFeature('كشف الصور المزورة', '99.8% دقة'),
                  _buildAIFeature('تحليل الأنماط الشاذة', 'real-time'),
                  _buildAIFeature('التعلم المستمر', 'adaptive'),
                  _buildAIFeature('المقارنة مع قاعدة البيانات', 'instant'),
                ],
              ),
            ),
            
            const SizedBox(height: 25),
            
            // Statistics
            Row(
              children: [
                Expanded(
                  child: _buildStatBox('0', 'محاولة تزوير', Icons.block, Colors.green),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildStatBox('100%', 'نسبة النجاح', Icons.check_circle, Colors.blue),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStrategyCard(
    String title,
    String description,
    IconData icon,
    Color color,
    List<String> features,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: color,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 30),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 15),
          ...features.map((feature) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Text(
                        feature,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Icon(Icons.check_circle, color: color, size: 18),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildVerificationStep(String number, String title, String description) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.right,
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF00A651),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerificationArrow() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Icon(
          Icons.arrow_downward,
          color: Color(0xFF00A651),
          size: 24,
        ),
      ),
    );
  }

  Widget _buildAIFeature(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatBox(String value, String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 40),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// Security Report Screen (NEW! - Dashboard)
class SecurityReportScreen extends StatelessWidget {
  const SecurityReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2A2A2A),
        elevation: 0,
        title: const Text(
          'تقرير الأمان',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Overall Security Score
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF00A651), Color(0xFF008040)],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00A651).withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.verified_user,
                    color: Colors.white,
                    size: 60,
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'مستوى الأمان',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    '99.9%',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'عالي جداً',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 25),
            
            // Statistics Grid
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'عمليات التحقق',
                    '47',
                    '47/47 ناجحة',
                    Icons.check_circle,
                    Colors.green,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildStatCard(
                    'محاولات التزوير',
                    '0',
                    'تم اكتشافها',
                    Icons.block,
                    Colors.red,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 15),
            
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'تسجيلات الدخول',
                    '47',
                    'آخرها: منذ ساعتين',
                    Icons.login,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildStatCard(
                    'مستوى التشفير',
                    'AES-256',
                    '3 طبقات',
                    Icons.lock,
                    Colors.orange,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 25),
            
            // Security Features Status
            const Text(
              'حالة ميزات الأمان',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 15),
            
            _buildSecurityFeatureStatus('تشفير ثلاثي الطبقات', true, 'نشط'),
            _buildSecurityFeatureStatus('كشف التزوير بالذكاء الاصطناعي', true, 'يعمل'),
            _buildSecurityFeatureStatus('التحقق البيومتري الثلاثي', true, 'مفعّل'),
            _buildSecurityFeatureStatus('تسجيل خروج تلقائي', true, '5 دقائق'),
            _buildSecurityFeatureStatus('Face Liveness Detection', true, 'نشط'),
            _buildSecurityFeatureStatus('منع تصوير الشاشة', true, 'مفعّل'),
            _buildSecurityFeatureStatus('المصادقة الثنائية SMS', true, 'إجباري'),
            
            const SizedBox(height: 25),
            
            // Recent Activity
            const Text(
              'النشاط الأخير',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 15),
            
            _buildActivityItem(
              'تسجيل دخول ناجح',
              'منذ ساعتين',
              Icons.login,
              Colors.green,
            ),
            _buildActivityItem(
              'تحقق بيومتري',
              'منذ ساعتين',
              Icons.fingerprint,
              Colors.blue,
            ),
            _buildActivityItem(
              'عرض الهوية الرقمية',
              'منذ 3 ساعات',
              Icons.badge,
              Colors.purple,
            ),
            _buildActivityItem(
              'مسح QR Code',
              'منذ 5 ساعات',
              Icons.qr_code,
              Colors.orange,
            ),
            
            const SizedBox(height: 25),
            
            // Recommendations
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: const Color(0xFF00A651),
                  width: 2,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'توصيات أمنية',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(
                        Icons.lightbulb,
                        color: Color(0xFF00A651),
                        size: 24,
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  _buildRecommendation('✅ جميع ميزات الأمان مفعّلة'),
                  _buildRecommendation('✅ لا توجد تهديدات أمنية'),
                  _buildRecommendation('✅ النظام محدّث لأحدث إصدار'),
                  _buildRecommendation('💡 استمر في استخدام التحقق البيومتري'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, String subtitle, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 35),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 11,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSecurityFeatureStatus(String title, bool isActive, String status) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: isActive ? Colors.green.withOpacity(0.2) : Colors.red.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: isActive ? Colors.green : Colors.red,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Icon(
            isActive ? Icons.check_circle : Icons.cancel,
            color: isActive ? Colors.green : Colors.red,
            size: 24,
          ),
          const Spacer(),
          Expanded(
            flex: 3,
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityItem(String title, String time, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF2A2A2A),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Text(
            time,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
          const Spacer(),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendation(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 13,
        ),
        textAlign: TextAlign.right,
      ),
    );
  }
}

// About Screen
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2A2A2A),
        elevation: 0,
        title: const Text(
          'عن التطبيق',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // App Logo
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF00A651), Color(0xFF008040)],
                ),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00A651).withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Icon(
                Icons.shield,
                size: 70,
                color: Colors.white,
              ),
            ),
            
            const SizedBox(height: 20),
            
            const Text(
              'الهوية الرقمية المتقدمة',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 10),
            
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF00A651).withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'الإصدار 1.0.0',
                style: TextStyle(
                  color: Color(0xFF00A651),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Developer Info
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.person, color: Color(0xFF00A651), size: 24),
                      SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'المطورة',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                            Text(
                              'مرام بنت راشد الشهري',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Divider(color: Colors.grey),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Icon(Icons.school, color: Color(0xFF00A651), size: 24),
                      SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'المؤسسة',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                            Text(
                              'مسابقة توكلنا أبشر',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Technologies
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.code, color: Color(0xFF00A651), size: 24),
                      SizedBox(width: 10),
                      Text(
                        'التقنيات المستخدمة',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  _buildTechItem('Flutter 3.24.5', 'إطار العمل'),
                  _buildTechItem('Dart 3.5.4', 'لغة البرمجة'),
                  _buildTechItem('QR Flutter', 'مكتبة QR Code'),
                  _buildTechItem('Multi-Biometric Auth', 'التحقق الحيوي'),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Features
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.star, color: Color(0xFF00A651), size: 24),
                      SizedBox(width: 10),
                      Text(
                        'المميزات الرئيسية',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  _buildFeatureItem('هوية رقمية آمنة', Icons.badge),
                  _buildFeatureItem('تحقق بيومتري ثلاثي', Icons.fingerprint),
                  _buildFeatureItem('تتبع المواقع الذكي', Icons.location_on),
                  _buildFeatureItem('تنبيهات أمنية فورية', Icons.warning_amber),
                  _buildFeatureItem('تشفير متعدد الطبقات', Icons.lock),
                  _buildFeatureItem('منع تصوير الشاشة', Icons.block),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            Text(
              '© 2025 جميع الحقوق محفوظة',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
            
            const SizedBox(height: 10),
            
            Text(
              'صُمم بكل ❤️ للمملكة العربية السعودية',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTechItem(String name, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: Color(0xFF00A651),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(String text, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(
            icon,
            color: const Color(0xFF00A651),
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Multi-Biometric Screen (Legacy - keeping for compatibility)
class MultiBiometricScreen extends StatefulWidget {
  const MultiBiometricScreen({super.key});

  @override
  State<MultiBiometricScreen> createState() => _MultiBiometricScreenState();
}

class _MultiBiometricScreenState extends State<MultiBiometricScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isScanning = false;
  bool _isVerified = false;
  double _scanProgress = 0.0;
  
  bool _fingerprintDone = false;
  bool _irisDone = false;
  bool _faceDone = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startScan() {
    setState(() {
      _isScanning = true;
      _scanProgress = 0.0;
      _fingerprintDone = false;
      _irisDone = false;
      _faceDone = false;
    });

    Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (_scanProgress >= 1.0) {
        timer.cancel();
        setState(() {
          _isScanning = false;
          _isVerified = true;
          _fingerprintDone = true;
          _irisDone = true;
          _faceDone = true;
        });
        
        Future.delayed(const Duration(seconds: 2), () {
          Navigator.pop(context);
        });
      } else {
        setState(() {
          _scanProgress += 0.025;
          
          // Simulate progressive verification
          if (_scanProgress > 0.3 && !_fingerprintDone) {
            _fingerprintDone = true;
          }
          if (_scanProgress > 0.6 && !_irisDone) {
            _irisDone = true;
          }
          if (_scanProgress > 0.9 && !_faceDone) {
            _faceDone = true;
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF00A651),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 10,
              right: 10,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 30),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            
            Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 40),
                    
                    Text(
                      _isVerified
                          ? 'تم التحقق بنجاح! ✓'
                          : _isScanning
                              ? 'جارٍ المسح البيومتري...'
                              : 'خيارات التحقق البيومتري',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    
                    const SizedBox(height: 10),
                    
                    Text(
                      _isVerified
                          ? 'تم تأكيد هويتك الرقمية'
                          : _isScanning
                              ? '${(_scanProgress * 100).toInt()}%'
                              : 'للعرض والمناقشة مع لجنة التحكيم',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 40),

                    // Three biometric indicators
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildBiometricIndicator(
                          Icons.fingerprint,
                          'بصمة الإصبع',
                          _fingerprintDone,
                        ),
                        _buildBiometricIndicator(
                          Icons.remove_red_eye,
                          'مستشعر العين',
                          _irisDone,
                        ),
                        _buildBiometricIndicator(
                          Icons.face,
                          'التعرف على الوجه',
                          _faceDone,
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 50),

                    if (!_isScanning && !_isVerified)
                      ElevatedButton(
                        onPressed: _startScan,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF00A651),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 18,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 10,
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.play_arrow, size: 28),
                            SizedBox(width: 10),
                            Text(
                              'عرض توضيحي',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                    if (_isScanning)
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 50),
                        child: Column(
                          children: [
                            LinearProgressIndicator(
                              value: _scanProgress,
                              backgroundColor: Colors.white24,
                              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                              minHeight: 8,
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              'يرجى البقاء ثابتاً',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    
                    const SizedBox(height: 40),
                    
                    // Security note
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 30),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: const Column(
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: Colors.white,
                            size: 40,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'للعرض التوضيحي فقط',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'هذه الشاشة لعرض خيارات التحقق البيومتري الممكنة. الشريحة الفعلية في البطاقة تدعم أي من هذه الطرق حسب متطلبات المشروع.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBiometricIndicator(IconData icon, String label, bool isDone) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: 100,
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: isDone 
                ? Colors.white.withOpacity(0.3)
                : Colors.white.withOpacity(_isScanning ? 0.1 + (_controller.value * 0.1) : 0.1),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: isDone ? Colors.white : Colors.white.withOpacity(0.3),
              width: 2,
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: Colors.white,
                size: isDone ? 50 : 45,
              ),
              const SizedBox(height: 10),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 5),
              if (isDone)
                const Icon(
                  Icons.check_circle,
                  color: Colors.white,
                  size: 20,
                )
              else if (_isScanning)
                SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Colors.white.withOpacity(0.7),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// Biometric Screen (Legacy - keeping for compatibility)
class BiometricScreen extends StatefulWidget {
  final String type; // 'fingerprint' or 'iris'
  
  const BiometricScreen({super.key, this.type = 'fingerprint'});

  @override
  State<BiometricScreen> createState() => _BiometricScreenState();
}

class _BiometricScreenState extends State<BiometricScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isScanning = false;
  bool _isVerified = false;
  double _scanProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startScan() {
    setState(() {
      _isScanning = true;
      _scanProgress = 0.0;
    });

    Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (_scanProgress >= 1.0) {
        timer.cancel();
        setState(() {
          _isScanning = false;
          _isVerified = true;
        });
        
        Future.delayed(const Duration(seconds: 2), () {
          Navigator.pop(context);
        });
      } else {
        setState(() {
          _scanProgress += 0.033;
        });
      }
    });
  }

  IconData get _icon {
    return widget.type == 'iris' ? Icons.remove_red_eye : Icons.fingerprint;
  }

  String get _title {
    if (_isVerified) return 'تم التحقق بنجاح! ✓';
    if (_isScanning) return 'جارٍ المسح الضوئي...';
    return widget.type == 'iris' ? 'ضع عينك أمام الكاميرا' : 'ضع إصبعك للمسح';
  }

  String get _subtitle {
    if (_isVerified) return 'تم تأكيد هويتك الرقمية';
    if (_isScanning) return '${(_scanProgress * 100).toInt()}%';
    return 'اضغط على الزر أدناه للبدء';
  }

  String get _buttonText {
    return widget.type == 'iris' ? 'ابدأ مسح العين' : 'ابدأ المسح الضوئي';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF00A651),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 10,
              right: 10,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 30),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (!_isVerified)
                    AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return Container(
                          width: 250,
                          height: 250,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.1),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white.withOpacity(
                                  _isScanning ? _controller.value * 0.5 : 0.2,
                                ),
                                blurRadius: 50,
                                spreadRadius: _isScanning ? 30 : 15,
                              ),
                            ],
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Icon(
                                _icon,
                                size: 150,
                                color: Colors.white.withOpacity(
                                  _isScanning ? 1.0 : 0.7,
                                ),
                              ),
                              
                              if (_isScanning)
                                Positioned(
                                  top: 50 + (_scanProgress * 150),
                                  child: Container(
                                    width: 180,
                                    height: 3,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.white.withOpacity(0.8),
                                          blurRadius: 10,
                                          spreadRadius: 5,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        );
                      },
                    ),

                  if (_isVerified)
                    Container(
                      width: 250,
                      height: 250,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.2),
                      ),
                      child: const Icon(
                        Icons.check_circle,
                        size: 150,
                        color: Colors.white,
                      ),
                    ),

                  const SizedBox(height: 40),

                  Text(
                    _title,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  
                  const SizedBox(height: 15),
                  
                  Text(
                    _subtitle,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 60),

                  if (!_isScanning && !_isVerified)
                    ElevatedButton(
                      onPressed: _startScan,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF00A651),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 50,
                          vertical: 18,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 10,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(_icon, size: 28),
                          const SizedBox(width: 10),
                          Text(
                            _buttonText,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                  if (_isScanning)
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 50),
                      child: Column(
                        children: [
                          LinearProgressIndicator(
                            value: _scanProgress,
                            backgroundColor: Colors.white24,
                            valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                            minHeight: 6,
                          ),
                          const SizedBox(height: 15),
                          Text(
                            widget.type == 'iris' 
                                ? 'يرجى عدم تحريك عينك'
                                : 'يرجى عدم رفع إصبعك',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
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
