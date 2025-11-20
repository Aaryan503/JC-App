class Article {
  final String id;
  final String title;
  final String coverImageUrl;
  final String content;
  final String? description;

  const Article({
    required this.id,
    required this.title,
    required this.coverImageUrl,
    required this.content,
    this.description,
  });
}

const List<Article> sampleArticles = [
  Article(
    id: '1',
    title: 'Understanding Sustainable Supply Chains',
    coverImageUrl:
        'https://images.unsplash.com/photo-1520607162513-77705c0f0d4a',
    description: 'Practical steps to make your supply chain greener.',
    content: '''
# Building Supply Chains That Last

Supply chains are undergoing a fundamental shift.

## Key Principles

- **Measure what matters:** Start with carbon, expand to water, waste, and labor.
- **Invest in visibility:** Digital twins and IoT unlock real-time decisions.
- **Reward collaboration:** Incentivize suppliers that share data and innovate.

> “Every sustainability initiative is a data initiative in disguise.”

## Quick Wins

1. Swap to recyclable packaging.
2. Consolidate shipments to reduce fuel burn.
3. Publish quarterly sustainability scorecards.

Remember, transparency beats perfection. Share your roadmap publicly and iterate fast.
''',
  ),
  Article(
    id: '2',
    title: 'AI Co-pilots For Creative Teams',
    coverImageUrl:
        'https://images.unsplash.com/photo-1522202176988-66273c2fd55f',
    description: 'How hybrid teams ship better campaigns with AI assistants.',
    content: '''
# A New Creative Stack

Designers, writers, and strategists are moving from blank canvases to guided workflows.

### Tooling Patterns

1. Prompt libraries replace style guides.
2. Shared mood boards sync assets across teams.
3. AI QA bots flag tone or compliance issues.

### Rituals That Work

- Run weekly prompt retro meetings.
- Track lift in iteration speed, not just output volume.
- Pair juniors with AI copilots first—they adopt fastest.

Creativity stays human. AI just keeps the canvas fresh.
''',
  ),
  Article(
    id: '3',
    title: 'Community Playbooks For Product Launches',
    coverImageUrl:
        'https://images.unsplash.com/photo-1506784983877-45594efa4cbe',
    description: 'Turn early adopters into launch partners.',
    content: '''
# Community-Led Launches

Your best marketing channel is people already excited about the problem you solve.

## Playbook Outline

### 1. Map The Ambassadors
Find power users in Discords, meetups, and niche newsletters.

### 2. Co-Create The Story
Share preview builds, invite feedback, and credit their input publicly.

### 3. Reward The Momentum
Offer backstage access, early roadmap votes, or shared revenue streams.

Launches stop being a day on the calendar and become a rolling tour.
''',
  ),
];
