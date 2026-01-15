import 'package:chat_app/core/widgets/shimmer%20loading/shimmer_loading.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class LoadingListtileWidget extends StatelessWidget {
  const LoadingListtileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: ListTile(
        leading: ShimmerLoading(
          child: CircleAvatar(
            radius: 25,
            backgroundColor: Colors.grey.withAlpha(50),
          ),
        ),
        title: Text('Hidsfdfdefed'),
      ),
    );
  }
}
