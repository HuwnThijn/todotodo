import 'package:flutter/material.dart';
import 'package:oziquitsmoking/features/home/tabs/home_tab.dart';

import '../../core/provider/shared.dart';
import '../../gen/assets.gen.dart';
import 'widgets/navigation_bottom_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  bool get isHomePage => _tabController.index == 0;

  @override
  Widget build(BuildContext context) {
    Shared.instance.setContext(context);
    return Scaffold(body: _buildBody);
  }

  Widget get _buildBody {
    return SafeArea(
      child: Column(
        children: [
          // _buildHeader(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                HomeTab(),
                Center(child: Text('Tab 2')),
                Center(child: Text('Tab 3')),
                Center(child: Text('Tab 4')),
              ],
            ),
          ),
          NavigationBottomWidget(tabController: _tabController),
        ],
      ),
    );
  }
}
