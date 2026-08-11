import '../models/article_model.dart';

class ArticleService {
  Future<List<Article>> getAllArticles() async {
    // Local data makes the activity work without an API key or internet.
    return const [
      Article(
        userId: 1,
        id: 1,
        title: 'Mobile Gaming Continues to Lead in the Philippines',
        body:
            'Mobile games remain popular in the Philippines because smartphones are widely available and games can be played almost anywhere. Many students and workers enjoy quick matches during breaks, travel, or free time at home.',
        category: 'Mobile Gaming',
      ),
      Article(
        userId: 1,
        id: 2,
        title: 'Esports Creates New Opportunities for Filipino Players',
        body:
            'Esports has become an important part of the local gaming community. Filipino players join school tournaments, online competitions, and professional teams. These events also give opportunities to shoutcasters, organizers, streamers, and content creators.',
        category: 'Philippine Esports',
      ),
      Article(
        userId: 1,
        id: 3,
        title: 'Popular Multiplayer Games Bring Friends Together',
        body:
            'Competitive multiplayer titles are popular because they allow friends to play as a team. Voice chat and social media make it easy to coordinate with classmates and meet other players, turning gaming into a shared social activity.',
        category: 'Multiplayer Games',
      ),
      Article(
        userId: 1,
        id: 4,
        title: 'Gaming Cafes Still Have a Place in Local Communities',
        body:
            'Although many people own phones and computers, gaming cafes remain useful places for players who want stronger internet connections and better equipment. They also provide a place where friends can meet and play together after school.',
        category: 'Gaming Cafes',
      ),
      Article(
        userId: 1,
        id: 5,
        title: 'Filipino Streamers Build Communities Online',
        body:
            'Streaming platforms let Filipino gamers share gameplay, tutorials, reactions, and live discussions. Viewers often follow creators not only for skill, but also for their humor, personality, and ability to build a welcoming community.',
        category: 'Game Streaming',
      ),
      Article(
        userId: 1,
        id: 6,
        title: 'Affordable Devices Make Gaming More Accessible',
        body:
            'Budget smartphones and entry-level computers make it possible for more Filipinos to try games. Players often look for devices with reliable battery life, enough storage, and stable performance for online matches.',
        category: 'Gaming Devices',
      ),
      Article(
        userId: 1,
        id: 7,
        title: 'Balanced Gaming Habits Are Important for Students',
        body:
            'Gaming can be a fun way to relax, but students should also manage their time for schoolwork, sleep, exercise, and family. Setting limits and finishing responsibilities first helps keep gaming enjoyable and healthy.',
        category: 'Healthy Gaming',
      ),
    ];
  }
}
