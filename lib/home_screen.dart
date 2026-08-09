import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // พิกัดจังหวัดทั้ง 77 จังหวัด (latitude, longitude) สำหรับ Open-Meteo API
  final List<Map<String, dynamic>> provinces = [
    {'name': 'Bangkok', 'nameTH': 'กรุงเทพฯ', 'lat': 13.7563, 'lng': 100.5018},
    {'name': 'Chiang Mai', 'nameTH': 'เชียงใหม่', 'lat': 18.7883, 'lng': 98.9853},
    {'name': 'Chiang Rai', 'nameTH': 'เชียงราย', 'lat': 19.9105, 'lng': 99.8406},
    {'name': 'Chon Buri', 'nameTH': 'ชลบุรี', 'lat': 13.3611, 'lng': 100.9847},
    {'name': 'Khon Kaen', 'nameTH': 'ขอนแก่น', 'lat': 16.4322, 'lng': 102.8236},
    {'name': 'Nakhon Ratchasima', 'nameTH': 'นครราชสีมา', 'lat': 14.9799, 'lng': 102.0978},
    {'name': 'Phuket', 'nameTH': 'ภูเก็ต', 'lat': 7.8804, 'lng': 98.3923},
    {'name': 'Songkhla', 'nameTH': 'สงขลา', 'lat': 7.1896, 'lng': 100.5945},
    {'name': 'Udon Thani', 'nameTH': 'อุดรธานี', 'lat': 17.4156, 'lng': 102.7872},
    {'name': 'Surat Thani', 'nameTH': 'สุราษฎร์ธานี', 'lat': 9.1382, 'lng': 99.3217},
    {'name': 'Nonthaburi', 'nameTH': 'นนทบุรี', 'lat': 13.8621, 'lng': 100.5144},
    {'name': 'Pathum Thani', 'nameTH': 'ปทุมธานี', 'lat': 14.0208, 'lng': 100.5250},
    {'name': 'Samut Prakan', 'nameTH': 'สมุทรปราการ', 'lat': 13.5991, 'lng': 100.5998},
    {'name': 'Nakhon Si Thammarat', 'nameTH': 'นครศรีธรรมราช', 'lat': 8.4304, 'lng': 99.9631},
    {'name': 'Rayong', 'nameTH': 'ระยอง', 'lat': 12.6814, 'lng': 101.2816},
    {'name': 'Ubon Ratchathani', 'nameTH': 'อุบลราชธานี', 'lat': 15.2287, 'lng': 104.8564},
    {'name': 'Lampang', 'nameTH': 'ลำปาง', 'lat': 18.2888, 'lng': 99.4909},
    {'name': 'Nakhon Sawan', 'nameTH': 'นครสวรรค์', 'lat': 15.7030, 'lng': 100.1371},
    {'name': 'Phitsanulok', 'nameTH': 'พิษณุโลก', 'lat': 16.8211, 'lng': 100.2659},
    {'name': 'Saraburi', 'nameTH': 'สระบุรี', 'lat': 14.5289, 'lng': 100.9103},
    {'name': 'Kanchanaburi', 'nameTH': 'กาญจนบุรี', 'lat': 14.0227, 'lng': 99.5328},
    {'name': 'Ratchaburi', 'nameTH': 'ราชบุรี', 'lat': 13.5283, 'lng': 99.8134},
    {'name': 'Phra Nakhon Si Ayutthaya', 'nameTH': 'อยุธยา', 'lat': 14.3532, 'lng': 100.5685},
    {'name': 'Lamphun', 'nameTH': 'ลำพูน', 'lat': 18.5744, 'lng': 99.0087},
    {'name': 'Phrae', 'nameTH': 'แพร่', 'lat': 18.1445, 'lng': 100.1403},
    {'name': 'Nan', 'nameTH': 'น่าน', 'lat': 18.7756, 'lng': 100.7730},
    {'name': 'Phetchaburi', 'nameTH': 'เพชรบุรี', 'lat': 13.1112, 'lng': 99.9391},
    {'name': 'Prachuap Khiri Khan', 'nameTH': 'ประจวบคีรีขันธ์', 'lat': 11.8126, 'lng': 99.7957},
    {'name': 'Nakhon Pathom', 'nameTH': 'นครปฐม', 'lat': 13.8196, 'lng': 100.0645},
    {'name': 'Samut Sakhon', 'nameTH': 'สมุทรสาคร', 'lat': 13.5475, 'lng': 100.2738},
    {'name': 'Lop Buri', 'nameTH': 'ลพบุรี', 'lat': 14.7995, 'lng': 100.6534},
    {'name': 'Buri Ram', 'nameTH': 'บุรีรัมย์', 'lat': 14.9930, 'lng': 103.1029},
    {'name': 'Surin', 'nameTH': 'สุรินทร์', 'lat': 14.8818, 'lng': 103.4936},
    {'name': 'Roi Et', 'nameTH': 'ร้อยเอ็ด', 'lat': 16.0538, 'lng': 103.6520},
    {'name': 'Maha Sarakham', 'nameTH': 'มหาสารคาม', 'lat': 16.1847, 'lng': 103.3005},
    {'name': 'Chaiyaphum', 'nameTH': 'ชัยภูมิ', 'lat': 15.8068, 'lng': 102.0316},
    {'name': 'Si Sa Ket', 'nameTH': 'ศรีสะเกษ', 'lat': 15.1186, 'lng': 104.3220},
    {'name': 'Sakon Nakhon', 'nameTH': 'สกลนคร', 'lat': 17.1545, 'lng': 104.1348},
    {'name': 'Nakhon Phanom', 'nameTH': 'นครพนม', 'lat': 17.3920, 'lng': 104.7695},
    {'name': 'Loei', 'nameTH': 'เลย', 'lat': 17.4860, 'lng': 101.7223},
    {'name': 'Nong Khai', 'nameTH': 'หนองคาย', 'lat': 17.8783, 'lng': 102.7420},
    {'name': 'Mukdahan', 'nameTH': 'มุกดาหาร', 'lat': 16.5424, 'lng': 104.7235},
    {'name': 'Kalasin', 'nameTH': 'กาฬสินธุ์', 'lat': 16.4315, 'lng': 103.5059},
    {'name': 'Nong Bua Lam Phu', 'nameTH': 'หนองบัวลำภู', 'lat': 17.2218, 'lng': 102.4260},
    {'name': 'Amnat Charoen', 'nameTH': 'อำนาจเจริญ', 'lat': 15.8656, 'lng': 104.6263},
    {'name': 'Bueng Kan', 'nameTH': 'บึงกาฬ', 'lat': 18.3609, 'lng': 103.6466},
    {'name': 'Yasothon', 'nameTH': 'ยโสธร', 'lat': 15.7944, 'lng': 104.1459},
    {'name': 'Kamphaeng Phet', 'nameTH': 'กำแพงเพชร', 'lat': 16.4828, 'lng': 99.5226},
    {'name': 'Phetchabun', 'nameTH': 'เพชรบูรณ์', 'lat': 16.4190, 'lng': 101.1591},
    {'name': 'Sukhothai', 'nameTH': 'สุโขทัย', 'lat': 17.0072, 'lng': 99.8232},
    {'name': 'Uttaradit', 'nameTH': 'อุตรดิตถ์', 'lat': 17.6200, 'lng': 100.0993},
    {'name': 'Tak', 'nameTH': 'ตาก', 'lat': 16.8840, 'lng': 99.1259},
    {'name': 'Phichit', 'nameTH': 'พิจิตร', 'lat': 16.4413, 'lng': 100.3485},
    {'name': 'Uthai Thani', 'nameTH': 'อุทัยธานี', 'lat': 15.3791, 'lng': 100.0246},
    {'name': 'Phayao', 'nameTH': 'พะเยา', 'lat': 19.1664, 'lng': 99.9019},
    {'name': 'Mae Hong Son', 'nameTH': 'แม่ฮ่องสอน', 'lat': 19.3020, 'lng': 97.9654},
    {'name': 'Krabi', 'nameTH': 'กระบี่', 'lat': 8.0863, 'lng': 98.9063},
    {'name': 'Trang', 'nameTH': 'ตรัง', 'lat': 7.5563, 'lng': 99.6114},
    {'name': 'Phangnga', 'nameTH': 'พังงา', 'lat': 8.4510, 'lng': 98.5186},
    {'name': 'Satun', 'nameTH': 'สตูล', 'lat': 6.6238, 'lng': 100.0674},
    {'name': 'Ranong', 'nameTH': 'ระนอง', 'lat': 9.9528, 'lng': 98.6084},
    {'name': 'Chumphon', 'nameTH': 'ชุมพร', 'lat': 10.4930, 'lng': 99.1800},
    {'name': 'Phatthalung', 'nameTH': 'พัทลุง', 'lat': 7.6167, 'lng': 100.0743},
    {'name': 'Pattani', 'nameTH': 'ปัตตานี', 'lat': 6.8686, 'lng': 101.2501},
    {'name': 'Yala', 'nameTH': 'ยะลา', 'lat': 6.5410, 'lng': 101.2813},
    {'name': 'Narathiwat', 'nameTH': 'นราธิวาส', 'lat': 6.4263, 'lng': 101.8253},
    {'name': 'Chachoengsao', 'nameTH': 'ฉะเชิงเทรา', 'lat': 13.6904, 'lng': 101.0779},
    {'name': 'Prachin Buri', 'nameTH': 'ปราจีนบุรี', 'lat': 14.0509, 'lng': 101.3710},
    {'name': 'Sa Kaeo', 'nameTH': 'สระแก้ว', 'lat': 13.8244, 'lng': 102.0645},
    {'name': 'Trat', 'nameTH': 'ตราด', 'lat': 12.2428, 'lng': 102.5175},
    {'name': 'Chanthaburi', 'nameTH': 'จันทบุรี', 'lat': 12.6113, 'lng': 102.1035},
    {'name': 'Nakhon Nayok', 'nameTH': 'นครนายก', 'lat': 14.2069, 'lng': 101.2133},
    {'name': 'Ang Thong', 'nameTH': 'อ่างทอง', 'lat': 14.5896, 'lng': 100.4549},
    {'name': 'Sing Buri', 'nameTH': 'สิงห์บุรี', 'lat': 14.8907, 'lng': 100.3967},
    {'name': 'Chai Nat', 'nameTH': 'ชัยนาท', 'lat': 15.1851, 'lng': 100.1247},
    {'name': 'Samut Songkhram', 'nameTH': 'สมุทรสงคราม', 'lat': 13.4098, 'lng': 100.0023},
    {'name': 'Suphan Buri', 'nameTH': 'สุพรรณบุรี', 'lat': 14.4744, 'lng': 100.1177},
  ];

  // ข้อมูลภาพรวมกรุงเทพฯ (สถานีตัวแทน)
  Map<String, dynamic>? overviewAirData;
  Map<String, dynamic>? overviewWeatherData;
  bool isLoading = true;
  Timer? _autoRefreshTimer;

  @override
  void initState() {
    super.initState();
    fetchOverview();
    // ตั้ง Timer ให้ดึงข้อมูลใหม่ทุก 1 ชั่วโมง
    _autoRefreshTimer = Timer.periodic(const Duration(hours: 1), (_) {
      fetchOverview();
    });
  }

  @override
  void dispose() {
    _autoRefreshTimer?.cancel();
    super.dispose();
  }

  Future<void> fetchOverview() async {
    // ดึงข้อมูลคุณภาพอากาศและสภาพอากาศของกรุงเทพฯ พร้อมกัน
    try {
      final airUrl = Uri.parse(
        'https://air-quality-api.open-meteo.com/v1/air-quality'
        '?latitude=13.7563&longitude=100.5018'
        '&current=us_aqi,pm2_5,pm10'
        '&timezone=Asia/Bangkok',
      );
      final weatherUrl = Uri.parse(
        'https://api.open-meteo.com/v1/forecast'
        '?latitude=13.7563&longitude=100.5018'
        '&current=temperature_2m,relative_humidity_2m,wind_speed_10m'
        '&timezone=Asia/Bangkok',
      );

      final responses = await Future.wait([
        http.get(airUrl),
        http.get(weatherUrl),
      ]);

      if (responses[0].statusCode == 200 && responses[1].statusCode == 200) {
        setState(() {
          overviewAirData = json.decode(responses[0].body);
          overviewWeatherData = json.decode(responses[1].body);
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  Color getAqiColor(int aqi) {
    if (aqi <= 50) return Colors.green;
    if (aqi <= 100) return Colors.yellow.shade700;
    if (aqi <= 150) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('คุณภาพอากาศ Thailand (Real-time)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() => isLoading = true);
              fetchOverview();
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: fetchOverview,
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  // --- ส่วนแสดงภาพรวมกรุงเทพฯ ---
                  if (overviewAirData != null)
                    _buildOverviewCard(),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 5),
                    child: Text(
                      'เลือกจังหวัด (77 จังหวัด)',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  // --- รายการจังหวัด ---
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: provinces.length,
                    itemBuilder: (context, index) {
                      final province = provinces[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 4,
                        ),
                        child: ListTile(
                          leading: const Icon(
                            Icons.location_on,
                            color: Colors.teal,
                          ),
                          title: Text(province['name']),
                          subtitle: Text(
                            province['nameTH'],
                            style: const TextStyle(fontSize: 12),
                          ),
                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailScreen(
                                  cityName: province['name'],
                                  cityNameTH: province['nameTH'],
                                  latitude: province['lat'],
                                  longitude: province['lng'],
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildOverviewCard() {
    final aqi = overviewAirData!['current']['us_aqi'] as int? ?? 0;
    final pm25 = overviewAirData!['current']['pm2_5']?.toString() ?? 'N/A';
    final pm10 = overviewAirData!['current']['pm10']?.toString() ?? 'N/A';
    final updateTime = overviewAirData!['current']['time']?.toString() ?? '';

    final temp = overviewWeatherData?['current']?['temperature_2m']?.toString() ?? 'N/A';
    final humidity = overviewWeatherData?['current']?['relative_humidity_2m']?.toString() ?? 'N/A';

    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: getAqiColor(aqi).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: getAqiColor(aqi), width: 1),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 5),
        ],
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.location_on, size: 18, color: Colors.teal),
              SizedBox(width: 5),
              Text(
                'ภาพรวม กรุงเทพฯ (Real-time)',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          if (updateTime.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                '🕐 อัปเดต: $updateTime',
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          const Text(
            '(อัปเดตอัตโนมัติทุก 1 ชั่วโมง • แหล่งข้อมูล: Open-Meteo)',
            style: TextStyle(color: Colors.teal, fontSize: 10),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildDataColumn('AQI', aqi.toString(), getAqiColor(aqi)),
              _buildDataColumn('PM2.5', '$pm25 μg', Colors.teal),
              _buildDataColumn('PM10', '$pm10 μg', Colors.teal),
              _buildDataColumn('อุณหภูมิ', '$temp°C', Colors.teal),
              _buildDataColumn('ความชื้น', '$humidity%', Colors.teal),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDataColumn(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
      ],
    );
  }
}
