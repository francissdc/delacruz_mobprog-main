import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:delacruz_mobprog/widgets/custom_text.dart';
import 'package:delacruz_mobprog/widgets/custom_button.dart';
import 'package:delacruz_mobprog/widgets/newsfeed_card.dart';
import 'package:delacruz_mobprog/constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: AssetImage(
                          'assets/images/drake.jpeg',
                        ), // AssetImage
                        fit: BoxFit.cover,
                      ), // DecorationImage
                    ), // BoxDecoration
                  ), // Container
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setWidth(50),
                          backgroundImage: AssetImage(
                            'assets/images/darek.jpeg',
                          ), // AssetImage
                        ), // CircleAvatar
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ), // Icon
                          ), // CircleAvatar
                        ), // Positioned
                      ],
                    ), // Stack
                  ), // Positioned
                ],
              ), // Stack
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ), // EdgeInsets.symmetric
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Graham',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ), // CustomText
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomText(
                          text: '800K',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ), // CustomText
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ), // CustomText
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ), // Icon
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '300',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ), // CustomText
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ), // CustomText
                      ],
                    ), // Row
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: "Follow",
                          onPressed: () {
                            // Handle follow button press
                          },
                        ), // CustomButton
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: "Message",
                          onPressed: () {
                            // Handle message button press
                          },
                          buttonType: 'outlined',
                        ), // CustomButton
                      ],
                    ), // Row
                  ],
                ), // Column
              ), // Padding
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: fbDarkPrimary,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ), // CustomText
                  ), // Tab
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ), // CustomText
                  ), // Tab
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ), // CustomText
                  ), // Tab
                ],
              ), // TabBar
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ), // SizedBox
            ],
          ), // Column
        ), // SingleChildScrollView
      ), // Container
    ); // DefaultTabController
  }

  Widget _posts() {
    return ListView(
      children: [
        NewsfeedCard(
          userName: 'Galema',
          postContent: 'Anak ng anak ng anak ni Zuma HEHE:)',
          date: '1 sec ago',
          numOfLikes: 1000000000000000000,
          hasImage: true,
        ),
        NewsfeedCard(
          userName: 'Zuma Langit',
          postContent: 'I am ZUMA HEHEHEHE. #GeniusSawa',
          date: 'February 31, 2023',
          numOfLikes: 2,
          hasImage: true,
        ),
         NewsfeedCard(
          userName: 'Uncle Dags',
          postContent: 'Di ako galet, caviteno lang ako',
          date: '3 sec ago',
          numOfLikes: 1000000000000000000,
          hasImage: true,
        ),
         NewsfeedCard(
          userName: 'Uncle B',
          postContent: 'WENG WENG WENG WENG WENG WENG',
          date: '3 sec ago',
          numOfLikes: 1000000000000000000,
          hasImage: true,
        ),
        NewsfeedCard(
          userName: 'ABI',
          postContent: 'MAMAYA NA AKO UUWI',
          date: '3 sec ago',
          numOfLikes: 1000000000000000000,
          hasImage: true,
        ),
        NewsfeedCard(
          userName: 'ABI',
          postContent: 'ALAM MO BA GIRL',
          date: '3 sec ago',
          numOfLikes: 1000000000000000000,
          hasImage: true,
        ),
        NewsfeedCard(
          userName: 'SICA',
          postContent: 'MANILA GINAWA KONG L.A.',
          date: '3 sec ago',
          numOfLikes: 1000000000000000000,
          hasImage: true,
        ),
        NewsfeedCard(
          userName: 'JUST HUSH',
          postContent: 'BASTA MASIRAM',
          date: '3 sec ago',
          numOfLikes: 1000000000000000000,
          hasImage: true,
        ),
        NewsfeedCard(
          userName: 'NATEMAN',
          postContent: 'HIRAP MONG MAHALIN SABI DELIKADO',
          date: '3 sec ago',
          numOfLikes: 1000000000000000000,
          hasImage: true,
        ), // NewsfeedCard
      ],
    ); // Column
  }

  Widget _about() {
    return Column(
      children: [
        _CustomInfo(
          title: 'BOSS OMA',
          subtitle: 'PRADADEMZ',
          description: 'YEA YEA YEA YEA',
        ), // _CustomInfo
        _CustomInfo(
          title: 'Education',
          subtitle: 'Bachelor of Science in Information Tech yeah',
          description: 'Studied at National University-Manila',
        ), // _CustomInfo
        _CustomInfo(
          title: 'Hobbies',
          subtitle: 'Boxing and Basketball',
          description: 'Passionate about boxing and basketball',
        ), // _CustomInfo
      ],
    ); // Column
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        Image.network(
          'assets/images/ads.jpeg',
          fit: BoxFit.cover,
        ), // Image.network
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[100],
          child: Image.network(
            'assets/images/adsdads.jpeg',
            fit: BoxFit.cover,
          ), // Image.network
        ), // Container
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[200],
          child: Image.network(
            'assets/images/asdwa.jpeg',
            fit: BoxFit.cover,
          ), // Image.network
        ), // Container
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[300],
          child: Image.network(
            'assets/images/wadsa.jpeg',
            fit: BoxFit.cover,
          ), // Image.network
        ), // Container
      ], // <Widget>[]
    ); // GridView.count
  }
}

class _CustomInfo extends StatelessWidget {
  const _CustomInfo({
    required this.title,
    required this.subtitle,
    required this.description,
  });

  final String title;
  final String subtitle;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(10),
        vertical: ScreenUtil().setHeight(5),
      ),
      child: ListTile(
        title: CustomText(
          text: title,
          fontSize: ScreenUtil().setSp(15),
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: subtitle,
              fontSize: ScreenUtil().setSp(13),
              color: Colors.black,
            ),
            CustomText(
              text: description,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
