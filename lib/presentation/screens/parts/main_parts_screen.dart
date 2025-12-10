import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:fort_monitor/presentation/utils/vehicle_storage.dart';
import 'package:fort_monitor/presentation/widget/app_layouts.dart';
import 'package:fort_monitor/presentation/widget/inputs/custom_inputs.dart';
import 'package:fort_monitor/presentation/widget/inputs/custom_selects.dart';
import 'package:fort_monitor/presentation/widget/inputs/custom_file_upload.dart';
import 'package:fort_monitor/presentation/widget/inputs/custom_checkbox.dart';
import 'package:fort_monitor/presentation/widget/inputs/custom_warranty_counter.dart';
import 'package:fort_monitor/presentation/theme/app_fonts.dart';
import 'package:fort_monitor/presentation/widget/save_button.dart';

@RoutePage()
class MainPartsScreen extends StatefulWidget {
  const MainPartsScreen({super.key});

  @override
  State<MainPartsScreen> createState() => _MainPartsScreenState();
}

class _MainPartsScreenState extends State<MainPartsScreen> {
  // Controllers
  final checkboxController = ValueNotifier<bool>(false);

  // Vehicle storage variables
  bool _isLoading = true;

  // Form values
  String? selectedServiceType;
  String? selectedPartType;
  String? selectedBrand;
  String? selectedSize;
  String? selectedWarrantyType;
  String? selectedFileName = '';
  Map<String, Map<String, String>> warrantyValues = {
    'spare_part': {
      'label': 'Гарантийный счетчик запасной части',
      'hour': '14',
      'month': '03',
      'year': '27',
    },
    'completed_works': {
      'label': 'Гарантийный счетчик на выполненные работы',
      'hour': '',
      'month': '',
      'year': '',
    },
  };

  // Controllers for each input
  final serviceNameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final dateController = TextEditingController();
  final recipientNameController = TextEditingController();
  final recipientPhoneController = TextEditingController();

  // New controllers for parts screen
  final partNameController = TextEditingController();
  final partNumberController = TextEditingController();
  final partCostController = TextEditingController();
  final replacementWorkCostController = TextEditingController();

  @override
  void initState() {
    super.initState();
    selectedServiceType = 'СТО';

    // Initialize controllers with empty values
    phoneController.text = '';
    addressController.text = '';
    dateController.text = '';
    recipientNameController.text = '';
    recipientPhoneController.text = '';

    // Initialize new controllers
    partNameController.text = '';
    partNumberController.text = '';
    partCostController.text = '';
    replacementWorkCostController.text = '';

    // Initialize SharedPreferences
    _initializeApp();
  }

  String _getPlaceholderForServiceType() {
    switch (selectedServiceType) {
      case 'СТО':
        return 'Введите название СТО';
      case 'Сервисный центр':
        return 'Введите название сервисного центра';
      case 'Выездной специалист':
        return 'Введите ФИО специалиста';
      default:
        return 'Введите значение';
    }
  }

  @override
  void dispose() {
    checkboxController.dispose();
    serviceNameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    dateController.dispose();
    recipientNameController.dispose();
    recipientPhoneController.dispose();

    // Dispose new controllers
    partNameController.dispose();
    partNumberController.dispose();
    partCostController.dispose();
    replacementWorkCostController.dispose();
    super.dispose();
  }

  // Vehicle storage methods
  Future<void> _initializeApp() async {
    try {
      await VehicleStorage.initialize();
    } catch (e) {
      debugPrint('Ошибка инициализации VehicleStorage: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return AppLayouts(
      headType: 'single',
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              alignment: Alignment.center,
              margin: const EdgeInsets.symmetric(vertical: 30),
              child: Text(
                'Замена запасных частей',
                style: AppFonts.jostRegular.copyWith(fontSize: 20),
              ),
            ),
            CustomInput(
              label: 'Наименование детали',
              type: InputType.text,
              controller: partNameController,
              hintText: '',
              isRequired: true,
            ),
            SizedBox(height: 10),
            CustomInput(
              label: 'Номенклатурный номер',
              type: InputType.text,
              controller: partNumberController,
              hintText: '',
              isRequired: true,
            ),
            SizedBox(height: 10),
            CustomInput(
              label: 'Стоимость',
              type: InputType.text,
              controller: partCostController,
              hintText: '',
              isRequired: true,
            ),
            SizedBox(height: 10),
            CustomInput(
              label: 'Стоимость работ',
              type: InputType.text,
              controller: replacementWorkCostController,
              hintText: '',
              isRequired: true,
            ),
            SizedBox(height: 22),
            CustomCheckbox(
              label: 'добавлять в общую калькуляцию затрат ТС',
              controller: checkboxController,
              onChanged: (value) {
                print('Checkbox changed: $value');
              },
            ),
            SizedBox(height: 34),
            CustomSelect(
              label: 'Тип сервиса',
              selectedValue: selectedServiceType,
              hintText: 'Выберите тип сервиса',
              items: ['СТО', 'Сервисный центр', 'Выездной специалист'],
              onChanged: (String? value) {
                if (value != null) {
                  setState(() {
                    selectedServiceType = value;
                  });
                }
              },
            ),
            SizedBox(height: 10),
            CustomInput(
              type: InputType.text,
              controller: serviceNameController,
              hintText: _getPlaceholderForServiceType(),
              isRequired: true,
            ),
            SizedBox(height: 17),
            CustomInput(
              label: 'Номер телефона',
              type: InputType.phone,
              controller: phoneController,
              hintText: '+7 (___) ___-__-__',
              isRequired: true,
            ),
            SizedBox(height: 10),
            CustomInput(
              label: 'Адрес',
              type: InputType.text,
              controller: addressController,
              hintText: 'Введите адрес',
              isRequired: true,
            ),
            SizedBox(height: 10),
            CustomInput(
              label: 'Дата',
              type: InputType.date,
              controller: dateController,
              hintText: 'ДД.ММ.ГГГГ',
              isRequired: true,
            ),
            SizedBox(height: 10),
            CustomInput(
              label: 'ФИО принимающего',
              type: InputType.text,
              controller: recipientNameController,
              hintText: 'Введите ФИО',
              isRequired: true,
            ),
            SizedBox(height: 10),
            CustomInput(
              label: 'Телефон принимающего',
              type: InputType.phone,
              controller: recipientPhoneController,
              hintText: '+7 (___) ___-__-__',
              isRequired: true,
            ),
            SizedBox(height: 32),
            CustomWarrantyCounter(
              selectedType: selectedWarrantyType,
              warrantyValues: warrantyValues,
              showOnlyKeys: ['spare_part', 'completed_works'],
              onTypeChanged: (type) {
                setState(() {
                  selectedWarrantyType = type;
                });
                print('Warranty type changed: $type');
              },
              onValuesChanged: (type, hour, month) {
                setState(() {
                  warrantyValues[type]?['hour'] = hour;
                  warrantyValues[type]?['month'] = month;
                });
                print('Warranty values changed: $type - $hour:$month');
              },
            ),
            SizedBox(height: 10),

            // File Upload
            CustomFileUpload(
              label: 'Прикрепить файл',
              fileName: selectedFileName,
              onFileSelected: (file) {
                setState(() {
                  selectedFileName = file.name;
                });
                print('File selected: ${file.name}');
              },
              onFileRemoved: () {
                setState(() {
                  selectedFileName = null;
                });
                print('File removed');
              },
              isRequired: true,
            ),
            SizedBox(height: 34),

            SaveButton(
              onPressed: () {
                print('Form saved');
              },
            ),
            SizedBox(height: 68),
          ],
        ),
      ),
    );
  }
}
