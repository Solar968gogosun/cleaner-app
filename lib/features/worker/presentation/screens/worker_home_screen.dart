import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_config.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../features/auth/presentation/providers/auth_provider.dart';
import '../../../features/orders/presentation/providers/order_provider.dart';
import '../../../features/sos/presentation/providers/sos_provider.dart';

class WorkerHomeScreen extends StatefulWidget {
  const WorkerHomeScreen({super.key});

  @override
  State<WorkerHomeScreen> createState() => _WorkerHomeScreenState();
}

class _WorkerHomeScreenState extends State<WorkerHomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const _OrdersTab(),
    const _AvailableOrdersTab(),
    const _EarningsTab(),
    const _WorkerProfileTab(),
  ];

  final List<BottomNavigationBarItem> _navItems = [
    const BottomNavigationBarItem(
      icon: Icon(Icons.assignment_outlined),
      activeIcon: Icon(Icons.assignment),
      label: '我的訂單',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.search_outlined),
      activeIcon: Icon(Icons.search),
      label: '搶單',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.account_balance_wallet_outlined),
      activeIcon: Icon(Icons.account_balance_wallet),
      label: '收益',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.person_outline),
      activeIcon: Icon(Icons.person),
      label: '我的',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: _navItems
            .map(
              (item) => NavigationDestination(
                icon: item.icon,
                selectedIcon: item.activeIcon,
                label: item.label!,
              ),
            )
            .toList(),
      ),
    );
  }
}

class _OrdersTab extends StatelessWidget {
  const _OrdersTab();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(AppDimensions.spacingMd),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '我的訂單',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        Text(
                          '追蹤您的服務行程',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(AppDimensions.spacingXs),
                    decoration: BoxDecoration(
                      color: AppColors.sosRed.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusMd),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.warning_amber, color: AppColors.sosRed),
                      onPressed: () {
                        Navigator.pushNamed(context, AppConfig.sosRoute);
                      },
                    ),
                  ),
                ],
              ),
            ),
            const TabBar(
              tabs: [
                Tab(text: '待服務'),
                Tab(text: '服務中'),
                Tab(text: '已完成'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildOrdersList('待服務'),
                  _buildOrdersList('服務中'),
                  _buildOrdersList('已完成'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrdersList(String status) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.assignment,
            size: 64,
            color: AppColors.textHint,
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          Text(
            '暫無$status的訂單',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ],
      ),
    );
  }
}

