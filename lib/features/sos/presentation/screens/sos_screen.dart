import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/theme_constants.dart';
import '../../../features/auth/presentation/providers/auth_provider.dart';
import '../../../features/sos/presentation/providers/sos_provider.dart';

class SOSScreen extends StatefulWidget {
  const SOSScreen({super.key});

  @override
  State<SOSScreen> createState() => _SOSScreenState();
}

class _SOSScreenState extends State<SOSScreen> {
  bool _showConfirmDialog = false;

  @override
  Widget build(BuildContext context) {
    final sosProvider = context.watch<SOSProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('SOS 求救'),
        backgroundColor: AppColors.sosRed,
        foregroundColor: Colors.white,
      ),
      body: sosProvider.isSOSActive ? _buildSOSActive() : _buildSOSNormal(),
    );
  }

  Widget _buildSOSNormal() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.spacingLg),
        child: Column(
          children: [
            const SizedBox(height: AppDimensions.spacingXl),
            _buildSOSButton(),
            const SizedBox(height: AppDimensions.spacingXl),
            _buildSafetyFeatures(),
            const SizedBox(height: AppDimensions.spacingLg),
            _buildEmergencyContacts(),
            const SizedBox(height: AppDimensions.spacingLg),
            _buildSafetyTips(),
          ],
        ),
      ),
    );
  }

  Widget _buildSOSButton() {
    return GestureDetector(
      onTap: () {
        setState(() {
          _showConfirmDialog = true;
        });
      },
      child: Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [
              AppColors.sosRed,
              AppColors.sosRed.withOpacity(0.8),
            ],
          ),
          borderRadius: BorderRadius.circular(100),
          boxShadow: [
            BoxShadow(
              color: AppColors.sosRed.withOpacity(0.4),
              blurRadius: 30,
              spreadRadius: 10,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(
              Icons.warning_amber,
              size: 64,
              color: Colors.white,
            ),
            SizedBox(height: AppDimensions.spacingSm),
            Text(
              'SOS',
              style: TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.bold,
                letterSpacing: 4,
              ),
            ),
            Text(
              '按住求救',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSafetyFeatures() {
    final features = [
      {
        'icon': Icons.location_on,
        'title': 'GPS 定位追蹤',
        'description': '服務期間全程記錄您的位置',
      },
      {
        'icon': Icons.mic,
        'title': '語音錄音存證',
        'description': '經雙方同意後錄音保障權益',
      },
      {
        'icon': Icons.security,
        'title': '保險保障',
        'description': '意外險 + 財產險全面守護',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '安全機制',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: AppDimensions.spacingMd),
        ...features.map((feature) {
          return Container(
            margin: const EdgeInsets.only(bottom: AppDimensions.spacingSm),
            padding: const EdgeInsets.all(AppDimensions.spacingMd),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusLg),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(AppDimensions.spacingSm),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusMd),
                  ),
                  child: Icon(
                    feature['icon'] as IconData,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacingMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        feature['title'] as String,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      Text(
                        feature['description'] as String,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildEmergencyContacts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '緊急聯絡人',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text('新增'),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacingSm),
        Container(
          padding: const EdgeInsets.all(AppDimensions.spacingMd),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusLg),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.warning.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Icon(
                  Icons.person_add,
                  color: AppColors.warning,
                ),
              ),
              const SizedBox(width: AppDimensions.spacingMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '尚未設定緊急聯絡人',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Text(
                      '新增後可收到 SOS 通知',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppColors.textHint,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSafetyTips() {
    final tips = [
      '服務開始前確認清潔工身份',
      '建議使用錄音功能保障雙方',
      '保持通訊工具電力充足',
      '如有不適立即終止服務',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '安全提示',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: AppDimensions.spacingSm),
        ...tips.map((tip) {
          return Padding(
            padding: const EdgeInsets.only(bottom: AppDimensions.spacingXs),
            child: Row(
              children: [
                const Icon(
                  Icons.check_circle,
                  size: 16,
                  color: AppColors.success,
                ),
                const SizedBox(width: AppDimensions.spacingXs),
                Text(
                  tip,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildSOSActive() {
    final sosProvider = context.watch<SOSProvider>();

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.sosRed,
            AppColors.sosRed.withOpacity(0.8),
          ],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: AppDimensions.spacingXxl),
            const Icon(
              Icons.warning_amber,
              size: 80,
              color: Colors.white,
            ),
            const SizedBox(height: AppDimensions.spacingLg),
            const Text(
              'SOS 已啟動',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppDimensions.spacingMd),
            Text(
              '緊急聯絡人與平台已收到通知',
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: 16,
              ),
            ),
            const SizedBox(height: AppDimensions.spacingXl),
            _buildTimer(),
            const Spacer(),
            _buildLocationInfo(sosProvider),
            const SizedBox(height: AppDimensions.spacingLg),
            _buildActions(),
            const SizedBox(height: AppDimensions.spacingXl),
          ],
        ),
      ),
    );
  }

  Widget _buildTimer() {
    return Consumer<SOSProvider>(
      builder: (context, sosProvider, child) {
        final startTime = sosProvider.sosStartTime;
        final duration = startTime != null
            ? DateTime.now().difference(startTime)
            : Duration.zero;

        return Text(
          '${duration.inMinutes.toString().padLeft(2, '0')}:${(duration.inSeconds % 60).toString().padLeft(2, '0')}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 48,
            fontWeight: FontWeight.bold,
            fontFamily: 'monospace',
          ),
        );
      },
    );
  }

  Widget _buildLocationInfo(SOSProvider sosProvider) {
    final position = sosProvider.currentPosition;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppDimensions.spacingLg),
      padding: const EdgeInsets.all(AppDimensions.spacingMd),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusLg),
      ),
      child: Row(
        children: [
          const Icon(Icons.location_on, color: Colors.white),
          const SizedBox(width: AppDimensions.spacingSm),
          Expanded(
            child: Text(
              position != null
                  ? '緯度: ${position.latitude.toStringAsFixed(4)}, 經度: ${position.longitude.toStringAsFixed(4)}'
                  : '定位中...',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spacingLg),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.sosRed,
                    padding: const EdgeInsets.symmetric(vertical: AppDimensions.spacingMd),
                  ),
                  icon: const Icon(Icons.phone),
                  label: const Text('撥打 110'),
                ),
              ),
              const SizedBox(width: AppDimensions.spacingMd),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.sosRed,
                    padding: const EdgeInsets.symmetric(vertical: AppDimensions.spacingMd),
                  ),
                  icon: const Icon(Icons.phone_forwarded),
                  label: const Text('聯絡客服'),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                context.read<SOSProvider>().deactivateSOS();
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.white),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: AppDimensions.spacingMd),
              ),
              child: const Text('我已安全，關閉 SOS'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_showConfirmDialog) {
      _showSOSConfirmDialog();
    }
  }

  Future<void> _showSOSConfirmDialog() async {
    _showConfirmDialog = false;
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: const [
            Icon(Icons.warning_amber, color: AppColors.sosRed),
            SizedBox(width: AppDimensions.spacingSm),
            Text('確認求救'),
          ],
        ),
        content: const Text(
          '您即將發送 SOS 求救訊息，系統將會通知您的緊急聯絡人與平台客服。\n\n是否確認發送？',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('取消'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.sosRed,
              foregroundColor: Colors.white,
            ),
            child: const Text('確認求救'),
          ),
        ],
      ),
    );

    if (result == true && mounted) {
      await context.read<SOSProvider>().activateSOS();
    }
  }
}
