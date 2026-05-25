import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shiprider/Util/Export.dart';

TextStyle custom_textstyle(
        {double? fontSize,
        FontWeight? fontWeight,
        Color? color,
        TextDecoration? decoration}) =>
    TextStyle(
      fontSize: fontSize ?? 15,
      color: color,
      decoration: decoration,
      fontWeight: fontWeight,
    );

//Custom TextField Widget
customTextfield(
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
    Color? fillColor,
    borderRadius,
    decoration,
    onChanged,
    var maxLine,
    var isfilled,
    bool abscureTxt = false,
    suffixIcon,
    prefixIcon,
    TextAlign? textAlign,
    String? labeltext}) {
  return Center(
    child: TextFormField(
      style: Utility.textstyle18_normal_textcolor,
      controller: textController,
      focusNode: focusNode,
      textInputAction: inputAction,
      keyboardType: inputType,
      maxLength: max,
      maxLines: maxLine ?? 1,
      readOnly: readonly,
      cursorColor: ColorsName.appcolor1,
      validator: validation,
      inputFormatters: inputFormatter,
      textCapitalization: textCapitalization!,
      autofocus: false,
      obscureText: abscureTxt,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      textAlign: textAlign!,
      decoration: decoration ??
          InputDecoration(
            // isDense: true,
            labelText: labeltext,
            contentPadding: EdgeInsets.only(left: 10, top: 8),
            hintText: hint,
            filled: isfilled,
            fillColor: fillColor,
            border: OutlineInputBorder(
                borderSide:
                    BorderSide(color: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.cardshadowcolor_light:ColorsName.cardshadowcolor_light, width: 1.0),
                borderRadius: BorderRadius.circular(20.0)),
            enabledBorder: OutlineInputBorder(
                borderSide:
                BorderSide(color: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.cardshadowcolor_light:ColorsName.cardshadowcolor_light, width: 1.0),
                borderRadius: BorderRadius.circular(20.0)),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.appcolor1:ColorsName.appcolor, width: 1.0),
                borderRadius: BorderRadius.circular(20.0)),
            counter: Offstage(),
            suffixIcon: suffixIcon,
            prefixIcon: prefixIcon,
          ),
      onTap: onTap,
      onChanged: onChanged,
    ),
  );
}

Widget customDropDown(
    {List<String>? arrayList,
    String? dropDownVal,
    String? hint,
    FocusNode? focusNode,
    onTap,
    onChanged,
    validation,
    var index,
    var labelText}) {
  return DropdownButtonFormField<String>(
    menuMaxHeight: 300,
    onTap: onTap,
    style: Theme.of(Get.context!).brightness == Brightness.light ?Utility.textstyle18_normal_textcolor:Utility.textstyle18_normal_white,
    isExpanded: true,
    autofocus: true,
    focusNode: focusNode,
    validator: validation,
    autovalidateMode: AutovalidateMode.onUserInteraction,
    // autofocus: true,


    decoration: InputDecoration(

      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20.0),
          borderSide: BorderSide(color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.linecolor_light:ColorsName.white, width: 1)),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20.0),
          borderSide: BorderSide(color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.linecolor_light:ColorsName.white, width: 1)),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20.0),
          borderSide: BorderSide(color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.linecolor_light:ColorsName.white, width: 1)),
      counter: Offstage(),
      hintText: hint,
      contentPadding: EdgeInsets.fromLTRB(15.0, 12.0, 20.0, 12.0),
      isDense: false,
    ),
    value: arrayList!.contains(dropDownVal) ? dropDownVal : arrayList[0],
    icon: Icon(Icons.arrow_drop_down),
    iconSize: 18,

    onChanged: onChanged,

    items: arrayList?.map<DropdownMenuItem<String>>((String value) {
      return DropdownMenuItem<String>(
        value: value,
        child: Text(value,style: TextStyle(
            fontSize: 18.0,
            color: ColorsName.textcolor1_light,
            decoration: TextDecoration.none,overflow: TextOverflow.ellipsis))
      );
    }).toList(),
  );
}

