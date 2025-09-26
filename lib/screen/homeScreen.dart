import 'package:flutter/material.dart';

void main() {
  runApp(HomePageUi());
}

class HomePageUi extends StatelessWidget {
  const HomePageUi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyan[100],
      drawer: Drawer(),
      appBar: AppBar(
        backgroundColor: Colors.cyan[100],

        leading: Builder(
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.only(left: 20),
              child: IconButton(
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
                icon: Icon(Icons.menu),
              ),
            );
          },
        ),
        title: Image.asset("assets/images/logo.png",width: 160,fit: BoxFit.fill,),
        centerTitle: true,
        actions: [
          Image.asset(
            "assets/images/profileImage.png",
            width: 55,
            height: 55,
            fit: BoxFit.cover,
          ),
          SizedBox(width: 20),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            // 1st child
            Row(
              children: [
                // 1st child in row
                Container(
                  padding: EdgeInsets.only(left: 20),
                  child: Column(
                    children: [
                      Image.asset(
                        "assets/images/Image1.png",
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                      Text("Beauty"),
                    ],
                  ),
                ),
                // 2 child in row
                Container(
                  padding: EdgeInsets.only(left: 20),
                  child: Column(
                    children: [
                      Image.asset(
                        "assets/images/Image2.png",
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                      Text("Fashion"),
                    ],
                  ),
                ),
                // 3 child in row
                Container(
                  padding: EdgeInsets.only(left: 20),
                  child: Column(
                    children: [
                      Image.asset(
                        "assets/images/Image3.png",
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                      Text("Kids"),
                    ],
                  ),
                ),
                // 4 child in row
                Container(
                  padding: EdgeInsets.only(left: 20),
                  child: Column(
                    children: [
                      Image.asset(
                        "assets/images/Image4.png",
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                      Text("Mens"),
                    ],
                  ),
                ),
              ],
            ),
            // 2 child
            Container(
              width: 500,
              height: 280,
              margin: EdgeInsets.only(top: 40),
              padding: EdgeInsets.only(top: 60),
              decoration: BoxDecoration(
                color: const Color.fromARGB(237, 113, 22, 53),
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              child: Column(
                children: [
                  // 1 child
                  Text(
                    "50-40% OFF",
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  // 2 child
                  Text(
                    "Now in (product)",
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Text(
                    "All colours",
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 10),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.white, width: 2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: EdgeInsets.only(
                        top: 10,
                        bottom: 10,
                        left: 20,
                        right: 20,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Show Now",
                          style: TextStyle(fontSize: 23, color: Colors.white),
                        ),
                        SizedBox(width: 10), // gap between text & icon
                        Icon(
                          Icons.arrow_right_alt_sharp,
                          size: 40,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // 3 child
            Container(
              width: double.infinity,
              height: 100,
              margin: EdgeInsets.only(top: 40),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              child: ListTile(
                title: Text(
                  "Deal of the Day",
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
                subtitle: Container(
                  margin: EdgeInsets.only(top: 18),
                  child: Text(
                    "22h 55m 20s remaining",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
                trailing: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.white, width: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "View all",
                        style: TextStyle(color: Colors.white, fontSize: 17),
                      ),
                      SizedBox(width: 10),
                      Icon(
                        Icons.arrow_right_alt_sharp,
                        size: 33,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // 4 child
            Container(
              width: double.infinity,
              height: 145,
              margin: EdgeInsets.only(top: 40),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(10)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.start, // sabko center me rakhega
                crossAxisAlignment:
                    CrossAxisAlignment.center, // horizontally center
                children: [
                  SizedBox(width: 15),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    // rounded image
                    child: Image.asset(
                      "assets/images/Image5.png",
                      width: 120,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 12),
                  SizedBox(width: 20),

                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Special Offers",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "We make sure you get the",
                        style: TextStyle(color: Colors.grey[600], fontSize: 16),
                      ),
                      Text(
                        "offer you need at best prices",
                        style: TextStyle(color: Colors.grey[600], fontSize: 16),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // 5 child
            FiveChild(),
            // 6 child
            SixChild(),
            // 7 child
            SevenChild(),
          ],
        ),
      ),
    );
  }
}

class FiveChild extends StatelessWidget {
  const FiveChild({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 30),
      width: double.infinity,
      height: 235,
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: Colors.orangeAccent, width: 17)),
        color: Colors.white,
      ),
      child: Container(
        margin: EdgeInsets.only(top: 15, bottom: 15, right: 5),
        color: Colors.cyan[100],
        child: Row(
          children: [
            // child 1
            Row(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.centerLeft,
                  children: [
                    Image.asset(
                      "assets/images/Image.png",
                      width: 120,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                    Positioned(
                      top: 40,
                      left: 30,
                      child: Image.asset(
                        "assets/images/Image7.png",
                        width: 170,
                        height: 140,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 88),
                  child: Text("Flat and Heels", style: TextStyle(fontSize: 30)),
                ),
                Text("Stand a chance to get rewarded"),
                SizedBox(height: 10),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        "visit now",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                      Icon(
                        Icons.arrow_right_alt_sharp,
                        size: 35,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SixChild extends StatelessWidget {
  const SixChild({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 100,
      margin: EdgeInsets.only(top: 40),
      decoration: BoxDecoration(
        color: const Color.fromARGB(200, 255, 64, 128),
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: ListTile(
        title: Text(
          "Trending Products",
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
        subtitle: Container(
          margin: EdgeInsets.only(top: 18),
          child: Row(
            children: [
              Icon(Icons.calendar_month_outlined, color: Colors.white),
              SizedBox(width: 3),
              Text(
                "Last Date 29/02/22",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ],
          ),
        ),
        trailing: OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: Colors.white, width: 2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "View all",
                style: TextStyle(color: Colors.white, fontSize: 17),
              ),
              SizedBox(width: 10),
              Icon(Icons.arrow_right_alt_sharp, size: 33, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}

class SevenChild extends StatelessWidget {
  const SevenChild({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 400,
      margin: EdgeInsets.only(top: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        children: [
          Image.asset(
            "assets/images/Image8.png",
            width: 800,
            height: 300,
            fit: BoxFit.fill,
          ),
          Row(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 10, top: 10),
                    child: Text(
                      "New Arrivals",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 10, top: 5),
                    child: Text(
                      "Summer'25 Collection",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 60,),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10)))
                ),
                
                child: Row(
                  children: [
                    Text(
                      "view all",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                      
                    ),
                    SizedBox(width: 10),
                    
                    Icon(Icons.arrow_right_alt_sharp,size: 30,color: Colors.white,),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
