import 'dart:io';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// ================= LEAD MODEL =================
class LeadModel {
  final String name;
  final String contact;
  final String city;

  LeadModel({
    required this.name,
    required this.contact,
    required this.city,
  });
}

/// ================= REAL-TIME STORAGE =================
ValueNotifier<List<LeadModel>> leadsNotifier = ValueNotifier([]);

/// ================= BUSINESS DETAIL SCREEN =================
class BusinessDetailScreen extends StatelessWidget {
  final Map<String, dynamic> business;

  const BusinessDetailScreen({super.key, required this.business});

  void _makeCall(String number) async {
    final Uri callUri = Uri(scheme: 'tel', path: number);
    if (await canLaunchUrl(callUri)) {
      await launchUrl(callUri);
    }
  }

  void _openWhatsApp(String number) async {
    final Uri whatsappUri = Uri.parse("https://wa.me/$number");
    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri,
          mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text("Business Details"),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1565C0),
        elevation: 0,

        /// 🔹 Leads Icon in AppBar
        actions: [
          IconButton(
            icon: const Icon(Icons.people),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LeadsScreen(),
                ),
              );
            },
          )
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            /// LOGO
            business["logo"] != null
                ? CircleAvatar(
              radius: 60,
              backgroundImage: FileImage(business["logo"]),
            )
                : const CircleAvatar(
              radius: 60,
              backgroundColor: Color(0xFFE3F2FD),
              child: Icon(Icons.business,
                  size: 50, color: Color(0xFF1565C0)),
            ),

            const SizedBox(height: 20),

            /// NAME
            Text(
              business["name"] ?? "",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1565C0),
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 8),

            /// CATEGORY
            Text(
              business["category"] ?? "",
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            /// DESCRIPTION
            _buildSectionTitle("Description"),
            const SizedBox(height: 8),
            Text(
              business["description"] ?? "No description available",
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 25),

            /// CONTACT
            _buildSectionTitle("Contact Info"),
            const SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.phone, color: Color(0xFF1565C0)),
                const SizedBox(width: 8),
                Text(business["contact"] ?? ""),
              ],
            ),

            const SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.email, color: Color(0xFF1565C0)),
                const SizedBox(width: 8),
                Text(business["email"] ?? ""),
              ],
            ),

            const SizedBox(height: 25),

            /// LOCATION
            _buildSectionTitle("Location"),
            const SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.location_on,
                    color: Color(0xFF1565C0)),
                const SizedBox(width: 8),
                Text(business["city"] ?? ""),
              ],
            ),

            const SizedBox(height: 40),

            /// BUTTONS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                /// CALL
                ElevatedButton.icon(
                  onPressed: () =>
                      _makeCall(business["contact"] ?? ""),
                  icon: const Icon(Icons.call),
                  label: const Text("Call"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1565C0),
                  ),
                ),

                /// WHATSAPP
                ElevatedButton.icon(
                  onPressed: () =>
                      _openWhatsApp(business["contact"] ?? ""),
                  icon: const Icon(Icons.chat),
                  label: const Text("WhatsApp"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                ),

                /// CONNECT (REAL-TIME ✅)
                ElevatedButton.icon(
                  onPressed: () {
                    final newLead = LeadModel(
                      name: business["name"] ?? "",
                      contact: business["contact"] ?? "",
                      city: business["city"] ?? "",
                    );

                    leadsNotifier.value = [
                      ...leadsNotifier.value,
                      newLead,
                    ];

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Connection Request Sent"),
                      ),
                    );
                  },
                  icon: const Icon(Icons.person_add),
                  label: const Text("Connect"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Color(0xFF1565C0),
      ),
    );
  }
}

/// ================= LEADS SCREEN =================
class LeadsScreen extends StatelessWidget {
  const LeadsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Leads")),

      body: ValueListenableBuilder<List<LeadModel>>(
        valueListenable: leadsNotifier,
        builder: (context, leads, _) {
          if (leads.isEmpty) {
            return const Center(child: Text("No Leads Yet"));
          }

          return ListView.builder(
            itemCount: leads.length,
            itemBuilder: (context, index) {
              final lead = leads[index];

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  leading: const Icon(Icons.business),
                  title: Text(lead.name),
                  subtitle:
                  Text("${lead.contact} • ${lead.city}"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}