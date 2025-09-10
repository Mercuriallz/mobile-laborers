import 'package:go_router/go_router.dart';
import 'package:mobile_laborers/constant/on_boarding/on_boarding.dart';


// push = navigator.push / get.to
// go = / get.offAll

final router = GoRouter(initialLocation: "/", routes: [
  GoRoute(path: '/', builder: (context, state) => const BoardingScreen()),
  // GoRoute(path: '/home', builder: (context, state) => const BottomMain()),
  // GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
  // GoRoute(
  //     path: '/register-as', builder: (context, state) => const RegistAsPage()),
  // GoRoute(
  //   path: '/register',
  //   builder: (context, state) {
  //     final roleId = state.uri.queryParameters['roleId'];
  //     final roleName = state.uri.queryParameters['roleName'];
  //     return RegisterPage(
  //       roleId: int.parse(roleId ?? '0'),
  //       roleName: roleName.toString(),
  //     );
  //   },
  // ),
  // GoRoute(
  //   path: "/chat",
  //   builder: (context, state) {
  //     final productId = state.uri.queryParameters['productId'];
  //     final productName = state.uri.queryParameters['productName'];
  //     final recipientUsername = state.uri.queryParameters['recipientUsername'];
  //     return ChatScreen(
  //       productId: int.parse(productId ?? '0'),
  //       productName: productName,
  //       recipientUsername: recipientUsername,
  //     );
  //   },
  // ),
  // GoRoute(
  //     path: '/created-product-success',
  //     builder: (context, state) => const CreatedProductSuccessPage()),
  // GoRoute(
  //     path: '/see-all-kontrakan-city-choice',
  //     builder: (context, state) => const SeeAllKontrakanCityChoicePage()),

  // //  GoRoute(
  // //     path: '/see-all-kos-city-choice',
  // //     builder: (context, state) => const SeeAllKontrakanCityChoicePage()),

  // // GoRoute(
  // //     path: '/see-all-kos-above-1jt',
  // //     builder: (context, state) => const SeeAllKontrakanAbove1JtPage()),

  // GoRoute(
  //     path: '/see-all-kontrakan-above-1jt',
  //     builder: (context, state) => const SeeAllKontrakanAbove1JtPage()),

  // GoRoute(path: '/thanks', builder: (context, state) => const ThanksScreen()),
]);
