package com.mogapayment;

import static android.Manifest.permission.READ_PHONE_STATE;
import static com.mogapayment.ElectricityKhalesLibVeri.READ_ELEC_CARD_CMD;
import static com.mogapayment.ElectricityKhalesLibVeri.READ_GAS_CARD_CMD;
import static com.mogapayment.ElectricityKhalesLibVeri.READ_WATER_CARD_CMD;
import static com.mogapayment.ElectricityKhalesLibVeri.WRITE_ELEC_CARD_CMD;
import static com.mogapayment.ElectricityKhalesLibVeri.WRITE_GAS_CARD_CMD;
import static com.mogapayment.ElectricityKhalesLibVeri.WRITE_WATER_CARD_CMD;

import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.util.Log;
import android.widget.Toast;

import androidx.activity.result.ActivityResultLauncher;
import androidx.annotation.NonNull;
import androidx.core.app.ActivityCompat;
import androidx.core.content.ContextCompat;

import com.journeyapps.barcodescanner.CaptureActivity;
import com.mogapayment.CM.CMResponseModel;
import com.mogapayment.CM.JsonParserUtil;
import com.mogapayment.DamenGas.DamenSunmiGasOperations;
import com.mogapayment.DamenGas.DamenVerifoneGasOperations;
import com.mogapayment.DamenWater.WaterDamenLib;
import com.mogapayment.FawryServices.FawryServices;
import com.mogapayment.FawryServices.InitBindServiceFawry;
import com.mogapayment.KhalesGas.KhalesSunmiGasOperations;
import com.pax.dal.IDAL;
import com.pax.neptunelite.api.NeptuneLiteUser;

import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.CountDownLatch;

import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodChannel;

public class MainActivity extends FlutterActivity implements Operations {
    private static final String TAG = "MogaMainActivity";
    static int REQUEST_PHONE_STATE = 1;
    private static final int QR_REQUEST_CODE = 101;
    HandleElecLib handleElecLib;
    HandleFawryLib handleFawryLib;
    int returnedStatusCode = 0;
    MethodChannel.Result pendingResult;
    private static final String CHANNEL = "mogapay.flutter.dev/print";
    ElectricityKhalesLib electricityKhalesLib;
    WaterKhalesLib waterKhalesLib;
    WaterKhalesLibVeri waterKhalesLibVeri;
    ElectricityKhalesLibVeri electricityKhalesLibVeri;
    private static final int PERMISSION_REQUEST_READ_PHONE_STATE = 100;
    private String serial = "";

    // gas damen initialization
    DamenVerifoneGasOperations damenVerifoneGasOperations;
    DamenSunmiGasOperations damenSunmiGasOperations;
    // damen water
    WaterDamenLib waterDamenLib;

    // gas khales initialization
    KhalesSunmiGasOperations khalesSunmiGasOperations;
//    GasKhalesLib gasKhalesLib;

    // Fawry services Sunmi initialization
    CountDownLatch countDownLatch;
    // Fawry services initialization
    FawryServices fawryServices;
    private InitBindServiceFawry initBindServiceFawry;
    private ActivityResultLauncher<Intent> launchNFCAppForReading;
    private ActivityResultLauncher<Intent> launchNFCAppForWriting;


    @Override
    public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        super.configureFlutterEngine(flutterEngine);
        System.out.println("Hawash*** configureFlutterEngine Android Main activity");
        electricityKhalesLib = new ElectricityKhalesLib(this);
        waterKhalesLib = new WaterKhalesLib(this);
        waterKhalesLibVeri = new WaterKhalesLibVeri(this);
        electricityKhalesLibVeri = new ElectricityKhalesLibVeri(this);
        waterDamenLib = new WaterDamenLib(this);
        damenVerifoneGasOperations = new DamenVerifoneGasOperations(this);
        damenSunmiGasOperations = new DamenSunmiGasOperations(this);
//        khalesSunmiGasOperations = new KhalesSunmiGasOperations(this);
//        gasKhalesLib = new GasKhalesLib(this);
        initBindServiceFawry= new InitBindServiceFawry(this);
        // cm