customTextfield_label(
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
  return TextFormField(

    textAlign: TextAlign.left,
    style: Theme.of(Get.context!).brightness == Brightness.light ?Utility.textstyle18_normal_textcolor:Utility.textstyle18_normal_white,
    controller: textController,
    focusNode: focusNode,
    textInputAction: inputAction,
    keyboardType: inputType,
    maxLength: max,
    maxLines: maxLine,
    readOnly: readonly,
    validator: validation,
    cursorColor: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.appcolor1:ColorsName.filledcolor,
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
          labelStyle: Theme.of(Get.context!).brightness == Brightness.light ?Utility.textstyle18_bold_textcolor1:Utility.textstyle18_bold_white,
          hintStyle: Theme.of(Get.context!).brightness == Brightness.light ?Utility.textstyle18_bold_textcolor1:Utility.textstyle18_bold_white,
          border: OutlineInputBorder(
              borderSide:
                  BorderSide(color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.linecolor_light:ColorsName.white, width: 1.0),
              borderRadius: BorderRadius.circular(20.0)),
          enabledBorder: OutlineInputBorder(
              borderSide:
                  BorderSide(color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.linecolor_light:ColorsName.white, width: 1.0),
              borderRadius: BorderRadius.circular(20.0)),
          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.appcolor1:ColorsName.appcolor, width: 1.0),
              borderRadius: BorderRadius.circular(20.0)),
          counter: Offstage(),
        ),
    onTap: onTap,
    onChanged: onChanged,
  );
}

customTextfield_label_prefix(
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
  return TextFormField(
    style: Theme.of(Get.context!).brightness == Brightness.light ?Utility.textstyle18_normal_textcolor:Utility.textstyle18_normal_white,
    controller: textController,
    focusNode: focusNode,
    textInputAction: inputAction,
    keyboardType: inputType,
    maxLength: max,
    maxLines: maxLine,
    readOnly: readonly,
    validator: validation,
    cursorColor: ColorsName.appcolor1,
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
          prefixIcon:Padding(
            padding: const EdgeInsets.only(top: 13.0,bottom: 13,left: 2,right: 2),
            child: Icon(Icons.currency_rupee,color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.iconcolor:ColorsName.white),
          ),
          isDense: isDense ?? false,
          contentPadding: EdgeInsets.symmetric(horizontal: 13, vertical: 13),
          hintText: hint,
          labelText: labelText,
          labelStyle: Theme.of(Get.context!).brightness == Brightness.light ?Utility.textstyle18_bold_textcolor1:Utility.textstyle18_bold_white,
          hintStyle: Theme.of(Get.context!).brightness == Brightness.light ?Utility.textstyle18_bold_textcolor1:Utility.textstyle18_bold_white,
          border: OutlineInputBorder(
              borderSide:
              BorderSide(color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.cardshadowcolor_light:ColorsName.white, width: 1.0),
              borderRadius: BorderRadius.circular(20.0)),
          enabledBorder: OutlineInputBorder(
              borderSide:
              BorderSide(color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.cardshadowcolor_light:ColorsName.white, width: 1.0),
              borderRadius: BorderRadius.circular(20.0)),
          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.appcolor1:ColorsName.appcolor, width: 1.0),
              borderRadius: BorderRadius.circular(20.0)),
          counter: Offstage(),
        ),
    onTap: onTap,
    onChanged: onChanged,
  );
}

//Custom TextField Widget
customTextfield_errorcolor(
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
    Color? fillColor,
    borderRadius,
    decoration,
    onChanged,
    var maxLine,
    var isfilled,
    bool abscureTxt = false,
    suffixIcon,
    prefixIcon,
    TextAlign? textAlign,
    String? labeltext}) {
  return Center(
    child: TextFormField(
      style: Theme.of(Get.context!).brightness == Brightness.light ?Utility.textstyle18_normal_textcolor:Utility.textstyle18_normal_white,
      controller: textController,
      focusNode: focusNode,
      textInputAction: inputAction,
      keyboardType: inputType,
      maxLength: max,
      maxLines: maxLine ?? 1,
      readOnly: readonly,
      cursorColor: ColorsName.appcolor1,
      validator: validation,
      inputFormatters: inputFormatter,
      textCapitalization: textCapitalization!,
      autofocus: false,
      obscureText: abscureTxt,
      textAlign: textAlign!,
      scrollPadding: EdgeInsets.only(
          bottom: MediaQuery.of(Get.context!).viewInsets.bottom),
      //scrollPadding: EdgeInsets.only(bottom:130),
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: decoration ??
          InputDecoration(
            border: OutlineInputBorder(
              borderSide: new BorderSide(
                color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.filledcolor:ColorsName.cardcolor_dark,
              ),
              borderRadius: BorderRadius.circular(20.0),
            ),
            contentPadding:
                EdgeInsets.only(left: 25, top: 12, bottom: 12, right: 10),
            filled: isfilled,
            hintText: hint,
            fillColor: fillColor,
            hintStyle: Utility.textstyle20_bold_hintcolor,
            enabledBorder: OutlineInputBorder(
              borderSide: new BorderSide(color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.filledcolor:ColorsName.white),
              borderRadius: BorderRadius.circular(20.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: new BorderSide(
                color: Theme.of(Get.context!).brightness == Brightness.light ?ColorsName.filledcolor:ColorsName.white,
              ),
              borderRadius: BorderRadius.circular(20.0),
            ),
            counter: Offstage(),
            suffixIcon: suffixIcon,
            prefixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children:  [


                Padding(
                  padding: const EdgeInsets.only(left: 12.0,right: 6,top: 3),
                  child: Icon(Icons.call,color: ColorsName.iconcolor,),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 3.0),
                  child: Text(
                    '+91',
                    style: Theme.of(Get.context!).brightness == Brightness.light ?Utility.textstyle18_normal_textcolor:Utility.textstyle18_normal_white,


                  ),
                ),
              ],
            ),
          ),
      onTap: onTap,
      onChanged: onChanged,
    ),
  );


}

