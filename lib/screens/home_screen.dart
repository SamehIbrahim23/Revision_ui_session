import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset("assets/images/logo.png", width: 70),
                IconButton(onPressed: () {}, icon: Icon(Icons.search)),
              ],
            ),
            Image.asset("assets/images/banner.png"),
            Padding(
              padding: const EdgeInsets.only(
                bottom: 12.0,
                left: 16,
                right: 16,
                top: 12,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Shop by Categort",
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  Text(
                    "See All",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.black.withAlpha(125),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(
              height: 75,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(left: 16.0),
                  child: Column(
                    children: [
                      CircleAvatar(
                        maxRadius: 26,
                        backgroundColor: Color(0xffECEBEC),
                        child: Image.asset("assets/images/women.png"),
                      ),
                      Text(
                        "women",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          color: Colors.black.withAlpha(200),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                bottom: 8.0,
                left: 16,
                right: 16,
                top: 12,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Created for you",
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  Text(
                    "See All",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.black.withAlpha(125),
                    ),
                  ),
                ],
              ),
            ),
            
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 4,
              padding: EdgeInsets.symmetric(horizontal: 8),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 15,
                childAspectRatio: 0.6, //
              ),
              itemBuilder: (context, index) => SizedBox(
                width: MediaQuery.of(context).size.width * 0.4,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: 150,
                          decoration: BoxDecoration(
                            color: Color(0xffECEBEC),
                            borderRadius: BorderRadius.circular(15),
                            image: DecorationImage(
                              image: AssetImage("assets/images/product.png"),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 4,
                          top: 4,
                          child: CircleAvatar(
                            backgroundColor: Colors.grey.withAlpha(130),
                            foregroundColor: Colors.white,
                            child: IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.favorite_border_rounded,
                                size: 25,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "H&M",
                      style: TextStyle(
                        color: Colors.black.withAlpha(130),
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      "Black polo shirt mockup clothing apparel sleeve.",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      "200\$",
                      style: TextStyle(
                        color: Colors.redAccent,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
