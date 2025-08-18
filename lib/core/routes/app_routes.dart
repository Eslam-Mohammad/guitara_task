import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';


import '../../features/home/presentation/chat_view.dart';
import '../../features/home/presentation/chats_list_view.dart';


const String firstRoute = "/";
const String chatRoute = "/chat";


final GoRouter router = GoRouter(

    routes: [

      GoRoute(
          path: firstRoute,
          builder: (context, state) {
            return ChatsListView();
          }
      ),
      // Dart
      GoRoute(
        path: chatRoute,
        pageBuilder: (context, state) {
          return CustomTransitionPage(
            child: ChatView(),
            transitionDuration: Duration(milliseconds: 700),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              const begin = Offset(1.0, 0.0); // from right
              const end = Offset.zero;
              final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: Curves.ease));
              return SlideTransition(
                position: animation.drive(tween),
                child: child,
              );
            },
          );
        },
      )

    ]);