//Custom Style Text Widget
customstyle_Text(
    {String? text,
    Color? color,
    FontWeight? fontWeight,
    double? size,
    int? maxlines,
    TextDecoration? decoration,
    TextAlign? textAlign}) {
  return Text(
    text!,
    style: TextStyle(color: color, fontSize: size, fontWeight: fontWeight),
    maxLines: maxlines,
    textAlign: textAlign,
  );
}

//Custom Button
Material_CustomButton(
    {onTap,
    String? buttonText,
    Color? bgcolor,
    Color? fontcolor,
    FontWeight? fontweight,
    double? width,
    double? height,
    Alignment? alignment,
    double? radius,
    double? fontsize,
    double? paddingleft,
    double? paddingright,
    double? paddingtop,
    double? paddingbottom}) {
  return MaterialButton(
      height: height,
      padding: EdgeInsets.fromLTRB(
          paddingleft!, paddingtop!, paddingright!, paddingbottom!),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius!),
      ),
      color: bgcolor,
      onPressed: onTap,
      child: Text(

        buttonText!,
        style: GoogleFonts.montserrat(
          color: fontcolor,
          fontWeight: fontweight,
          fontSize: fontsize,

        ),
        textAlign: TextAlign.center,
      ));
}

//Custom Button
Material_CustomButton_icon(
    {onTap,
      String? buttonText,
      Color? bgcolor,
      Color? fontcolor,
      FontWeight? fontweight,
      double? width,
      double? height,
      Alignment? alignment,
      double? radius,
      double? fontsize,
      double? paddingleft,
      double? paddingright,
      double? paddingtop,
      double? paddingbottom}) {
  return MaterialButton(
      height: height,
      padding: EdgeInsets.fromLTRB(
          paddingleft!, paddingtop!, paddingright!, paddingbottom!),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius!),
      ),
      color: bgcolor,
      onPressed: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            buttonText!,
            style: GoogleFonts.montserrat(
              color: fontcolor,
              fontWeight: fontweight,
              fontSize: fontsize,

            ),
            textAlign: TextAlign.center,
          ),
          Icon(Icons.add,size:22,color: Theme.of(Get.context!).brightness == Brightness.light?ColorsName.white:ColorsName.appcolor),

        ],
      ));
}

//Custom Button
Material_CustomButton_border(
    {onTap,
    String? buttonText,
    Color? bgcolor,
    Color? fontcolor,
    Color? bordercolor,
    Color? textcolor,
    double? width,
    double? height,
    FontWeight? fontweight,
    Alignment? alignment,
    double? radius,
    double? fontsize,
    double? paddingleft,
    double? paddingright,
    double? paddingtop,
    double? paddingbottom}) {
  return MaterialButton(
      height: height,
      padding: EdgeInsets.fromLTRB(
          paddingleft!, paddingtop!, paddingright!, paddingbottom!),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius!),
          side: BorderSide(color: bordercolor!)),
      color: bgcolor,
      onPressed: onTap,
      child: GestureDetector(
        child: Text(buttonText!,
            style: GoogleFonts.montserrat(
              color: fontcolor,
              fontWeight: fontweight,
              fontSize: fontsize,
            )),
      ));
}

//Custom Text Widget
customText({
  String? text,
  Color? color,
  FontWeight? fontWeight,
  double? size,
  int? maxlines,
}) {
  return Text(
    text!,
    style: TextStyle(color: color, fontSize: size, fontWeight: fontWeight),
    maxLines: maxlines,
  );
}

//Custom Toast
customToast({
  var msg,
  position,
}) {
  return Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_SHORT,
      gravity: position,
      timeInSecForIosWeb: 4,
      backgroundColor: ColorsName.textcolor,
      textColor: ColorsName.white,
      fontSize: 20.0);
}


