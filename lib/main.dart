import 'package:flutter/material.dart';
import 'dart:math'; // For random Order ID

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UMT PrintEase',
      theme: ThemeData(
        // "Professional Academic Color Palette" (Ocean Blue)
        primaryColor: const Color(0xFF004D99), 
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF004D99)),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

// --- SCREEN 1: HOME DASHBOARD (The Hub) ---
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy Data for the "Recent History" List Requirement
    final List<Map<String, String>> recentFiles = [
      {'file': 'CSM3114_Assignment.pdf', 'price': 'RM 2.40', 'date': '22 Nov'},
      {'file': 'Lab_Report_Final.docx', 'price': 'RM 1.50', 'date': '20 Nov'},
      {'file': 'Event_Proposal.pdf', 'price': 'RM 5.00', 'date': '18 Nov'},
      {'file': 'FYP_Draft_v1.pdf', 'price': 'RM 12.00', 'date': '15 Nov'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('UMT PrintEase', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF004D99),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: Color(0xFF004D99)),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Section
            const Text(
              "Welcome Back, Student!",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            const SizedBox(height: 5),
            const Text("Ready to print your next assignment?", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),

            // "Start New Print Job" Card Button
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PrintOrderForm()),
                );
              },
              child: Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF004D99), Color(0xFF0073E6)]),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.print, color: Colors.white, size: 40),
                    SizedBox(width: 15),
                    Text(
                      "Start New Print Job",
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),
            const Text("Recent History", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            // Fulfills Requirement: "The use of lists"
            Expanded(
              child: ListView.builder(
                itemCount: recentFiles.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: const Icon(Icons.description, color: Color(0xFF004D99)),
                      title: Text(recentFiles[index]['file']!, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(recentFiles[index]['date']!),
                      trailing: Text(recentFiles[index]['price']!, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 2: PRINT ORDER FORM (The Logic Center) ---
class PrintOrderForm extends StatefulWidget {
  const PrintOrderForm({super.key});

  @override
  State<PrintOrderForm> createState() => _PrintOrderFormState();
}

class _PrintOrderFormState extends State<PrintOrderForm> {
  // Logic Variables
  String fileName = "";
  bool isColor = false;
  bool isDoubleSided = false;
  double numPages = 1;
  int copies = 1;

  // Fulfills Requirement: "Dart programming to business logic"
  double get totalPrice {
    double pricePerPage = isColor ? 0.50 : 0.10; // 50 sen Color, 10 sen B&W
    double total = (pricePerPage * numPages) * copies;
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("New Print Job"), backgroundColor: Colors.white, foregroundColor: Colors.black, elevation: 1),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // File Simulation
            const Text("File Details", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            TextField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Enter File Name (e.g. Lab1.pdf)",
                prefixIcon: Icon(Icons.upload_file),
              ),
              onChanged: (value) => setState(() => fileName = value),
            ),
            const SizedBox(height: 25),

            // Settings Section
            const Text("Print Settings", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text("Print in Color?"),
                    subtitle: Text(isColor ? "Price: RM 0.50 / page" : "Price: RM 0.10 / page"),
                    value: isColor,
                    activeColor: const Color(0xFF004D99),
                    onChanged: (val) => setState(() => isColor = val),
                  ),
                  const Divider(),
                  CheckboxListTile(
                    title: const Text("Double Sided?"),
                    value: isDoubleSided,
                    activeColor: const Color(0xFF004D99),
                    onChanged: (val) => setState(() => isDoubleSided = val!),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            
            // Slider for Pages
            Text("Number of Pages: ${numPages.toInt()}", style: const TextStyle(fontWeight: FontWeight.w500)),
            Slider(
              value: numPages,
              min: 1,
              max: 100,
              divisions: 99,
              activeColor: const Color(0xFF004D99),
              label: numPages.round().toString(),
              onChanged: (val) => setState(() => numPages = val),
            ),

            // Counter for Copies
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Copies:", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline),
                      onPressed: () => setState(() { if(copies > 1) copies--; }),
                    ),
                    Text("$copies", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline),
                      onPressed: () => setState(() => copies++),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 40),

            // Total Price Display
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey[400]!),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Estimated Cost:", style: TextStyle(fontSize: 16)),
                  Text(
                    "RM ${totalPrice.toStringAsFixed(2)}",
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF004D99)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Submit Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF004D99),
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  if (fileName.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please enter a file name!")));
                    return;
                  }
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => OrderSuccessScreen(
                        orderId: "#UMT-${Random().nextInt(9000) + 1000}",
                        totalPrice: totalPrice,
                      ),
                    ),
                  );
                },
                child: const Text("CONFIRM ORDER", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 3: ORDER TICKET (The Receipt) ---
class OrderSuccessScreen extends StatelessWidget {
  final String orderId;
  final double totalPrice;

  const OrderSuccessScreen({super.key, required this.orderId, required this.totalPrice});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF004D99), // Blue background for impact
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.check_circle, color: Colors.green, size: 80),
                const SizedBox(height: 20),
                const Text("Order Successful!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                const Text("Please pick up your document at the Library Print Shop.", textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 30),
                const Divider(),
                const SizedBox(height: 10),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Order ID", style: TextStyle(color: Colors.grey)),
                    Text(orderId, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Total Paid", style: TextStyle(color: Colors.grey)),
                    Text("RM ${totalPrice.toStringAsFixed(2)}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
                  ],
                ),
                
                const SizedBox(height: 10),
                const Divider(),
                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // Pop until we reach the first route (Home)
                      Navigator.of(context).popUntil((route) => route.isFirst);
                    },
                    child: const Text("Back to Home"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}