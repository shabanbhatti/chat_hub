import 'package:chat_app/core/utils/show_toast.dart';
import 'package:chat_app/core/widgets/no%20data%20found%20widget/no_data_found_widget.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat%20bloc/chat_bloc.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat%20bloc/chat_state.dart';
import 'package:chat_app/features/chat/presentation/widgets/chat%20page%20widgets/chat_sliver_appbar.dart';
import 'package:chat_app/features/chat/presentation/widgets/chat%20page%20widgets/loading_listtile_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});
  static const String pageName = '/chat_page';
  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<Offset> slide;
  TextEditingController searchController = TextEditingController();
  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    slide = Tween<Offset>(begin: Offset(0, -20), end: Offset.zero).animate(
      CurvedAnimation(parent: animationController, curve: Curves.bounceOut),
    );
  }

  @override
  void dispose() {
    animationController.dispose();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ChatBloc, ChatState>(
      listener: (context, state) {
        if (state is LoadingChatState) {
          EasyLoading.show(status: 'Loading...');
        }
        if (state is LoadedChatState) {
          EasyLoading.dismiss();
        }
        if (state is LoadedSearchState) {
          EasyLoading.dismiss();
        }
        if (state is ErrorChatState) {
          var error = state.error;
          EasyLoading.dismiss();
          showToast(error, color: Colors.red);
        }
      },
      child: Scaffold(
        appBar: AppBar(toolbarHeight: 0.5),
        body: Center(
          child: CustomScrollView(
            slivers: [
              ChatSliverAppbar(searchController: searchController),

              BlocBuilder<ChatBloc, ChatState>(
                builder: (context, state) {
                  if (state is LoadingChatState) {
                    return _loadingWidget();
                  } else if (state is LoadedChatState) {
                    animationController.forward();
                    return SliverFillRemaining(
                      child: Center(
                        child: SlideTransition(
                          position: slide,
                          child: NoDataFoundWidget(
                            icon: CupertinoIcons.chat_bubble_fill,
                            title: 'No data chat yet',
                          ),
                        ),
                      ),
                    );
                  } else if (state is ErrorChatState) {
                    var error = state.error;
                    return _errorWidget(slide, error);
                  } else {
                    return const SliverToBoxAdapter();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _loadingWidget() {
  return SliverList.builder(
    itemCount: 100,
    itemBuilder: (context, index) => const LoadingListtileWidget(),
  );
}

Widget _errorWidget(Animation<Offset> slide, String error) {
  return SliverFillRemaining(
    child: Center(
      child: SlideTransition(position: slide, child: Text(error)),
    ),
  );
}
