import 'package:bootstrap_icons/bootstrap_icons.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/cupertino.dart';
import 'package:shiprider/Home/View/home.dart';
import 'package:shiprider/PRS/Controller/PRSController.dart';
import 'package:shiprider/PRS/Model/Driver_Task_Response.dart';
import 'package:toggle_switch/toggle_switch.dart';
import '../../Util/Color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../Util/Export.dart' hide Data;
import '../../Util/HelperWidgets.dart';

class PRS extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<PRScontroller>(
      init: PRScontroller(),
      builder: (controller) {
        return PopScope(
          canPop: false,
          onPopInvoked: (didPop) {
            if (didPop) {
              return;
            }
            onWillPop();
          },
          child: Scaffold(
            resizeToAvoidBottomInset: false,
            key: controller.scaffoldKey,
            body: GestureDetector(
              onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        height: 44,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: ColorsName.cardcolor_light, // Border color
                            width: 1.0, // Border width
                          ),
                          borderRadius: BorderRadius.circular(
                              12.0), // Optional: to round the corners
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(0),
                          child: ToggleSwitch(
                            minWidth: Get.width,
                            cornerRadius: 11.0,
                            activeBgColors: [
                              [ColorsName.appcolor1],
                              [ColorsName.appcolor1],
                            ],
                            borderWidth: 0,
                            borderColor: [ColorsName.cardcolor_light],
                            activeFgColor: ColorsName.white,
                            inactiveBgColor: ColorsName.cardcolor_light,
                            inactiveFgColor: ColorsName.submittedcolor_light,
                            initialLabelIndex: controller.selectedIndex,
                            customTextStyles: [
                              TextStyle(
                                  fontSize: 14.0, fontWeight: FontWeight.bold)
                            ],
                            totalSwitches: 2,
                            labels: controller.labels,
                            radiusStyle: false,
                            dividerMargin: 5,
                            dividerColor: Colors.grey,
                            onToggle: (index) {
                              controller.selectedIndex = index!;
                              if (index == 0) {
                                controller.task_list =
                                    controller.All_task_list.where((task) =>
                                        task.drivertask_status == 2).toList();
                                controller.update();
                              } else if (index == 1) {
                                controller.task_list =
                                    controller.All_task_list.where((task) =>
                                        task.drivertask_status == 5).toList();
                                controller.update();
                              }
                            },
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 10.0, bottom: 5, left: 5, right: 5),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            controller.task_list.isNotEmpty
                                ? Container(
                                    //height: 380,
                                    child: ListView.builder(
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      scrollDirection: Axis.vertical,
                                      itemCount: controller.task_list.length,
                                      itemBuilder:
                                          (BuildContext context, int index) =>
                                              Card(
                                        surfaceTintColor:
                                            ColorsName.cardcolor_light,
                                        color: Theme.of(context).brightness ==
                                                Brightness.light
                                            ? ColorsName.white
                                            : ColorsName.cardcolor_dark,
                                        shadowColor:
                                            ColorsName.cardshadowcolor_light,
                                        elevation: 10,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                          //set border radius more than 50% of height and width to make circle
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(15.0),
                                          child: Column(
                                            children: [
                                              GestureDetector(
                                                onTap: () {
                                                  controller.toggleIndex(index);
                                                  controller.update();
                                                },
                                                child: Container(
                                                  color: Theme.of(context)
                                                              .brightness ==
                                                          Brightness.light
                                                      ? ColorsName.white
                                                      : ColorsName
                                                          .cardcolor_dark,
                                                  child: text_item(
                                                      "#" +
                                                          controller
                                                              .task_list[index]
                                                              .drivertaskTaskid!
                                                              .toString(),
                                                      controller
                                                          .task_list[index]
                                                          .drivertaskCreatedat!
                                                          .toString()),
                                                ),
                                              ),
                                              Visibility(
                                                visible:
                                                    controller.expandedIndex ==
                                                        index,
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              top: 8.0,
                                                              bottom: 15),
                                                      child: Container(
                                                        width: Get.width,
                                                        height: 1,
                                                        color:
                                                            ColorsName.appcolor,
                                                      ),
                                                    ),
                                                    customText(
                                                        text: controller
                                                            .task_list[index]
                                                            .consignerNickname!
                                                            .toString(),
                                                        color: Theme.of(Get
                                                                        .context!)
                                                                    .brightness ==
                                                                Brightness.light
                                                            ? ColorsName
                                                                .textcolor1_light
                                                            : ColorsName
                                                                .textcolor1_dark,
                                                        size: 16,
                                                        fontWeight:
                                                            FontWeight.bold),
                                                    SizedBox(
                                                      height: 8,
                                                    ),
                                                    Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      children: [
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  top: 2.0),
                                                          child: Icon(
                                                            BootstrapIcons
                                                                .geo_alt,
                                                            size: 18,
                                                          ),
                                                        ),
                                                        SizedBox(width: 4),
                                                        Flexible(
                                                            child: customText(
                                                                text: controller
                                                                        .task_list[
                                                                            index]
                                                                        .consignerAddress1!
                                                                        .toString() +
                                                                    " " +
                                                                    controller
                                                                        .task_list[
                                                                            index]
                                                                        .consignerAddress2!
                                                                        .toString() +
                                                                    " " +
                                                                    controller
                                                                        .task_list[
                                                                            index]
                                                                        .consignerAddress3!
                                                                        .toString() +
                                                                    " " +
                                                                    controller
                                                                        .task_list[
                                                                            index]
                                                                        .consignerAddress4!
                                                                        .toString() +
                                                                    " " +
                                                                    controller
                                                                        .task_list[
                                                                            index]
                                                                        .consignerCity!
                                                                        .toString() +
                                                                    " " +
                                                                    controller
                                                                        .task_list[
                                                                            index]
                                                                        .consignerDistrict!
                                                                        .toString() +
                                                                    " " +
                                                                    controller
                                                                        .task_list[
                                                                            index]
                                                                        .consignerPostalcode!
                                                                        .toString(),
                                                                color: Theme.of(Get.context!)
                                                                            .brightness ==
                                                                        Brightness
                                                                            .light
                                                                    ? ColorsName
                                                                        .textcolor1_light
                                                                    : ColorsName
                                                                        .textcolor1_dark,
                                                                size: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500)),
                                                      ],
                                                    ),
                                                    SizedBox(
                                                      height: 8,
                                                    ),
                                                    GestureDetector(
                                                      onTap: () {
                                                        controller.makePhoneCall(
                                                            controller
                                                                .task_list[
                                                                    index]
                                                                .consignerPhone!
                                                                .toString());
                                                      },
                                                      child: Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Icon(
                                                            BootstrapIcons
                                                                .telephone,
                                                            size: 18,
                                                          ),
                                                          SizedBox(width: 4),
                                                          Flexible(
                                                              child: customText(
                                                                  text: controller
                                                                      .task_list[
                                                                          index]
                                                                      .consignerPhone!
                                                                      .toString(),
                                                                  color: Theme.of(Get.context!)
                                                                              .brightness ==
                                                                          Brightness
                                                                              .light
                                                                      ? ColorsName
                                                                          .textcolor1_light
                                                                      : ColorsName
                                                                          .textcolor1_dark,
                                                                  size: 16,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500)),
                                                        ],
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              top: 12.0,
                                                              bottom: 12,
                                                              left: 8),
                                                      child: DottedLine(),
                                                    ),
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        color: Theme.of(context)
                                                                    .brightness ==
                                                                Brightness.light
                                                            ? ColorsName
                                                                .cardcolor_light
                                                            : ColorsName
                                                                .cardcolor_dark,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                10), // radius here
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(8.0),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Row(
                                                              children: [
                                                                Icon(
                                                                  BootstrapIcons
                                                                      .file_earmark_richtext,
                                                                  size: 18,
                                                                ),
                                                                SizedBox(
                                                                    width: 4),
                                                                customText(
                                                                    text: controller.task_list[index].drivertask_status ==
                                                                            2
                                                                        ? "Requested Invoices :"
                                                                        : "Invoices :",
                                                                    color: Theme.of(Get.context!).brightness ==
                                                                            Brightness
                                                                                .light
                                                                        ? ColorsName
                                                                            .textcolor1_light
                                                                        : ColorsName
                                                                            .textcolor1_dark,
                                                                    size: 16,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500),
                                                              ],
                                                            ),
                                                            customText(
                                                                text: controller
                                                                            .task_list[
                                                                                index]
                                                                            .drivertask_status ==
                                                                        2
                                                                    ? controller
                                                                        .task_list[
                                                                            index]
                                                                        .drivertaskInvoice!
                                                                        .toString()
                                                                    : controller
                                                                        .task_list[
                                                                            index]
                                                                        .drivertask_actualinvoice!
                                                                        .toString(),
                                                                color: Theme.of(Get.context!)
                                                                            .brightness ==
                                                                        Brightness
                                                                            .light
                                                                    ? ColorsName
                                                                        .textcolor1_light
                                                                    : ColorsName
                                                                        .textcolor1_dark,
                                                                size: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500)
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: 10,
                                                    ),
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        color: Theme.of(context)
                                                                    .brightness ==
                                                                Brightness.light
                                                            ? ColorsName
                                                                .cardcolor_light
                                                            : ColorsName
                                                                .cardcolor_dark,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                10), // radius here
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(8.0),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Row(
                                                              children: [
                                                                Icon(
                                                                  BootstrapIcons
                                                                      .boxes,
                                                                  size: 18,
                                                                ),
                                                                SizedBox(
                                                                    width: 4),
                                                                customText(
                                                                    text: controller.task_list[index].drivertask_status ==
                                                                            2
                                                                        ? "Requested Boxes :"
                                                                        : "Boxes :",
                                                                    color: Theme.of(Get.context!).brightness ==
                                                                            Brightness
                                                                                .light
                                                                        ? ColorsName
                                                                            .textcolor1_light
                                                                        : ColorsName
                                                                            .textcolor1_dark,
                                                                    size: 16,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500),
                                                              ],
                                                            ),
                                                            customText(
                                                                text: controller
                                                                            .task_list[
                                                                                index]
                                                                            .drivertask_status ==
                                                                        2
                                                                    ? controller
                                                                        .task_list[
                                                                            index]
                                                                        .drivertaskExpectedbox!
                                                                        .toString()
                                                                    : controller
                                                                        .task_list[
                                                                            index]
                                                                        .drivertask_actualbox!
                                                                        .toString(),
                                                                color: Theme.of(Get.context!)
                                                                            .brightness ==
                                                                        Brightness
                                                                            .light
                                                                    ? ColorsName
                                                                        .textcolor1_light
                                                                    : ColorsName
                                                                        .textcolor1_dark,
                                                                size: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500)
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: 12,
                                                    ),
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(
                                                                  border: Border
                                                                      .all(
                                                                    color: task_status_bordercolor(controller
                                                                        .task_list[
                                                                            index]
                                                                        .drivertask_status!),
                                                                    // Border color
                                                                    width:
                                                                        1.0, // Border width
                                                                  ),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              30),
                                                                  color: task_status_bgcolor(controller
                                                                      .task_list[
                                                                          index]
                                                                      .drivertask_status!)),
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    left: 15.0,
                                                                    right: 15,
                                                                    top: 2,
                                                                    bottom: 4),
                                                            child: customText(
                                                                text: task_status(
                                                                    controller
                                                                        .task_list[
                                                                            index]
                                                                        .drivertask_status!),
                                                                color: task_status_color(
                                                                    controller
                                                                        .task_list[
                                                                            index]
                                                                        .drivertask_status!),
                                                                size: 12,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                          ),
                                                        ),
                                                        Row(
                                                          children: [
                                                            Container(
                                                              height: 36,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Theme.of(context)
                                                                            .brightness ==
                                                                        Brightness
                                                                            .light
                                                                    ? ColorsName
                                                                        .submittedcolor_light
                                                                    : ColorsName
                                                                        .cardcolor_light,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            30), // radius here
                                                              ),
                                                              child: Padding(
                                                                padding: const EdgeInsets
                                                                    .symmetric(
                                                                    horizontal:
                                                                        15.0),
                                                                child:
                                                                    GestureDetector(
                                                                  onTap: () {
                                                                    controller.makePhoneCall(controller
                                                                        .task_list[
                                                                            index]
                                                                        .consignerPhone!);
                                                                  },
                                                                  child: Row(
                                                                    children: [
                                                                      Icon(
                                                                        BootstrapIcons
                                                                            .telephone,
                                                                        size:
                                                                            18,
                                                                        color: Theme.of(Get.context!).brightness ==
                                                                                Brightness.light
                                                                            ? ColorsName.textcolor1_dark
                                                                            : ColorsName.textcolor1_light,
                                                                      ),
                                                                      SizedBox(
                                                                          width:
                                                                              4),
                                                                      customText(
                                                                          text:
                                                                              "Call",
                                                                          color: Theme.of(Get.context!).brightness == Brightness.light
                                                                              ? ColorsName
                                                                                  .textcolor1_dark
                                                                              : ColorsName
                                                                                  .textcolor1_light,
                                                                          size:
                                                                              16,
                                                                          fontWeight:
                                                                              FontWeight.bold),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            Visibility(
                                                              visible: controller
                                                                      .selectedIndex ==
                                                                  0,
                                                              child: SizedBox(
                                                                width: 10,
                                                              ),
                                                            ),
                                                            Visibility(
                                                              visible: controller
                                                                      .selectedIndex ==
                                                                  0,
                                                              child: Container(
                                                                height: 36,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: Theme.of(context)
                                                                              .brightness ==
                                                                          Brightness
                                                                              .light
                                                                      ? ColorsName
                                                                          .submittedcolor_light
                                                                      : ColorsName
                                                                          .cardcolor_light,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              30), // radius here
                                                                ),
                                                                child: Padding(
                                                                  padding: const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          15.0),
                                                                  child:
                                                                      GestureDetector(
                                                                    onTap: () {
                                                                      PickUp_Request_Dialog(
                                                                          Get
                                                                              .context!,
                                                                          controller,
                                                                          controller
                                                                              .task_list,
                                                                          index);
                                                                    },
                                                                    child: Row(
                                                                      children: [
                                                                        Icon(
                                                                          BootstrapIcons
                                                                              .truck,
                                                                          size:
                                                                              18,
                                                                          color: Theme.of(Get.context!).brightness == Brightness.light
                                                                              ? ColorsName.textcolor1_dark
                                                                              : ColorsName.textcolor1_light,
                                                                        ),
                                                                        SizedBox(
                                                                            width:
                                                                                6),
                                                                        customText(
                                                                            text:
                                                                                "Pickup",
                                                                            color: Theme.of(Get.context!).brightness == Brightness.light
                                                                                ? ColorsName.textcolor1_dark
                                                                                : ColorsName.textcolor1_light,
                                                                            size: 16,
                                                                            fontWeight: FontWeight.bold),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        )
                                                      ],
                                                    )
                                                  ],
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                : Visibility(
                                    visible: controller.no_data_vis,
                                    child: Container(
                                        margin: EdgeInsets.only(
                                            top: Get.height / 3),
                                        child: Center(
                                          child: customText(
                                              text: "No Data Available!",
                                              color: Theme.of(Get.context!)
                                                          .brightness ==
                                                      Brightness.light
                                                  ? ColorsName.textcolor1_light
                                                  : ColorsName.textcolor1_dark,
                                              size: 15,
                                              fontWeight: FontWeight.bold),
                                        )),
                                  )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  //Text item
  Widget text_item(
    String txt1,
    String txt2,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          child: Row(
            children: [
              customText(
                  text: "$txt1",
                  color: ColorsName.appcolor,
                  size: 16,
                  fontWeight: FontWeight.bold),
            ],
          ),
        ),
        Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                Icons.calendar_month,
                size: 18,
              ),
              SizedBox(
                width: 2,
              ),
              customText(
                  text: txt2,
                  color: ColorsName.appcolor1,
                  size: 15,
                  fontWeight: FontWeight.w600),
            ],
          ),
        ),
      ],
    );
  }

  //Text item
  Widget text_item1(
    String txt1,
    String txt2,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
            flex: 5,
            child: Container(
              alignment: Alignment.centerLeft,
              child: customText(
                  text: "$txt1",
                  color: ColorsName.appcolor1,
                  size: 16,
                  fontWeight: FontWeight.bold),
            )),
        Expanded(
            flex: 5,
            child: Container(
              alignment: Alignment.centerRight,
              child: Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: customText(
                      text: txt2,
                      color: ColorsName.appcolor1,
                      size: 15,
                      fontWeight: FontWeight.w600)),
            )),
      ],
    );
  }

  //Pickup Request Dialog
  void PickUp_Request_Dialog(BuildContext context, PRScontroller controller,
      List<Data> task_list, var index) {
    controller.Boxes_Controller.text = "0";
    controller.Invoices_Controller.text = "0";
    controller.selected_boxes = 0;
    controller.selected_invoices = 0;
    showDialog(
      context: context,
      barrierDismissible: false, // Force user to complete verification
      builder: (BuildContext context) {
        return PopScope(
          canPop: false,
          child: StatefulBuilder(builder: (context, StateSetter setState) {
            controller.setState = setState;
            controller.Requested_boxes =
                task_list[index].drivertaskExpectedbox!;
            controller.Requested_invoices = task_list[index].drivertaskInvoice!;

            return AlertDialog(
              contentPadding: EdgeInsets.only(left: 0, right: 0),
              insetPadding:
                  EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 10),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5)),
              content: Container(
                width: Get.width,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 20, bottom: 10, left: 10, right: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            customText(
                                text: "Pickup Request",
                                color: Theme.of(Get.context!).brightness ==
                                        Brightness.light
                                    ? ColorsName.textcolor1_light
                                    : ColorsName.textcolor1_dark,
                                size: 20,
                                fontWeight: FontWeight.bold),
                            GestureDetector(
                                onTap: () {
                                  Get.back();
                                },
                                child: Icon(
                                  Icons.clear,
                                  color: Theme.of(Get.context!).brightness ==
                                          Brightness.light
                                      ? ColorsName.textcolor1_light
                                      : ColorsName.textcolor1_dark,
                                  size: 25,
                                ))
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Divider(
                          color: Colors.grey.withOpacity(0.5),
                          thickness: 1,
                          height: 1,
                        ),
                      ),
                      SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: Column(
                          children: [
                            text_item(
                                "#" +
                                    task_list[index]
                                        .drivertaskTaskid!
                                        .toString(),
                                task_list[index]
                                    .drivertaskCreatedat!
                                    .toString()),
                            SizedBox(
                              height: 10,
                            ),
                            Align(
                              alignment: Alignment.topLeft,
                              child: customText(
                                  text: task_list[index]
                                      .consignerNickname!
                                      .toString(),
                                  color: Theme.of(Get.context!).brightness ==
                                          Brightness.light
                                      ? ColorsName.textcolor1_light
                                      : ColorsName.textcolor1_dark,
                                  size: 16,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            customText(
                                text: "Boxes",
                                color: Theme.of(Get.context!).brightness ==
                                        Brightness.light
                                    ? ColorsName.textcolor1_light
                                    : ColorsName.textcolor1_dark,
                                size: 18,
                                fontWeight: FontWeight.bold),
                            SizedBox(
                              height: 8,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                    child: Container(
                                        child: Column(
                                  children: [
                                    customText(
                                        text: "Requested",
                                        color:
                                            Theme.of(Get.context!).brightness ==
                                                    Brightness.light
                                                ? ColorsName.textcolor1_light
                                                : ColorsName.textcolor1_dark,
                                        size: 16,
                                        fontWeight: FontWeight.w500),
                                    customText(
                                        text: controller.Requested_boxes
                                            .toString(),
                                        color:
                                            Theme.of(Get.context!).brightness ==
                                                    Brightness.light
                                                ? ColorsName.textcolor1_light
                                                : ColorsName.textcolor1_dark,
                                        size: 16,
                                        fontWeight: FontWeight.bold),
                                  ],
                                ))),
                                Expanded(
                                    child: Container(
                                  child: Icon(
                                    Icons.arrow_forward,
                                    color: Theme.of(Get.context!).brightness ==
                                            Brightness.light
                                        ? ColorsName.textcolor1_light
                                        : ColorsName.textcolor1_dark,
                                    size: 25,
                                  ),
                                )),
                                Expanded(
                                    child: Container(
                                        child: Column(
                                  children: [
                                    customText(
                                        text: "Received",
                                        color:
                                            Theme.of(Get.context!).brightness ==
                                                    Brightness.light
                                                ? ColorsName.textcolor1_light
                                                : ColorsName.textcolor1_dark,
                                        size: 16,
                                        fontWeight: FontWeight.w500),
                                    customText(
                                        text: controller.selected_boxes
                                            .toString(),
                                        color: Theme.of(Get.context!)
                                                    .brightness ==
                                                Brightness.light
                                            ? ColorsName.submittedcolor_light
                                            : ColorsName.textcolor1_dark,
                                        size: 16,
                                        fontWeight: FontWeight.bold),
                                  ],
                                ))),
                              ],
                            ),
                            SizedBox(
                              height: 8,
                            ),
                            customText(
                                text: boxes_quantity_text(controller),
                                color: Theme.of(Get.context!).brightness ==
                                        Brightness.light
                                    ? ColorsName.textcolor1_light
                                    : ColorsName.textcolor1_dark,
                                size: 16,
                                fontWeight: FontWeight.w500),
                            SizedBox(
                              height: 20,
                            ),
                            Container(
                              height: 45,
                              width: Get.width,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                  color: Theme.of(context).brightness ==
                                          Brightness.light
                                      ? ColorsName.cardshadowcolor_light
                                      : ColorsName.cardshadowcolor_dark,
                                  // border color
                                  width: 1, // border width
                                ),
                                borderRadius:
                                    BorderRadius.circular(15), // radius
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Theme.of(context).brightness ==
                                                Brightness.light
                                            ? ColorsName.cardshadowcolor_light
                                            : ColorsName.cardshadowcolor_dark,
                                        borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(15),
                                            bottomLeft: Radius.circular(15)),
                                      ),
                                      child: IconButton(
                                        icon: Icon(Icons.remove, size: 25),
                                        onPressed: controller.decrement,
                                      ),
                                    ),
                                  ),

                                  // Value
                                 /* Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12.0),
                                      child: Text(
                                        controller.selected_boxes.toString(),
                                        style: TextStyle(
                                            fontSize: 18,
                                            color:
                                                Theme.of(context).brightness ==
                                                        Brightness.light
                                                    ? ColorsName.textcolor
                                                    : ColorsName
                                                        .cardshadowcolor_dark,
                                            fontWeight: FontWeight.bold),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),*/
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12.0),
                                      child: customTextfield_label_(
                                        inputAction: TextInputAction.next,
                                        textController:
                                        controller.Boxes_Controller,
                                        inputType: TextInputType.number,
                                        hint: "0",
                                        onChanged: (val) {
                                          setState(() {
                                            controller.selected_boxes = val.toString().isEmpty?0:int.parse(val);
                                          });
                                        },
                                        inputFormatter: [
                                          FilteringTextInputFormatter.allow(
                                              RegExp(r'[0-9]')),
                                        ],
                                        textCapitalization:
                                        TextCapitalization.words,
                                        max: 5,
                                      ), /*Text(
                                        controller.selected_invoices.toString(),
                                        style: TextStyle(
                                            fontSize: 18,
                                            color: Theme.of(context).brightness ==
                                                Brightness.light
                                                ? ColorsName.textcolor
                                                : ColorsName.cardshadowcolor_dark,
                                            fontWeight: FontWeight.bold),
                                        textAlign: TextAlign.center,
                                      )*/
                                    ),
                                  ),

                                  // Plus Button
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Theme.of(context).brightness ==
                                                Brightness.light
                                            ? ColorsName.cardshadowcolor_light
                                            : ColorsName.cardshadowcolor_dark,
                                        borderRadius: BorderRadius.only(
                                            topRight: Radius.circular(15),
                                            bottomRight: Radius.circular(15)),
                                      ),
                                      child: IconButton(
                                        icon: Icon(Icons.add, size: 25),
                                        onPressed: controller.increment,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            SizedBox(
                              height: 30,
                            ),
                            customText(
                                text: "Invoices",
                                color: Theme.of(Get.context!).brightness ==
                                        Brightness.light
                                    ? ColorsName.textcolor1_light
                                    : ColorsName.textcolor1_dark,
                                size: 18,
                                fontWeight: FontWeight.bold),
                            SizedBox(
                              height: 8,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                    child: Container(
                                        child: Column(
                                  children: [
                                    customText(
                                        text: "Requested",
                                        color:
                                            Theme.of(Get.context!).brightness ==
                                                    Brightness.light
                                                ? ColorsName.textcolor1_light
                                                : ColorsName.textcolor1_dark,
                                        size: 16,
                                        fontWeight: FontWeight.w500),
                                    customText(
                                        text: controller.Requested_invoices
                                            .toString(),
                                        color:
                                            Theme.of(Get.context!).brightness ==
                                                    Brightness.light
                                                ? ColorsName.textcolor1_light
                                                : ColorsName.textcolor1_dark,
                                        size: 16,
                                        fontWeight: FontWeight.bold),
                                  ],
                                ))),
                                Expanded(
                                    child: Container(
                                  child: Icon(
                                    Icons.arrow_forward,
                                    color: Theme.of(Get.context!).brightness ==
                                            Brightness.light
                                        ? ColorsName.textcolor1_light
                                        : ColorsName.textcolor1_dark,
                                    size: 25,
                                  ),
                                )),
                                Expanded(
                                    child: Container(
                                        child: Column(
                                  children: [
                                    customText(
                                        text: "Received",
                                        color:
                                            Theme.of(Get.context!).brightness ==
                                                    Brightness.light
                                                ? ColorsName.textcolor1_light
                                                : ColorsName.textcolor1_dark,
                                        size: 16,
                                        fontWeight: FontWeight.w500),
                                    customText(
                                        text: controller.selected_invoices
                                            .toString(),
                                        color: Theme.of(Get.context!)
                                                    .brightness ==
                                                Brightness.light
                                            ? ColorsName.submittedcolor_light
                                            : ColorsName.textcolor1_dark,
                                        size: 16,
                                        fontWeight: FontWeight.bold),
                                  ],
                                ))),
                              ],
                            ),
                            SizedBox(
                              height: 8,
                            ),
                            customText(
                                text: invoices_quantity_text(controller),
                                color: Theme.of(Get.context!).brightness ==
                                        Brightness.light
                                    ? ColorsName.textcolor1_light
                                    : ColorsName.textcolor1_dark,
                                size: 16,
                                fontWeight: FontWeight.w500),
                            SizedBox(
                              height: 20,
                            ),
                            Container(
                              height: 45,
                              width: Get.width,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                  color: Theme.of(context).brightness ==
                                          Brightness.light
                                      ? ColorsName.cardshadowcolor_light
                                      : ColorsName.cardshadowcolor_dark,
                                  // border color
                                  width: 1, // border width
                                ),
                                borderRadius:
                                    BorderRadius.circular(15), // radius
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Theme.of(context).brightness ==
                                                Brightness.light
                                            ? ColorsName.cardshadowcolor_light
                                            : ColorsName.cardshadowcolor_dark,
                                        borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(15),
                                            bottomLeft: Radius.circular(15)),
                                      ),
                                      child: IconButton(
                                        icon: Icon(Icons.remove, size: 25),
                                        onPressed: controller.decrement1,
                                      ),
                                    ),
                                  ),

                                  // Value
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12.0),
                                      child: customTextfield_label_(
                                        inputAction: TextInputAction.next,
                                        textController:
                                            controller.Invoices_Controller,
                                        inputType: TextInputType.number,
                                        hint: "0",
                                        onChanged: (val) {
                                          setState(() {
                                            controller.selected_invoices = val.toString().isEmpty?0:int.parse(val);
                                          });
                                        },
                                        inputFormatter: [
                                          FilteringTextInputFormatter.allow(
                                              RegExp(r'[0-9]')),
                                        ],
                                        textCapitalization:
                                            TextCapitalization.words,
                                        max: 5,
                                      ), /*Text(
                                        controller.selected_invoices.toString(),
                                        style: TextStyle(
                                            fontSize: 18,
                                            color: Theme.of(context).brightness ==
                                                Brightness.light
                                                ? ColorsName.textcolor
                                                : ColorsName.cardshadowcolor_dark,
                                            fontWeight: FontWeight.bold),
                                        textAlign: TextAlign.center,
                                      )*/
                                    ),
                                  ),

                                  // Plus Button
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Theme.of(context).brightness ==
                                                Brightness.light
                                            ? ColorsName.cardshadowcolor_light
                                            : ColorsName.cardshadowcolor_dark,
                                        borderRadius: BorderRadius.only(
                                            topRight: Radius.circular(15),
                                            bottomRight: Radius.circular(15)),
                                      ),
                                      child: IconButton(
                                        icon: Icon(Icons.add, size: 25),
                                        onPressed: controller.increment1,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                          ],
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(150, 45),
                              backgroundColor: Theme.of(context).brightness ==
                                      Brightness.light
                                  ? ColorsName.cardshadowcolor_light
                                  : ColorsName.cardshadowcolor_dark,
                              foregroundColor: Theme.of(context).brightness ==
                                      Brightness.light
                                  ? ColorsName.cardshadowcolor_light
                                  : ColorsName.cardshadowcolor_dark,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    20), // <-- radius here
                              ),
                            ),
                            onPressed: () {
                              FocusManager.instance.primaryFocus?.unfocus();
                              Get.back();
                            },
                            child: Text("Cancel",
                                style: TextStyle(
                                    color: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? ColorsName.cardshadowcolor_dark
                                        : ColorsName.cardshadowcolor_light,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold)),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(150, 45),
                              backgroundColor:
                                  Theme.of(Get.context!).brightness ==
                                          Brightness.light
                                      ? ColorsName.submittedcolor_light
                                      : ColorsName.textcolor1_dark,
                              foregroundColor:
                                  Theme.of(Get.context!).brightness ==
                                          Brightness.light
                                      ? ColorsName.submittedcolor_light
                                      : ColorsName.textcolor1_dark,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    20), // <-- radius here
                              ),
                            ),
                            onPressed: () {
                              FocusManager.instance.primaryFocus?.unfocus();
                              Get.back();
                              controller.Accept_Request(
                                  task_list[index].drivertaskId!.toString());
                            },
                            child: Text("Accept Request",
                                style: TextStyle(
                                    color: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? ColorsName.cardshadowcolor_light
                                        : ColorsName.cardshadowcolor_dark,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 30,
                      )
                    ],
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }

  String boxes_quantity_text(PRScontroller controller) {
    if (controller.Requested_boxes == controller.selected_boxes) {
      return "Matches requested count";
    } else {
      var diff = controller.selected_boxes - controller.Requested_boxes;
      if (diff > 0) {
        return "+" + diff.toString() + " extra box(es)";
      } else {
        return diff.toString() + " less box(es)";
      }
    }
  }

  String invoices_quantity_text(PRScontroller controller) {
    if (controller.Requested_invoices == controller.selected_invoices) {
      return "Matches requested count";
    } else {
      var diff = controller.selected_invoices - controller.Requested_invoices;
      if (diff > 0) {
        return "+" + diff.toString() + " extra invoice(es)";
      } else {
        return diff.toString() + " less invoice(es)";
      }
    }
  }

  //Task Status
  String task_status(var task_status) {
    if (task_status == 2) {
      return "Pending";
    } else if (task_status == 5) {
      return "Completed";
    } else {
      return "";
    }
  }

  //Background Color
  Color task_status_bgcolor(var task_status) {
    if (task_status == 2) {
      return ColorsName.highbgcolor;
    } else if (task_status == 5) {
      return ColorsName.completedbgcolor;
    } else {
      return ColorsName.highbgcolor;
    }
  }

  //Text Color
  Color task_status_color(var task_status) {
    if (task_status == 2) {
      return ColorsName.highstatuscolor_light;
    } else if (task_status == 5) {
      return ColorsName.completedstatuscolor_light;
    } else {
      return ColorsName.highstatuscolor_light;
    }
  }

  //Border Color
  Color task_status_bordercolor(var task_status) {
    if (task_status == 2) {
      return ColorsName.highbordercolor;
    } else if (task_status == 5) {
      return ColorsName.completedbordercolor;
    } else {
      return ColorsName.highbordercolor;
    }
  }

  //Back Press
  Future<bool> onWillPop() async {
    try {
      Get.offAll(() => Home(), arguments: [
        {"profileshow": "false"}
      ]);
      //Utility.exit_app();
    } catch (e) {
      print(e);
    }
    return Future.value(false);
  }

  //Counter CustomTextField
  customTextfield_label_(
      {TextEditingController? textController,
      FocusNode? focusNode,
      String? hint,
      TextInputAction? inputAction,
      TextInputType? inputType,
      var max,
      bool readonly = false,
      validation,
      var inputFormatter,
      onTap,
      TextCapitalization? textCapitalization,
      Color? textFieldColor,
      Color? borderColor,
      borderRadius,
      decoration,
      onChanged,
      var maxLine,
      var labelText,
      bool? isDense}) {
    return Focus(
      onFocusChange: (hasFocus) {
        if (hasFocus) {
          print("Focused");
          if (textController!.text == "0") {
            textController.clear();
          }
        } else {
          print("Focus lost");
          if (textController!.text.isEmpty) {
            textController.text = "0";
          }
        }
      },
      child: TextFormField(
        textAlign: TextAlign.center,
        style: Theme.of(Get.context!).brightness == Brightness.light
            ? Utility.textstyle18_normal_textcolor_
            : Utility.textstyle18_normal_white,
        controller: textController,
        focusNode: focusNode,
        textInputAction: inputAction,
        keyboardType: inputType,
        maxLength: max,
        maxLines: maxLine,
        readOnly: readonly,
        validator: validation,
        cursorColor: Theme.of(Get.context!).brightness == Brightness.light
            ? ColorsName.appcolor1
            : ColorsName.filledcolor,
        inputFormatters: inputFormatter,
        textCapitalization: TextCapitalization.words,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        autofocus: false,
        obscureText: false,
        toolbarOptions: ToolbarOptions(
          copy: false,
          cut: true,
          paste: true,
          selectAll: true,
        ),
        decoration: decoration ??
            InputDecoration(
              isDense: isDense ?? false,
              contentPadding: EdgeInsets.symmetric(horizontal: 13, vertical: 10),
              hintText: hint,
              //labelText: labelText,
              labelStyle: Theme.of(Get.context!).brightness == Brightness.light
                  ? Utility.textstyle18_bold_textcolor1
                  : Utility.textstyle18_bold_white,
              hintStyle: Theme.of(Get.context!).brightness == Brightness.light
                  ? Utility.textstyle18_bold_textcolor1
                  : Utility.textstyle18_bold_white,
              border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(0.0)),
              enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(0.0)),
              focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(0.0)),
              counter: Offstage(),
            ),
        onTap: onTap,
        onChanged: onChanged,
      ),
    );
  }
}
