import 'package:chat_app/features/chat/presentation/bloc/chat%20bloc/chat_bloc.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat%20bloc/chat_event.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat%20bloc/chat_state.dart';
import 'package:chat_app/features/chat/presentation/widgets/chat%20page%20widgets/chat_search_textfield_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});
  static const pageName = '/search_page';
  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  TextEditingController searchController = TextEditingController();
  ValueNotifier<String> searchText = ValueNotifier('');
  @override
  void initState() {
    super.initState();
    context.read<ChatBloc>().add(GetAllUsersInChatEvent(searchKeyword: ''));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CustomScrollView(
          slivers: [
            _sliverAppbar(searchController),
            ValueListenableBuilder(
              valueListenable: searchText,
              builder: (context, value, child) {
                if (value.isNotEmpty) {
                  return BlocBuilder<ChatBloc, ChatState>(
                    builder: (context, state) {
                      if (state is LoadingChatState) {
                        return const SliverFillRemaining(
                          child: CupertinoActivityIndicator(),
                        );
                      } else if (state is LoadedSearchState) {
                        var data = state.allUsers;
                        if (data.isNotEmpty) {
                          return SliverList.builder(
                            itemCount: data.length,
                            itemBuilder: (context, index) {
                              return ListTile(
                                leading: CircleAvatar(),
                                title: Text(data[index].name ?? ''),
                                subtitle: Text(data[index].username ?? ''),
                              );
                            },
                          );
                        } else {
                          return SliverPadding(
                            padding: EdgeInsetsGeometry.symmetric(
                              horizontal: 10,
                            ),
                            sliver: SliverFillRemaining(
                              child: Center(
                                child: Text(
                                  'No Search Matched: "$value"',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                          );
                        }
                      } else if (state is ErrorChatState) {
                        return SliverFillRemaining(
                          child: Center(child: Text(state.error)),
                        );
                      } else {
                        return const SliverToBoxAdapter();
                      }
                    },
                  );
                } else {
                  return const SliverFillRemaining(
                    child: Center(
                      child: Text(
                        '🔎  No search yet',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _sliverAppbar(TextEditingController controller) {
    return SliverAppBar(
      leading: const SizedBox(),
      expandedHeight: 70,

      flexibleSpace: FlexibleSpaceBar(
        background: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 4),
              Expanded(
                flex: 5,
                child: Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: const Icon(CupertinoIcons.back, size: 40),
                      ),
                    ),
                    Expanded(
                      flex: 8,
                      child: Padding(
                        padding: const EdgeInsetsGeometry.only(right: 10),
                        child: Hero(
                          tag: 'search_field',
                          child: ChatSearchTextfieldWidget(
                            autoFocus: true,
                            onChanged: (value) {
                              searchText.value = value;
                              context.read<ChatBloc>().add(
                                GetAllUsersInChatEvent(searchKeyword: value),
                              );
                            },
                            controller: controller,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
