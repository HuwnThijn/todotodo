import 'package:flutter/material.dart';
import 'package:oziquitsmoking/gen/assets.gen.dart';
import 'package:oziquitsmoking/l10n/l10n.dart';

class NavigationBottomWidget extends StatefulWidget {
  const NavigationBottomWidget({super.key, required this.tabController});

  final TabController tabController;

  @override
  State<NavigationBottomWidget> createState() => _NavigationBottomWidgetState();
}

class _NavigationBottomWidgetState extends State<NavigationBottomWidget> {
  final double iconSize = 11;
  @override
  void initState() {
    super.initState();
    widget.tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: theme.iconTheme.color!.withValues(alpha: .1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Row(
          children: [
            Expanded(
              child: IconButton(
                onPressed: () {
                  widget.tabController.animateTo(0);
                },
                icon: Column(
                  spacing: 5,
                  children: [
                    widget.tabController.index == 0
                        ? AssetsImages.icons.houseWindowSel.svg()
                        : AssetsImages.icons.houseWindowUn.svg(),
                    Text(
                      context.l10n.tab_home_title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: widget.tabController.index == 0
                            ? theme.primaryColor
                            : theme.iconTheme.color?.withValues(alpha: .5),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: IconButton(
                onPressed: () {
                  widget.tabController.animateTo(1);
                },
                icon: Column(
                  spacing: 5,
                  children: [
                    widget.tabController.index == 1
                        ? AssetsImages.icons.blogTextSel.svg()
                        : AssetsImages.icons.blogTextUn.svg(),
                    Text(
                      context.l10n.tab_blogs_title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: widget.tabController.index == 1
                            ? theme.primaryColor
                            : theme.iconTheme.color?.withValues(alpha: .5),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: IconButton(
                onPressed: () {
                  widget.tabController.animateTo(2);
                },
                icon: Column(
                  children: [
                    widget.tabController.index == 2
                        ? AssetsImages.icons.trophyStarSel.svg()
                        : AssetsImages.icons.trophyStarUn.svg(),
                    Text(
                      context.l10n.tab_achievements_title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: widget.tabController.index == 2
                            ? theme.primaryColor
                            : theme.iconTheme.color?.withValues(alpha: .5),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: IconButton(
                onPressed: () {
                  widget.tabController.animateTo(3);
                },
                icon: Column(
                  children: [
                    widget.tabController.index == 3
                        ? AssetsImages.icons.shopSel.svg()
                        : AssetsImages.icons.shopUn.svg(),
                    Text(
                      context.l10n.tab_shop_title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: widget.tabController.index == 3
                            ? theme.primaryColor
                            : theme.iconTheme.color?.withValues(alpha: .5),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Expanded(
            //   child: IconButton(
            //     onPressed: () {
            //       widget.tabController.animateTo(4);
            //     },
            //     icon: Column(
            //       children: [
            //         widget.tabController.index == 4
            //             ? AssetsImages.icons.circleUserSel.svg()
            //             : AssetsImages.icons.circleUserUn.svg(),
            //         Text(
            //           context.l10n.tab_profile_title,
            //           maxLines: 1,
            //           overflow: TextOverflow.ellipsis,
            //           style: theme.textTheme.labelSmall?.copyWith(
            //             color: widget.tabController.index == 4
            //                 ? theme.primaryColor
            //                 : theme.iconTheme.color?.withValues(alpha: .5),
            //           ),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
