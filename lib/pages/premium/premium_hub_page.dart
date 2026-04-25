import 'package:flutter/material.dart';


class PremiumHubPage extends StatelessWidget {
  const PremiumHubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text("Melodify Premium", style: TextStyle(fontWeight: FontWeight.bold)),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xffFF0080), Color(0xff7928CA)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Center(
                  child: Icon(Icons.star, color: Colors.white, size: 80),
                ),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              _buildFeatureRow(Icons.block, "Ad-free music listening"),
              _buildFeatureRow(Icons.download, "Download to listen offline"),
              _buildFeatureRow(Icons.high_quality, "High quality audio"),
              _buildFeatureRow(Icons.shuffle, "Play any song, any order"),
              const SizedBox(height: 30),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text("Pick your Premium", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 20),
              const SizedBox(height: 20),
              _buildPlanCard("Individual", "\$9.99 / month", "1 account"),
              _buildPlanCard("Duo", "\$12.99 / month", "2 accounts"),
              _buildPlanCard("Family", "\$15.99 / month", "Up to 6 accounts"),
              const SizedBox(height: 50),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xffFF0080), size: 28),
          const SizedBox(width: 20),
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildPlanCard(String title, String price, String sub) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              Text(price, style: const TextStyle(color: Color(0xffFF0080), fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 5),
          Text(sub, style: const TextStyle(color: Colors.white60, fontSize: 14)),
          const SizedBox(height: 15),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              minimumSize: const Size(double.infinity, 45),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
            ),
            child: const Text("GET STARTED"),
          ),
        ],
      ),
    );
  }
}
