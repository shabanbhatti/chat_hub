import 'package:chat_app/core/widgets/custom%20app%20btns/app_btn_widget.dart';
import 'package:flutter/material.dart';

class AddFriendsTileWidget extends StatelessWidget {
  const AddFriendsTileWidget({
    super.key,
    required this.name,
    required this.onBtnTap,
    required this.onTileTap,
    this.imgUrl,
  });
  final String name;
  final void Function() onBtnTap;
  final void Function() onTileTap;
  final String? imgUrl;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 10, vertical: 5),
      child: GestureDetector(
        onTap: onTileTap,
        child: Container(
          height: 100,
          width: double.infinity,
          color: Colors.transparent,
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: Container(
                  height: 100,
                  width: 100,
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  decoration: ShapeDecoration(
                    shape: CircleBorder(),
                    color: Colors.grey.withAlpha(100),
                  ),
                  // child: (imgUrl != '')
                  //     ? CachedNetworkImage(imageUrl: imgUrl, fit: BoxFit.cover)
                  //     : Icon(
                  //         CupertinoIcons.person_fill,
                  //         size: 50,
                  //         color: Colors.white,
                  //       ),
                ),
              ),
              Expanded(
                flex: 7,
                child: Padding(
                  padding: EdgeInsetsGeometry.only(top: 10),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: EdgeInsetsGeometry.only(top: 5, left: 10),
                          child: Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),

                      Expanded(
                        flex: 3,
                        child: AppBtnWidget(
                          verticalPadding: 10,
                          btnTitle: 'Add friend',
                          onTap: onBtnTap,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
