import 'package:material_ui/material_ui.dart';

import 'package:catapang_mobprog/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: const [
        NewsfeedCard(
          userName: 'Steve Rogers',
          initials: 'SR',
          date: '2 hours ago',
          postContent: 'I can do this all day! #AvengersAssemble',
          numOfLikes: 10,
          imageAsset: 'assets/images/hero_post.png',
          avatarColor: Color(0xFF315B9A),
        ),
        NewsfeedCard(
          userName: 'Tony Stark',
          initials: 'TS',
          date: 'December 1, 2023',
          postContent:
              'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
          numOfLikes: 3000,
          imageAsset: 'assets/images/tech_post.png',
          avatarColor: Color(0xFF9A4A35),
        ),
      ],
    );
  }
}
