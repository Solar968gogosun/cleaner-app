import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_config.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/utils/validators.dart';
import '../../../features/orders/presentation/providers/order_provider.dart';
import '../../shared/widgets/buttons.dart';
import '../../shared/widgets/input_fields.dart';

class CreateOrderScreen extends StatefulWidget {
  const CreateOrderScreen({super.key});

  @override
  State<CreateOrderScreen> createState() => _CreateOrderScreenState();
}

class _CreateOrderScreenState extends State<CreateOrderScreen> {
  final _formKey = GlobalKey<FormState>();
  int _selectedService = 0;
  int _selectedHours = 2;
  final _addressController = TextEditingController();
  final _instructionsController = TextEditingController();
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  String _selectedTime = '09:00';
  final List<String> _extraOptions = [];

  final List<Map<String, dynamic>> _services = [
    {
      'icon': Icons.access_time,
      'label': '鐘點清潔',
      'description': '基本打掃，每小時',
      'price': 450,
    },
    {
      'icon': Icons.cleaning_services,
      'label': '深度清潔',
      'description': '徹底清潔，含除塵蟎',
      'price': 2000,
    },
    {
      'icon': Icons.ac_unit,
      'label': '定期保養',
      'description': '冷氣、洗衣機清洗',
      'price': 2500,
    },
    {
      'icon': Icons.weekend,
      'label': '大掃除',
      'description': '年節徹底清潔',
      'price': 0,
    },
    {
      'icon': Icons.inventory_2,
      'label': '收納整理',
      'description': '專業收納服務',
      'price': 800,
    },
  ];

  final List<String> _timeSlots = [
    '08:00', '09:00', '10:00', '11:00',
    '13:00', '14:00', '15:00', '16:00', '17:00',
  ];

  final List<Map<String, dynamic>> _addOnOptions = [
    {'id': 'eco', 'label': '環保清潔劑', 'price': 100},
    {'id': 'pet', 'label': '寵物環境消毒', 'price': 200},
    {'id': 'window', 'label': '額外玻璃清潔', 'price': 300},
  ];

