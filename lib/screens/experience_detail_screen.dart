import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({required this.experience, super.key});

  final Experience experience;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(experience.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (experience.thumbnail.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  experience.thumbnail,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox.shrink(),
                ),
              ),
              const SizedBox(height: 16),
            ],
            Text(
              experience.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Category: ${experience.category}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Status: ${experience.isOngoing ? 'Ongoing' : 'Completed'}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            if (experience.startedAt != null) ...[
              const SizedBox(height: 4),
              Text('Started at: ${experience.startedAt}'),
            ],
            if (experience.endedAt != null) ...[
              const SizedBox(height: 4),
              Text('Ended at: ${experience.endedAt}'),
            ],
            const SizedBox(height: 12),
            Text(experience.description),
            const SizedBox(height: 12),
            Text('Stars: ${experience.starCount}'),
            if (experience.starredByNames.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text('Starred by: ${experience.starredByNames}'),
            ],
          ],
        ),
      ),
    );
  }
}
