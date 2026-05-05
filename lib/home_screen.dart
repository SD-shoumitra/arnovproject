import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.transparent,
            child: Image.asset(
              'image/logo.jpeg',
              fit: BoxFit.contain,
            ),
          ),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Consumer Guardian BD",
              style: TextStyle(color: Color(0xFF1B5E20), fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              "সচেতন ভোক্তা, নিরাপদ বাজার",
              style: TextStyle(color: Colors.grey, fontSize: 11),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Stack(
              children: [
                const Icon(Icons.notifications_none, color: Colors.black, size: 28),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.all(1),
                    decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                    constraints: const BoxConstraints(minWidth: 14, minHeight: 14),
                    child: const Text('2', style: TextStyle(color: Colors.white, fontSize: 8), textAlign: TextAlign.center),
                  ),
                ),
              ],
            ),
            onPressed: () {},
          ),
          const Padding(
            padding: EdgeInsets.only(right: 12),
            child: CircleAvatar(
              backgroundColor: Color(0xFFE8F5E9),
              child: Icon(Icons.person, color: Color(0xFF2E7D32)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. Location Bar & Animated Complaint Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.location_on, color: Colors.green, size: 18),
                      SizedBox(width: 4),
                      Text("ঢাকা, বাংলাদেশ", style: TextStyle(fontWeight: FontWeight.w600)),
                      Icon(Icons.keyboard_arrow_down, size: 20),
                    ],
                  ),
                  const AnimatedComplaintButton(),
                ],
              ),
            ),

            // 2. Banner Area (Image Background with Text Overlay)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Stack(
                  children: [
                    Image.asset(
                      'image/background (2).png',
                      height: 160,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      height: 160,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            "নিয়মিত বাজার দর জানুন",
                            style: TextStyle(
                              color: Color(0xFF1B5E20),
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            "সঠিক তথ্য, সঠিক সিদ্ধান্ত",
                            style: TextStyle(
                              color: Color(0xFF1B5E20),
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "দেশের প্রতিটি জেলার নিত্যপ্রয়োজনীয় পণ্যের\nবাজার দর এখন হাতের মুঠোয়।",
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 11,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // 3. Search Bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "পণ্য খুঁজুন (যেমন: চাল, ডাল, তেল...)",
                  hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey.shade200),
                  ),
                ),
              ),
            ),

            // 4. Categories Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                children: [
                  _buildCategory("চাল", Icons.rice_bowl_outlined),
                  _buildCategory("ডাল", Icons.eco_outlined),
                  _buildCategory("সবজি", Icons.grass),
                  _buildCategory("তেল", Icons.opacity),
                  _buildCategory("মাছ ও মাংস", Icons.set_meal),
                  _buildCategory("ডিম", Icons.egg_outlined),
                  _buildCategory("বিস্তারিত", Icons.grid_view),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 5. Popular Product Section Header
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("জনপ্রিয় পণ্যের দাম", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text("সব দেখুন >", style: TextStyle(color: Colors.green, fontSize: 14)),
                ],
              ),
            ),

            // 6. Product List
            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              children: [
                _buildProductItem("চাল (সোনামুড়ি)", "প্রতি কেজি", "৳ ৫০.০০", "৳ ১.০০", false),
                _buildProductItem("মসুর ডাল", "প্রতি কেজি", "৳ ১১০.০০", "৳ ২.০০", true),
                _buildProductItem("সয়াবিন তেল", "প্রতি লিটার", "৳ ১৭৫.০০", "৳ ২.০০", false),
                _buildProductItem("আলু", "প্রতি কেজি", "৳ ২৫.০০", "৳ ০.৫০", false),
                _buildProductItem("টমেটো", "প্রতি কেজি", "৳ ৬০.০০", "৳ ৮.০০", true),
              ],
            ),

            // 7. Bottom Action Cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(child: _buildActionCard("অভিযোগ করুন", "সমস্যা জানাতে এখানে ক্লিক করুন", Icons.assignment_late_outlined, Colors.red.shade50)),
                  const SizedBox(width: 12),
                  Expanded(child: _buildActionCard("বাজার দর পরিবর্তন", "নোটিফিকেশন পেতে চান?", Icons.campaign_outlined, Colors.green.shade50)),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green.shade800,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: "হোম"),
          const BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "বাজার দর"),
          BottomNavigationBarItem(
            icon: Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(color: Color(0xFF1B5E20), shape: BoxShape.circle),
              child: const Icon(Icons.qr_code_scanner, color: Colors.white),
            ),
            label: "স্ক্যান",
          ),
          const BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: "ফেভারিট"),
          const BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "প্রোফাইল"),
        ],
      ),
    );
  }

  // Helper Widgets
  Widget _buildCategory(String label, IconData icon) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade100),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 5)],
          ),
          child: Icon(icon, color: Colors.orange.shade700, size: 28),
        ),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500), textAlign: TextAlign.center),
      ],
    );
  }

  Widget _buildProductItem(String title, String sub, String price, String change, bool isUp) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Row(
        children: [
          Container(
            width: 45, height: 45,
            decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(8)),
            child: const Icon(Icons.image, color: Colors.grey),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(sub, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(price, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              Row(
                children: [
                  Icon(isUp ? Icons.arrow_upward : Icons.arrow_downward, size: 12, color: isUp ? Colors.red : Colors.green),
                  Text(change, style: TextStyle(color: isUp ? Colors.red : Colors.green, fontSize: 12, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard(String title, String desc, IconData icon, Color bgColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.black87),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(child: Text("ক্লিক করুন", style: TextStyle(fontSize: 10, color: Colors.black54))),
              Icon(Icons.arrow_circle_right, color: Colors.green.shade900, size: 20),
            ],
          ),
        ],
      ),
    );
  }
}

class AnimatedComplaintButton extends StatefulWidget {
  const AnimatedComplaintButton({super.key});

  @override
  State<AnimatedComplaintButton> createState() => _AnimatedComplaintButtonState();
}

class _AnimatedComplaintButtonState extends State<AnimatedComplaintButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);
    _colorAnimation = ColorTween(
      begin: Colors.red,
      end: Colors.green,
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
          )
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _colorAnimation,
            builder: (context, child) {
              return Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: _colorAnimation.value,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: _colorAnimation.value!.withOpacity(0.6),
                      blurRadius: 4,
                      spreadRadius: 2,
                    )
                  ],
                ),
              );
            },
          ),
          const SizedBox(width: 6),
          const Text(
            "অভিযোগ করুন",
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
