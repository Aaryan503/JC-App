import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:jc_app/models/article.dart';
import 'package:jc_app/pages/article_detail_page.dart';
import 'package:jc_app/pages/home_page.dart';
import 'package:jc_app/pages/articles_page.dart';
import 'package:jc_app/pages/gazette_page.dart';
import 'package:jc_app/widgets/app_shell.dart';

const List<String> _routeOrder = ['/home', '/articles', '/gazette'];

int _previousRouteIndex = 0;
Page<T> _buildPageWithSlideTransition<T extends Object?>(
  Widget child,
  GoRouterState state,
) {
  final currentRouteIndex = _routeOrder.indexOf(state.uri.path);
  final previousIndex = _previousRouteIndex;
  if (currentRouteIndex != -1) {
    _previousRouteIndex = currentRouteIndex;
  }

  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      Offset begin;
      if (currentRouteIndex == -1) {
        begin = const Offset(1.0, 0.0);
      } else if (currentRouteIndex > previousIndex) {
        begin = const Offset(1.0, 0.0);
      } else if (currentRouteIndex < previousIndex) {
        begin = const Offset(-1.0, 0.0);
      } else {
        begin = const Offset(1.0, 0.0);
      }

      const end = Offset.zero;
      const curve = Curves.easeInOutCubic;

      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

      return SlideTransition(position: animation.drive(tween), child: child);
    },
    transitionDuration: const Duration(milliseconds: 300),
    reverseTransitionDuration: const Duration(milliseconds: 300),
  );
}

final GoRouter appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return AppShell(child: child);
      },
      routes: [
        GoRoute(
          path: '/home',
          pageBuilder: (context, state) =>
              _buildPageWithSlideTransition(const HomePage(), state),
        ),
        GoRoute(
          path: '/articles',
          pageBuilder: (context, state) =>
              _buildPageWithSlideTransition(const ArticlesPage(), state),
        ),
        GoRoute(
          path: '/gazette',
          pageBuilder: (context, state) =>
              _buildPageWithSlideTransition(const GazettePage(), state),
        ),
      ],
    ),
    GoRoute(
      path: '/articles/:id',
      builder: (context, state) {
        final article = _resolveArticle(state);
        if (article == null) {
          return const _ArticleNotFoundPage();
        }
        return ArticleDetailPage(article: article);
      },
    ),
  ],
);

Article? _resolveArticle(GoRouterState state) {
  final extra = state.extra;
  if (extra is Article) {
    return extra;
  }

  final articleId = state.pathParameters['id'];
  if (articleId == null) {
    return null;
  }

  try {
    return sampleArticles.firstWhere((article) => article.id == articleId);
  } catch (_) {
    return null;
  }
}

class _ArticleNotFoundPage extends StatelessWidget {
  const _ArticleNotFoundPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Article')),
      body: const Center(child: Text('This article is no longer available.')),
    );
  }
}
