import 'package:akillisletme/feature/counter/counter_view.dart';
import 'package:akillisletme/feature/counter_settings/counter_settings_view.dart';
import 'package:akillisletme/feature/home/home_view.dart';
import 'package:akillisletme/feature/login_process/onboarding/onboarding_view.dart';
import 'package:akillisletme/feature/login_process/splash/splash_view.dart';
import 'package:akillisletme/feature/login_process/splash/state/splash_cubit.dart';
import 'package:akillisletme/feature/settings/about/about_view.dart';
import 'package:akillisletme/feature/settings/settings_view.dart';
import 'package:akillisletme/feature/statistics/statistics_view.dart';
import 'package:akillisletme/product/cache/hive_v2/model/counter_model.dart';
import 'package:akillisletme/product/navigation/route_transitions.dart';
import 'package:akillisletme/product/service/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

part 'app_router.g.dart';

@TypedGoRoute<SplashRoute>(path: '/splash')
class SplashRoute extends GoRouteData with $SplashRoute {
  const SplashRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return fadeTransition(
      key: state.pageKey,
      child: BlocProvider(
        create: (_) => SplashCubit(
          remoteConfigService: locator.remoteConfigService,
        )..checkApp(),
        child: const SplashView(),
      ),
    );
  }
}

@TypedGoRoute<HomeRoute>(
  path: '/',
  routes: [
    TypedGoRoute<CounterRoute>(path: 'counter'),
    TypedGoRoute<CounterSettingsRoute>(path: 'counter-settings'),
    TypedGoRoute<StatisticsRoute>(path: 'statistics'),
    TypedGoRoute<SettingsRoute>(
      path: 'settings',
      routes: [
        TypedGoRoute<AboutRoute>(path: 'about'),
      ],
    ),
  ],
)
class HomeRoute extends GoRouteData with $HomeRoute {
  const HomeRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return fadeTransition(key: state.pageKey, child: const HomeView());
  }
}

class CounterRoute extends GoRouteData with $CounterRoute {
  const CounterRoute({required this.$extra});
  final String $extra;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return slideRightTransition(
      key: state.pageKey,
      child: CounterView(counterId: $extra),
    );
  }
}

class CounterSettingsRoute extends GoRouteData with $CounterSettingsRoute {
  const CounterSettingsRoute({this.$extra});
  final CounterModel? $extra;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return slideRightTransition(
      key: state.pageKey,
      child: CounterSettingsView(counter: $extra),
    );
  }
}

class SettingsRoute extends GoRouteData with $SettingsRoute {
  const SettingsRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return slideRightTransition(
      key: state.pageKey,
      child: const SettingsView(),
    );
  }
}

class AboutRoute extends GoRouteData with $AboutRoute {
  const AboutRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return slideRightTransition(
      key: state.pageKey,
      child: const AboutView(),
    );
  }
}

class StatisticsRoute extends GoRouteData with $StatisticsRoute {
  const StatisticsRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return slideRightTransition(
      key: state.pageKey,
      child: const StatisticsView(),
    );
  }
}

@TypedGoRoute<OnboardingRoute>(path: '/onboarding')
class OnboardingRoute extends GoRouteData with $OnboardingRoute {
  const OnboardingRoute();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return fadeTransition(key: state.pageKey, child: const OnboardingView());
  }
}

/// App router configuration
final class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: $appRoutes,
  );
}
