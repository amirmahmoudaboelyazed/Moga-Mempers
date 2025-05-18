import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Ui/Utils/RoundedInputField.dart';

import '../../../../Model/General/DetailsPayModel.dart';
import '../../../../Model/Response/Tickets/all_tickets_report.dart';
import '../../../../Repositry/SellersRepositry.dart';
import '../../../../Utils/AppUrl.dart';
import '../../../../Utils/Colors/GeneralColor.dart';
import '../../../../Utils/Common.dart';
import '../../../../Utils/FontSizeFile.dart';
import '../../../../Utils/Language/translation_strings.dart';
import '../../../Utils/AppBarCustom.dart';
import '../../../Utils/Progress.dart';
import '../../../Utils/UtilsFunctions.dart';
import '../../../Widgets/Services/DetailsPayTile.dart';
import '../../Authoriation/Login.dart';
import '../../SellersServices/Other/viewImage.dart';

class TicketDetails extends StatefulWidget {
  Datum data;

  TicketDetails(this.data);

  @override
  _TicketDetails createState() => _TicketDetails(data);
}

class _TicketDetails extends State<TicketDetails> {
  Datum data;
  TextEditingController commentTextEditingController = TextEditingController();
  bool isLoading = false;

  _TicketDetails(this.data);

  @override
  Widget build(BuildContext context) {
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    return Scaffold(
      backgroundColor: GeneralColor.wGrey,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              Translations.of(context)!.showTickets,
              () {
                Navigator.pop(context);
                // Navigator.push(context,
                //     MaterialPageRoute(builder: (context) => BillsReports()));
              },
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                children: [
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    margin: const EdgeInsets.fromLTRB(15, 15, 15, 15),
                    child: showDetails(),
                  ),
                  data.tickectsComments.isEmpty && data.ticketStatusId == 0
                      ? Text(
                          Translations.of(context)!.comments,
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontSize: FontSizeFile.xs_size,
                              fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        )
                      : SizedBox(),
                  data.ticketStatusId == 0
                      ? InkWell(
                          onTap: () {
                            setState(() {
                              commentTextEditingController.text = "";
                            });
                            _addCommentDialog(context);
                          },
                          child: Container(
                            margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.add_circle_outline_sharp),
                                SizedBox(
                                  width: 10,
                                ),
                                Text(
                                  Translations.of(context)!.writeComment,
                                  style: TextStyle(
                                      color: GeneralColor.black,
                                      fontSize: FontSizeFile.xs_size,
                                      fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        )
                      : SizedBox(),
                  data.tickectsComments.isEmpty ? SizedBox() : showComments(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget showDetails() {
    double screenWidth = MediaQuery.of(context).size.width;
    return Container(
      padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
              child: Row(
                children: [
                  Container(
                    width: (screenWidth / 2) - 40,
                    child: Text(
                      Translations.of(context)!.date,
                      style: TextStyle(
                          color: GeneralColor.black,
                          fontSize: FontSizeFile.xs_size,
                          fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Text(
                    ":",
                    style: TextStyle(
                      color: GeneralColor.black,
                      fontSize: FontSizeFile.xs_size,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Container(
                    width: (screenWidth / 2) - 40,
                    child: Text(
                      "${data.date}",
                      style: TextStyle(
                        color: GeneralColor.greyText,
                        fontSize: FontSizeFile.xs_size,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
              child: Row(
                children: [
                  Container(
                    width: (screenWidth / 2) - 40,
                    child: Text(
                      Translations.of(context)!.ticketType,
                      style: TextStyle(
                          color: GeneralColor.black,
                          fontSize: FontSizeFile.xs_size,
                          fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Text(
                    ":",
                    style: TextStyle(
                      color: GeneralColor.black,
                      fontSize: FontSizeFile.xs_size,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Container(
                    width: (screenWidth / 2) - 40,
                    child: Text(
                      data.ticketType,
                      style: TextStyle(
                        color: GeneralColor.greyText,
                        fontSize: FontSizeFile.xs_size,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
              child: Row(
                children: [
                  Container(
                    width: (screenWidth / 2) - 40,
                    child: Text(
                      Translations.of(context)!.status,
                      style: TextStyle(
                          color: GeneralColor.black,
                          fontSize: FontSizeFile.xs_size,
                          fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Text(
                    ":",
                    style: TextStyle(
                      color: GeneralColor.black,
                      fontSize: FontSizeFile.xs_size,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Container(
                    width: (screenWidth / 2) - 40,
                    child: Text(
                      data.ticketStatus,
                      style: TextStyle(
                        color: GeneralColor.greyText,
                        fontSize: FontSizeFile.xs_size,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
              child: Row(
                children: [
                  Container(
                    width: (screenWidth / 2) - 40,
                    child: Text(
                      Translations.of(context)!.title,
                      style: TextStyle(
                          color: GeneralColor.black,
                          fontSize: FontSizeFile.xs_size,
                          fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Text(
                    ":",
                    style: TextStyle(
                      color: GeneralColor.black,
                      fontSize: FontSizeFile.xs_size,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Container(
                    width: (screenWidth / 2) - 40,
                    child: Text(
                      data.title,
                      style: TextStyle(
                        color: GeneralColor.greyText,
                        fontSize: FontSizeFile.xs_size,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(0, 0, 0, 5),
              child: Row(
                children: [
                  Container(
                    width: (screenWidth / 2) - 40,
                    child: Text(
                      Translations.of(context)!.description,
                      style: TextStyle(
                          color: GeneralColor.black,
                          fontSize: FontSizeFile.xs_size,
                          fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Text(
                    ":",
                    style: TextStyle(
                      color: GeneralColor.black,
                      fontSize: FontSizeFile.xs_size,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Container(
                    width: (screenWidth / 2) - 40,
                    child: Text(
                      data.description,
                      style: TextStyle(
                        color: GeneralColor.greyText,
                        fontSize: FontSizeFile.xs_size,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
            data.imageFile.isEmpty
                ? SizedBox()
                : GridView.builder(
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 5,
                        mainAxisExtent: 150,
                        mainAxisSpacing: 5),
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: data.imageFile.length,
                    itemBuilder: (context, index) => InkWell(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ViewImage(
                                        data.imageFile[index].path, "")));
                          },
                          child: CachedNetworkImage(
                            imageUrl:
                                "https://${AppUrl.AppDomain}${data.imageFile[index].path}",
                            imageBuilder: (context, imageProvider) => Container(
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: imageProvider,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            placeholder: (context, url) => SizedBox(
                                height: 30,
                                width: 30,
                                child:
                                    Center(child: CircularProgressIndicator())),
                            errorWidget: (context, url, error) =>
                                Icon(Icons.error),
                          ),
                        )),
          ],
        ),
      ),
    );
  }

  Widget showComments() {
    double screenWidth = MediaQuery.of(context).size.width;
    return Container(
      padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        child: ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: data.tickectsComments.length,
          itemBuilder: (context, index) => Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Image.asset(
                    "assets/images/user2.png",
                    width: 35,
                    height: 35,
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data.tickectsComments[index].userName,
                          style: TextStyle(
                              color: Colors.blue,
                              fontSize: FontSizeFile.xs_size,
                              fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                data.tickectsComments[index].comment,
                                style: TextStyle(
                                    color: GeneralColor.black,
                                    fontSize: FontSizeFile.xs_size,
                                    fontWeight: FontWeight.bold),
                                textAlign: TextAlign.start,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  _addCommentDialog(context) {
    double screenWidth = MediaQuery.of(context).size.width;
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context2) {
          return Dialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0)), //this right here
            child: StatefulBuilder(
              builder: (context3, setInnerState) => Directionality(
                textDirection: TextDirection.rtl,
                child: SizedBox(
                  height: 250,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Text(
                          Translations.of(context)!.writeComment,
                          style: TextStyle(
                              color: GeneralColor.black,
                              fontSize: FontSizeFile.xs_size,
                              fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(10, 20, 10, 15),
                          child: RoundedInputField(
                            icon: Icons.comment,
                            hintText: "",
                            onChanged: (value) {},
                            controller: commentTextEditingController,
                          ),
                        ),
                        isLoading == true
                            ? CircularProgressIndicator(
                                color: GeneralColor.appColor,
                              )
                            : Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      margin: const EdgeInsets.fromLTRB(
                                          0, 20, 0, 10),
                                      child: RoundedButton(
                                        Translations.of(context)!.add,
                                        () {
                                          if (commentTextEditingController
                                              .text.isEmpty) {
                                            UtilsFunctions.createToast(
                                                Translations.of(context)!
                                                    .writeComment);
                                          } else {
                                            addComment(context2, setInnerState);
                                          }
                                        },
                                        GeneralColor.appColor,
                                        GeneralColor.white,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Expanded(
                                    child: Container(
                                      margin: const EdgeInsets.fromLTRB(
                                          0, 20, 0, 10),
                                      child: RoundedButton(
                                        Translations.of(context)!.cancel,
                                        () {
                                          Navigator.pop(context2);
                                        },
                                        Colors.red,
                                        GeneralColor.white,
                                      ),
                                    ),
                                  ),
                                ],
                              )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        });
  }

  addComment(context2, setInnerState) async {
    setInnerState(() {
      print("loading");
      isLoading = true;
    });
    try {
      Response response = await addCommentApi(
        data.id,
        commentTextEditingController.text,
      );
      int statusCode = response.statusCode;

      var parsed = json.decode(response.body);
      setInnerState(() {
        isLoading = false;
      });
      if (statusCode == 200) {
        if (parsed["Code"] == 200) {
          UtilsFunctions.createToast(parsed["Message"]);
          data.tickectsComments.add(TickectsComment(
              id: 0,
              userCode: 0,
              userName: "تعليقك",
              comment: commentTextEditingController.text));
          Navigator.pop(context2);
          setState(() {});
        } else {
          UtilsFunctions.createToast(parsed["Message"]);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(
            builder: (BuildContext context) => Login(),
          ),
          (route) => false,
        );
      } else {
        UtilsFunctions.createToast(parsed["Message"]);
      }
    } catch (ex) {
      setInnerState(() {
        isLoading = false;
      });
      print(ex);
      UtilsFunctions.createToast(ex.toString());
    }
  }
}
