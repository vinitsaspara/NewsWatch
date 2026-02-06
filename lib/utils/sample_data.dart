import '../models/news_article.dart';
import '../models/category.dart';

class SampleData {
  static List<NewsCategory> getCategories() {
    return [
      NewsCategory(id: '1', name: 'World', icon: '🌍', isSelected: true),
      NewsCategory(id: '2', name: 'Politics', icon: '🏛️'),
      NewsCategory(id: '3', name: 'Business', icon: '💼'),
      NewsCategory(id: '4', name: 'Technology', icon: '💻'),
      NewsCategory(id: '5', name: 'Sports', icon: '⚽'),
      NewsCategory(id: '6', name: 'Entertainment', icon: '🎬'),
      NewsCategory(id: '7', name: 'Health', icon: '🏥'),
      NewsCategory(id: '8', name: 'Science', icon: '🔬'),
    ];
  }

  static List<NewsArticle> getNewsArticles() {
    return [
      NewsArticle(
        id: '1',
        title:
            'Should Work From Feel Pain From Arbit Deadline Dukam Lorem Ipsum',
        description:
            'A comprehensive look at the impact of arbitrary deadlines on remote workers and their mental health.',
        imageUrl:
            'https://images.unsplash.com/photo-1504711434969-e33886168f5c?w=800',
        author: 'John Smith',
        authorImage: 'https://i.pravatar.cc/150?img=11',
        publishedAt: DateTime.now().subtract(Duration(hours: 2)),
        category: 'Business',
        content:
            '''The modern workplace has seen a dramatic shift towards remote work, bringing with it new challenges and opportunities. One of the most pressing issues facing remote workers today is the impact of arbitrary deadlines on their mental health and productivity.

Research shows that when deadlines are set without proper consideration of workload and complexity, it can lead to increased stress, burnout, and decreased job satisfaction. This is particularly true in remote work environments where the lines between work and personal life are already blurred.

Experts suggest that organizations should adopt more flexible and realistic deadline-setting practices that take into account the full scope of work and the well-being of their employees. This includes regular check-ins, transparent communication, and a culture that values quality over speed.

Many successful companies have already started implementing these changes, seeing improvements in both employee satisfaction and overall productivity. The key is finding the right balance between meeting business objectives and maintaining a healthy work environment.''',
        isVideo: false,
        views: 12500,
        likes: 245,
      ),
      NewsArticle(
        id: '2',
        title: 'Who is the Best Player of Arabic Content Right Now',
        description:
            'Exploring the rising stars in Arabic content creation across digital platforms.',
        imageUrl:
            'https://images.unsplash.com/photo-1598899134739-24c46f58b8c0?w=800',
        author: 'Sarah Ahmed',
        authorImage: 'https://i.pravatar.cc/150?img=5',
        publishedAt: DateTime.now().subtract(Duration(hours: 5)),
        category: 'Entertainment',
        content:
            '''The Arabic content creation landscape has exploded in recent years, with numerous talented individuals making their mark across various platforms. From YouTube to TikTok, Instagram to streaming services, Arabic creators are reaching millions of viewers worldwide.

This analysis looks at the metrics, engagement rates, and cultural impact of top Arabic content creators. We examine what makes their content resonate with audiences and how they've managed to build such loyal followings.

The competition is fierce, with creators constantly innovating and pushing boundaries to stay relevant. Whether it's comedy, education, lifestyle, or news commentary, Arabic content creators are setting new standards for quality and engagement.''',
        isVideo: true,
        videoUrl:
            'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
        views: 45600,
        likes: 1230,
      ),
      NewsArticle(
        id: '3',
        title:
            'Missouri population owes 4,900 Medicaid recipients paid as nursing',
        description:
            'Investigation reveals payment discrepancies in the state\'s Medicaid nursing program.',
        imageUrl:
            'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=800',
        author: 'Michael Johnson',
        authorImage: 'https://i.pravatar.cc/150?img=12',
        publishedAt: DateTime.now().subtract(Duration(hours: 8)),
        category: 'Politics',
        content:
            '''A recent audit of Missouri's Medicaid program has uncovered significant payment issues affecting nearly 5,000 nursing recipients. The investigation, spanning several months, reveals systematic problems in how payments are processed and distributed.

State officials have acknowledged the discrepancies and are working to resolve the issues. The affected individuals have been notified and the state has promised to expedite the resolution process.

This situation highlights the ongoing challenges in managing large-scale healthcare programs and the importance of regular audits and oversight. Advocacy groups are calling for reforms to prevent similar issues in the future.''',
        isVideo: false,
        views: 8900,
        likes: 156,
      ),
      NewsArticle(
        id: '4',
        title: 'Thousands flood airport of India after landing',
        description:
            'New international terminal opening causes massive crowds at major Indian airport.',
        imageUrl:
            'https://images.unsplash.com/photo-1436491865332-7a61a109cc05?w=800',
        author: 'Priya Sharma',
        authorImage: 'https://i.pravatar.cc/150?img=9',
        publishedAt: DateTime.now().subtract(Duration(hours: 12)),
        category: 'World',
        content:
            '''The inauguration of a new international terminal at one of India's busiest airports led to unprecedented crowds and some logistical challenges. Thousands of passengers experienced delays as airport staff worked to manage the influx.

The new terminal, which represents a significant investment in infrastructure, is designed to handle millions of additional passengers annually. Despite the initial hiccups, officials remain optimistic about the long-term benefits.

Airport authorities have since implemented additional crowd control measures and are working closely with airlines to ensure smoother operations going forward.''',
        isVideo: false,
        views: 23400,
        likes: 567,
      ),
      NewsArticle(
        id: '5',
        title: 'Global Summit Addresses Climate Change Challenges',
        description:
            'World leaders gather to discuss urgent climate action and sustainable development goals.',
        imageUrl:
            'https://images.unsplash.com/photo-1569163139394-de4798aa62b6?w=800',
        author: 'Emma Wilson',
        authorImage: 'https://i.pravatar.cc/150?img=20',
        publishedAt: DateTime.now().subtract(Duration(days: 1)),
        category: 'World',
        content:
            '''World leaders convened at the annual climate summit to address pressing environmental challenges and chart a course for sustainable development. The summit featured presentations from scientists, policymakers, and environmental advocates.

Key topics included renewable energy transition, carbon emission reduction targets, and climate finance for developing nations. Several countries announced new commitments to achieve net-zero emissions by mid-century.

The summit also highlighted successful case studies of communities adapting to climate change and implementing innovative solutions. Participants emphasized the need for urgent, coordinated global action.''',
        isVideo: false,
        views: 34500,
        likes: 892,
      ),
      NewsArticle(
        id: '6',
        title: 'Tech Giants Unveil AI Breakthrough',
        description:
            'Major technology companies announce collaborative AI research achievements.',
        imageUrl:
            'https://images.unsplash.com/photo-1677442136019-21780ecad995?w=800',
        author: 'David Chen',
        authorImage: 'https://i.pravatar.cc/150?img=13',
        publishedAt: DateTime.now().subtract(Duration(days: 1, hours: 6)),
        category: 'Technology',
        content:
            '''Leading technology companies have unveiled groundbreaking advances in artificial intelligence research, marking a significant milestone in the field. The collaborative effort brings together expertise from multiple organizations.

The new AI systems demonstrate improved natural language understanding, reasoning capabilities, and ethical considerations. Researchers emphasize the importance of responsible AI development and deployment.

Industry experts predict these advances will have far-reaching implications across healthcare, education, transportation, and other sectors. The companies have committed to sharing research findings with the broader scientific community.''',
        isVideo: true,
        videoUrl:
            'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
        views: 56700,
        likes: 1456,
      ),
    ];
  }

  static List<Map<String, String>> getPopularTags() {
    return [
      {'name': 'Technology', 'icon': '💻'},
      {'name': 'Entertainment', 'icon': '🎬'},
      {'name': 'Business', 'icon': '💼'},
      {'name': 'Politics', 'icon': '🏛️'},
      {'name': 'Sports', 'icon': '⚽'},
      {'name': 'Health', 'icon': '🏥'},
    ];
  }

  static List<Map<String, String>> getRecommendationTags() {
    return [
      {
        'name': 'Gaza-Israel War',
        'image':
            'https://images.unsplash.com/photo-1526304640581-d334cdbbf45e?w=400',
      },
      {
        'name': 'New York',
        'image':
            'https://images.unsplash.com/photo-1496442226666-8d4d0e62e6e9?w=400',
      },
      {
        'name': 'Covid-19',
        'image':
            'https://images.unsplash.com/photo-1584483766114-2cea6facdf57?w=400',
      },
      {
        'name': 'Donald Trump',
        'image':
            'https://images.unsplash.com/photo-1540910419892-4a36d2c3266c?w=400',
      },
    ];
  }
}
