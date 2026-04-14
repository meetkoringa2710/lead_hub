import 'package:flutter/material.dart';
import 'business_profile_screen.dart';
import 'category_business_list_screen.dart';
import 'business_detail_screen.dart' hide LeadsScreen;
import 'leads_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  int _selectedIndex = 0;
  String selectedCategory = "All";
  List<Map<String, dynamic>> businesses =[];
  @override
  void initState() {
    super.initState();

    businesses = [
      {
        "name": "Tech Solutions",
        "category": "IT Services",
        "city": "Ahmedabad",
        "contact": "9876543210",
        "leads": 5,
        "newRequests": 2,
        "logo": null
      },
      {
        "name": "Marketing Hub",
        "category": "Marketing",
        "city": "Surat",
        "contact": "9876501234",
        "leads": 3,
        "newRequests": 1,
        "logo": null
      },
      {
        "name": "Retail World",
        "category": "Retail",
        "city": "Rajkot",
        "contact": "9090909090",
        "leads": 8,
        "newRequests": 4,
        "logo": null
      },
    ];
  }
  final List<String> categories = [
    "All",
    "IT Services",
    "Marketing",
    "Construction",
    "Retail",
    "Finance",
  ];

  List<Map<String, dynamic>> leads = [
    {
      "leadName": "Rahul Patel",
      "businessName": "Tech Solutions",
      "status": "New",
      "date": "03 Mar 2026"
    },
    {
      "leadName": "Amit Shah",
      "businessName": "Marketing Hub",
      "status": "Follow-up",
      "date": "01 Mar 2026"
    },
    {
      "leadName": "Priya Mehta",
      "businessName": "Retail World",
      "status": "Closed",
      "date": "28 Feb 2026"
    },
  ];

  // ================== DYNAMIC COUNTS ==================

  int get totalBusinesses => businesses.length;

  int get totalLeads =>
      businesses.fold(0, (sum, item) => sum + (item["leads"] as int));

  int get totalNewRequests =>
      businesses.fold(0, (sum, item) => sum + (item["newRequests"] as int));

  List<Map<String, dynamic>> get filteredBusinesses {
    if (selectedCategory == "All") return businesses;
    return businesses
        .where((b) => b["category"] == selectedCategory)
        .toList();
  }

  // ================== ADD BUSINESS ==================

  void _addBusiness() {
    TextEditingController nameController = TextEditingController();
    TextEditingController cityController = TextEditingController();
    TextEditingController contactController = TextEditingController();

    String categoryValue = categories[1];

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add Business"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration:
                  const InputDecoration(labelText: "Business Name"),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField(
                  value: categoryValue,
                  items: categories
                      .where((c) => c != "All")
                      .map((cat) => DropdownMenuItem(
                    value: cat,
                    child: Text(cat),
                  ))
                      .toList(),
                  onChanged: (value) {
                    categoryValue = value!;
                  },
                  decoration:
                  const InputDecoration(labelText: "Category"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: cityController,
                  decoration: const InputDecoration(labelText: "City"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: contactController,
                  keyboardType: TextInputType.phone,
                  decoration:
                  const InputDecoration(labelText: "Contact Number"),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isEmpty ||
                    cityController.text.isEmpty ||
                    contactController.text.isEmpty) {
                  return;
                }

                setState(() {
                  businesses.add({
                    "name": nameController.text,
                    "category": categoryValue,
                    "city": cityController.text,
                    "contact": contactController.text,
                    "leads": 0,
                    "newRequests": 0,
                  });
                });

                Navigator.pop(context);
              },
              child: const Text("Add"),
            )
          ],
        );
      },
    );
  }

  // ================== UI ==================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ---------------- APPBAR ----------------
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Bizz Connect Lead Hub",
          style: TextStyle(
            color: Color(0xFF1565C0),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              icon: const Icon(Icons.person, color: Colors.white),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProfileScreen(),
                  ),
                );
              },
            ),
          )
        ],
      ),


      // ---------------- BODY ----------------
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ===== Summary Cards =====
            Row(
              children: [
                _buildSummaryCard(
                    totalBusinesses.toString(), "Total Businesses"),
                _buildSummaryCard(totalLeads.toString(), "My Leads"),
                _buildSummaryCard(
                    totalNewRequests.toString(), "New Requests"),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              "Categories",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1565C0),
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              height: 45,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = categories[index];
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 10),
                      padding:
                      const EdgeInsets.symmetric(horizontal: 18),
                      decoration: BoxDecoration(
                        color: selectedCategory == categories[index]
                            ? const Color(0xFF1565C0)
                            : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        categories[index],
                        style: TextStyle(
                          color: selectedCategory == categories[index]
                              ? Colors.white
                              : const Color(0xFF1565C0),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Recently Added Businesses",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1565C0),
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: filteredBusinesses.isEmpty
                  ? const Center(
                child: Text(
                  "No Businesses Added",
                  style: TextStyle(color: Colors.grey),
                ),
              )
                  : ListView.builder(
                itemCount: filteredBusinesses.length,
                itemBuilder: (context, index) {
                  final business =
                  filteredBusinesses[index];

                  return Card(
                    elevation: 2,
                    margin:
                    const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(15),
                    ),
                    child: ListTile(onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BusinessDetailScreen(
                            business: business,
                          ),
                        ),
                      );
                    },
                      leading: business["logo"] != null
                          ? CircleAvatar(
                        backgroundImage: FileImage(business["logo"]),
                      )
                          : const CircleAvatar(
                        backgroundColor: Color(0xFF1565C0),
                        child: Icon(Icons.business, color: Colors.white),
                      ),
                      title: Text(business["name"]),
                      subtitle: Text(
                          "${business["city"]} • ${business["contact"]}\nLeads: ${business["leads"]} | New: ${business["newRequests"]}"),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // ---------------- FLOATING BUTTON ----------------
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF1565C0),
        onPressed: _addBusiness,
        child: const Icon(Icons.add),
      ),

      // ---------------- BOTTOM NAV ----------------
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        backgroundColor: const Color(0xFF1565C0), // 🔵 Blue Background
        selectedItemColor: Colors.white, // ⚪ Selected color
        unselectedItemColor: Colors.white70, // ⚪ Light white
        type: BottomNavigationBarType.fixed, // Important for 4+ items
        onTap: (index) async {
          setState(() {
            _selectedIndex = index;
          });

          switch (index) {
            case 1:
            // Categories
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CategoryBusinessListScreen(
                    businesses: businesses,
                  ),
                ),
              );
              break;

            case 2:
            // Add Profile / Business (if needed)
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const BusinessProfileScreen(),
                ),
              );
              if (result != null) {
                setState(() {
                  businesses.add(result);
                });
              }
              break;

            case 3:
            // Leads
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => LeadsScreen(
                    leads: leads,
                  ),
                ),
              );
              break;

            case 4:
            // Profile
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProfileScreen(),
                ),
              );
              break;

            default:
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.category), label: "Categories"),
          BottomNavigationBarItem(
              icon: Icon(Icons.add_circle_outline),
              label: "Add Profile"),
          BottomNavigationBarItem(
              icon: Icon(Icons.leaderboard),
              label: "Leads"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile"),
        ],
      ),
    );
  }

  // ================== SUMMARY CARD ==================
  Widget _buildSummaryCard(String count, String title) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Text(
              count,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1565C0),
              ),
            ),
            const SizedBox(height: 5),
            Text(title, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}