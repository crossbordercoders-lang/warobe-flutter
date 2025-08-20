import 'dart:convert';
import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:wardrobe_flutter/core/basics/abstracts/blockable.viewmodel.dart';
import 'package:wardrobe_flutter/core/data/models/expense_model.dart';
import 'package:wardrobe_flutter/core/data/models/expid.model.dart';
import 'package:wardrobe_flutter/core/data/models/master.model.dart';
import 'package:wardrobe_flutter/core/data/models/user.model.dart';
import 'package:wardrobe_flutter/core/data/resources/http/endpoints/smart.office.endpoint.dart';
import 'package:wardrobe_flutter/core/data/states/auth.state.dart';
import 'package:wardrobe_flutter/core/services/injected/authentication.service.dart';

///
/// [AddExpenseViewModel]
///
class AddExpenseViewModel extends BlockableViewModel {
  ///
  /// Constructor
  ///
  AddExpenseViewModel() {
    user = authenticationService.user;
  }

  SmartOfficeEndpoint smartOfficeEndpoint = SmartOfficeEndpoint();

  AuthenticationService authenticationService =
      AuthenticationService.injected();

  ///
  User? user;

  ///
  /// Build this ViewModel
  ///
  static ChangeNotifierProxyProvider<AuthState, AddExpenseViewModel>
  buildWithProvider({
    required Widget Function(BuildContext context, Widget? child)? builder,
    Widget? child,
  }) {
    return ChangeNotifierProxyProvider<AuthState, AddExpenseViewModel>(
      create:
          (BuildContext context) =>
              AddExpenseViewModel()
                ..getSmartOfficeMaster(context)
                ..getExpIds(context),
      update:
          (_, AuthState state, AddExpenseViewModel? previous) =>
              previous!..update(state),
      builder: builder,
      lazy: false,
      child: child,
    );
  }

  ///
  /// Provide a built ViewModel
  ///
  static AddExpenseViewModel provide(
    BuildContext context, {
    bool listen = true,
  }) {
    return Provider.of<AddExpenseViewModel>(context, listen: listen);
  }

  ///
  update(AuthState state) {
    user = state.user;
    notifyListeners();
  }

  final GlobalKey<ScaffoldMessengerState> scaffoldKey =
      GlobalKey<ScaffoldMessengerState>();

  Future<void> showSnack(String text, BuildContext context) async {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  getSmartOfficeMaster(BuildContext context) async {
    toggleBlocking(block: true, notify: true);
    try {
      expMaster = await smartOfficeEndpoint.getSmartOfficeMaster();
      if (kDebugMode) {
        print(expMaster?.toJson());
      }
    } catch (_) {
    } finally {
      toggleBlocking(block: false, notify: true);
    }
  }

  final formKey = GlobalKey<FormState>();
  ExpMaster? expMaster;
  List<ExpId> expIds = <ExpId>[];
  ExpType? selectedExpType;
  Dimension? customerDimension;
  Dimension? businessUnitsDimension;
  Dimension? departmentsDimension;
  Dimension? projectsDimension;
  ExpCurrency? selectedCurrency;
  ExpTax? selectedTax;
  ExpId? selectedExpId;

  void updateExpType(ExpType? value) {
    selectedExpType = value;
    notifyListeners();
  }

  void updateExpCurrency(ExpCurrency? value) {
    selectedCurrency = value;
    notifyListeners();
  }

  void updateExpTax(ExpTax? value) {
    final taxValue = double.tryParse(value?.percent ?? '0') ?? 0;
    final amountValue =
        double.tryParse(
          amountController.text.isEmpty
              ? '0'
              : amountController.text.toString(),
        ) ??
        0;
    final currentValue = (amountValue * taxValue) / (100 + taxValue);

    selectedTax = value;
    gstAmountController.text = currentValue.toStringAsFixed(2);
    notifyListeners();
  }

  void updateDimension(Dimension? newValue, String? seq) {
    if (seq == 'DIM1') {
      customerDimension = newValue;
    } else if (seq == 'DIM2') {
      businessUnitsDimension = newValue;
    } else if (seq == 'DIM3') {
      departmentsDimension = newValue;
    } else if (seq == 'DIM4') {
      projectsDimension = newValue;
    }
    notifyListeners();
  }

  Future<void> getExpIds(BuildContext context) async {
    toggleBlocking(block: true, notify: true);
    try {
      expIds = await smartOfficeEndpoint.getExpListByUser('1');
    } catch (_) {
    } finally {
      toggleBlocking(block: false, notify: true);
    }
  }

  void updateExpId(ExpId? newValue) {
    selectedExpId = newValue;
    notifyListeners();
  }

  final TextEditingController dateController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController excController = TextEditingController();
  final TextEditingController amountLCYController = TextEditingController();
  final TextEditingController gstAmountController = TextEditingController();
  final TextEditingController remarksController = TextEditingController();
  DateTime? _selectedDate;

  void openDatePicker(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(DateTime.now().year + 100),
    );

    if (pickedDate != null && pickedDate != _selectedDate) {
      _selectedDate = pickedDate;
      dateController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
      notifyListeners();
    }
  }

