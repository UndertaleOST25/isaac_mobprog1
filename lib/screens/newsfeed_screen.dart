import 'package:isaac_mobprog/widgets/newsfeed_card.dart';
import 'package:material_ui/material_ui.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'Obi-Wan Kenobi',
          postContent: "These aren't the droids you're looking for.",
          date: '0 BBY',
          numOfLikes: 45,
        ),
        NewsfeedCard(
          userName: 'Anna Kin',
          postContent: "This could be us but you're with him!",
          date: '19 BBY',
          numOfLikes: 66,
          hasImage: true,
        ),
        NewsfeedCard(
          userName: 'B1 Battle Droid',
          postContent: "Roger roger.",
          date: '21 BBY',
          numOfLikes: 45,
        ),
        NewsfeedCard(
          userName: 'B1 Battle Droid',
          postContent: "Roger roger.",
          date: '21 BBY',
          numOfLikes: 45,
        ),
        NewsfeedCard(
          userName: 'B1 Battle Droid',
          postContent: "Roger roger.",
          date: '21 BBY',
          numOfLikes: 45,
        ),
        NewsfeedCard(
          userName: 'B1 Battle Droid',
          postContent: "Roger roger.",
          date: '21 BBY',
          numOfLikes: 45,
        ),
        NewsfeedCard(
          userName: 'B1 Battle Droid',
          postContent: "Roger roger.",
          date: '21 BBY',
          numOfLikes: 45,
        ),
        NewsfeedCard(
          userName: 'B1 Battle Droid',
          postContent: "Roger roger.",
          date: '21 BBY',
          numOfLikes: 45,
        ),
        NewsfeedCard(
          userName: 'B1 Battle Droid',
          postContent: "Roger roger.",
          date: '21 BBY',
          numOfLikes: 45,
        ),
        NewsfeedCard(
          userName: 'B1 Battle Droid',
          postContent: "Roger roger.",
          date: '21 BBY',
          numOfLikes: 45,
        ),
      ],
    ); // ListView
  }
}