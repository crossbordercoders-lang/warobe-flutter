import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wardrobe_flutter/core/data/models/expid.model.dart';
import 'package:wardrobe_flutter/core/data/models/master.model.dart';
import 'package:wardrobe_flutter/core/data/viewmodels/add.expense.viewmodel.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/dot.background.painter.dart';
import 'package:wardrobe_flutter/ui/widgets/custom/text_variant.dart';

@RoutePage()
class AddExpenseScreen extends StatelessWidget {
  ///
  /// Constructor
  ///
  const AddExpenseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AddExpenseViewModel.buildWithProvider(
      builder: (_, __) {
        return const _AddExpenseScreenBody();
      },
    );
  }
}

///
/// [_AddExpenseScreenBody]
///
class _AddExpenseScreenBody extends StatelessWidget {
  ///
  /// Constructor
  ///
  const _AddExpenseScreenBody();

  @override
  Widget build(BuildContext context) {
    AddExpenseViewModel model = AddExpenseViewModel.provide(context);

    return Scaffold(
      key: model.scaffoldKey,
      resizeToAvoidBottomInset: true,
      backgroundColor: const Color(0xfff6f6f6),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarBrightness: Brightness.light,
        ),
        title: const TextVariant(
          'Add Expenses',
          color: Colors.white,
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: CustomPaint(
        painter: DotBackgroundPainter(),
        child: Form(
          key: model.formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  DropdownButtonFormField<ExpId>(
                    decoration: InputDecoration(
                      labelText: 'Select Exp Id',
                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      labelStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(
                          color: Colors.grey.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                    value: model.selectedExpId,
                    onChanged: (ExpId? newValue) {
                      model.updateExpId(newValue);
                    },
                    items: model.expIds.map((ExpId value) {
                      return DropdownMenuItem<ExpId>(
                        value: value,
                        child: TextVariant(value.expId ?? ''),
                      );
                    }).toList(),
                  ),

                  SizedBox(height: 16),
                  DropdownButtonFormField<ExpType>(
                    decoration: InputDecoration(
                      labelText: 'Select Exp Type',
                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      labelStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(
                          color: Colors.grey.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                    value: model.selectedExpType,
                    onChanged: (ExpType? newValue) {
                      model.updateExpType(newValue);
                    },
                    items: model.expMaster?.expTypes!.map((ExpType value) {
                      return DropdownMenuItem<ExpType>(
                        value: value,
                        child: TextVariant(value.desc ?? ''),
                      );
                    }).toList(),
                  ),

                  SizedBox(height: 16),
                  TextFormField(
                    onTap: () {
                      model.openDatePicker(context);
                    },
                    readOnly: true,
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.none,
                    controller: model.dateController,
                    decoration: InputDecoration(
                      labelText: "Date",
                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      labelStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      isDense: true,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(
                          color: Colors.grey.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 16),
                  DropdownButtonFormField<Dimension>(
                    decoration: InputDecoration(
                      labelText:
                          'Select ${model.expMaster?.dimCustomers?.first.name}',

                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      labelStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(
                          color: Colors.grey.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                    value: model.customerDimension,
                    onChanged: (Dimension? newValue) {
                      model.updateDimension(
                        newValue,
                        model.expMaster?.dimCustomers?.first.seq,
                      );
                    },
                    items: model.expMaster?.dimCustomers?.first.data!.map((
                      Dimension value,
                    ) {
                      return DropdownMenuItem<Dimension>(
                        value: value,
                        child: TextVariant(value.desc ?? ''),
                      );
                    }).toList(),
                  ),

                  SizedBox(height: 16),
                  DropdownButtonFormField<Dimension>(
                    decoration: InputDecoration(
                      labelText:
                          'Select ${model.expMaster?.dimBusinessUnits?.first.name}',
                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      labelStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(
                          color: Colors.grey.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                    value: model.businessUnitsDimension,
                    onChanged: (Dimension? newValue) {
                      model.updateDimension(
                        newValue,
                        model.expMaster?.dimBusinessUnits?.first.seq,
                      );
                    },
                    items: model.expMaster?.dimBusinessUnits?.first.data!.map((
                      Dimension value,
                    ) {
                      return DropdownMenuItem<Dimension>(
                        value: value,
                        child: TextVariant(value.desc ?? ''),
                      );
                    }).toList(),
                  ),

                  SizedBox(height: 16),
                  DropdownButtonFormField<Dimension>(
                    decoration: InputDecoration(
                      labelText:
                          'Select ${model.expMaster?.dimDepartments?.first.name}',
                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      labelStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(
                          color: Colors.grey.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                    value: model.departmentsDimension,
                    onChanged: (Dimension? newValue) {
                      model.updateDimension(
                        newValue,
                        model.expMaster?.dimDepartments?.first.seq,
                      );
                    },
                    items: model.expMaster?.dimDepartments?.first.data!.map((
                      Dimension value,
                    ) {
                      return DropdownMenuItem<Dimension>(
                        value: value,
                        child: TextVariant(value.desc ?? ''),
                      );
                    }).toList(),
                  ),

                  SizedBox(height: 16),
                  DropdownButtonFormField<Dimension>(
                    decoration: InputDecoration(
                      labelText:
                          'Select ${model.expMaster?.dimProjects?.first.name}',
                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      labelStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(
                          color: Colors.grey.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                    value: model.projectsDimension,
                    onChanged: (Dimension? newValue) {
                      model.updateDimension(
                        newValue,
                        model.expMaster?.dimProjects?.first.seq,
                      );
                    },
                    items: model.expMaster?.dimProjects?.first.data!.map((
                      Dimension value,
                    ) {
                      return DropdownMenuItem<Dimension>(
                        value: value,
                        child: TextVariant(value.desc ?? ''),
                      );
                    }).toList(),
                  ),

                  SizedBox(height: 16),
                  TextFormField(
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.number,
                    controller: model.amountController,
                    decoration: InputDecoration(
                      labelText: "Amount",
                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      labelStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      isDense: true,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(
                          color: Colors.grey.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                    onFieldSubmitted: (newValue) {
                      model.calculateLCYWithAmount(newValue);
                    },
                    onChanged: (newValue) {
                      model.calculateLCYWithAmount(newValue);
                    },
                  ),

                  SizedBox(height: 16),
                  DropdownButtonFormField<ExpCurrency>(
                    decoration: InputDecoration(
                      labelText: 'Select Currency',
                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      labelStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(
                          color: Colors.grey.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                    value: model.selectedCurrency,
                    onChanged: (ExpCurrency? newValue) {
                      model.updateExpCurrency(newValue);
                    },
                    items: model.expMaster?.currencies!.map((
                      ExpCurrency value,
                    ) {
                      return DropdownMenuItem<ExpCurrency>(
                        value: value,
                        child: TextVariant(value.desc ?? ''),
                      );
                    }).toList(),
                  ),

                  SizedBox(height: 16),
                  TextFormField(
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [DecimalInputFormatter(5)],
                    controller: model.excController,
                    decoration: InputDecoration(
                      labelText: "Exc Rate",
                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      labelStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      isDense: true,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(
                          color: Colors.grey.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                    onFieldSubmitted: (newValue) {
                      model.calculateLCYWithExcRate(newValue);
                    },
                    onChanged: (newValue) {
                      model.calculateLCYWithExcRate(newValue);
                    },
                  ),

                  SizedBox(height: 16),
                  TextFormField(
                    readOnly: true,
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.number,
                    controller: model.amountLCYController,
                    decoration: InputDecoration(
                      labelText: "Amount (LCY)",
                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      labelStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      isDense: true,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(
                          color: Colors.grey.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 16),
                  DropdownButtonFormField<ExpTax>(
                    decoration: InputDecoration(
                      labelText: 'Select GST',
                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      labelStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(
                          color: Colors.grey.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                    value: model.selectedTax,
                    onChanged: (ExpTax? newValue) {
                      model.updateExpTax(newValue);
                    },
                    items: model.expMaster?.taxes!.map((ExpTax value) {
                      return DropdownMenuItem<ExpTax>(
                        value: value,
                        child: TextVariant(value.code ?? ''),
                      );
                    }).toList(),
                  ),

                  SizedBox(height: 16),
                  TextFormField(
                    readOnly: true,
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.number,
                    controller: model.gstAmountController,
                    decoration: InputDecoration(
                      labelText: "GST (Amt)",
                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      labelStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      isDense: true,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(
                          color: Colors.grey.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 16),
                  TextFormField(
                    maxLines: 2,
                    // Allows multiline input
                    maxLength: 100,
                    // Restricts input to 100 characters
                    textInputAction: TextInputAction.newline,
                    // Allows entering new lines
                    keyboardType: TextInputType.multiline,
                    controller: model.remarksController,
                    // Use a separate controller for remarks
                    decoration: InputDecoration(
                      labelText: "Remarks",
                      hintText: "Enter up to 100 characters",
                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      labelStyle: TextStyle(
                        fontSize: 16,
                        color: Theme.of(
                          context,
                        ).primaryColor.withValues(alpha: 0.5),
                      ),
                      isDense: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                        borderSide: BorderSide(
                          color: Colors.grey.withValues(alpha: 0.5),
                        ),
                      ),
                      counterText: "", // Hides the default character counter
                    ),
                  ),

                  SizedBox(height: 16),
                  GestureDetector(
                    onTap: () => model.pickImage(context),
                    child: Container(
                      height: 150,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey.withValues(alpha: 0.5),
                        ),
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.grey[200],
                      ),
                      child: model.selectedImage == null
                          ? Center(
                              child: Text(
                                "Tap to select an image",
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 16,
                                ),
                              ),
                            )
                          : ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.file(
                                model.selectedImage!,
                                width: double.infinity,
                                height: 150,
                                fit: BoxFit.cover,
                              ),
                            ),
                    ),
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        model.validateAndSave(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: TextVariant(
                        'Save Expense',
                        variantType: TextVariantType.labelLarge,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
