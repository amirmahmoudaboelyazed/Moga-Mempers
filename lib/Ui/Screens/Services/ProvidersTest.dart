import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mogapayment/Cubit/ServicesCubit/ServicesCubit.dart';
import 'package:mogapayment/Datebase/Entity/Parameter.dart';
import 'package:mogapayment/Datebase/Entity/Provider.dart';
import 'package:mogapayment/Ui/Utils/AppBarCustom.dart';
import 'package:mogapayment/Ui/Utils/Progress.dart';
import 'package:mogapayment/Ui/Utils/UtilsFunctions.dart';
import 'package:mogapayment/Utils/Colors/GeneralColor.dart';
import 'package:mogapayment/Utils/Language/translation_strings.dart';
import 'package:http/http.dart' as http;
import 'package:platform_device_id/platform_device_id.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../Datebase/DatebaseRepositry2.dart';
import '../../../Datebase/Entity/Category.dart';
import '../../../Datebase/Entity/Service.dart';
import '../../../Model/Body/ServicesBody/EnquiryBody.dart';
import '../../../Model/Response/ServicesResponse/EnquiryResponse.dart';
import '../../../Repositry/ServicesRepositry.dart';
import '../../../Utils/AppUrl.dart';
import '../../../Utils/Common.dart';
import '../../../Utils/FontSizeFile.dart';
import '../../../Utils/PhoneStorage.dart';
import '../../Utils/RoundedButton.dart';
import '../../Widgets/Home/CategoryTile.dart';
import '../../Widgets/Services/FavouriteSection2.dart';
import '../../Widgets/Services/ParameterTile.dart';
import '../Authoriation/Login.dart';
import '../Home/UpdateServices.dart';
import 'Belbaey/BelbaeyServicePayment.dart';
import 'MasrLifeInsuranceServicePayment.dart';
import 'ServicesPayment.dart';

class Providers extends StatefulWidget {
  final String categoryID;
  final String categoryName;

  const Providers(
    this.categoryID,
    this.categoryName,
  );

  @override
  State<Providers> createState() => _ProvidersState();
}

class _ProvidersState extends State<Providers> {
  // ── Selection state ──────────────────────────────────────────────
  late int selectedCategory;
  int? selectedProvider;
  int? selectedService;

  // ── Data lists ───────────────────────────────────────────────────
  List<Category> categories = [];
  List<Provider> providers = [];
  List<Service> services = [];
  List<Parameter>? parameters;

  // ── Service detail ───────────────────────────────────────────────
  Service? selectedServices;

  // ── Form controllers ─────────────────────────────────────────────
  List<TextEditingController> controllers = [];
  final TextEditingController amountController = TextEditingController();
  TextEditingController balanceController = TextEditingController();


  calculateFeesFromAmount(v) {
    balanceController.text = "";

    if (v.toString().trim().isEmpty) {
      return;
    }

    final double finalValue = double.tryParse(v.toString()) ?? 0;

    final double originalValue = finalValue / 0.70124;

    setState(() {
      balanceController.text = originalValue.round().toString();
    });
  }

  calculateBalanceFromAmount(v) {
    amountController.text = "";
    if (v.toString().isEmpty) {
      return;
    }
    double value = double.parse(v);
    double fraction = double.parse(v.toString()) * .70;
    fraction = fraction * .4268;
    value -= fraction;
    setState(() {
      amountController.text = value.round().toString();
    });
  }

  // ── Count chip ───────────────────────────────────────────────────
  final List<String> countList = ['1', '2', '3', '4', '5', '10', '15', '20'];
  String dropDownMenuCountValue = '1';

  late final ScrollController _categoryScrollController;

