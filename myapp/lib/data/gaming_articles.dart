class GamingArticleContent {
  const GamingArticleContent({
    required this.title,
    required this.body,
    required this.imageUrl,
    required this.category,
  });

  final String title;
  final String body;
  final String imageUrl;
  final String category;
}

const List<GamingArticleContent> gamingArticleCatalog = [
  GamingArticleContent(
    title: 'Mobile Gaming Continues to Lead in the Philippines',
    body:
        'Mobile games remain popular in the Philippines because smartphones are widely available and games can be played almost anywhere. Many students and workers enjoy quick matches during breaks, travel, or free time at home.',
    imageUrl:
        'https://images.unsplash.com/photo-1511512578047-dfb367046420?auto=format&fit=crop&w=1200&q=80',
    category: 'Mobile Gaming',
  ),
  GamingArticleContent(
    title: 'Esports Creates New Opportunities for Filipino Players',
    body:
        'Esports has become an important part of the local gaming community. Filipino players join school tournaments, online competitions, and professional teams. These events also give opportunities to shoutcasters, organizers, streamers, and content creators.',
    imageUrl:
        'https://images.unsplash.com/photo-1542751371-adc38448a05e?auto=format&fit=crop&w=1200&q=80',
    category: 'Philippine Esports',
  ),
  GamingArticleContent(
    title: 'Popular Multiplayer Games Bring Friends Together',
    body:
        'Competitive multiplayer titles are popular because they allow friends to play as a team. Voice chat and social media make it easy to coordinate with classmates and meet other players, turning gaming into a shared social activity.',
    imageUrl:
        'https://images.unsplash.com/photo-1542751110-97427bbecf20?auto=format&fit=crop&w=1200&q=80',
    category: 'Multiplayer Games',
  ),
  GamingArticleContent(
    title: 'Gaming Cafes Still Have a Place in Local Communities',
    body:
        'Although many people own phones and computers, gaming cafes remain useful places for players who want stronger internet connections and better equipment. They also provide a place where friends can meet and play together after school.',
    imageUrl:
        'https://images.unsplash.com/photo-1598550476439-6847785fcea6?auto=format&fit=crop&w=1200&q=80',
    category: 'Gaming Cafes',
  ),
  GamingArticleContent(
    title: 'Filipino Streamers Build Communities Online',
    body:
        'Streaming platforms let Filipino gamers share gameplay, tutorials, reactions, and live discussions. Viewers often follow creators not only for skill, but also for their humor, personality, and ability to build a welcoming community.',
    imageUrl:
        'https://images.unsplash.com/photo-1542751371-adc38448a05e?auto=format&fit=crop&w=1200&q=80',
    category: 'Game Streaming',
  ),
  GamingArticleContent(
    title: 'Affordable Devices Make Gaming More Accessible',
    body:
        'Budget smartphones and entry-level computers make it possible for more Filipinos to try games. Players often look for devices with reliable battery life, enough storage, and stable performance for online matches.',
    imageUrl:
        'https://images.unsplash.com/photo-1593640408182-31c70c8268f5?auto=format&fit=crop&w=1200&q=80',
    category: 'Gaming Devices',
  ),
  GamingArticleContent(
    title: 'Balanced Gaming Habits Are Important for Students',
    body:
        'Gaming can be a fun way to relax, but students should also manage their time for schoolwork, sleep, exercise, and family. Setting limits and finishing responsibilities first helps keep gaming enjoyable and healthy.',
    imageUrl:
        'https://images.unsplash.com/photo-1493711662062-fa541adb3fc8?auto=format&fit=crop&w=1200&q=80',
    category: 'Healthy Gaming',
  ),
];

GamingArticleContent gamingContentForId(int id) {
  return gamingArticleCatalog[(id - 1) % gamingArticleCatalog.length];
}