  void calculateLCYWithAmount(String? newValue) {
    final excRate = excController.text.toString();
    final excRateDouble = double.tryParse(excRate.isEmpty ? '0' : excRate) ?? 0;
    final amount = double.tryParse(newValue ?? '0') ?? 0;

    double result = amount * excRateDouble; // Multiply Amount and Exchange Rate
    String roundedResult = result.toStringAsFixed(
      2,
    ); // Round to 2 decimal places
    amountLCYController.text = roundedResult;
    notifyListeners();

    updateExpTax(selectedTax);
  }

  void calculateLCYWithExcRate(String? newValue) {
    final amount = amountController.text.toString();
    final amountDouble = double.tryParse(amount.isEmpty ? '0' : amount) ?? 0;
    final excRate = double.tryParse(newValue ?? '0') ?? 0;

    double result = amountDouble * excRate; // Multiply Amount and Exchange Rate
    String roundedResult = result.toStringAsFixed(
      2,
    ); // Round to 2 decimal places
    amountLCYController.text = roundedResult;
    notifyListeners();
  }

  File? selectedImage;

  Future<void> pickImage(BuildContext context) async {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text('Take a photo'),
                onTap: () async {
                  Navigator.pop(context);
                  await _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text('Choose from gallery'),
                onTap: () async {
                  Navigator.pop(context);
                  await _pickImage(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await ImagePicker().pickImage(
      source: source,
      imageQuality: 50,
      maxHeight: 500,
      maxWidth: 500,
    );

    if (pickedFile != null) {
      selectedImage = File(pickedFile.path);
      notifyListeners();
    }
  }

  Future<void> validateAndSave(BuildContext context) async {
    if (_selectedDate == null ||
        selectedExpType == null ||
        remarksController.text.isEmpty ||
        amountController.text.isEmpty ||
        customerDimension == null ||
        businessUnitsDimension == null ||
        departmentsDimension == null ||
        projectsDimension == null ||
        selectedCurrency == null ||
        excController.text.isEmpty ||
        selectedTax == null ||
        selectedImage == null) {
      EasyLoading.showError('All fields are mandatory');
      return;
    }

    // Convert image to Base64
    List<int> imageBytes = await selectedImage!.readAsBytes();
    String base64Image = base64Encode(imageBytes);

    final empId = await authenticationService.authDAO.getCustomerVehicleId();

    final expense = Expense(
      expclId: selectedExpId?.expId ?? 'EX-TEMP',
      expEmpId: empId,
      expDate: DateFormat('yyyy-MM-dd').format(_selectedDate!),
      expTypeId: selectedExpType?.id,
      expRemarks: remarksController.text.toString(),
      expAmt: amountController.text.toString(),
      dim1: customerDimension?.id,
      dim2: businessUnitsDimension?.id,
      dim3: departmentsDimension?.id,
      dim4: projectsDimension?.id,
      currCode: selectedCurrency?.code,
      currExcrate: excController.text.toString(),
      expTaxPct: selectedTax?.percent,
      expTaxCode: selectedTax?.code,
      expTaxAmt: gstAmountController.text.toString(),
      linePic: base64Image,
    );

    toggleBlocking(block: true, notify: true);
    EasyLoading.show(status: 'Saving your expense...');
    try {
      final response = await smartOfficeEndpoint.postExpense(
        List.generate(1, (index) => expense),
      );
      if (response.isNotEmpty && response.first.status == 'Success') {
        EasyLoading.dismiss(animation: true);
        EasyLoading.showSuccess('Expense saved successfully...');
        if (context.mounted) AutoRouter.of(context).maybePop();
      } else {
        EasyLoading.dismiss(animation: true);
        EasyLoading.showError('Something went wrong,\nplease try again');
      }
    } catch (e) {
      EasyLoading.dismiss(animation: true);
      EasyLoading.showError('Error $e');
      if (kDebugMode) {
        print('Error $e');
      }
    } finally {
      EasyLoading.dismiss(animation: true);
      toggleBlocking(block: false, notify: true);
    }
  }
}

class DecimalInputFormatter extends TextInputFormatter {
  final int decimalPlaces;

  DecimalInputFormatter(this.decimalPlaces);

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = newValue.text;

    if (text.contains('.')) {
      List<String> parts = text.split('.');
      if (parts.length > 1 && parts[1].length > decimalPlaces) {
        return oldValue; // Prevent further input after 5 decimal places
      }
    }

    return newValue;
  }
}
