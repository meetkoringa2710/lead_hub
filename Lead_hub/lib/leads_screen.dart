import 'package:flutter/material.dart';

class LeadsScreen extends StatefulWidget {
  final List<Map<String, dynamic>> leads;

  const LeadsScreen({super.key, required this.leads});

  @override
  State<LeadsScreen> createState() => _LeadsScreenState();
}

class _LeadsScreenState extends State<LeadsScreen> {

  Color _getStatusColor(String status) {
    switch (status) {
      case "Closed":
        return Colors.green;
      case "Follow-up":
        return Colors.orange;
      case "New":
      default:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: const Color(0xFF1565C0),
        title: const Text(
          "My Leads",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: widget.leads.isEmpty
          ? const Center(
        child: Text(
          "No Leads Available",
          style: TextStyle(color: Colors.grey),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: widget.leads.length,
        itemBuilder: (context, index) {
          final lead = widget.leads[index];
          final statusColor =
          _getStatusColor(lead["status"]);

          return Card(
            margin:
            const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(15),
            ),
            elevation: 2,
            child: ListTile(

              // 🔴🟠🟢 Color Indicator
              leading: Container(
                width: 12,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius:
                  BorderRadius.circular(10),
                ),
              ),

              title: Text(
                lead["leadName"],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              subtitle: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(
                      "Business: ${lead["businessName"]}"),
                  Text("Date: ${lead["date"]}"),
                ],
              ),

              trailing: Text(
                lead["status"],
                style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}