class _AvailableOrdersTab extends StatelessWidget {
  const _AvailableOrdersTab();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimensions.spacingMd),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '可接訂單',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Text(
                      '選擇附近訂單開始賺錢',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    _buildFilterButton(),
                    const SizedBox(width: AppDimensions.spacingXs),
                    _buildRefreshButton(),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: _buildOrdersGrid(),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButton() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingXs),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusMd),
      ),
      child: IconButton(
        icon: const Icon(Icons.filter_list),
        onPressed: () {},
      ),
    );
  }

  Widget _buildRefreshButton() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingXs),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusMd),
      ),
      child: const Icon(
        Icons.refresh,
        color: Colors.white,
      ),
    );
  }

  Widget _buildOrdersGrid() {
    final sampleOrders = [
      {
        'service': '鐘點清潔',
        'address': '台北市大安區信義路四段',
        'distance': '0.5 km',
        'price': '1350',
        'time': '今天 14:00',
        'hours': '3 小時',
      },
      {
        'service': '深度清潔',
        'address': '台北市松山區南京東路',
        'distance': '1.2 km',
        'price': '2500',
        'time': '明天 09:00',
        'hours': '4 小時',
      },
      {
        'service': '收納整理',
        'address': '台北市信義區基隆路',
        'distance': '2.0 km',
        'price': '1600',
        'time': '後天 10:00',
        'hours': '2 小時',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spacingMd),
      itemCount: sampleOrders.length,
      itemBuilder: (context, index) {
        final order = sampleOrders[index];
        return _buildOrderCard(order);
      },
    );
  }

  Widget _buildOrderCard(Map<String, String> order) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacingMd),
      padding: const EdgeInsets.all(AppDimensions.spacingMd),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusLg),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.spacingSm,
                  vertical: AppDimensions.spacingXxs,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusSm),
                ),
                child: Text(
                  order['service']!,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
              Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    size: 14,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: AppDimensions.spacingXxs),
                  Text(
                    order['distance']!,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingSm),
          Text(
            order['address']!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
          ),
          const SizedBox(height: AppDimensions.spacingXs),
          Row(
            children: [
              const Icon(
                Icons.calendar_today,
                size: 14,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: AppDimensions.spacingXxs),
              Text(
                '${order['time']} · ${order['hours']}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'NT\$ ${order['price']}',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.spacingLg,
                    vertical: AppDimensions.spacingSm,
                  ),
                ),
                child: const Text('搶單'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EarningsTab extends StatelessWidget {
  const _EarningsTab();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.spacingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '我的收益',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacingLg),
            _buildEarningsCard(),
            const SizedBox(height: AppDimensions.spacingLg),
            _buildEarningsStats(),
            const SizedBox(height: AppDimensions.spacingLg),
            _buildTransactionHistory(),
          ],
        ),
      ),
    );
  }

  Widget _buildEarningsCard() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingLg),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.primaryDark],
        ),
        borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusXl),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '可提領餘額',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.spacingSm,
                  vertical: AppDimensions.spacingXxs,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusSm),
                ),
                child: const Text(
                  '已認證',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingSm),
          const Text(
            'NT\$ 0',
            style: TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.primary,
                  ),
                  child: const Text('提領'),
                ),
              ),
              const SizedBox(width: AppDimensions.spacingMd),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.white),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('明細'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEarningsStats() {
    final stats = [
      {'label': '本月收入', 'value': 'NT\$ 0', 'change': '+0%'},
      {'label': '待入帳', 'value': 'NT\$ 0', 'change': null},
      {'label': '累計收入', 'value': 'NT\$ 0', 'change': null},
    ];

    return Row(
      children: stats.map((stat) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.only(right: AppDimensions.spacingSm),
            padding: const EdgeInsets.all(AppDimensions.spacingMd),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusLg),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stat['label']!,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
                const SizedBox(height: AppDimensions.spacingXs),
                Text(
                  stat['value']!,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                if (stat['change'] != null)
                  Text(
                    stat['change']!,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.success,
                        ),
                  ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTransactionHistory() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '交易紀錄',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text('查看全部'),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacingSm),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusLg),
          ),
          child: ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 3,
            itemBuilder: (context, index) {
              return ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(AppDimensions.spacingXs),
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusSm),
                  ),
                  child: const Icon(
                    Icons.add,
                    color: AppColors.success,
                    size: 16,
                  ),
                ),
                title: Text('訂單收入 #ORD-${20240101 + index}'),
                subtitle: Text('2024/0${1 + index}/0${1 + index}'),
                trailing: const Text(
                  '+NT\$ 1,350',
                  style: TextStyle(
                    color: AppColors.success,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _WorkerProfileTab extends StatelessWidget {
  const _WorkerProfileTab();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.spacingMd),
        child: Column(
          children: [
            _buildProfileHeader(),
            const SizedBox(height: AppDimensions.spacingLg),
            _buildVerificationStatus(),
            const SizedBox(height: AppDimensions.spacingLg),
            _buildWorkerStats(),
            const SizedBox(height: AppDimensions.spacingLg),
            _buildMenuItems(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        final user = authProvider.currentUser;
        return Row(
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(36),
              ),
              child: const Icon(
                Icons.person,
                size: 40,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: AppDimensions.spacingMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        user?.profile.name ?? '職人',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(width: AppDimensions.spacingXs),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.spacingXs,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.success,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          '已認證',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    user?.phone ?? '',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                  Row(
                    children: const [
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      Text('5.0 (0 評價)'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildVerificationStatus() {
    final items = [
      {'icon': Icons.badge, 'label': '身份認證', 'status': '已通過', 'completed': true},
      {'icon': Icons.verified_user, 'label': '背景調查', 'status': '審核中', 'completed': false},
      {'icon': Icons.description, 'label': '推薦信', 'status': '待上傳', 'completed': false},
    ];

    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingMd),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusLg),
      ),
      child: Column(
        children: items.map((item) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: AppDimensions.spacingXs),
            child: Row(
              children: [
                Icon(
                  item['icon'] as IconData,
                  color: (item['completed'] as bool)
                      ? AppColors.success
                      : AppColors.textSecondary,
                ),
                const SizedBox(width: AppDimensions.spacingMd),
                Expanded(
                  child: Text(
                    item['label'] as String,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                Text(
                  item['status'] as String,
                  style: TextStyle(
                    color: (item['completed'] as bool)
                        ? AppColors.success
                        : AppColors.warning,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildWorkerStats() {
    final stats = [
      {'label': '完成訂單', 'value': '0'},
      {'label': '本月接單', 'value': '0'},
      {'label': '取消率', 'value': '0%'},
    ];

    return Row(
      children: stats.map((stat) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.only(right: AppDimensions.spacingXs),
            padding: const EdgeInsets.all(AppDimensions.spacingMd),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusLg),
            ),
            child: Column(
              children: [
                Text(
                  stat['value']!,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                ),
                const SizedBox(height: AppDimensions.spacingXxs),
                Text(
                  stat['label']!,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMenuItems() {
    final items = [
      {'icon': Icons.calendar_month, 'label': '排程管理', 'route': AppConfig.scheduleRoute},
      {'icon': Icons.school, 'label': '培訓課程', 'route': AppConfig.trainingRoute},
      {'icon': Icons.settings, 'label': '帳號設定', 'route': AppConfig.settingsRoute},
      {'icon': Icons.help_outline, 'label': '幫助中心', 'route': AppConfig.settingsRoute},
      {'icon': Icons.logout, 'label': '登出', 'route': null},
    ];

    return Column(
      children: items.map((item) {
        return GestureDetector(
          onTap: () {
            if (item['route'] != null) {
              Navigator.pushNamed(context, item['route'] as String);
            }
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: AppDimensions.spacingSm),
            padding: const EdgeInsets.all(AppDimensions.spacingMd),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusLg),
            ),
            child: Row(
              children: [
                Icon(
                  item['icon'] as IconData,
                  color: item['icon'] == Icons.logout ? AppColors.error : AppColors.textSecondary,
                ),
                const SizedBox(width: AppDimensions.spacingMd),
                Expanded(
                  child: Text(
                    item['label'] as String,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: item['icon'] == Icons.logout ? AppColors.error : null,
                        ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppColors.textHint,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
