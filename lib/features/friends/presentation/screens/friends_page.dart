import 'package:chat_app/core/utils/show_toast.dart';
import 'package:chat_app/features/friends/presentation/bloc/friend%20bloc/friends_bloc.dart';
import 'package:chat_app/features/friends/presentation/bloc/friend%20bloc/friends_event.dart';
import 'package:chat_app/features/friends/presentation/bloc/friend%20bloc/friends_state.dart';
import 'package:chat_app/features/friends/presentation/widgets/friend%20page%20widgets/add_friends_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class FriendsPage extends StatefulWidget {
  const FriendsPage({super.key});
  static const String pageName = 'friends_screen';

  @override
  State<FriendsPage> createState() => _FriendsPageState();
}

class _FriendsPageState extends State<FriendsPage> {
  @override
  void initState() {
    super.initState();
    context.read<FriendsBloc>().add(AddAllNonFriends());
    context.read<FriendsBloc>().add(StartListeningNonFriendsEvent());
  }

  // @override
  // void dispose() {
  //   log('Disposed');

  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return BlocListener<FriendsBloc, FriendsState>(
      listener: (context, state) {
        if (state is LoadingFriendsState) {
          EasyLoading.show(status: 'Loading...');
        }
        if (state is InitialFriendsState) {
          EasyLoading.dismiss();
        }
        if (state is LoadedFriendsState) {
          EasyLoading.dismiss();
        }
        if (state is ErrorFriendsState) {
          var error = state.error;
          EasyLoading.dismiss();
          showToast(error, color: Colors.red);
        }
      },
      child: Scaffold(
        body: Center(
          child: CustomScrollView(
            slivers: [
              SliverAppBar(title: Text('Friends')),
              BlocBuilder<FriendsBloc, FriendsState>(
                builder: (context, state) {
                  if (state is LoadingFriendsState) {
                    return SliverToBoxAdapter();
                  } else if (state is ErrorFriendsState) {
                    return SliverFillRemaining(
                      child: Center(child: Text('data')),
                    );
                  } else if (state is LoadedFriendsState) {
                    var data = state.friendsList;
                    return SliverList.builder(
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        return AddFriendsTileWidget(
                          name: data[index].name ?? '',
                          onBtnTap: () {
                            context.read<FriendsBloc>().add(
                              SendRequestEvent(uid: data[index].uid ?? ''),
                            );
                          },
                          onTileTap: () {},
                        );
                      },
                    );
                  } else {
                    return SliverToBoxAdapter(child: SizedBox());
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
