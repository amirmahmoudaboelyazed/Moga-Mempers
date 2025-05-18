import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Model/Response/Tickets/ticket_types.dart';
import 'package:mogapayment/Provider/ProviderAccount.dart';
import 'package:mogapayment/Repositry/SellersRepositry.dart';
import 'package:mogapayment/Ui/Screens/Home/Home.dart';
import 'package:mogapayment/Ui/Screens/SellersServices/SellersServicesCategory.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/GeneralInputField.dart';
import 'package:mogapayment/Ui/Utils/RoundedButton.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/FontSizeFile.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import '../../../../Cubit/AuthorizationCubit/AuthCubit.dart';
import '../../../../Model/Body/AuthorizationBody/CreateNewAccountBody.dart';
import '../../../../Model/Body/Tickets/add_ticket.dart';
import '../../../../Model/Response/AuthorizationResponse/AttachmentsResponse.dart';
import '../../../../Model/Response/AuthorizationResponse/CreateNewAccountResponse.dart';
import '../../../../Repositry/AuthorizationRepositry.dart';
import '../../../../Utils/Common.dart';
import '../../../Utils/Progress.dart';
import '../../../Widgets/SellersServices/PhotosSection.dart';
import '../../Authoriation/Login.dart';

class AddTicket extends StatefulWidget {
  @override
  _AddTicket createState() => _AddTicket();
}

class _AddTicket extends State<AddTicket> {
  TicketTypes? ticketTypes;

  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  String dropDownTicketTypeId = "";
  String dropDownTicketType = "";

  getTicketTypes() {
    getTicketTypeApi().then((value) {
      setState(() {
        ticketTypes = value;
      });
    }).catchError((onError) {
      getTicketTypes();
      print(onError);
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getTicketTypes();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double marginTop = mediaQuery.padding.top;
    return Scaffold(
      backgroundColor: GeneralColor.wGrey,
      body: Column(children: [
        Container(
          margin: EdgeInsets.fromLTRB(0, marginTop, 0, 0),
          child: AppBarCustom(Translations.of(context)!.addComplaint, () {
            Navigator.pop(context);
          }),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Container(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    children: [
                      Column(
                        children: [
                          Container(
                            width: screenWidth,
                            child: Text(
                              Translations.of(context)!.ticketType,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: FontSizeFile.s_size,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            margin: const EdgeInsets.fromLTRB(2, 0, 2, 5),
                          ),
                          Container(
                            height: 50,
                            decoration: BoxDecoration(
                              color: GeneralColor.white,
                              border: Border.all(width: 2, color: GeneralColor.appColor),
                              borderRadius: BorderRadius.circular(15.0),
                            ),
                            child: Center(
                              child: ticketTypes == null
                                  ? const CircularProgressIndicator()
                                  : Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10, right: 10),
                                      child: DropdownButton(
                                          underline: const SizedBox(),
                                          hint: Center(
                                            child: Text(
                                              dropDownTicketType,
                                              style: TextStyle(
                                                  color: GeneralColor.black,
                                                  fontSize:
                                                      FontSizeFile.xs_size,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                          isExpanded: true,
                                          items: ticketTypes!.data.map((data) {
                                            return DropdownMenuItem(
                                              onTap: () {
                                                setState(() {
                                                  dropDownTicketType =
                                                      data.name;
                                                });
                                              },
                                              child: Center(
                                                  child: Text(
                                                data.name,
                                              )),
                                              value: data.id,
                                            );
                                          }).toList(),
                                          onChanged: (value) {
                                            setState(() {
                                              dropDownTicketTypeId =
                                                  value.toString();
                                            });
                                          }),
                                    ),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 10, 0, 20),
                        child: GeneralInputField(
                            text: Translations.of(context)!.title,
                            controller: titleController,
                            textInputType: TextInputType.text),
                      ),
                      Container(
                        width: screenWidth,
                        margin: const EdgeInsets.fromLTRB(2, 0, 2, 5),
                        child: Text(
                          Translations.of(context)!.description,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: FontSizeFile.s_size,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: GeneralColor.white,
                          border: Border.all(width: 2, color: GeneralColor.appColor),
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        child: Center(
                          child: TextField(
                            maxLines: 4,
                            controller: descriptionController,
                            keyboardType: TextInputType.text,
                            style: TextStyle(
                                color: GeneralColor.black,
                                fontWeight: FontWeight.bold,
                                fontSize: FontSizeFile.l_size),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                      PhotosSection(),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 20, 0, 10),
                        child: RoundedButton(
                          Translations.of(context)!.add,
                          () {
                            _validate();
                          },
                          GeneralColor.appColor,
                          GeneralColor.white,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }

  _validate() {
    String title = titleController.text;
    String description = descriptionController.text;
    List<String> list =
        Provider.of<ProviderAccount>(context, listen: false).getPhotos ?? [];
    if (title.isEmpty || description.isEmpty || dropDownTicketTypeId.isEmpty) {
      UtilsFunctions.createToast(Translations.of(context)!.fillAllData);
    } else {
      AddTicketBody addTicketBody = AddTicketBody(
          typeId: dropDownTicketTypeId, title: title, description: description);
      Progress.show(context);
      if (list.isEmpty) {
        addTicketBody.attachmentsIds = [];
        addTicket(context, addTicketBody);
      } else {
        addAttachments(list, addTicketBody);
      }
    }
  }

  addAttachments(List<String> listImages, AddTicketBody addTicketBody) async {
    try {
      var response = await addAttachmentsApi(listImages);
      String body = await response.stream.bytesToString();
      print("res" + body.toString());

      AttachmentsResponse attachmentsResponse =
          AttachmentsResponse.fromJson(json.decode(body));
      if (attachmentsResponse.code == 200) {
        addTicketBody.attachmentsIds = attachmentsResponse.data!;
        addTicket(context, addTicketBody);
        print("success");
      } else {
        Progress.dismiss();
        UtilsFunctions.createToast(attachmentsResponse.message!);
      }
    } catch (e) {
      Progress.dismiss();
      UtilsFunctions.createToast(Translations.of(context)!.errorPleaseTryAgain);
    }
  }

  addTicket(BuildContext context, AddTicketBody addTicketBody) async {
    try {
      http.Response response = await addTicketApi(addTicketBody);
      int statusCode = response.statusCode;
      Progress.dismiss();
      if (statusCode == 200) {
        var parsed=json.decode(response.body);
        if (parsed["Code"] == 200) {
          UtilsFunctions.createToast(parsed["Message"]);
          Navigator.pop(context);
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
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      }
    } catch (ex) {
      Progress.dismiss();
      print(ex);
      UtilsFunctions.createToast(ex.toString());
    }
  }
}
