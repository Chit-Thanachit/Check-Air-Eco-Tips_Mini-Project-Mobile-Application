import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';

class DetailScreen extends StatefulWidget {
  final String cityName;
  final String cityNameTH;
  final double latitude;
  final double longitude;

  const DetailScreen({
    super.key,
    required this.cityName,
    required this.cityNameTH,
    required this.latitude,
    required this.longitude,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  Map<String, dynamic>? airData;
  Map<String, dynamic>? weatherData;
  bool isLoading = true;
  bool hasError = false;
  String errorMessage = '';
  Timer? _autoRefreshTimer;

  @override
  void initState() {
    super.initState();
    fetchData();
    // อัปเดตอัตโนมัติทุก 1 ชั่วโมง
    _autoRefreshTimer = Timer.periodic(const Duration(hours: 1), (_) {
      fetchData();
    });
  }

  @override
  void dispose() {
    _autoRefreshTimer?.cancel();
    super.dispose();
  }

  // ดึงข้อมูลคุณภาพอากาศและสภาพอากาศจาก Open-Meteo API (ฟรี ไม่ต้องใช้ API Key)
  Future<void> fetchData() async {
    setState(() {
      isLoading = true;
      hasError = false;
    });

    try {
      final airUrl = Uri.parse(
        'https://air-quality-api.open-meteo.com/v1/air-quality'
        '?latitude=${widget.latitude}&longitude=${widget.longitude}'
        '&current=us_aqi,pm2_5,pm10,carbon_monoxide,nitrogen_dioxide,sulphur_dioxide,ozone'
        '&timezone=Asia/Bangkok',
      );
      final weatherUrl = Uri.parse(
        'https://api.open-meteo.com/v1/forecast'
        '?latitude=${widget.latitude}&longitude=${widget.longitude}'
        '&current=temperature_2m,relative_humidity_2m,wind_speed_10m'
        '&timezone=Asia/Bangkok',
      );

      // ดึงข้อมูลทั้ง 2 API พร้อมกัน
      final responses = await Future.wait([
        http.get(airUrl),
        http.get(weatherUrl),
      ]);

      if (responses[0].statusCode == 200 && responses[1].statusCode == 200) {
        setState(() {
          airData = json.decode(responses[0].body);
          weatherData = json.decode(responses[1].body);
          isLoading = false;
        });
      } else {
        setState(() {
          hasError = true;
          errorMessage = 'เซิร์ฟเวอร์ตอบกลับผิดพลาด';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        hasError = true;
        errorMessage = 'ไม่สามารถเชื่อมต่อกับเซิร์ฟเวอร์ได้: $e';
        isLoading = false;
      });
    }
  }

  String getEcoTip(int aqi) {
    if (aqi <= 50) {
      return "คุณภาพอากาศดี เปิดหน้าต่างระบายอากาศภายในบ้าน และสามารถทำกิจกรรมกลางแจ้งได้ตามปกติ";
    }
    if (aqi <= 100) {
      return "คุณภาพอากาศปานกลาง ผู้ที่แพ้ง่ายควรลดระยะเวลาทำกิจกรรมกลางแจ้ง และสังเกตอาการตัวเอง";
    }
    if (aqi <= 150) {
      return "เริ่มมีผลกระทบต่อสุขภาพ ควรสวมหน้ากากอนามัยเมื่อออกนอกอาคาร และงดการเผาขยะในพื้นที่โล่งแจ้ง";
    }
    return "อันตราย! งดกิจกรรมกลางแจ้ง เปิดเครื่องฟอกอากาศ สวมหน้ากากอนามัย ตลอดเวลาเมื่ออยู่ข้างนอก";
  }

  Color getAqiColor(int aqi) {
    if (aqi <= 50) return Colors.green;
    if (aqi <= 100) return Colors.yellow.shade700;
    if (aqi <= 150) return Colors.orange;
    return Colors.red;
  }

  String getAqiLevel(int aqi) {
    if (aqi <= 50) return 'ดี';
    if (aqi <= 100) return 'ปานกลาง';
    if (aqi <= 150) return 'ไม่ดีต่อกลุ่มเสี่ยง';
    if (aqi <= 200) return 'ไม่ดีต่อสุขภาพ';
    if (aqi <= 300) return 'อันตราย';
    return 'อันตรายมาก';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.cityNameTH} (${widget.cityName})',
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: fetchData),
        ],
      ),
      body: RefreshIndicator(onRefresh: fetchData, child: _buildBody()),
    );
  }

  Widget _buildBody() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (hasError) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.3),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 60,
                    color: Colors.redAccent,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    errorMessage,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'ปัดหน้าจอลงเพื่อลองโหลดข้อมูลอีกครั้ง',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    // ข้อมูลจาก Open-Meteo Air Quality API
    final current = airData!['current'];
    final aqi = (current['us_aqi'] as num?)?.toInt() ?? 0;
    final pm25 = current['pm2_5']?.toString() ?? 'N/A';
    final pm10 = current['pm10']?.toString() ?? 'N/A';
    final co = current['carbon_monoxide']?.toString() ?? 'N/A';
    final no2 = current['nitrogen_dioxide']?.toString() ?? 'N/A';
    final so2 = current['sulphur_dioxide']?.toString() ?? 'N/A';
    final o3 = current['ozone']?.toString() ?? 'N/A';
    final updateTime = current['time']?.toString() ?? 'N/A';

    // ข้อมูลจาก Open-Meteo Weather API
    final weather = weatherData?['current'];
    final temp = weather?['temperature_2m']?.toString() ?? 'N/A';
    final humidity = weather?['relative_humidity_2m']?.toString() ?? 'N/A';
    final wind = weather?['wind_speed_10m']?.toString() ?? 'N/A';

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16.0),
      children: [
        // ข้อมูลอัปเดต
        Text(
          '🕐 ข้อมูลอัปเดต: $updateTime',
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.grey,
            fontStyle: FontStyle.italic,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          '📍 พิกัด: ${widget.latitude}, ${widget.longitude}',
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.grey, fontSize: 11),
        ),
        const Text(
          '(อัปเดตอัตโนมัติทุก 1 ชั่วโมง • แหล่งข้อมูล: Open-Meteo)',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.teal, fontSize: 10),
        ),
        const SizedBox(height: 12),

        // AQI Card หลัก
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: getAqiColor(aqi).withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: getAqiColor(aqi), width: 2),
          ),
          child: Column(
            children: [
              const Text(
                'ค่าดัชนีคุณภาพอากาศ (US AQI)',
                style: TextStyle(fontSize: 16),
              ),
              Text(
                aqi.toString(),
                style: TextStyle(
                  fontSize: 72,
                  fontWeight: FontWeight.bold,
                  color: getAqiColor(aqi),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: getAqiColor(aqi),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  getAqiLevel(aqi),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // สภาพอากาศ
        const Text(
          '🌤 สภาพอากาศ',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildInfoCard(
              'อุณหภูมิ',
              '$temp°C',
              Icons.thermostat,
              Colors.orange,
            ),
            _buildInfoCard(
              'ความชื้น',
              '$humidity%',
              Icons.water_drop,
              Colors.blue,
            ),
            _buildInfoCard('ลม', '$wind km/h', Icons.air, Colors.teal),
          ],
        ),
        const SizedBox(height: 16),

        // มลพิษทางอากาศ
        const Text(
          '🏭 มลพิษทางอากาศ (μg/m³)',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildInfoCard('PM2.5', pm25, Icons.grain, Colors.red.shade300),
            _buildInfoCard('PM10', pm10, Icons.blur_on, Colors.orange.shade300),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildInfoCard('O₃', o3, Icons.cloud, Colors.purple.shade300),
            _buildInfoCard('NO₂', no2, Icons.factory, Colors.brown.shade300),
            _buildInfoCard('SO₂', so2, Icons.warning_amber, Colors.amber),
            _buildInfoCard('CO', co, Icons.local_fire_department, Colors.grey),
          ],
        ),
        const SizedBox(height: 20),

        // คำแนะนำ
        const Text(
          '💡 คำแนะนำ (Eco-Tips)',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: getAqiColor(aqi).withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: getAqiColor(aqi).withValues(alpha: 0.3)),
          ),
          child: Text(
            getEcoTip(aqi),
            style: const TextStyle(fontSize: 16, height: 1.6),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildInfoCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
          child: Column(
            children: [
              Icon(icon, size: 24, color: color),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                title,
                style: const TextStyle(fontSize: 10, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
