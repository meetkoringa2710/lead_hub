import 'dart:io';
import 'package:flutter/material.dart';

class CategoryBusinessListScreen extends StatefulWidget {
  final List<Map<String, dynamic>> businesses;

  const CategoryBusinessListScreen({super.key, required this.businesses});

  @override
  State<CategoryBusinessListScreen> createState() =>
      _CategoryBusinessListScreenState();
}

class _CategoryBusinessListScreenState
    extends State<CategoryBusinessListScreen> {

  String selectedCategory = "All";
  String searchText = "";

  final List<String> categories = [
    "All",
    "IT Services",
    "Marketing",
    "Construction",
    "Retail",
    "Finance",
  ];

  @override
  Widget build(BuildContext context) {

    // 🔹 Filter Logic
    List<Map<String, dynamic>> filteredBusinesses =
    widget.businesses.where((business) {

      final matchesCategory = selectedCategory == "All" ||
          business["category"] == selectedCategory;

      final matchesSearch = business["name"]
          .toString()
          .toLowerCase()
          .contains(searchText.toLowerCase());

      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Businesses",
          style: TextStyle(
            color: Color(0xFF1565C0),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // 🔹 TOP - Search + Filter
            Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: (value) {
                      setState(() {
                        searchText = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: "Search business...",
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1565C0),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(Icons.filter_list,
                      color: Colors.white),
                )
              ],
            ),

            const SizedBox(height: 20),

            // 🔹 CATEGORY CHIPS
            SizedBox(
              height: 45,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final isSelected =
                      selectedCategory == category;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                    child: Container(
                      margin:
                      const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF1565C0)
                            : Colors.grey.shade200,
                        borderRadius:
                        BorderRadius.circular(25),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        category,
                        style: TextStyle(
                          color: isSelected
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

            const SizedBox(height: 20),

            // 🔹 BUSINESS LIST
            Expanded(
              child: filteredBusinesses.isEmpty
                  ? const Center(
                child: Text("No businesses found"),
              )
                  : ListView.builder(
                itemCount:
                filteredBusinesses.length,
                itemBuilder: (context, index) {
                  final business =
                  filteredBusinesses[index];

                  return Card(
                    margin:
                    const EdgeInsets.only(
                        bottom: 12),
                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                          15),
                    ),
                    color: Colors.grey.shade100,
                    child: ListTile(
                      leading:
                      business["logo"] != null
                          ? CircleAvatar(
                        backgroundImage:
                        FileImage(
                            business[
                            "logo"]),
                      )
                          : const CircleAvatar(
                        backgroundColor:
                        Color(
                            0xFF1565C0),
                        child: Icon(
                            Icons
                                .business,
                            color: Colors
                                .white),
                      ),

                      title: Text(
                        business["name"],
                        style: const TextStyle(
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          Text(
                              business["category"]),
                          Text(business["city"]),
                        ],
                      ),

                      trailing: IconButton(
                        icon: const Icon(
                            Icons.call,
                            color:
                            Color(0xFF1565C0)),
                        onPressed: () {
                          ScaffoldMessenger.of(
                              context)
                              .showSnackBar(
                            SnackBar(
                              content: Text(
                                  "Calling ${business["contact"]}"),
                            ),
                          );
                        },
                      ),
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