  @override
  void dispose() {
    _addressController.dispose();
    _instructionsController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _toggleAddOn(String id) {
    setState(() {
      if (_extraOptions.contains(id)) {
        _extraOptions.remove(id);
      } else {
        _extraOptions.add(id);
      }
    });
  }

  int _calculateTotal() {
    if (_selectedService == 0) {
      return _services[0]['price'] * _selectedHours;
    } else if (_selectedService == 3) {
      return 0;
    }
    return _services[_selectedService]['price'];
  }

  void _submitOrder() {
    if (!_formKey.currentState!.validate()) return;

    final orderProvider = context.read<OrderProvider>();
    final request = CreateOrderRequest(
      serviceType: _getServiceType(),
      address: _addressController.text,
      latitude: 25.0330,
      longitude: 121.5654,
      scheduledDate: _selectedDate,
      scheduledTime: _selectedTime,
      estimatedHours: _selectedHours,
      specialInstructions: _instructionsController.text.isNotEmpty
          ? _instructionsController.text
          : null,
      extraOptions: _extraOptions,
    );

    orderProvider.createOrder(request);
  }

  String _getServiceType() {
    switch (_selectedService) {
      case 0: return 'hourly';
      case 1: return 'deep';
      case 2: return 'maintenance';
      case 3: return 'annual';
      case 4: return 'organizing';
      default: return 'hourly';
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalPrice = _calculateTotal();

    return Scaffold(
      appBar: AppBar(
        title: const Text('發布訂單'),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('清除'),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppDimensions.spacingMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildServiceSelection(),
                    const SizedBox(height: AppDimensions.spacingLg),
                    if (_selectedService == 0) _buildHoursSelector(),
                    const SizedBox(height: AppDimensions.spacingLg),
                    _buildDateTimeSelection(),
                    const SizedBox(height: AppDimensions.spacingLg),
                    _buildAddressInput(),
                    const SizedBox(height: AppDimensions.spacingLg),
                    _buildAddOnOptions(),
                    const SizedBox(height: AppDimensions.spacingLg),
                    _buildSpecialInstructions(),
                  ],
                ),
              ),
            ),
            _buildBottomBar(totalPrice),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '選擇服務類型',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: AppDimensions.spacingMd),
        Wrap(
          spacing: AppDimensions.spacingMd,
          runSpacing: AppDimensions.spacingMd,
          children: _services.asMap().entries.map((entry) {
            final index = entry.key;
            final service = entry.value;
            final isSelected = _selectedService == index;

            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedService = index;
                });
              },
              child: Container(
                width: (MediaQuery.of(context).size.width - 48) / 2,
                padding: const EdgeInsets.all(AppDimensions.spacingMd),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.white,
                  borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusLg),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      service['icon'] as IconData,
                      size: 32,
                      color: isSelected ? AppColors.primary : AppColors.textSecondary,
                    ),
                    const SizedBox(height: AppDimensions.spacingXs),
                    Text(
                      service['label'] as String,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: isSelected ? AppColors.primary : AppColors.textPrimary,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                    ),
                    Text(
                      service['description'] as String,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppDimensions.spacingXs),
                    Text(
                      service['price'] == 0 ? '依面積報價' : '${service['price']}元起',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildHoursSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '服務時數',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            Text(
              '$_selectedHours 小時',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacingSm),
        Row(
          children: [2, 3, 4, 5, 6].map((hours) {
            final isSelected = _selectedHours == hours;
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedHours = hours;
                  });
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(vertical: AppDimensions.spacingMd),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : AppColors.background,
                    borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusMd),
                  ),
                  child: Text(
                    '$hours',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isSelected ? Colors.white : AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildDateTimeSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '服務時間',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: AppDimensions.spacingMd),
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: _selectDate,
                child: Container(
                  padding: const EdgeInsets.all(AppDimensions.spacingMd),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusLg),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today, color: AppColors.primary),
                      const SizedBox(width: AppDimensions.spacingSm),
                      Text(
                        '${_selectedDate.month}/${_selectedDate.day}',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppDimensions.spacingMd),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(AppDimensions.spacingMd),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusLg),
                ),
                child: DropdownButtonFormField<String>(
                  value: _selectedTime,
                  items: _timeSlots.map((time) {
                    return DropdownMenuItem(
                      value: time,
                      child: Text(time),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedTime = value!;
                    });
                  },
                  decoration: const InputDecoration(border: InputBorder.none),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAddressInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '服務地址',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: AppDimensions.spacingMd),
        InputField(
          label: '',
          hintText: '請輸入詳細地址',
          controller: _addressController,
          validator: (value) => Validators.validateRequired(value, '地址'),
          prefixIcon: const Icon(Icons.location_on_outlined),
          suffixIcon: IconButton(
            icon: const Icon(Icons.my_location),
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  Widget _buildAddOnOptions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '加選服務',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: AppDimensions.spacingSm),
        ..._addOnOptions.map((option) {
          final isSelected = _extraOptions.contains(option['id']);
          return GestureDetector(
            onTap: () => _toggleAddOn(option['id'] as String),
            child: Container(
              margin: const EdgeInsets.only(bottom: AppDimensions.spacingSm),
              padding: const EdgeInsets.all(AppDimensions.spacingMd),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.white,
                borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusLg),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    isSelected
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: isSelected ? AppColors.primary : AppColors.textSecondary,
                  ),
                  const SizedBox(width: AppDimensions.spacingMd),
                  Expanded(
                    child: Text(
                      option['label'] as String,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  Text(
                    '+NT\$ ${option['price']}',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildSpecialInstructions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '特殊需求',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: AppDimensions.spacingSm),
        InputField(
          label: '',
          hintText: '請描述您的特殊需求（選填）',
          controller: _instructionsController,
          maxLines: 3,
        ),
      ],
    );
  }

  Widget _buildBottomBar(int totalPrice) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingMd),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '預估金額',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                  Text(
                    'NT\$ $totalPrice',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppDimensions.spacingMd),
            Expanded(
              child: Consumer<OrderProvider>(
                builder: (context, orderProvider, child) {
                  return PrimaryButton(
                    text: '發布訂單',
                    isLoading: orderProvider.isLoading,
                    onPressed: _submitOrder,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
