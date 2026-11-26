import 'package:flutter/material.dart';

class BmrUI extends StatefulWidget {
  const BmrUI({super.key});

  @override
  State<BmrUI> createState() => _BmrUIState();
}

class _BmrUIState extends State<BmrUI> {

  // สร้างตัวแปรเพื่อเก็บค่าเพศที่เลือก
  bool isMale = true;

  // สร้างตัวควบคุม TextField() สำหรับน้ำหนัก ส่วนสูง และอายุ
  TextEditingController weightController = TextEditingController();
  TextEditingController heightController = TextEditingController();
  TextEditingController ageController = TextEditingController();

   // สร้างตัวแปรสำหรับเก็บค่า BMR
   String bmrResult = '0.00';


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(24, 255, 86, 34),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding:
                const EdgeInsets.only(top: 55, left: 50, right: 50, bottom: 55),
            child: Column(
              children: [
                // ส่วนหัวข้อ
                Text(
                  'คำนวณหาอัตราการเผาผลาญที่\nร่างกายต้องการ (BMR)',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.height * 0.022,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                // ส่วนของรูปภาพ
                Image.asset(
                  'assets/images/bmr.png',
                  width: MediaQuery.of(context).size.width * 0.30,
                  height: MediaQuery.of(context).size.width * 0.30,
                  fit: BoxFit.contain,
                ),
                const SizedBox(
                  height: 30,
                ),

                // เลือกเพศ
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'เพศ',
                    style: TextStyle(
                      fontSize: MediaQuery.of(context).size.height * 0.016,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),

                // ส่วนของปุ่มเลือกเพศ
                Row(
                  children: [
                    // ปุ่มเลือกเพศชาย--------
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            // โค้ดสำหรับการเลือกเพศชาย
                            setState(() {
                              // เมื่อกดปุ่มชาย ให้ค่า isMale เป็น true
                              isMale = true; 
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            //เดี๋ยวมาใส่การเปลี่ยนสีของปุ่มเมื่อถูกเลือก
                            backgroundColor:
                                isMale ? Colors.blue : Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'ชาย',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(
                      width: 10,
                    ),

                    // ปุ่มเลือกเพศหญิง--------
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            // โค้ดสำหรับการเลือกเพศหญิง
                            setState(() {
                              // เมื่อกดปุ่มหญิง ให้ค่า isMale เป็น false
                              isMale = false; 
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                isMale ? Colors.white : Colors.pink,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'หญิง',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),

                // ส่วนของช่องกรอกน้ำหนัก
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'น้ำหนัก (kg.)',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                TextField(
                  controller: weightController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: 'กรอกน้ำหนักของคุณ',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),

                // ส่วนของช่องกรอกส่วนสูง
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'ส่วนสูง (cm.)',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                TextField(
                  controller: heightController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: 'กรอกส่วนสูงของคุณ',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),

                // ส่วนของช่องกรอกอายุ
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'อายุ (ปี)',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                TextField(
                  controller: ageController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: 'กรอกอายุของคุณ',
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(
                  height: 30,
                ),

                // ส่วนของปุ่มคำนวณ BMR
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      // โค้ดสำหรับการคำนวณ BMR Week9
                      // validate input เรามาทำ if เดียว เชื่อมด้วยเครื่องหมาย || 
                      if(weightController.text.isEmpty || heightController.text.isEmpty || ageController.text.isEmpty) {
                        // ถ้า TextField() ว่าง ให้แสดง SnackBar แจ้งเตือน
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('กรุณากรอกข้อมูลให้ครบถ้วน'),
                            backgroundColor: const Color.fromARGB(255, 238, 96, 48),
                            duration: Duration(seconds: 2),
                          ),
                        );
                        return; // ออกจากฟังก์ชัน onPressed() ทันที
                      }

                      // ดึงค่าจาก TextField() และแปลงเป็น double
                      double weight = double.parse(weightController.text);
                      double height = double.parse(heightController.text);
                      int age = int.parse(ageController.text);

                      // สร้างตัวแปรสำหรับเก็บค่า BMR
                      double bmr;
                      // คำนวณ BMR
                      if (isMale = true) {
                        // สำหรับเพศชาย
                        bmr = 88.362 + (13.397 * weight) + (4.799 * height) - (5.677 * age);
                      }else {
                        // สำหรับเพศหญิง
                        bmr = 447.593 + (9.247 * weight) + (3.098 * height) - (4.330 * age);
                      }
                      
                      // แปลงค่า BMR เป็น String และเก็บในตัวแปร bmrResult
                      setState(() {
                        bmrResult = bmr.toStringAsFixed(2);
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 238, 96, 48),
                      foregroundColor: Colors.white,
                    ),
                    child: const Text(
                      'คำนวณ BMR',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),

                // ส่วนของปุ่มล้างค่า
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      // โค้ดสำหรับการล้างค่า Week9
                      // เคลียร์ค่าใน TextField() และตัวแปร bmrResult
                      setState(() {
                        weightController.clear();
                        heightController.clear();
                        ageController.clear();
                        bmrResult = '0.00';
                        isMale = true; // รีเซ็ตค่าเพศเป็นชาย
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 195, 188, 193),
                      foregroundColor: Colors.white,
                    ),
                    child: const Text(
                      'ล้างข้อมูล',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 30,
                ),

                // ส่วนของผลลัพธ์การคำนวณ BMR
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  color: const Color.fromARGB(255, 211, 232, 207),

                  child: Column(
                    children: [
                      Text(
                        'BMR',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        height: 8,
                      ),
                      Text(
                        bmrResult,
                        style: TextStyle(
                          fontSize: MediaQuery.of(context).size.height * 0.050,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 235, 86, 65),
                        ),
                      ),
                      Text(
                        'kcal/day',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 30,
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
