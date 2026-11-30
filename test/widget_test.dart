import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/models/project.dart';
import 'package:myportofolio_mobile/screens/login_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:provider/provider.dart';

void main() {
  test('Project serializes to and from JSON', () {
    const project = Project(
      id: '123e4567-e89b-12d3-a456-426614174000',
      title: 'MyPortfolio',
      description: 'Personal portfolio app',
      techStack: 'Flutter, Django',
      projectUrl: 'https://example.com',
    );

    final json = project.toJson();
    expect(json.containsKey('id'), isFalse);
    expect(json['tech_stack'], 'Flutter, Django');

    final decoded = Project.fromJson({
      'id': '123e4567-e89b-12d3-a456-426614174000',
      'title': 'MyPortfolio',
      'description': 'Personal portfolio app',
      'tech_stack': 'Flutter, Django',
      'project_url': 'https://example.com',
    });
    expect(decoded.projectImageUrl, '');
    expect(decoded.title, 'MyPortfolio');
  });

  testWidgets('LoginScreen renders username and password fields', (
    WidgetTester tester,
  ) async {
    final apiClient = ApiClient();
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider.value(value: apiClient),
          ChangeNotifierProvider(create: (_) => AuthState(apiClient)),
        ],
        child: const MaterialApp(home: LoginScreen()),
      ),
    );

    expect(find.text('Username'), findsWidgets);
    expect(find.text('Password'), findsWidgets);
    expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);
  });

  test('Experience serializes to and from JSON', () {
    const experience = Experience(
      id: '123e4567-e89b-12d3-a456-426614174000',
      title: 'Software Engineer Intern',
      description: 'Built mobile features',
      category: 'internship',
      startedAt: '2026-01-01T00:00:00Z',
      isOngoing: true,
      starCount: 3,
      isStarred: true,
      starredByNames: 'alice',
    );

    final json = experience.toJson();
    expect(json.containsKey('id'), isFalse);
    expect(json.containsKey('started_at'), isFalse);
    expect(json.containsKey('is_ongoing'), isFalse);
    expect(json.containsKey('star_count'), isFalse);
    expect(json['category'], 'internship');

    final decoded = Experience.fromJson({
      'id': '123e4567-e89b-12d3-a456-426614174000',
      'title': 'Software Engineer Intern',
      'description': 'Built mobile features',
      'category': 'internship',
      'thumbnail': null,
      'started_at': '2026-01-01T00:00:00Z',
      'ended_at': null,
      'is_ongoing': true,
      'star_count': 3,
      'is_starred': true,
      'starred_by_names': 'alice',
    });
    expect(decoded.thumbnail, '');
    expect(decoded.isOngoing, isTrue);
    expect(decoded.title, 'Software Engineer Intern');
  });

  test('ApiClient.getExperiences parses list from MockClient', () async {
    final mockClient = MockClient((request) async {
      expect(request.url.path, '/api/v1/experiences/');
      expect(request.method, 'GET');
      return http.Response(
        jsonEncode([
          {
            'id': '123e4567-e89b-12d3-a456-426614174000',
            'title': 'Backend Intern',
            'description': 'Worked on DRF APIs',
            'category': 'internship',
            'thumbnail': null,
            'is_ongoing': true,
          },
        ]),
        200,
      );
    });

    final client = ApiClient(client: mockClient, baseUrl: 'http://localhost');
    final experiences = await client.getExperiences();
    expect(experiences, hasLength(1));
    expect(experiences.first.title, 'Backend Intern');
    expect(experiences.first.thumbnail, '');
  });

  test('ApiClient.createExperience sends token and throws on 401', () async {
    final mockClient = MockClient((request) async {
      expect(request.url.path, '/api/v1/experiences/');
      expect(request.method, 'POST');
      expect(request.headers['Authorization'], 'Token secret-token');
      return http.Response('{"detail": "Invalid token."}', 401);
    });

    final client = ApiClient(client: mockClient, baseUrl: 'http://localhost');
    const exp = Experience(
      title: 'Backend Intern',
      description: 'Worked on DRF APIs',
      category: 'internship',
    );

    expect(
      () => client.createExperience(exp, token: 'secret-token'),
      throwsA(
        isA<ApiException>().having((e) => e.statusCode, 'statusCode', 401),
      ),
    );
  });
}
