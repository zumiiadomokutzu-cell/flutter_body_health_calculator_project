import 'package:flutter/material.dart';

class BmiUI extends StatefulWidget {
  const BmiUI({super.key});

  @override
  State<BmiUI> createState() => _BmiUIState();
}

class _BmiUIState extends State<BmiUI> {
  // สร้างตัวควบคุม TextField() สำหรับน้ำหนักและส่วนสูง
  TextEditingController weightController = TextEditingController();
  TextEditingController heightController = TextEditingController();

  // สร้างตัวแปรสำหรับเก็บค่า BMI และการแปลผล
  String bmiResult = '0.00';
  String  bmiInterpretation = 'การแปลผล';
  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(24, 255, 86, 34),
      body: SingleChildScrollView(
        child: Center(
          // Padding คือการเว้นระยะห่างของ Widget() กับขอบของหน้าจอ
          //คนละแบบกับ SizedBox() ที่เว้นระยะห่างระหว่าง Widget() กับ Widget() อื่นๆ นะจ๊ะ
          child: Padding(
            padding: const EdgeInsets.all(55),
            child: Column(
              children: [
                const SizedBox(
                  height: 25,
                ),
                // ส่วนหัวข้อ
                Text(
                  'คำนวณหาค่าดัชนีมวลกาย (BMI)',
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
                  'assets/images/bmi.png',
                  width: MediaQuery.of(context).size.width * 0.30,
                  height: MediaQuery.of(context).size.width * 0.30,
                  fit: BoxFit.contain, //cover กับ contain ต่างกันยังไงนะ?
                  //cover คือการย่อหรือขยายรูปภาพให้เต็มพื้นที่ของ Widget()
                  //แต่ contain คือการย่อหรือขยายรูปภาพให้พอดีกับพื้นที่ของ Widget()
                  //โดยไม่เสียสัดส่วนของรูปภาพ
                ),
                // const SizedBox ต่างจาก SizedBox() คือ
                //const SizedBox() จะเป็นการสร้าง Widget() แบบคงที่ ไม่สามารถเปลี่ยนแปลงค่าได้
                //ข้อดีคือประหยัดทรัพยากรเครื่อง แต่ข้อเสียคือไม่สามารถเปลี่ยนแปลงค่าได้
                const SizedBox(
                  height: 20,
                ),
                // ส่วนของน้ำหนัก
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'น้ำหนัก (kg)',
                    style: TextStyle(
                      fontSize: MediaQuery.of(context).size.height * 0.016,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                TextField(
                  controller: weightController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: 'กรอกน้ำหนักของคุณ',
                    hintStyle: TextStyle(
                      color: Colors.grey,
                    ),
                    //ปิดคอมเมนต์ด้านล่างนี้ถ้าอยากให้
                    //TextField() มีสีพื้นหลังนะจ๊ะ
                    //filled: true,
                    //fillColor: Colors.white,
                    border: OutlineInputBorder(),
                  ),
                ),

                // ส่วนของส่วนสูง
                const SizedBox(
                  height: 15,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'ส่วนสูง (cm)',
                    style: TextStyle(
                      fontSize: MediaQuery.of(context).size.height * 0.016,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                TextField(
                  controller: heightController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: 'กรอกส่วนสูงของคุณ',
                    hintStyle: TextStyle(
                      color: Colors.grey,
                    ),
                    //filled: true,
                    //fillColor: Colors.white,
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(
                  height: 25,
                ),

                // ส่วนของปุ่มคำนวณ
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      //validate input ก่อนแล้วค่อยคำนวณ BMI นะจ๊ะ
                      if(weightController.text.isEmpty == true) {
                        //ถ้า weightController.text เป็นค่าว่าง ให้แสดง SnackBar แจ้งเตือน
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('กรุณากรอกน้ำหนักของคุณด้วย'),
                            backgroundColor: const Color.fromARGB(255, 224, 65, 16),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                        return;
                      }

                      if(heightController.text.isEmpty == true) {
                        //ถ้า heightController.text เป็นค่าว่าง ให้แสดง SnackBar แจ้งเตือน
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('กรุณากรอกส่วนสูงของคุณด้วย'),
                            backgroundColor: const Color.fromARGB(255, 224, 65, 16),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                        return;
                      }
                      //ถ้าผ่านการ validate input แล้ว ให้คำนวณ BMI
                      // แปลงค่าที่กรอกใน TextField() เป็น double ก่อนนะจ๊ะ
                      double weight = double.parse(weightController.text);
                      //แปลงจาก cm เป็น m
                      double height = double.parse(heightController.text) / 100; 
                      //คำนวณ BMI เก็บไว้ในตัวแปร bmi
                      double bmi = weight / (height * height);
                      // นำค่า bmi ที่คำนวณได้ไปแสดงผลในกล่องแสดงผลลัพธ์
                      // พร้อมกับการแปลผลลัพธ์ด้วยนะจ๊ะ
                      // จำไว้ว่า โค้ดคำสั่งการทำงานที่มีผลต่อการแสดงผล*****
                      //ต้องเขียนอยู่ภายใน setState() นะจ๊ะ*****
                      setState(() {
                        // เอาค่า bmi ที่คำนวณได้ไปกำหนดให้ตัวแปร bmiResult 
                        //แต่ต้องแปลงเป็น String() และกำหนดทศนิยม 2 ตำแหน่งด้วย 
                        //โดยใช้ toStringAsFixed(2) นะจ๊ะ
                        bmiResult = bmi.toStringAsFixed(2);
                        // แปลผลลัพธ์ของ BMI
                        if (bmi < 18.5) {
                          bmiInterpretation = 'น้ำหนักนต่ำกว่าเกณฑ์';
                        } else if (bmi < 22.9) {
                          bmiInterpretation = 'น้ำหนักสมส่วน';
                        } else if (bmi < 24.9) {
                          bmiInterpretation = 'น้ำหนักเกิน';
                        } else if (bmi < 29.9) {
                          bmiInterpretation = 'โรคอ้วนระดับ 1';
                        } else {
                          bmiInterpretation = 'โรคอ้วนระดับ 2 หรืออ้วนมาก';
                        }
                      });


                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 224, 65, 16),
                      foregroundColor: Colors.white,
                    ),
                    child: const Text(
                      'คำนวณ BMI',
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
                      //เคลียร์ค่าใน TextField() 
                      //และตัวแปร bmiResult และ bmiInterpretation
                      setState(() {
                        weightController.clear();
                        heightController.clear();
                        bmiResult = '0.00';
                        bmiInterpretation = 'การแปลผล';
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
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

                const SizedBox(
                  height: 25,
                ),

                // ส่วนของกล่องแสดงผลลัพธ์
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(30),
                  color: const Color.fromARGB(255, 211, 232, 207),

                  //ส่วนภายในของกล่องแสดงผลลัพธ์ใช้ Column() เพื่อจัดเรียง Widget 
                  // เรียงจากบนลงล่างนะจ๊ะ ดังนั้นภายใน Container() จะมี Column() 
                  //อีก 1 ชั้นเพื่อจัดเรียง Widget() ภายในกล่องแสดงผลลัพธ์
                  // โดยจะมี Text() 3 ตัว คือ BMI, ค่าดัชนีมวลกาย และ การแปลผล
                  child: Column(
                    children: [
                      const Text(
                        'BMI',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        bmiResult,
                        style: TextStyle(
                          fontSize: MediaQuery.of(context).size.height * 0.05,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 224, 65, 16),
                        ),
                      ),

                      Text(
                        bmiInterpretation,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(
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
