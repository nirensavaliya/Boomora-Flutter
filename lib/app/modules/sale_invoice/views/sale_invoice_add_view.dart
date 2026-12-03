import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:boomora/app/commons/all.dart';
import 'package:boomora/app/modules/sale_invoice/controllers/sale_invoice_controller.dart';
import 'package:gap/gap.dart';

import '../../../data/common_widget/common_button.dart';
import '../../../data/common_widget/common_textfeild.dart';
import '../../bottom_bar/model/get_item_list.dart';
import '../../quotation/model/quotation_model.dart';
import '../model/sales_invoice_detail_model.dart';
import 'package:boomora/app/commons/app_color.dart';
import '../model/local_price_list.dart';

class SaleInvoiceAddView extends GetView<SaleInvoiceController> {
  const SaleInvoiceAddView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SaleInvoiceController>(
      builder: (controller) {
        return ListView(
          padding: EdgeInsets.symmetric(horizontal: 18),
          children: [
            CommonTextField(
              borderRadius: 12,
              controller: controller.addDateController,
              title: AppString.date,
              isTitle: true,
              maxLength: 10,
              showCursor: false,
              readOnly: true,
              onTap: (){
                controller.selectDate(context, "add");
              },
              inputFormatters: [
                DateInputFormatter(),
              ],
              suffix: GestureDetector(
                onTap: () {
                  controller.selectDate(context, "add");
                },
                child: Icon(Icons.calendar_month),
              ),
            ),
            Gap(10),
            Row(
              children: [
                Expanded(
                  child: CommonTextField(
                    borderRadius: 12,
                    controller: TextEditingController(text: "GST"),
                    title: AppString.textMode,
                    isTitle: true,
                    readOnly: true,
                    showCursor: false,
                  ),
                ),
                Gap(15),
                Expanded(
                  child: CommonTextField(
                    borderRadius: 12,
                    controller: controller.addSerialController,
                    title: AppString.invoiceSerialNo,
                    isTitle: true,
                    readOnly: true,
                    showCursor: false,
                  ),
                ),
              ],
            ),
            Gap(10),
            Text(
              AppString.invoiceType,
              style: TextStyle(
                fontFamily: FontFamily.bold,
                fontSize: FontSize.s18,
                color: Colors.black45,
              ),
            ),
            Gap(5),
            DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(
                    color: controller.isOpen.value ? Colors.blue : Colors.black38),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Theme(
                data: ThemeData(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  childrenPadding: EdgeInsets.zero,
                  dense: true,
                  key: Key(controller.key.toString()),
                  onExpansionChanged: (value) {
                    print("value -- $value");
                    controller.isOpen.value = value;
                    controller.update();
                  },
                  title: Text(
                    controller.addInvoiceTypeController.text,
                  ),
                  children: List.generate(
                    controller.invoiceList.length,
                        (index) {
                      return GestureDetector(
                        onTap: () {
                          controller.addInvoiceTypeController.text =
                              controller.invoiceList[index];
                          if (controller.invoiceList[index] == 'Bill of Supply') {
                            controller.addGstTypeController.clear();
                          }
                          controller.nextSerialNoApi();
                          controller.collapse();
                          controller.isOpen.value = false;
                          controller.update();
                        },
                        child: Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Text(
                            controller.invoiceList[index],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            Gap(10),
            CommonTextField(
              borderRadius: 12,
              controller: controller.customerController,
              title: AppString.customerName,
              isTitle: true,
              maxLength: 10,
              hintText: "Please Select...",
              showCursor: false,
              readOnly: true,
              onTap: () {
                controller.selectCustomer();
              },

              suffix: RotatedBox(
                  quarterTurns: 1,
                  child: Icon(
                    Icons.arrow_forward_ios,
                    size: 20,
                  )),
            ),
            Gap(10),
            CommonTextField(
              borderRadius: 12,
              controller: controller.addCustomerNumberController,
              title: AppString.contactNumber,
              isTitle: true,
              maxLength: 12,
              textInputType: TextInputType.number,
            ),
            Gap(5),
            CommonTextField(
              borderRadius: 12,
              controller: controller.addShippingAddressController,
              title: AppString.shippingAddress,
              isTitle: true,
              maxLine: 2,
              textInputType: TextInputType.streetAddress,
            ),
            // Gap(5),
            // CommonTextField(
            //   borderRadius: 12,
            //   controller: controller.addCreditDaysController,
            //   title: AppString.CreditType,
            //   isTitle: true,
            //   textInputType: TextInputType.number,
            // ),
            // Gap(5),
            Gap(10),
            Text(
              "Payment Type",
              style: TextStyle(
                fontFamily: FontFamily.bold,
                fontSize: FontSize.s16,
                color: Colors.black45,
              ),
            ),
            Gap(8),
            Row(
              children: [
                _payTypeButton("Credit"),
                const Gap(12),
                _payTypeButton("Cash"),
              ],
            ),
            Gap(10),

// CREDIT -> credit days (pehle jaisa)
            if (controller.paymentType == "Credit")
              CommonTextField(
                borderRadius: 12,
                controller: controller.addCreditDaysController,
                title: AppString.CreditType,
                isTitle: true,
                textInputType: TextInputType.number,
              ),

// CASH -> price list
            if (controller.paymentType == "Cash") ...[
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "Price List",
                      style: TextStyle(
                        fontFamily: FontFamily.bold,
                        fontSize: FontSize.s18,
                        color: Colors.black45,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: _addPriceListDialog,
                    child:  Icon(Icons.add_circle_outline, color: AppColor.navy),
                  ),
                ],
              ),
              Gap(5),
              DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black38),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Theme(
                  data: ThemeData(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    childrenPadding: EdgeInsets.zero,
                    dense: true,
                    key: Key("pricelist_${controller.key}"),
                    title: Text(
                      controller.priceListController.text.isEmpty
                          ? "Please Select..."
                          : controller.priceListController.text,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: FontSize.s16,
                        fontFamily: FontFamily.medium,
                      ),
                    ),
                    children: List.generate(controller.priceList.length, (index) {
                      final pl = controller.priceList[index];
                      final sign = pl.adjustPercent > 0 ? "+" : "";
                      return GestureDetector(
                        onTap: () => _onPriceListSelected(pl),
                        onLongPress: () => _deletePriceListDialog(pl),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Expanded(child: Text(pl.name)),
                              Text(
                                "$sign${pl.adjustPercent.toStringAsFixed(0)}%",
                                style: const TextStyle(color: Colors.black45),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ],
            Gap(15),
            Row(
              children: [
                Expanded(child: Column(
                  children: [
                    CommonTextField(
                      borderRadius: 12,
                      controller: controller.addGSTinController,
                      title: AppString.gstIn,
                      isTitle: true,
                      textInputType: TextInputType.number,
                    ),
                  ],
                )),

                Gap(11),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppString.salesPerson,
                      style: TextStyle(
                        fontFamily: FontFamily.bold,
                        fontSize: FontSize.s16,
                        color: Colors.black45,
                      ),
                    ),
                    Gap(5),
                    PopupMenuButton<int>(
                      padding: EdgeInsets.zero,
                      color: Colors.white,
                      position: PopupMenuPosition.under,
                      constraints: const BoxConstraints(
                        minWidth: 250,
                        maxHeight: 250,
                      ),
                      onSelected: (index) {
                        controller.addSalesNameController.text =
                            controller.salesList[index].salesPerson ?? "";

                        controller.salesPersonId =
                        controller.salesList[index].salesPersonId!;

                        controller.update();
                      },
                      itemBuilder: (context) {
                        return List.generate(
                          controller.salesList.length,
                              (index) {
                            return PopupMenuItem<int>(
                              value: index,
                              height: 45,
                              child: Text(
                                controller.salesList[index].salesPerson ?? "",
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 11,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black38),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              controller.addSalesNameController.text.isEmpty
                                  ? "Select Person"
                                  : controller.addSalesNameController.text,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              style:  TextStyle(
                                color: Colors.black,
                                fontSize: FontSize.s16,
                                fontFamily: FontFamily.medium,
                              ),
                            ),
                            const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: Colors.black54,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ))
              ],
            ),


            // Gap(5),
            // CommonTextField(
            //   borderRadius: 12,
            //   controller: controller.addRemarkController,
            //   title: AppString.remark,
            //   isTitle: true,
            // ),
            // Gap(5),
            // CommonTextField(
            //   borderRadius: 12,
            //   controller: controller.addRefController,
            //   title: AppString.refDocChallanNo,
            //   isTitle: true,
            // ),
            Gap(5),
            if (controller.addInvoiceTypeController.text == controller.invoiceList[1])
              Text(
                AppString.gstType,
                style: TextStyle(
                  fontFamily: FontFamily.medium,
                  fontSize: FontSize.s16,
                  color: Colors.black38,
                ),
              ),
            if (controller.addInvoiceTypeController.text == controller.invoiceList[1])
              Gap(5),
            if (controller.addInvoiceTypeController.text == controller.invoiceList[1])
              DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(
                      color: controller.isOpen.value ? Colors.blue : Colors.black38),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Theme(
                  data: ThemeData(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    childrenPadding: EdgeInsets.zero,
                    dense: true,
                    key: Key(controller.key.toString()),
                    onExpansionChanged: (value) {
                      print("value -- $value");
                      controller.isOpen.value = value;
                      controller.update();
                    },
                    title: Text(
                      controller.addGstTypeController.text,
                    ),
                    children: List.generate(
                      controller.gstTYpe.length,
                          (index) {
                        return GestureDetector(
                          onTap: () {
                            controller.addGstTypeController.text =
                            controller.gstTYpe[index];
                            controller.collapse();
                            controller.isOpen.value = false;
                            controller.update();
                          },
                          child: Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              controller.gstTYpe[index],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            if (controller.invoiceController.text == controller.invoiceList[1])
              Gap(5),
            if (controller.itemList.isNotEmpty)
              Gap(15),
            if (controller.itemList.isNotEmpty)
              itemData(),
            Gap(25),
            if(controller.customerController.text.isNotEmpty)
              CommonButton(
                btnName: AppString.addItem,
                onTap: () {
                  selectItemSheet();
                },
              ),
            Gap(12),
            Table(
              border: TableBorder.all(),
              children: [
                TableRow(
                  children: [
                    commonTableText(title: "Total"),
                    commonTableText(title: controller.total, isEnd: true),
                  ],
                ),
                TableRow(
                  children: [
                    commonTableText(title: "(-)DiscountTotal"),
                    commonTableText(
                        title: controller.discountTotal,
                        isLight: true,
                        isEnd: true),
                  ],
                ),
                TableRow(
                  children: [
                    commonTableText(title: "(+)CGSTTotal"),
                    commonTableText(
                        title: controller.cGstTotal,
                        isLight: true,
                        isEnd: true),
                  ],
                ),
                TableRow(
                  children: [
                    commonTableText(title: "(+)SGSTTotal"),
                    commonTableText(
                        title: controller.sGstTotal,
                        isLight: true,
                        isEnd: true),
                  ],
                ),
                TableRow(
                  children: [
                    commonTableText(title: "(+)IGSTTotal"),
                    commonTableText(
                        title: controller.iGstTotal,
                        isLight: true,
                        isEnd: true),
                  ],
                ),
                TableRow(
                  children: [
                    commonTableText(title: "TotalItem"),
                    commonTableText(
                        title: controller.totalItem,
                        isLight: true,
                        isEnd: true),
                  ],
                ),
                TableRow(
                  children: [
                    commonTableText(title: "NetTotal"),
                    commonTableText(
                        title: controller.netTotal, isLight: true, isEnd: true),
                  ],
                ),
              ],
            ),
            Gap(15),
            CommonButton(btnName: AppString.save, onTap: () {
              controller.isAdd.value = false;
              controller.createQuotationApi();
              // controller.update();
            },),
            Gap(Platform.isIOS ? 25 : 20),
          ],
        );
      },
    );
  }

  Widget commonTableText({
    String? title,
    bool? isLight,
    bool? isEnd,
    String? imageUrl,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (imageUrl != null) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(7, 3, 5, 0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                imageUrl,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Image.asset(
                      'assets/images/app_icon_foreground.png',
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(width: 5),
        ],
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              title ?? "",
              textAlign: isEnd == true ? TextAlign.end : TextAlign.start,
              style: TextStyle(
                fontSize: FontSize.s16,
                color: isLight == true ? Colors.black45 : Colors.black,
                fontFamily: FontFamily.medium,
              ),
            ),
          ),
        ),
      ],
    );
  }


  Widget _payTypeButton(String type) {
    final selected = controller.paymentType == type;
    return Expanded(
      child: GestureDetector(
        onTap: () => _changePaymentType(type),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColor.navy : Colors.white,
            border: Border.all(color: selected ? AppColor.navy : Colors.black38),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            type,
            style: TextStyle(
              color: selected ? Colors.white : Colors.black87,
              fontSize: FontSize.s16,
              fontFamily: FontFamily.medium,
            ),
          ),
        ),
      ),
    );
  }

  void _clearItemsAndTotals() {
    controller.itemList.clear();
    controller.total = "0";
    controller.discountTotal = "0";
    controller.cGstTotal = "0";
    controller.sGstTotal = "0";
    controller.iGstTotal = "0";
    controller.totalItem = "0";
    controller.netTotal = "0";
  }

// Ask for confirmation before adding items because the price will change.
  void _confirmIfItems(VoidCallback onYes) {
    if (controller.itemList.isEmpty) {
      onYes();
      return;
    }

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Changing the price will clear all added items. Do you want to continue?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: CommonButton(
                      btnName: "No",
                      btnColor: Colors.transparent,
                      textColor: Colors.black87,
                      borderColor: Colors.blue,
                      onTap: () => Get.back(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CommonButton(
                      btnName: "Yes",
                      onTap: () {
                        Get.back();
                        _clearItemsAndTotals();
                        onYes();
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }


  void _changePaymentType(String type) {
    if (controller.paymentType == type) return;
    _confirmIfItems(() => controller.setPaymentType(type));
  }

  void _onPriceListSelected(LocalPriceList pl) {
    if (controller.priceListId == pl.id) {
      controller.collapse();
      return;
    }
    _confirmIfItems(() {
      controller.priceListId = pl.id;
      controller.priceListController.text = pl.name;
      controller.collapse();
      controller.update();
    });
  }


  void _addPriceListDialog() {
    final nameC = TextEditingController();
    final percentC = TextEditingController(text: "0");

    Get.dialog(
      Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "New Price List",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColor.navy,
                ),
              ),

              const SizedBox(height: 20),

              CommonTextField(
                borderRadius: 12,
                controller: nameC,
                title: "Price List Name",
                isTitle: true,
              ),

              const SizedBox(height: 14),

              CommonTextField(
                borderRadius: 12,
                controller: percentC,
                title: "Price Adjustment (%)",
                isTitle: true,
                textInputType:
                const TextInputType.numberWithOptions(
                  signed: true,
                  decimal: true,
                ),
              ),

              const SizedBox(height: 6),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Use negative values for discount and positive values for markup.",
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
              ),

              const SizedBox(height: 22),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Get.back();
                        nameC.dispose();
                        percentC.dispose();
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColor.navy,
                        side: const BorderSide(
                          color: AppColor.navy,
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 13,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("Cancel"),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        final name = nameC.text.trim();
                        final percent = double.tryParse(
                          percentC.text.trim(),
                        );

                        if (name.isEmpty) {
                          Utils().showToast(
                            message: "Please enter price list name",
                            context: Get.context!,
                          );
                          return;
                        }

                        if (percent == null) {
                          Utils().showToast(
                            message: "Please enter a valid adjustment",
                            context: Get.context!,
                          );
                          return;
                        }

                        controller.addPriceList(name, percent);

                        Get.back();
                        nameC.dispose();
                        percentC.dispose();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.navy,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          vertical: 13,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("Save"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _deletePriceListDialog(LocalPriceList pl) {
    Get.dialog(Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Delete '${pl.name}'?",
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),
            const SizedBox(height: 20),
            CommonButton(
              btnName: "No",
              btnColor: Colors.transparent,
              textColor: Colors.black87,
              borderColor: Colors.blue,
              onTap: () => Get.back(),
            ),
            const SizedBox(height: 10),
            CommonButton(
              btnName: "Yes",
              onTap: () {
                controller.deletePriceList(pl.id);
                Get.back();
              },
            ),
          ],
        ),
      ),
    ));
  }

  Widget itemData() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        border: TableBorder.all(),
        dataRowHeight: 75,
        columns: const <DataColumn>[
          DataColumn(label: Text('NAME')),
          DataColumn(label: Text('PRICE')),
          // DataColumn(label: Text('DISCOUNT(%)')),
          DataColumn(label: Text('DISCOUNT')),
          DataColumn(label: Text('TOTAL DISCOUNT')),
          DataColumn(label: Text('GST TAX')),
          DataColumn(label: Text('NETPRICE\n(INC. TAX)')),
          DataColumn(label: Text('CGST(%)')),
          DataColumn(label: Text('CGSTAMT')),
          DataColumn(label: Text('SGST(%)')),
          DataColumn(label: Text('SGSTAMT')),
          DataColumn(label: Text('IGST(%)')),
          DataColumn(label: Text('IGSTAMT')),
          DataColumn(label: Text('TEXABLE\nAMOUNT')),
          DataColumn(label: Text('ACTION')),
        ],
        rows: List.generate(
          controller.itemList.length,
              (index) {
            SaleDetails data = controller.itemList[index];
            return DataRow(
              cells: <DataCell>[
                DataCell(
                  Container(
                    width: 250,
                    child: Column(
                      mainAxisSize: MainAxisSize.min, // important
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data.itemName ?? "-",
                          style: TextStyle(fontWeight: FontWeight.w600),
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4),
                        Text("UNIT: ${data.unit ?? "-"}", overflow: TextOverflow.ellipsis),
                        Row(
                          children: [
                            Flexible(
                              child: Text("QTY: ${data.qty?.toString() ?? "-"}", overflow: TextOverflow.ellipsis),
                            ),
                            SizedBox(width: 5),
                            Flexible(
                              child: Text("DIS(%): ${data.discountPer?.toString() ?? "-"}", overflow: TextOverflow.ellipsis),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                DataCell(Center(child: Text(data.price?.toString() ?? "-"))),
                // DataCell(Text(data.discountPer.toString())),
                DataCell(Center(child: Text(data.discount?.toString() ?? "-"))),
                DataCell(Center(child: Text(data.totalDiscount?.toString() ?? "-"))),
                DataCell(Center(child: Text(data.gstcodeId?.toString() ?? "-"))),
                DataCell(Center(child: Text(data.netPriceINCTax?.toString() ?? "-"))),
                DataCell(Center(child: Text(data.cgstPer?.toString() ?? "-"))),
                DataCell(Center(child: Text(data.cgstAmount?.toString() ?? "-"))),
                DataCell(Center(child: Text(data.sgstPer?.toString() ?? "-"))),
                DataCell(Center(child: Text(data.sgstAmount?.toString() ?? "-"))),
                DataCell(Center(child: Text(data.igstPer?.toString() ?? "-"))),
                DataCell(Center(child: Text(data.igstAmount?.toString() ?? "-"))),
                DataCell(Center(child: Text(data.taxableAmount?.toString() ?? "-"))),
                DataCell(Icon(Icons.delete)),
              ],
            );
          },
        ),
      ),
    );
  }


  selectItemSheet() {
    filteredItems = Constants.itemList;
    Get.bottomSheet(
      isScrollControlled: true,
      GetBuilder<SaleInvoiceController>(
        builder: (controller) {
          return Padding(
            padding: EdgeInsets.only(top: AppBar().preferredSize.height),
            child: DecoratedBox(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                  color: Colors.white),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Gap(10),
                  Text(
                    "Select Item",
                    style: TextStyle(
                      fontSize: FontSize.s22,
                      color: Colors.black,
                      fontFamily: FontFamily.semiBold,
                    ),
                  ),
                  Gap(10),
                  Divider(
                    color: Colors.black,
                  ),
                  Gap(10),
                  Padding(
                    padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                    child: CommonTextField(
                      controller: controller.searchFieldController,
                      borderRadius: 12,
                      prefix: Icon(Icons.search),
                      onChanged: (p0) {
                        // controller.filterItems(p0);
                        controller.customerNameFilterItems(p0);
                      },
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredItems.length,
                      padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                      // padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 10),
                          child: GestureDetector(
                            onTap: () {
                              Get.back();
                              addItemSheet(filteredItems[index]);
                            },
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                  border: Border.all(),
                                  borderRadius: BorderRadius.circular(7)),
                              child: commonTableText(
                                  imageUrl: filteredItems[index].imageUrl,
                                  title: filteredItems[index].itemName ?? ""),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  addItemSheet(ItemData filteredItem) {
    controller.itemUnitController.text = filteredItem.unitCode ?? "";
    controller.itemQtyController.text = "1";
    controller.itemDiscountPerController.text = "0";
    controller.itemDiscountController.text = "0";
    controller.itemTotalDiscountController.text = "0";
    final double finalPrice = controller.priceFor(filteredItem);
    controller.itemPriceController.text = finalPrice.toString();
    // controller.itemPriceController.text = filteredItem.price.toString();
    controller.itemGrossAmountController.text = finalPrice.toString();
    for (int i = 0; i < Constants.gstList.length; i++) {
      if (Constants.gstList[i].gstCodeId == filteredItem.gstCodeId) {
        controller.addGstController.text =
            Constants.gstList[i].gstTaxName ?? "";
        controller.gstId = Constants.gstList[i].gstCodeId ?? 0;
      }
    }

    Get.bottomSheet(
      GetBuilder<SaleInvoiceController>(
        builder: (controller) {
          return DecoratedBox(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
                color: Colors.white),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Gap(12),
                Text(
                  filteredItem.itemName ?? "",
                  style: TextStyle(
                    fontSize: FontSize.s18,
                    color: Colors.black,
                    fontFamily: FontFamily.medium,
                  ),
                ),
                Gap(10),
                Divider(
                  color: Colors.black,
                ),
                Expanded(
                  child: ListView(
                    shrinkWrap: true,
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      Gap(10),
                      CommonTextField(
                        borderRadius: 12,
                        controller: controller.itemDesController,
                        title: AppString.itemDec,
                        isTitle: true,
                      ),
                      Gap(10),
                      CommonTextField(
                        borderRadius: 12,
                        controller: controller.itemUnitController,
                        title: AppString.unit,
                        isTitle: true,
                      ),
                      Gap(10),
                      CommonTextField(
                        borderRadius: 12,
                        controller: controller.itemQtyController,
                        title: AppString.qty,
                        isTitle: true,
                        onChanged: (p0) {
                          controller.calculateGstAndDiscount();
                        },
                      ),
                      Gap(10),
                      CommonTextField(
                        borderRadius: 12,
                        controller: controller.itemPriceController,
                        title: AppString.price,
                        isTitle: true,
                        onChanged: (p0) {
                          controller.calculateGstAndDiscount();
                        },
                      ),
                      if(controller.addGstTypeController.text.isNotEmpty)
                      Gap(10),
                      if(controller.addGstTypeController.text.isNotEmpty)
                      Text(
                        AppString.gstTax,
                        style: TextStyle(
                          fontFamily: FontFamily.medium,
                          fontSize: FontSize.s16,
                          color: Colors.black38,
                        ),
                      ),
                      if(controller.addGstTypeController.text.isNotEmpty)
                      Gap(8),
                      if(controller.addGstTypeController.text.isNotEmpty)
                      DecoratedBox(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: controller.isOpen.value
                                  ? Colors.blue
                                  : Colors.black38),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Theme(
                          data: ThemeData(dividerColor: Colors.transparent),
                          child: ExpansionTile(
                            childrenPadding: EdgeInsets.zero,
                            dense: true,
                            key: Key(controller.key.toString()),
                            onExpansionChanged: (value) {
                              print("value -- $value");
                              controller.isOpen.value = value;
                              controller.update();
                            },
                            title: Text(
                              controller.addGstController.text,
                            ),
                            children: List.generate(
                              Constants.gstList.length,
                                  (index) {
                                return GestureDetector(
                                  onTap: () {
                                    controller.addGstController.text =
                                        Constants.gstList[index].gstTaxName ?? "";
                                    controller.gstId = Constants.gstList[index].gstCodeId ?? 0;
                                    controller.calculateGstAndDiscount();
                                    controller.collapse();
                                    controller.isOpen.value = false;
                                    controller.update();
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: Text(
                                      Constants.gstList[index].gstTaxName ?? "",
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      Gap(10),
                      Row(
                        children: [
                          Expanded(
                            child: CommonTextField(
                              borderRadius: 12,
                              controller: controller.itemDiscountPerController,
                              title: AppString.discountPer,
                              isTitle: true,
                              onChanged: (p0) {
                                controller.calculateGstAndDiscount();
                              },
                            ),
                          ),
                          Gap(12),
                          Expanded(
                            child: CommonTextField(
                              borderRadius: 12,
                              controller: controller.itemDiscountController,
                              title: AppString.discount,
                              isTitle: true,
                              readOnly: true,
                              showCursor: false,
                            ),
                          ),
                        ],
                      ),
                      Gap(10),
                      Row(
                        children: [
                          Expanded(
                            child: CommonTextField(
                              borderRadius: 12,
                              controller:
                              controller.itemTotalDiscountController,
                              title: AppString.totalDiscount,
                              isTitle: true,
                              readOnly: true,
                              showCursor: false,
                            ),
                          ),
                          Gap(12),
                          Expanded(
                            child: CommonTextField(
                              borderRadius: 12,
                              controller: controller.itemNetPriceController,
                              title: AppString.netPrice,
                              isTitle: true,
                              readOnly: true,
                              showCursor: false,
                            ),
                          ),
                        ],
                      ),
                      if(controller.addGstTypeController.text.isNotEmpty)
                        if(controller.addGstTypeController.text != 'IGST')
                        Gap(10),
                      if(controller.addGstTypeController.text.isNotEmpty)
                        if(controller.addGstTypeController.text != 'IGST')
                        Row(
                          children: [
                            Expanded(
                              child: CommonTextField(
                                borderRadius: 12,
                                controller: controller.itemCGstPerController,
                                title: AppString.CGSTPer,
                                isTitle: true,
                                readOnly: true,
                                showCursor: false,
                              ),
                            ),
                            Gap(12),
                            Expanded(
                              child: CommonTextField(
                                borderRadius: 12,
                                controller: controller.itemCGstAmtController,
                                title: AppString.CGSTAmt,
                                isTitle: true,
                                readOnly: true,
                                showCursor: false,
                              ),
                            ),
                          ],
                        ),
                      if(controller.addGstTypeController.text.isNotEmpty)
                        if(controller.addGstTypeController.text != 'IGST')
                        Gap(10),
                      if(controller.addGstTypeController.text.isNotEmpty)
                        if(controller.addGstTypeController.text != 'IGST')
                        Row(
                          children: [
                            Expanded(
                              child: CommonTextField(
                                borderRadius: 12,
                                controller: controller.itemSGstPerController,
                                title: AppString.SGSTPer,
                                isTitle: true,
                                readOnly: true,
                                showCursor: false,
                              ),
                            ),
                            Gap(12),
                            Expanded(
                              child: CommonTextField(
                                borderRadius: 12,
                                controller: controller.itemSGstAmtController,
                                title: AppString.SGSTAmt,
                                isTitle: true,
                                readOnly: true,
                                showCursor: false,
                              ),
                            ),
                          ],
                        ),
                      if(controller.addGstTypeController.text.isNotEmpty)
                        if(controller.addGstTypeController.text == 'IGST')
                        Gap(10),
                      if(controller.addGstTypeController.text.isNotEmpty)
                        if(controller.addGstTypeController.text == 'IGST')
                        Row(
                          children: [
                            Expanded(
                              child: CommonTextField(
                                borderRadius: 12,
                                controller: controller.itemIGstPerController,
                                title: AppString.IGSTPer,
                                isTitle: true,
                                readOnly: true,
                                showCursor: false,
                              ),
                            ),
                            Gap(12),
                            Expanded(
                              child: CommonTextField(
                                borderRadius: 12,
                                controller: controller.itemIGstAmtController,
                                title: AppString.IGSTAmt,
                                isTitle: true,
                                readOnly: true,
                                showCursor: false,
                              ),
                            ),
                          ],
                        ),
                      Gap(10),
                      CommonTextField(
                        borderRadius: 12,
                        controller: controller.itemTaxablePriceController,
                        title: AppString.taxableAmount,
                        isTitle: true,
                        readOnly: true,
                        showCursor: false,
                      ),
                      Gap(10),
                      Row(
                        children: [
                          Expanded(
                            child: CommonTextField(
                              borderRadius: 12,
                              controller: controller.itemNetAmountController,
                              title: AppString.netAmount,
                              isTitle: true,
                              readOnly: true,
                              showCursor: false,
                            ),
                          ),
                          Gap(12),
                          Expanded(
                            child: CommonTextField(
                              borderRadius: 12,
                              controller: controller.itemGrossAmountController,
                              title: AppString.grossAmount,
                              isTitle: true,
                              readOnly: true,
                              showCursor: false,
                            ),
                          ),
                        ],
                      ),
                      Gap(25),
                      CommonButton(
                        btnName: AppString.save,
                        onTap: () {
                          controller.total =
                              (int.parse(controller.itemQtyController.text) *
                                  double.parse(
                                      controller.itemPriceController.text))
                                  .toStringAsFixed(2)
                                  .toString();
                          controller.discountTotal =
                              controller.itemTotalDiscountController.text;
                          controller.sGstTotal =
                              controller.itemSGstAmtController.text;
                          controller.cGstTotal =
                              controller.itemCGstAmtController.text;
                          controller.iGstTotal =
                              controller.itemIGstAmtController.text;
                          controller.iGstTotal =
                              controller.itemIGstAmtController.text;
                          controller.totalItem =
                              controller.itemList.length.toString();
                          controller.netTotal =
                              controller.itemNetAmountController.text;
                          controller.itemList.add(SaleDetails(
                            itemId: filteredItem.itemid,
                            itemName: filteredItem.itemName,
                            itemDescription: controller.itemDesController.text,
                            unit: controller.itemUnitController.text,
                            qty: double.tryParse(controller.itemQtyController.text),
                            price: double.tryParse(
                                controller.itemPriceController.text),
                            discountPer: double.tryParse(
                                controller.itemDiscountPerController.text),
                            discount: double.tryParse(
                                controller.itemDiscountController.text),
                            totalDiscount: double.tryParse(
                                controller.itemTotalDiscountController.text),
                            gstcodeId: controller.gstId > 0
                                ? controller.gstId
                                : (filteredItem.gstCodeId ?? 0),
                            netPriceINCTax: double.tryParse(
                                controller.itemNetPriceController.text),
                            cgstPer: double.tryParse(
                                controller.itemCGstPerController.text),
                            cgstAmount: double.tryParse(
                                controller.itemCGstAmtController.text),
                            sgstPer: double.tryParse(
                                controller.itemSGstPerController.text),
                            sgstAmount: double.tryParse(
                                controller.itemSGstAmtController.text),
                            igstPer: double.tryParse(
                                controller.itemIGstPerController.text),
                            igstAmount: double.tryParse(
                                controller.itemIGstAmtController.text),
                            taxableAmount: double.tryParse(
                                controller.itemTaxablePriceController.text),
                            netAmount: double.tryParse(
                                controller.itemNetAmountController.text),
                            grossAmount: double.tryParse(
                                controller.itemGrossAmountController.text),
                          ));
                          controller.update();
                          Get.back();
                        },
                      ),
                    ],
                  ),
                ),
                Gap(30),
              ],
            ),
          );
        },
      ),
    );
  }
}
