import 'package:flutter/material.dart';
import 'package:ordering_app/theme/colors.dart';
import 'package:ordering_app/widgets/grid_cards.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(top: 0), //
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Colors.grey.shade200)),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: [
            BottomNavigationBarItem(
              icon: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryColor.withOpacity(0.1),
                ),
                child: Image.asset(
                  "assets/icons/home.png",
                  width: 25,
                  height: 25,
                  color: AppColors.primaryColor,
                ),
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                "assets/icons/location.png",
                width: 28,
                height: 28,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                "assets/icons/search.png",
                width: 24,
                height: 24,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Image.asset(
                "assets/icons/profile.png",
                width: 24,
                height: 24,
              ),
              label: '',
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset("assets/icons/menu.png", width: 28, height: 28),
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    shape: BoxShape.rectangle,
                    color: AppColors.grayColor,
                  ),
                  child: Image.asset(
                    "assets/icons/offer.png",
                    width: 28,
                    height: 28,
                  ),
                ),
              ],
            ),

            SizedBox(height: 45),

            TextField(
              decoration: InputDecoration(
                fillColor: AppColors.grayColor,
                filled: true,
                hintText: "Track your packages",
                border: InputBorder.none,

                contentPadding: const EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 24,
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),

                prefixIcon: Padding(
                  padding: const EdgeInsets.only(left: 16, right: 8),
                  child: Image.asset(
                    "assets/icons/search.png",
                    width: 24,
                    height: 24,
                    color: Colors.black,
                  ),
                ),
                suffixIcon: Padding(
                  padding: const EdgeInsets.only(right: 8, left: 8),
                  child: Container(
                    padding: EdgeInsets.all(6),

                    height: 40,
                    width: 45,
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Image.asset(
                      "assets/icons/scan.png",
                      width: 20,
                      height: 20,
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 10),

            Container(
              height: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                shape: BoxShape.rectangle,
                color: AppColors.primaryColor,
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Background image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.asset(
                      'assets/images/bg-card.png',
                      fit: BoxFit.cover,
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.all(8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 16),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Discount",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                "20% off",
                                style: TextStyle(
                                  fontSize: 24,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.black,
                                  foregroundColor: Colors.white,
                                ),
                                child: Text(
                                  "GET DISCOUNT",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Image.asset(
                          "assets/images/box.png",
                          width: 140,
                          height: 140,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            GridCards(),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Recent shipping",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
                Row(
                  children: [
                    Text(
                      "See all",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    Image.asset(
                      "assets/icons/chevron-right.png",
                      width: 20,
                      height: 20,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 10),

            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                shape: BoxShape.rectangle,
                color: AppColors.grayColor,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.primaryColor,
                            ),
                            child: Image.asset(
                              "assets/icons/box.png",
                              width: 24,
                              height: 24,
                            ),
                          ),
                          SizedBox(width: 16),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "ID NUMBER",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: AppColors.grayTextColor,
                                ),
                                textAlign: TextAlign.start,
                              ),
                              Text(
                                "A459YGJ0",
                                textAlign: TextAlign.start,
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Text("On the way"),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                    child: Divider(
                      color: AppColors.grayTextColor,
                      thickness: 0.5,
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.black,
                            ),
                            child: Image.asset(
                              "assets/icons/box.png",
                              width: 24,
                              height: 24,
                              color: AppColors.primaryColor,
                            ),
                          ),
                          SizedBox(width: 16),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "ID NUMBER",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: AppColors.grayTextColor,
                                ),
                                textAlign: TextAlign.start,
                              ),
                              Text(
                                "A459YGJ0",
                                textAlign: TextAlign.start,
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Text(
                        "Completed",
                        style: TextStyle(color: AppColors.primaryColor),
                      ),
                    ],
                  ),

                  SizedBox(
                    height: 20,
                    child: Divider(
                      color: AppColors.grayTextColor,
                      thickness: 0.5,
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.black,
                            ),
                            child: Image.asset(
                              "assets/icons/box.png",
                              width: 24,
                              height: 24,
                              color: AppColors.primaryColor,
                            ),
                          ),
                          SizedBox(width: 16),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "ID NUMBER",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: AppColors.grayTextColor,
                                ),
                                textAlign: TextAlign.start,
                              ),
                              Text(
                                "A459YGJ0",
                                textAlign: TextAlign.start,
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Text(
                        "Completed",
                        style: TextStyle(color: AppColors.primaryColor),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
