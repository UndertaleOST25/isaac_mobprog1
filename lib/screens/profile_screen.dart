import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:isaac_mobprog/constants.dart';
import 'package:isaac_mobprog/widgets/custom_button.dart';
import 'package:isaac_mobprog/widgets/custom_info.dart';
import 'package:isaac_mobprog/widgets/custom_text.dart';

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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: ScreenUtil().setHeight(200),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    image: DecorationImage(
                      image: AssetImage('assets/images/littleluke.png'),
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
                        backgroundImage: AssetImage('assets/images/lukekywaker.png'),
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
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Luke Skywalker',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ), // CustomText
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        CustomText(
                          text: '2.5k',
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
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '750',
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
                    ), // Wrap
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
                    Expanded(
                      child: TabBarView(
                        children: [_posts(), _about(), _photos()],
                      ),
                    ), // Expanded
                  ],
                ), // Column
              ), // Padding
            ), // Expanded
          ],
        ), // Column
      ), // Container
    ); // DefaultTabController
  }

  Widget _posts() {
    return ListView(
      children: [
        PostCard(
          userName: 'Luke Skywalker',
          postContent: 'fix my fighter r2!',
          date: 'Today at 10:30 AM',
          numOfLikes: 1200,
          avatarImage: 'assets/images/lukekywaker.png',
        ), // PostCard
        PostCard(
          userName: 'Luke Skywalker',
          postContent: 'death star be like: ambatublow',
          date: 'Yesterday at 3:45 PM',
          numOfLikes: 850,
          avatarImage: 'assets/images/lukekywaker.png',
        ), // PostCard
        PostCard(
          userName: 'Luke Skywalker',
          postContent: 'rebellions are built on bangers!',
          date: '2 days ago at 1:15 PM',
          numOfLikes: 950,
          avatarImage: 'assets/images/lukekywaker.png',
        ), // PostCard
      ],
    ); // Column
  }

  Widget _about() {
    return ListView(
      children: [
        CustomInfo(
          name: 'Works',
          post: 'The Last of the Jedi',
          description: 'A legendary Jedi Knight who played a pivotal role in the Galactic Civil War.',
          avatarImage: 'assets/images/lukekywaker.png',
        ), // CustomInfo
        CustomInfo(
          name: 'Education',
          post: 'Imperial Academy',
          description: 'Was abt to but nah man the rebellion is calling!',
          avatarImage: 'assets/images/lukekywaker.png',
        ), // CustomInfo
        CustomInfo(
          name: 'Hobbies',
          post: 'Dueling',
          description: 'Practices lightsaber dueling and meditation to maintain focus and discipline.',
          avatarImage: 'assets/images/lukekywaker.png',
        ), // CustomInfo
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
        Image.asset(
          'assets/images/lukekywaker.png',
          fit: BoxFit.cover,
        ), // Image.network
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[100],
          child: Image.network(
            'https://picsum.photos/seed/photo2/200/300',
            fit: BoxFit.cover,
          ),
        ), // Container
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[200],
          child: Image.network(
            'https://picsum.photos/seed/photo3/200/300',
            fit: BoxFit.cover,
          ),
        ), // Container
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[300],
          child: Image.network(
            'https://picsum.photos/seed/photo4/200/300',
            fit: BoxFit.cover,
          ),
        ), // Container
      ], // <Widget>[]
    ); // GridView.count
  }
}

// PostCard widget allows you to display a post with user information, content, and likes. It takes in parameters such as userName, postContent, date, numOfLikes, and avatarImage to customize the display of each post.
class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.avatarImage,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String avatarImage;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: avatarImage.startsWith('http')
                      ? NetworkImage(avatarImage)
                      : AssetImage(avatarImage) as ImageProvider,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(userName),
                      Text(date, style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(postContent),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.thumb_up_outlined),
                const SizedBox(width: 6),
                Text('$numOfLikes'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