        new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), CHANNEL).setMethodCallHandler((call, result) -> {
            this.pendingResult = result;

            // Electricity Functions
            if (call.method.contains("readElectricity")) {
                if (call.method.contains(Constants.CM)) {
                    startCMReader(Constants.ELECTRICITY);
                }else {
                    handleElecLib = new HandleElecLib();
                    if (call.method.contains("Verifone")) {
                        if (call.method.contains(Constants.Khales)) {

                            Log.e("VeriReadKhalesElec: ", "Khales");
                            electricityKhalesLibVeri.navigate2_ELEC_WATER_LIB(MainActivity.this, READ_ELEC_CARD_CMD, "");
                        } else if (call.method.contains(Constants.Fawry)) {
                            Log.e("VeriReadFawryElec: ", "Fawry");
                            handleFawryLib = new HandleFawryLib();
                            fawryServices = new FawryServices(this, 1);
//                        fawryServices.readCardMetaData();

                        }

                    } else if (call.method.contains("SUNMI")) {
                        if (call.method.contains(Constants.Khales)) {
                            handleElecLib = new HandleElecLib();
                            electricityKhalesLib.inquiryEFinanceElectricity();
                        }

                    }
                }


            }
            else if (call.method.contains("writeElectricity")) {

                if (call.method.contains(Constants.CM)) {

                    Map<String, Object> args = (Map<String, Object>) call.arguments;
                    int transactionId = (int) args.get("transactionId");
                    startCMWriter(transactionId);
                }else {
                    ArrayList<String> list = (ArrayList<String>) call.arguments;
                    handleElecLib = new HandleElecLib();

                    String charge = list.get(0);
                    String cardId = list.get(1);
                    String cardData = list.get(2);
                    Log.d("writeElectricity : ", charge + cardId + cardData);

                    if (call.method.contains("Verifone")) {

                        if (call.method.contains(Constants.Khales)) {
                            CurrentData.getInstance().setUnifiedCardcharge(charge);
                            electricityKhalesLibVeri.navigate2_ELEC_WATER_LIB(MainActivity.this, WRITE_ELEC_CARD_CMD, charge);
                        } else if (call.method.contains(Constants.Fawry)) {
                            Log.e("VeriReadFawryElec: ", "Fawry");
                            fawryServices = new FawryServices(this, 5);
                            // count down try with one and try read
//                                        CountDownLatch countDownLatch = new CountDownLatch(1);
//                                        fawryServices.initializeFawryUtilities(countDownLatch);

                            fawryServices.writeCardCharge(charge, cardData);


                        }
                    } else if (call.method.contains("SUNMI")) {
                        electricityKhalesLib.writeElectricityCharge(cardId, charge);
                    }
                }


            }

            // Gas Functions
            else if (call.method.contains("readGas")) {
                if (call.method.contains(Constants.CM)) {
                    startCMReader(Constants.GAS);
                }else {
                    handleElecLib = new HandleElecLib();
                    if (call.method.contains("SUNMI")) {

                        countDownLatch = new CountDownLatch(3);
                        damenSunmiGasOperations.setupSunmiApplication(countDownLatch);
                        new Handler().postDelayed(() -> {
                            try {
                                Log.i("SunmiGas :", "readCardMetadata");
                                damenSunmiGasOperations.inquirySunmiDamenGas();

                            } catch (Exception e) {
                                e.printStackTrace();
                                Log.i("SunmiGas :", e.getMessage());
                            }

                        }, 5000);

                    } else if (call.method.contains("Verifone")) {
                        if (call.method.contains(Constants.Khales)) {
                            Log.e("VerifoneReadGas: ", "Khales");
                        damenVerifoneGasOperations.inquiryDamenGas();
//                            electricityKhalesLibVeri.navigate2_ELEC_WATER_LIB(MainActivity.this, READ_GAS_CARD_CMD, "");
                        } else if (call.method.contains(Constants.Damen)) {
                            Log.e("VerifoneReadGas: ", "Damen");
                            damenVerifoneGasOperations.inquiryDamenGas();
                        } else if (call.method.contains(Constants.Fawry)) {
                            Log.e("VerifoneReadGas: ", "Fawry");
                            handleFawryLib = new HandleFawryLib();
                            fawryServices = new FawryServices(this, 3);

                        }
                    }
                }

            }
            else if (call.method.contains("writeGas")) {
                if (call.method.contains(Constants.CM)) {
                    Map<String, Object> args = (Map<String, Object>) call.arguments;
                    int transactionId = (int) args.get("transactionId");
                    startCMWriter(transactionId);
                }else {
                    ArrayList<String> list = (ArrayList<String>) call.arguments;

                    handleElecLib = new HandleElecLib();
                    String charge = list.get(0);
                    String cardId = list.get(1);
                    String cardData = list.get(2);
                    Log.d("writeGas : ", cardId + charge);

                    if (call.method.contains("SUNMI")) {

                        Log.i("SunmiGas :", "writeSunmiGas");
                        damenSunmiGasOperations.writeDamenSunmiGasCharge(charge, cardId);



                    }
                    else if (call.method.contains("Verifone")) {
                        if (call.method.contains(Constants.Khales)) {
                            Log.e("VerifoneWriteGas: ", "Khales");
                        damenVerifoneGasOperations.writeGasCharge(charge, cardId);
//                            electricityKhalesLibVeri.navigate2_ELEC_WATER_LIB(MainActivity.this, WRITE_GAS_CARD_CMD, charge);
                        }
                        else if (call.method.contains(Constants.Damen)) {
                            Log.e("VerifoneWriteGas: ", "Damen");
                            damenVerifoneGasOperations.writeGasCharge(charge, cardId);
                        }
                        else if (call.method.contains(Constants.Fawry)) {
                            Log.e("VerifoneWriteGas: ", "Fawry");
                            Log.d("writeFawryGas : ", charge + cardId + cardData);
                            fawryServices = new FawryServices(this, 5);
                            fawryServices.writeCardCharge(charge, cardData);

                        }
                    }
                }
            }

            // Water Functions
            else if (call.method.contains("readWater")) {
                if (call.method.contains(Constants.CM)) {
                    startCMReader(Constants.WATER);
                }else {
                    handleElecLib = new HandleElecLib();
                    if (call.method.contains("Verifone")) {
                        if (call.method.contains(Constants.Khales)) {
                            Log.e("VerifoneReadWater: ", "Khales");
                        waterDamenLib.inquiryEFinanceWater();
//                            electricityKhalesLibVeri.navigate2_ELEC_WATER_LIB(MainActivity.this, READ_WATER_CARD_CMD, "");
                        } else if (call.method.contains(Constants.Damen)) {
                            Log.e("VerifoneReadWater: ", "Damen");
                            waterDamenLib.inquiryEFinanceWater();
                        } else if (call.method.contains(Constants.Fawry)) {
                            Log.e("VerifoneReadWater: ", "Fawry");
                            handleFawryLib = new HandleFawryLib();
                            fawryServices = new FawryServices(this, 2);

                        }
                    }
                    else if (call.method.contains("SUNMI")) {
                        waterKhalesLib.inquiryEFinanceWater();
                    }
                }


            }
            else if (call.method.contains("writeWater")) {

                if (call.method.contains(Constants.CM)) {
                    Map<String, Object> args = (Map<String, Object>) call.arguments;
                    int transactionId = (int) args.get("transactionId");
                    startCMWriter(transactionId);
                }else {
                    ArrayList<String> list = (ArrayList<String>) call.arguments;
                    handleElecLib = new HandleElecLib();
                    String charge = list.get(0);
                    String cardId = list.get(1);
                    String cardData = list.get(2);
                    Log.d("writeWater : ", charge + cardId + cardData);
                    if (call.method.contains("Verifone")) {

                        if (call.method.contains(Constants.Khales)) {
                            Log.e("VerifoneWriteWater: ", "Khales");
                            CurrentData.getInstance().setUnifiedCardcharge(charge);
                        waterDamenLib.writeWaterCharge(cardId, charge);
//                            electricityKhalesLibVeri.navigate2_ELEC_WATER_LIB(MainActivity.this, WRITE_WATER_CARD_CMD, charge);
                        } else if (call.method.contains(Constants.Damen)) {
                            Log.e("VerifoneWriteWater: ", "Damen");
                            waterDamenLib.writeWaterCharge(cardId,charge);
                        } else if (call.method.contains(Constants.Fawry)) {
                            Log.e("VerifoneWriteWater: ", "Fawry");
                            Log.d("writeFawryWater : ", charge + cardId + cardData);
                            fawryServices = new FawryServices(this, 5);
                            fawryServices.writeCardCharge(charge, cardData);

                        }
                    } else if (call.method.contains("SUNMI")) {
                        waterKhalesLib.writeWaterCharge(cardId, charge);
                    }
                }


            }

            // UnInstall Functions
            else if (call.method.contains("uninstall")) {
                String app_pkg_name = "com.updateprintmoga";


                Intent intent = new Intent(Intent.ACTION_UNINSTALL_PACKAGE);
                intent.setData(Uri.parse("package:" + app_pkg_name));
                intent.putExtra(Intent.EXTRA_RETURN_RESULT, true);
                startActivityForResult(intent, 10);
            }


            // Serial Functions
            else if (call.method.contains("getSerial")) {

                String brand = Build.BRAND;
                Log.e("FlutterEngineBrand: ", brand);

                pendingResult = result; // نخزن النتيجة علشان نرجعها بعد permission

                if (brand.equalsIgnoreCase("SUNMI")) {

                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {

                        if (ContextCompat.checkSelfPermission(this, READ_PHONE_STATE)
                                != PackageManager.PERMISSION_GRANTED) {

                            ActivityCompat.requestPermissions(
                                    this,
                                    new String[]{READ_PHONE_STATE},
                                    PERMISSION_REQUEST_READ_PHONE_STATE
                            );

                            return; // مهم جداً علشان ما يكملش الكود

                        } else {

                            try {
                                serial = Build.getSerial();
                            } catch (Exception e) {
                                serial = "unknown";
                            }
                        }

                    } else {
                        serial = Build.SERIAL;
                    }

                } else if (brand.contains("PAX") || brand.contains("qcom")) {

                    serial = getPaxSerial();

                } else {

                    if (brand.equalsIgnoreCase("MobiWire") || brand.equalsIgnoreCase("Ciontek")) {

                        try {
                            Class<?> c = Class.forName("android.os.SystemProperties");
                            Method get = c.getMethod("get", String.class);
                            serial = (String) get.invoke(c, "gsm.serial");

                        } catch (Exception e) {
                            e.printStackTrace();
                            serial = "unknown";
                        }

                    } else {

                        try {
                            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                                serial = Build.getSerial();
                            } else {
                                serial = Build.SERIAL;
                            }
                        } catch (Exception e) {
                            serial = "unknown";
                        }

                    }
                }

                if (serial == null || serial.isEmpty()) {
                    serial = "unknown";
                }

                Log.e("Device serial number: ", serial);

                if (pendingResult != null) {
                    pendingResult.success(serial);
                    pendingResult = null;
                }

                System.out.println(serial + "");
                System.out.println(brand + "");
            }

            /*else if (call.method.contains("getSerial")) {
                String brand = Build.BRAND;
//                                String serial = "";
                String fullSerial = "";
                Log.e( "FlutterEngineBrand: ",brand );
                if (brand.equals("SUNMI")) {
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        // For Android 8.0 (API level 26) and above
                        if (ContextCompat.checkSelfPermission(this, READ_PHONE_STATE) != PackageManager.PERMISSION_GRANTED) {
                            // Permission not granted, request it
                            ActivityCompat.requestPermissions(this, new String[]{READ_PHONE_STATE}, PERMISSION_REQUEST_READ_PHONE_STATE);
                        } else {
                            // Permission already granted, retrieve serial number
                            serial = Build.getSerial();
                        }

                    } else {
                        // For Android versions prior to 8.0
                        serial = Build.SERIAL;
                    }
                } else if (call.method.contains("PAX") || call.method.contains("qcom")) {
                    serial= getPaxSerial();
                } else {
                    if (brand.equals("MobiWire") || brand.equals("Ciontek")) {
                        try {
                            Class<?> c = Class.forName("android.os.SystemProperties");
                            Method get = c.getMethod("get", String.class);
                            serial = (String) get.invoke(c, "gsm.serial");

                        } catch (Exception e) {
                            e.printStackTrace();
                            serial = null;
                        }
                    } else {
                        serial = Build.SERIAL;
                    }
                }

                fullSerial = serial;
                Log.e("Device serial number: ", fullSerial);
                result.success(fullSerial);
                System.out.println(fullSerial+"");
                System.out.println(brand+"");

            }*/

            // QR Functions
            else if (call.method.contains("scanQRCode")) {
                startQRScanner();
            }

            // Fawry Functions
            else if (call.method.contains("UnBindFAWRY")) {
                initBindServiceFawry.unbind();
            }
            else if (call.method.contains("BindFAWRY")) {
                initBindServiceFawry.bind_FAWRY_Service();
            }

            // POS Functions
            else {
                // This method is invoked on the main thread.
                if (call.method.contains("printCM")) {

                    Map<String, Object> args = (Map<String, Object>) call.arguments;
                    String PrintBody = (String) args.get("PrintBody");
                    Log.e( "PrintBody: ", PrintBody);
                    startCMPrinterInvoiceBase64(PrintBody);

                }
                else if (call.method.contains("print")) {
                    String type = "";
                    if (call.method.contains("Verifone")) {
                        type = "Verifone";
                        startUpdatePrintApp(MainActivity.this, "Print", (ArrayList<ArrayList<String>>) call.arguments, "moga", type);
                    } else if (call.method.contains("MobiWire")) {
                        type = "MobiWire";
                        startUpdatePrintApp(MainActivity.this, "Print", (ArrayList<ArrayList<String>>) call.arguments, "moga", type);

                    } else if (call.method.contains("SUNMI")) {
                        type = "Sunmi";
                        Log.e("Sunmi Printer Call: ", "Sunmi");
                        startUpdatePrintApp(MainActivity.this, "Print", (ArrayList<ArrayList<String>>) call.arguments, "moga", type);

                    } else if (call.method.contains("PAX") || call.method.contains("qcom")) {
                        type = "Pax";
                        startUpdatePrintApp(MainActivity.this, "Print", (ArrayList<ArrayList<String>>) call.arguments, "moga", type);

                    } else if (call.method.contains("Ciontek")) {
                        type = "Ciontek";
                        startUpdatePrintApp(MainActivity.this, "Print", (ArrayList<ArrayList<String>>) call.arguments, "moga", type);

                    } else {

                        Toast.makeText(MainActivity.this, "غير متاح الطباعة ", Toast.LENGTH_SHORT).show();

                    }

                }
                else if (call.method.contains("update")) {
                    Toast.makeText(MainActivity.this, "جاري التحديث ", Toast.LENGTH_SHORT).show();
                    String type = "";
                    if (call.method.contains("MobiWire")) {
                        type = "MobiWire";
                        startUpdatePrintApp(MainActivity.this, "Update", (ArrayList<ArrayList<String>>) call.arguments, "", type);
                    } else if (call.method.contains("Verifone")) {
                        type = "Verifone";
                        startUpdatePrintApp(MainActivity.this, "Update", (ArrayList<ArrayList<String>>) call.arguments, "", type);
                    } else if (call.method.contains("SUNMI")) {
                        type = "Sunmi";
                        startUpdatePrintApp(MainActivity.this, "Update", (ArrayList<ArrayList<String>>) call.arguments, "", type);

                    } else if (call.method.contains("PAX") || call.method.contains("qcom")) {
                        type = "Pax";
                        startUpdatePrintApp(MainActivity.this, "Update", (ArrayList<ArrayList<String>>) call.arguments, "", type);

                    } else if (call.method.contains("Ciontek")) {
                        type = "Ciontek";
                        startUpdatePrintApp(MainActivity.this, "Update", (ArrayList<ArrayList<String>>) call.arguments, "", type);
                    } else {
                        type = "Mobile";
                        startUpdatePrintApp(MainActivity.this, "Update", (ArrayList<ArrayList<String>>) call.arguments, "", type);
                    }

                }
                else if (call.method.contains("SelfUpdatePrinter")) {

                    Toast.makeText(MainActivity.this, "جاري تنزيل  تطبيق الطباعة ", Toast.LENGTH_SHORT).show();
                    String type = "";
                    if (call.method.contains("MobiWire")) {
                        type = "MobiWire";
                        startUpdatePrintApp(MainActivity.this, "SelfUpdatePrinter", (ArrayList<ArrayList<String>>) call.arguments, "", type);
                    } else if (call.method.contains("Verifone")) {
                        type = "Verifone";
                        startUpdatePrintApp(MainActivity.this, "SelfUpdatePrinter", (ArrayList<ArrayList<String>>) call.arguments, "", type);
                    } else if (call.method.contains("SUNMI")) {
                        type = "Sunmi";
                        startUpdatePrintApp(MainActivity.this, "SelfUpdatePrinter", (ArrayList<ArrayList<String>>) call.arguments, "", type);

                    } else if (call.method.contains("PAX") || call.method.contains("qcom")) {
                        type = "Pax";
                        startUpdatePrintApp(MainActivity.this, "SelfUpdatePrinter", (ArrayList<ArrayList<String>>) call.arguments, "", type);

                    } else if (call.method.contains("Ciontek")) {
                        type = "Ciontek";
                        startUpdatePrintApp(MainActivity.this, "SelfUpdatePrinter", (ArrayList<ArrayList<String>>) call.arguments, "", type);
                    } else {
                        type = "Mobile";
                        startUpdatePrintApp(MainActivity.this, "SelfUpdatePrinter", (ArrayList<ArrayList<String>>) call.arguments, "", type);
                    }
                }
                else {

                    result.notImplemented();
                }
            }
        });

    }

    private void startCMReader(String readServiceType) {

        Intent outIntent = new Intent(Constants.NFC_APP_ACTION);
// Required extras for read operation
        outIntent.putExtra(Constants.OPERATION_KEY, Constants.OPERATION_READ);
        outIntent.putExtra(Constants.SERVICE_TYPE_KEY, readServiceType);

        try {
            startActivityForResult(outIntent, Constants.OPERATION_READ_REQUEST_CODE);
        } catch (Throwable t) {
            t.printStackTrace();
        }
    }

    private void startCMWriter(int transactionID) {
        Intent outIntent = new Intent(Constants.NFC_APP_ACTION);
        outIntent.putExtra(Constants.OPERATION_KEY,
                Constants.OPERATION_WRITE);
        outIntent.putExtra(Constants.TRANSACTION_ID, transactionID);
        outIntent.putExtra(Constants.AUTH, Constants.AUTH_VALUE); // Launch the intent writeLauncher.launch(outIntent);

        try {
            startActivityForResult(outIntent, Constants.OPERATION_WRITE_REQUEST_CODE);
        } catch (Throwable t) {
            t.printStackTrace();
        }
    }
    private void startCMPrinterInvoiceBase64(String printBody) {

        Intent intent = new Intent(Constants.PRINT_INVOICE_ACTION);
        intent.setPackage(Constants.NFC_APP_PACKAGE);

        intent.putExtra(Constants.PRINT_BODY, printBody);
        intent.putExtra(Constants.AUTH, Constants.AUTH_VALUE);

        try {
            startActivityForResult(intent,Constants.OPERATION_PRINT_REQUEST_CODE);
        } catch (Throwable t) {
            t.printStackTrace();
            Toast.makeText(this, "Failed to launch print base64 invoice", Toast.LENGTH_SHORT).show();
        }
    }


    private void startQRScanner() {
        Intent intent = new Intent(this, CaptureActivity.class);
        startActivityForResult(intent, QR_REQUEST_CODE);
    }

    public static void startUpdatePrintApp(@NonNull Activity activity, String flagType, ArrayList<ArrayList<String>> list, String appName, String posType) {
        Intent launchIntent = activity.getPackageManager().getLaunchIntentForPackage("com.updateprintmoga");
        Bundle bundle = new Bundle();
//        list=new ArrayList<>();
//        ArrayList list1=new ArrayList();
//        list1.add("mohamed");
//        list.add(list1);
//        list.add(list1);
        bundle.putSerializable("ListDataCards", list);
        if (launchIntent != null) {
            bundle.putString("Domain", "https://mogapayment.com");
            bundle.putString("FlagType", flagType);

            bundle.putString("AppName", appName);
            bundle.putString("posType", posType);

            launchIntent.putExtra("dataBundle", bundle);
//            launchIntent.putExtra("AppLogo", b);
            if (!flagType.isEmpty()) {
                activity.startActivity(launchIntent);//null pointer check in case package name was not found
            }
        } else {
            Toast.makeText(activity, "تأكد من وجود التطبيق المرفق ", Toast.LENGTH_SHORT).show();
        }
    }

    @Override
    public void afterReadSuccessEleCard(String cardID, String cardData, String companyId) {
//after read success

        handleElecLib.setStatusCode(200);
        handleElecLib.setCardId(cardID);
        handleElecLib.setCardData(cardData);
        handleElecLib.setCompanyId(companyId);
        Map<String, Object> map = new HashMap<>();
        map.put("statusCode", handleElecLib.statusCode);
        map.put("cardId", handleElecLib.cardId);
        map.put("cardData", handleElecLib.cardData);
        map.put("companyId", handleElecLib.companyId == null ? "" : handleElecLib.companyId);
        map.put("message", handleElecLib.message);
        pendingResult.success(map);
    }

    @Override
    public void afterReadFailEleCard(String msg) {
        String message = "";
        switch (msg) {
            case "No Existing Card - Error Code: 299":
            case "could not detect the card!":
                message = "الكارت غير موجود";
                break;
            case "charge_exist":
            case "CHARGE_EXIST":
            case "Put card on meter":
                message = "يوجد شحنة بالكارت , من فضلك ادخل الكارت بالعداد و أعد المحاولة";
                break;
            case "serial_not_exist":
            case "could not read the card data!":
                message = "السيريال غير مسجل";
                break;

            default:
                message = msg;
                break;
        }
//        Toast.makeText(this, "" + message, Toast.LENGTH_SHORT).show();
//        System.out.println(message);
        handleElecLib.setStatusCode(300);
        handleElecLib.setMessage(message);
        Map<String, Object> map = new HashMap<>();
        map.put("statusCode", handleElecLib.statusCode);
        map.put("message", handleElecLib.message);
        pendingResult.success(map);

    }

    @Override
    public void afterWriteSuccessEleCard() {
        returnedStatusCode = 100;
        Map<String, Object> map = new HashMap<>();
        map.put("statusCode", returnedStatusCode);
        pendingResult.success(map);
    }

    @Override
    public void afterWriteFailEleCard(int res) {

        returnedStatusCode = res;
        Map<String, Object> map = new HashMap<>();
        map.put("statusCode", returnedStatusCode);
        pendingResult.success(map);
    }

    @Override
    public void powerOffEleCard(int res_power) {

    }

    @Override
    public void afterReadSuccessFawryCard(String cardID, String clientId, String companyId, String vendor, String cardData, String sectorId, String meterId, String meterFeedback) {
        handleFawryLib.setStatusCode(200);
        handleFawryLib.setCardId(cardID);
        handleFawryLib.setClientId(clientId);
        handleFawryLib.setCompanyId(companyId);
        handleFawryLib.setVendor(vendor);
        handleFawryLib.setCardData(cardData);
        handleFawryLib.setSectorId(sectorId);
        handleFawryLib.setMeterId(meterId);
        handleFawryLib.setMeterFeedback(meterFeedback);

        Map<String, Object> map = new HashMap<>();
        map.put("statusCode", handleFawryLib.statusCode);
        map.put("cardId", handleFawryLib.cardId);
        map.put("clientId", handleFawryLib.clientId);
        map.put("companyId", handleFawryLib.companyId == null ? "" : handleFawryLib.companyId);
        map.put("vendor", handleFawryLib.vendor);
        map.put("cardData", handleFawryLib.cardData);
        map.put("sectorId", handleFawryLib.sectorId);
        map.put("meterId", handleFawryLib.meterId);
        map.put("meterFeedback", handleFawryLib.meterFeedback);

        map.put("message", handleFawryLib.message);
        pendingResult.success(map);
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == 10) {
            if (resultCode == RESULT_OK) {
                Log.d("TAG", "onActivityResult: user accepted the (un)install");
            } else if (resultCode == RESULT_CANCELED) {
                Log.d("TAG", "onActivityResult: user canceled the (un)install");
            } else if (resultCode == RESULT_FIRST_USER) {
                Log.d("TAG", "onActivityResult: failed to (un)install");
            }
        } else if (requestCode == QR_REQUEST_CODE && data != null) {
            String qrCode = data.getStringExtra("SCAN_RESULT");

            if (this.pendingResult != null) {
                this.pendingResult.success(qrCode != null ? qrCode : "No QR code found");
                this.pendingResult = null;
            }
        } else if (requestCode == Constants.OPERATION_READ_REQUEST_CODE) {
            if (resultCode == RESULT_OK) {
              String resultData=  data.getStringExtra(Constants.READ_CARD_RESULT);
                CMResponseModel model = JsonParserUtil.parseJson(resultData);
                if (resultData != null) {
//                    Log.e( "onActivityResult: ",resultData.toString() );
//                    Log.e( "onActivityResult: ",model.getData() );
                    Map<String, Object> map = new HashMap<>();
                    if (model.getSt()==0){
                        map.put("statusCode", model.getSt());
                        map.put("cardData", model.getData());
                    }else if (model.getSt()==2){
                        map.put("statusCode", model.getSt());
                        map.put("message", model.getSMS());
                    }
                    pendingResult.success(map);
                }
            }

        }else if (requestCode == Constants.OPERATION_WRITE_REQUEST_CODE) {
            if (resultCode == RESULT_OK) {
                String resultData=  data.getStringExtra(Constants.WRITE_CARD_RESULT);
                CMResponseModel model = JsonParserUtil.parseJson(resultData);
                if (resultData != null) {
                    Log.e( "onActivityResult: ",resultData.toString() );
                    Map<String, Object> map = new HashMap<>();
                    if (model != null) {
                        if (model.getSt()==0){
                            map.put("statusCode", 100);
                        }else {
                            map.put("statusCode", model.getSt());
                            map.put("message", model.getSMS());
                        }
                        pendingResult.success(map);
                    }
                }else {
                    Log.e( "onActivityResult: ","No Write Response" );
                }

            }
        }else if (requestCode == Constants.OPERATION_PRINT_REQUEST_CODE) {
                    Map<String, Object> map = new HashMap<>();
                            map.put("statusCode", 100);
                        pendingResult.success(map);

        }
    }

    @Override
    public void onRequestPermissionsResult(int requestCode,
                                           @NonNull String[] permissions,
                                           @NonNull int[] grantResults) {

        super.onRequestPermissionsResult(requestCode, permissions, grantResults);

        if (requestCode == PERMISSION_REQUEST_READ_PHONE_STATE) {

            if (grantResults.length > 0 &&
                    grantResults[0] == PackageManager.PERMISSION_GRANTED) {

                try {

                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        serial = Build.getSerial();
                    } else {
                        serial = Build.SERIAL;
                    }

                } catch (Exception e) {
                    serial = "unknown";
                }

            } else {
                serial = "unknown";
            }

            if (pendingResult != null) {
                pendingResult.success(serial);
//                pendingResult = null;
            }
        }
    }
   /* @Override
    public void onRequestPermissionsResult(int requestCode, @NonNull String[] permissions, @NonNull int[] grantResults) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        if (requestCode == PERMISSION_REQUEST_READ_PHONE_STATE) {
            if (grantResults.length > 0 && grantResults[0] == PackageManager.PERMISSION_GRANTED) {
                // Permission granted, retrieve serial number
                serial = getDeviceSerialNumber();
            } else {
                // Permission denied, handle it accordingly
                Toast.makeText(this, "لم يتم السماح للتطبيق بقراءه سيريال الجهاز", Toast.LENGTH_SHORT).show();
            }
        }
    }*/

    private String getDeviceSerialNumber() {
        String serialNumber = "";
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            // For Android 8.0 (API level 26) and above
            serialNumber = Build.getSerial();
            Log.e("Device serial number: ", serialNumber);
        } else {
            // For Android versions prior to 8.0
            serialNumber = Build.SERIAL;
            Log.e("Device serial number: ", serialNumber);

        }
        return serialNumber;
    }

    public String getPaxSerial() {
        try {
            IDAL dal = NeptuneLiteUser.getInstance().getDal(this);
            return dal.getSys().getBaseInfo().getSn(); // ✅ السيريال الحقيقي
        } catch (Exception e) {
            e.printStackTrace();
            return "";
        }
    }

