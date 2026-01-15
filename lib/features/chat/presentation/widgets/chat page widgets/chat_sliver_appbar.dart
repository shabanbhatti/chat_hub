import 'package:chat_app/core/constants/constant_colors.dart';
import 'package:chat_app/core/utils/dialogs/logout_dialog.dart';
import 'package:chat_app/core/utils/show_toast.dart';
import 'package:chat_app/features/auth/presentation/screens/auth%20screens/login_page.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat%20bloc/chat_bloc.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat%20bloc/chat_event.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat%20bloc/chat_state.dart';
import 'package:chat_app/features/chat/presentation/screens/search_page.dart';
import 'package:chat_app/features/chat/presentation/widgets/chat%20page%20widgets/chat_search_textfield_widget.dart';
import 'package:chat_app/features/friends/presentation/bloc/friend%20bloc/friends_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class ChatSliverAppbar extends StatelessWidget {
  const ChatSliverAppbar({super.key, required this.searchController});
  final TextEditingController searchController;
  @override
  Widget build(BuildContext context) {
    return BlocListener<ChatBloc, ChatState>(
      listener: (context, state) {
        if (state is LoadingSignoutChatState) {
          print('Loading');
          EasyLoading.show(status: 'Logging out...');
        }
        if (state is LoadedSignOutChatState) {
          print('Loaded');
          EasyLoading.dismiss();
          Navigator.pushNamedAndRemoveUntil(
            context,
            LoginPage.pageName,
            (route) => false,
          );
        }
        if (state is ErrorSignoutChatState) {
          print('Error');
          EasyLoading.dismiss();
          showToast(state.error);
        }
      },
      child: SliverAppBar(
        leading: const SizedBox(),
        backgroundColor: Colors.transparent,
        expandedHeight: 150,
        flexibleSpace: FlexibleSpaceBar(
          background: SafeArea(
            child: Column(
              children: [
                BlocBuilder<ChatBloc, ChatState>(
                  builder: (context, state) {
                    if (state is LoadedChatState) {
                      var userEntity = state.userEntity;
                      return ListTile(
                        leading: Container(
                          height: 60,
                          width: 60,
                          decoration: ShapeDecoration(
                            shape: CircleBorder(),
                            color: Colors.grey.withAlpha(100),
                          ),
                        ),
                        title: Text(userEntity.name ?? 'X'),
                        trailing: Row(
                          mainAxisSize: .min,
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: const Icon(
                                CupertinoIcons.camera_circle_fill,
                                color: appColor,
                                size: 40,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                showLogoutDialog(context, () {
                                  context.read<FriendsBloc>().close();
                                  context.read<ChatBloc>().add(SignOutEvent());
                                });
                              },
                              icon: const Icon(
                                CupertinoIcons.square_arrow_right,
                                color: appColor,
                                size: 35,
                              ),
                            ),
                          ],
                        ),
                      );
                    } else {
                      return const ListTile(
                        leading: CircleAvatar(),
                        title: CupertinoActivityIndicator(),
                        trailing: Row(
                          mainAxisSize: .min,
                          children: [
                            IconButton(
                              onPressed: null,
                              icon: Icon(
                                CupertinoIcons.camera_circle_fill,
                                color: appColor,
                                size: 40,
                              ),
                            ),
                            IconButton(
                              onPressed: null,
                              icon: Icon(
                                CupertinoIcons.square_arrow_right,
                                color: appColor,
                                size: 35,
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                  },
                ),

                Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 10,
                    vertical: 20,
                  ),
                  child: InkWell(
                    onTap: () {
                      print('Clicked');
                      Navigator.pushNamed(context, SearchPage.pageName);
                    },
                    child: IgnorePointer(
                      child: Hero(
                        tag: 'search_field',
                        child: ChatSearchTextfieldWidget(
                          controller: searchController,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