  // ─────────────────────────────────────────────────────────────────
  // Lifecycle
  // ─────────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _categoryScrollController = ScrollController();
    selectedCategory = int.parse(widget.categoryID);
    _loadInitialData();
  }

  @override
  void dispose() {
    _categoryScrollController.dispose();
    amountController.dispose();
    balanceController.dispose();

    for (final c in controllers) {
      c.dispose();
    }
    super.dispose();
  }

  // ─────────────────────────────────────────────────────────────────
  // Data loading  (single setState per load chain)
  // ─────────────────────────────────────────────────────────────────

  /// Loads categories and the first provider list in parallel, then
  /// triggers a single rebuild.
  Future<void> _loadInitialData() async {
    final results = await Future.wait([
      DataBaseRepositry2.getCategories(),
      DataBaseRepositry2.getProviders(widget.categoryID),
    ]);

    categories = (results[0] as List<Category>)
        .where((e) => e.id != 26)
        .toList();
    providers = results[1] as List<Provider>;

    if (providers.isNotEmpty) {
      selectedProvider = providers[0].id;
    }

    setState(() {});

    // Scroll after frame & kick off services load
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToSelectedCategory();
    });

    if (providers.isNotEmpty) {
      await _loadServices(providers[0].id.toString());
    }
  }

  Future<void> _loadProviders(String categoryId) async {
    final data = await DataBaseRepositry2.getProviders(categoryId);

    if (!mounted) return;
    setState(() {
      providers = data;
      selectedProvider = data.isNotEmpty ? data[0].id : null;
    });

    if (data.isNotEmpty) {
      await _loadServices(data[0].id.toString());
    }
  }

  Future<void> _loadServices(String providerId) async {
    final data = await DataBaseRepositry2.getServices(providerId);

    if (!mounted) return;
    setState(() {
      services = data;
      if (data.isNotEmpty) {
        selectedService = data[0].id;
        selectedServices = data[0];
      }
    });

    if (data.isNotEmpty) {
      await _loadParameters(data[0].id.toString());
    }
  }

  Future<void> _loadParameters(String serviceId) async {
    setState(() {
      parameters=null;
    });
    await Future.delayed(const Duration(milliseconds: 50));
    final data = await DataBaseRepositry2.getParameters(serviceId);

    if (!mounted) return;
    setState(() => parameters = data);
  }

  // ─────────────────────────────────────────────────────────────────
  // Helpers
  // ─────────────────────────────────────────────────────────────────

  void _scrollToSelectedCategory() {
    final index = categories.indexWhere((e) => e.id == selectedCategory);
    if (index == -1) return;
    _categoryScrollController.animateTo(
      index * 110.0,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  void _resetFormData() {
    dropDownMenuCountValue = '1';
    amountController.clear();
    balanceController.clear();
    for (final c in controllers) {
      c.clear();
    }
  }

  void _resetParametersAndForm() {
    _resetFormData();
    controllers = [];
    setState(() => parameters = null);
  }

  // ─────────────────────────────────────────────────────────────────
  // Build
  // ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final marginTop = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: GeneralColor.wGrey,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.fromLTRB(0, marginTop, 0, 10),
            child: AppBarCustom(
              Translations.of(context)!.services,
              () => Navigator.pop(context),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                children: [
                  _buildCategoryBar(),
                  providers.isEmpty? SizedBox():  Column(
                  children: [
                    _buildProviderBar(),
                    _buildServiceBar(),
                    if (parameters != null) _buildParameters(parameters!),
                  ],
                ),

                  SizedBox(height: 50,)
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────
  // Section builders
  // ─────────────────────────────────────────────────────────────────

  Widget _buildCategoryBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5.0),
      child: SizedBox(
        height: 50,
        child: ListView.builder(
          controller: _categoryScrollController,
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final p = categories[index];
            final isSelected = selectedCategory == p.id;
            return GestureDetector(
              onTap: () async {
                _resetParametersAndForm();
                setState(() {
                  selectedCategory = p.id;
                  providers = [];
                });

                await Future.delayed(const Duration(milliseconds: 50));

                await _loadProviders(p.id.toString());
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                margin: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    width: 1,
                    color:
                        isSelected ? GeneralColor.appColor : Colors.transparent,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    p.nameAr,
                    style: TextStyle(
                      color: isSelected
                          ? GeneralColor.appColor
                          : GeneralColor.black,
                      fontSize: FontSizeFile.xs_size,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProviderBar() {
    final filtered =
        providers.where((p) => p.categoryId == selectedCategory).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 10),
      child: SizedBox(
        height: 100,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: filtered.length,
          itemBuilder: (context, index) {
            final p = filtered[index];
            final isSelected = selectedProvider == p.id;
            return GestureDetector(
              onTap: () async {
                _resetParametersAndForm();
                setState(() => selectedProvider = p.id);
                await _loadServices(p.id.toString());
              },
              child: Container(
                width: MediaQuery.of(context).size.width / 4,
                height: 70,
                margin: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    width: 2,
                    color:
                        isSelected ? GeneralColor.appColor : Colors.transparent,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    _buildProviderImage(p),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                p.nameAr,
                                style: TextStyle(
                                  color: GeneralColor.black,
                                  fontSize: FontSizeFile.xxxs_size,
                                  fontWeight: FontWeight.w700,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildServiceBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 5),
      child: SizedBox(
        height: 50,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: services.length,
          itemBuilder: (context, index) {
            final p = services[index];
            final isSelected = selectedService == p.id;
            return GestureDetector(
              onTap: () async {
                _resetParametersAndForm();
                setState(() {
                  selectedService = p.id;
                  selectedServices = p;
                });
                await _loadParameters(p.id.toString());
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                margin: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    width: 1,
                    color:
                        isSelected ? GeneralColor.appColor : Colors.transparent,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    p.nameAr,
                    style: TextStyle(
                      color: isSelected
                          ? GeneralColor.appColor
                          : GeneralColor.black,
                      fontSize: FontSizeFile.xxxs_size,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProviderImage(Provider provider) {
    final imageKey = provider.icon.split('/').last;
    final spriteData = Common.spriteMap[imageKey.replaceAll('.png', '')];

    if (spriteData != null) {
      final spriteImage = Common.sprites[spriteData.imageName];
      if (spriteImage != null) {
        return SizedBox(
          height: 50,
          width: 50,
          child: RepaintBoundary(
            child: CustomPaint(
              painter: SpritePainter(
                image: spriteImage,
                x: spriteData.x,
                y: spriteData.y,
                width: spriteData.width,
                height: spriteData.height,
              ),
            ),
          ),
        );
      }
    }

    return SizedBox(
      height: 60,
      width: 60,
      child: Image.network(
        'https://${AppUrl.AppDomain}${provider.icon}',
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => const SizedBox(height: 30, width: 30),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────
  // Parameters section
  // ─────────────────────────────────────────────────────────────────

  Widget _buildParameters(List<Parameter> list) {
    final size = MediaQuery.of(context).size;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            children: [
              MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    if (controllers.length <= index) {
                      controllers.add(TextEditingController());
                    }
                    return ParameterTile(
                      list[index],
                      controllers[index],
                      selectedServices!.id.toString(),
                      selectedServices!.nameAr,
                      selectedServices!.currentServiceProviderId.toString(),
                      selectedProvider.toString(),
                      '',
                      widget.categoryID,
                      widget.categoryName,
                      index,
                      selectedServices!.paymentType,
                    );
                  },
                ),
              ),

              // Amount field (paymentType == 3)
              (selectedServices!.paymentType == 3 &&
                          selectedServices!.ExceptionCase == 11 ||
                      selectedServices!.paymentType == 3 &&
                          selectedServices!.ExceptionCase == 18)
                  ? Row(
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              Container(
                                width: size.width,
                                margin: const EdgeInsets.fromLTRB(2, 0, 2, 5),
                                child: Text(
                                  "الرصيد",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: FontSizeFile.xs_size,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Container(
                                height: 50,
                                decoration: BoxDecoration(
                                  color: GeneralColor.white,
                                  borderRadius: BorderRadius.circular(10.0),
                                  shape: BoxShape.rectangle,
                                  border: Border.all(
                                      width: 2, color: GeneralColor.appColor),
                                ),
                                child: Center(
                                  child: TextField(
                                    style: TextStyle(
                                        color: GeneralColor.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: FontSizeFile.l_size),
                                    textAlign: TextAlign.center,
                                    controller: amountController,
                                    keyboardType: TextInputType.number,
                                    decoration: const InputDecoration(
                                      border: InputBorder.none,
                                    ),
                                    onChanged: (v) {
                                      v.isEmpty
                                          ? balanceController.text = ""
                                          : Future.delayed(Duration(seconds: 1),
                                              () {
                                              calculateFeesFromAmount(
                                                  amountController.text);
                                            });
                                    },
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              Container(
                                width: size.width,
                                margin: const EdgeInsets.fromLTRB(2, 0, 2, 5),
                                child: Text(
                                  "المدفوع",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: FontSizeFile.xs_size,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Container(
                                height: 50,
                                decoration: BoxDecoration(
                                  color: GeneralColor.white,
                                  borderRadius: BorderRadius.circular(10.0),
                                  shape: BoxShape.rectangle,
                                  border: Border.all(
                                      width: 2, color: GeneralColor.appColor),
                                ),
                                child: Center(
                                  child: TextField(
                                    onChanged: (v) {
                                      v.isEmpty
                                          ? amountController.text = ""
                                          : Future.delayed(Duration(seconds: 1),
                                              () {
                                              calculateBalanceFromAmount(
                                                  balanceController.text);
                                            });
                                    },
                                    style: TextStyle(
                                        color: GeneralColor.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: FontSizeFile.l_size),
                                    textAlign: TextAlign.center,
                                    controller: balanceController,
                                    keyboardType: TextInputType.number,
                                    decoration: const InputDecoration(
                                      border: InputBorder.none,
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    )
                  : selectedServices!.paymentType == 3
                      ? Column(
                          children: [
                            Container(
                              width: size.width,
                              margin: const EdgeInsets.only(bottom: 5),
                              child: Text(
                                Translations.of(context)!.amount,
                                style: TextStyle(
                                  fontSize: FontSizeFile.xs_size,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Container(
                              height: 50,
                              decoration: BoxDecoration(
                                color: GeneralColor.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                    width: 2, color: GeneralColor.appColor),
                              ),
                              child: TextField(
                                controller: amountController,
                                textAlign: TextAlign.center,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                    border: InputBorder.none),
                              ),
                            ),
                          ],
                        )
                      : selectedServices!.paymentType == 4
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(bottom: 10),
                                  child: Text(
                                    Translations.of(context)!.num,
                                    style: TextStyle(
                                      fontSize: FontSizeFile.xs_size,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Wrap(
                                  spacing: 20,
                                  runSpacing: 10,
                                  children: countList.map((data) {
                                    final isSelected =
                                        dropDownMenuCountValue == data;
                                    return ChoiceChip(
                                      label: Text(
                                        data,
                                        style: TextStyle(
                                          color: isSelected
                                              ? Colors.white
                                              : GeneralColor.appColor,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      selected: isSelected,
                                      selectedColor: GeneralColor.appColor,
                                      backgroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        side: BorderSide(
                                            color: GeneralColor.appColor,
                                            width: 1.5),
                                      ),
                                      onSelected: (_) {
                                        setState(() =>
                                            dropDownMenuCountValue = data);
                                      },
                                    );
                                  }).toList(),
                                ),
                              ],
                            )
                          : SizedBox()
            ],
          ),
        ),

        // Favourite section
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
          child: BlocProvider(
            create: (_) => ServicesCubit()
              ..isFavouriteService(selectedService.toString(), context),
            child: BlocConsumer<ServicesCubit, ServicesState>(
              listener: (_, __) {},
              builder: (_, state) {
                if (state is FavSuccessState) {
                  return FavouriteSection2(state.service!);
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ),

        // Enquiry button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: RoundedButton(
            Translations.of(context)!.enquiry,
            () => _validateAndEnquiry(list: list),
            GeneralColor.appColor,
            GeneralColor.white,
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────────
  // Validation & enquiry
  // ─────────────────────────────────────────────────────────────────

  Future<void> _validateAndEnquiry({required List<Parameter> list}) async {
    final deviceId = await PlatformDeviceId.getDeviceId;
    final listFields = <Fields>[];
    String inqueryAmount = '0';

    if (selectedServices!.paymentType != 4) {
      for (int i = 0; i < list.length; i++) {
        final text = controllers[i].text;

        if (text.isEmpty || dropDownMenuCountValue.isEmpty) {
          UtilsFunctions.createToast(Translations.of(context)!.fillAllData);
          return;
        }

        if (text.length < list[i].minLength) {
          UtilsFunctions.createToast('رقم العميل غير صحيح');
          return;
        }

        listFields.add(Fields(key: list[i].key, value: text));
      }

      if (selectedServices!.paymentType == 3) {
        inqueryAmount = amountController.text;
      }
    }


    final enquiryBody = EnquiryBody(
      fields: listFields,
      MachineSerial: deviceId ?? '0000',
      currentServiceProviderId:
          int.tryParse(selectedServices!.currentServiceProviderId.toString()) ??
              0,
      inqueryAmount: inqueryAmount,
      serviceId: selectedServices!.id,
      CardCount:
          selectedServices!.paymentType == 4 ? dropDownMenuCountValue : '1',
      serviceVersion: selectedServices!.ServiceVersion,
    );

    if (listFields.isNotEmpty) {
      _savePhone(
          selectedServices!.id.toString(), listFields.first.value.toString());
    }

    debugPrint('ENQUIRY BODY => ${jsonEncode(enquiryBody.toJson())}');

    Progress.show(context);

    await _enquiryServices(
      context,
      'V1',
      enquiryBody,
      selectedServices!.id.toString(),
      selectedServices!.nameAr,
      selectedServices!.paymentType,
      '',
    );
  }

  Future<void> _enquiryServices(
    BuildContext context,
    String version,
    EnquiryBody enquiryBody,
    String serviceID,
    String serviceName,
    int paymentType,
    String cardType,
  ) async {
    try {
      Common.speak('inquiring');
      final response = await enquiryServicesApi(version, enquiryBody);
      final statusCode = response.statusCode;
      Progress.dismiss();

      if (!mounted) return;

      if (statusCode == 200) {
        final prefs = await SharedPreferences.getInstance();
        final enquiryResponse =
            EnquiryResponse.fromJson(jsonDecode(response.body));

        if (enquiryResponse.code == 200) {
          final currentVersion = prefs.getInt(Common.ServiceListVersion) ?? 0;

          if ((enquiryResponse.data!.serviceListVersion ?? 0) >
              currentVersion) {
            prefs.setInt(Common.ServiceListVersion,
                enquiryResponse.data!.serviceListVersion!);
            prefs.setBool(Common.isNewServices, true);
          }

          _resetParametersAndForm();
          await _loadParameters(selectedService.toString());

          if (!mounted) return;

          Widget destination;
          if (serviceID == '596') {
            destination = BelbaeyServicePayment(
              serviceID,
              serviceName,
              enquiryResponse.data!,
              enquiryBody.fields,
              enquiryBody.currentServiceProviderId,
              paymentType,
              enquiryBody.CardCount,
              cardType,
              enquiryBody.serviceVersion,
            );
          } else if (enquiryResponse.data!.bIL!.isNotEmpty) {
            destination = MasrLifeInsuranceServicePayment(
              serviceID,
              serviceName,
              enquiryResponse.data!,
              enquiryBody.fields,
              enquiryBody.currentServiceProviderId,
              paymentType,
              enquiryBody.CardCount,
              cardType,
              enquiryBody.serviceVersion,
            );
          } else {
            destination = ServicesPayment(
              serviceID,
              serviceName,
              enquiryResponse.data!,
              enquiryBody.fields,
              enquiryBody.currentServiceProviderId,
              paymentType,
              enquiryBody.CardCount,
              cardType,
              enquiryBody.serviceVersion,
            );
          }

          Navigator.push(
              context, MaterialPageRoute(builder: (_) => destination));
        } else if (enquiryResponse.code == 888) {
          UtilsFunctions.createToast('جاري تحديث بيانات الخدمة');
          Future.delayed(const Duration(milliseconds: 1200),
              () => Common.speak('service_is_being_updated'));
          Navigator.pushAndRemoveUntil<dynamic>(
            context,
            MaterialPageRoute<dynamic>(builder: (_) => UpdateServices()),
            (_) => false,
          );
        } else if (enquiryResponse.code == 666) {
          UtilsFunctions.createToast(enquiryResponse.message!);
          Common.logout();
          Navigator.pushAndRemoveUntil<dynamic>(
            context,
            MaterialPageRoute<dynamic>(builder: (_) => Login()),
            (_) => false,
          );
        } else if (enquiryResponse.code == 500) {
          final msg = enquiryResponse.message!;
          UtilsFunctions.createToast(
            (msg.contains('رقم العميل غير صحيح') ||
                    msg.contains('Bill account is not available'))
                ? 'الرقم غير صحيح'
                : msg,
          );
          Common.speak('invalid_number');
        } else {
          UtilsFunctions.createToast(enquiryResponse.message!);
        }
      } else if (statusCode == 401) {
        Common.logout();
        Navigator.pushAndRemoveUntil<dynamic>(
          context,
          MaterialPageRoute<dynamic>(builder: (_) => Login()),
          (_) => false,
        );
      } else {
        UtilsFunctions.createToast(
            Translations.of(context)!.errorPleaseTryAgain);
      }
    } catch (e) {
      debugPrint('Enquiry Ex: $e');
      UtilsFunctions.createToast(e.toString());
      Progress.dismiss();
    }
  }

  void _savePhone(String serviceId, String number) async {
    await PhoneStorage.savePhone(number, serviceId);
  }
}