//    @Override
//    protected void onStop() {
//        super.onStop();
//        fawryServices.closeConnection();
//    }


//    @Override
//    protected void onCreate(@Nullable Bundle savedInstanceState) {
//        super.onCreate(savedInstanceState);
//        launchNFCAppForReading = registerForActivityResult(
//                new ActivityResultContracts.StartActivityForResult(),
//                result -> {
//                    if (result.getResultCode() == RESULT_OK && result.getData() != null) {
//                        String readResult = result.getData().getStringExtra(
//                                CMUtilities.ResultConstants.READ_CARD_RESULT
//                        );
//                        Log.d("XYZ", "readResult = " + readResult);
//                    }
//                }
//        );
//
//        launchNFCAppForWriting = registerForActivityResult(
//                new ActivityResultContracts.StartActivityForResult(),
//                result -> {
//                    if (result.getData() != null) {
//                        String writeResult = result.getData().getStringExtra(
//                                CMUtilities.ResultConstants.WRITE_CARD_RESULT
//                        );
//                        Log.d("XYZ", "writeResult = " + writeResult);
//                    }
//                }
//        );
//    }

//    @Override
//    protected void onStart() {
//        super.onStart();
//        fawryServices.initializeAppVerifone();
//        System.out.println("Hawash*** onStart Android Main activity");
//    }

//    @Override
//    protected void onDestroy() {
//        super.onDestroy();
//        fawryServices.closeConnection();
//    }
}
