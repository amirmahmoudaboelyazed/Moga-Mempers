package com.mogapayment;

import static android.Manifest.permission.READ_PHONE_STATE;
import static com.mogapayment.ElectricityKhalesLibVeri.READ_ELEC_CARD_CMD;
import static com.mogapayment.ElectricityKhalesLibVeri.WRITE_ELEC_CARD_CMD;

import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.util.Log;
import android.widget.Toast;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import androidx.core.app.ActivityCompat;
import androidx.core.content.ContextCompat;

import com.journeyapps.barcodescanner.CaptureActivity;
import com.mogapayment.DamenGas.DamenSunmiGasOperations;
import com.mogapayment.DamenGas.DamenVerifoneGasOperations;
import com.mogapayment.FawryServices.FawryServices;
import com.mogapayment.KhalesGas.KhalesSunmiGasOperations;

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
    MethodChannel.Result result;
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

    // gas khales initialization
    KhalesSunmiGasOperations khalesSunmiGasOperations;

    // Fawry services initialization
    FawryServices fawryServices;

    @Override
    public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        super.configureFlutterEngine(flutterEngine);
        System.out.println("Hawash*** configureFlutterEngine Android Main activity");
        electricityKhalesLib = new ElectricityKhalesLib(this);
        waterKhalesLib = new WaterKhalesLib(this);
        waterKhalesLibVeri = new WaterKhalesLibVeri(this);
        electricityKhalesLibVeri = new ElectricityKhalesLibVeri(this);
        damenVerifoneGasOperations = new DamenVerifoneGasOperations(this);
        damenSunmiGasOperations = new DamenSunmiGasOperations(this);

        khalesSunmiGasOperations = new KhalesSunmiGasOperations(this);

        handleElecLib = new HandleElecLib();
//        fawryServices=new FawryServices(this,0);

        new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), CHANNEL)
                .setMethodCallHandler(
                        (call, result) -> {
                            this.result = result;
                         /*   if (call.method.contains("InitFAWRY")) {
                                ArrayList<String> list = (ArrayList<String>) call.arguments;
                                int serviceType=0;
                                if (null!=list && !list.isEmpty()){
                                    String type = list.get(0);
                                    serviceType=Integer.parseInt(type);
                                }
                                fawryServices = new FawryServices(this,serviceType );
                                fawryServices.initializeAppVerifone();
                            }
                            else */
                            if (call.method.contains("readElectricity")) {

                                if (call.method.contains("Verifone")) {
                                    if (call.method.contains(Constants.Khales)) {
                                        handleElecLib = new HandleElecLib();
                                        Log.e("VeriReadKhalesElec: ", "Khales");
                                        electricityKhalesLibVeri.navigate2_ELEC_WATER_LIB(MainActivity.this, READ_ELEC_CARD_CMD, "");
                                    } else if (call.method.contains(Constants.Fawry)) {
                                        Log.e("VeriReadFawryElec: ", "Fawry");
                                        handleFawryLib = new HandleFawryLib();
                                        fawryServices = new FawryServices(this, 1);
//                                        fawryServices.initializeAppVerifone();
                                        // count down try with one and try read
                                        // service type 1 elec, 2 water, 3 gas
                                        fawryServices.initializeFawryUtilities();
//                                        try {
//                                            countDownLatch.await();
//                                        } catch (InterruptedException e) {
//                                            throw new RuntimeException(e);
//                                        }
//                                        new Handler().postDelayed(() -> {
//                                            try {
//                                                Log.i("VerifoneElec :", "readCardMetadata");
//                                                fawryServices.readCardMetaData();
//
//                                            } catch (Exception e) {
//                                                e.printStackTrace();
//                                                Log.i("VerifoneElec :", e.getMessage());
//                                            }
//
//                                        }, 5000);

                                    }

//                                    call.method.contains("Ciontek") ||
                                } else if (call.method.contains("SUNMI")) {
                                    handleElecLib = new HandleElecLib();
                                    electricityKhalesLib.inquiryEFinanceElectricity();
                                }

                            }
                            else if (call.method.contains("writeElectricity")) {
                                handleElecLib = new HandleElecLib();
                                ArrayList<String> list = (ArrayList<String>) call.arguments;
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
                                        handleFawryLib = new HandleFawryLib();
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
                            else if (call.method.contains("readGas")) {
                                handleElecLib = new HandleElecLib();
                                if (call.method.contains("SUNMI")) {
                                    CountDownLatch countDownLatch = new CountDownLatch(3);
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
                                        Log.e("VerifoneReadKhalesGas: ", "Khales");

                                    } else if (call.method.contains(Constants.Damen)) {
                                        Log.e("VerifoneReadDamenGas: ", "Damen");
                                        damenVerifoneGasOperations.inquiryDamenGas();
                                    }
                                }
                            }
                            else if (call.method.contains("writeGas")) {
                                handleElecLib = new HandleElecLib();
                                ArrayList<String> list = (ArrayList<String>) call.arguments;
                                String cardId = list.get(0);
                                String cardData = list.get(1);
                                Log.d("writeGas : ", cardId + cardData);

                                if (call.method.contains("SUNMI")) {
                                    Log.i("SunmiGas :", "writeSunmiGas");
                                    damenSunmiGasOperations.writeDamenSunmiGasCharge(cardData, cardId);

                                } else if (call.method.contains("Verifone")) {
                                    if (call.method.contains(Constants.Khales)) {
                                        Log.e("VerifoneWriteGas: ", "Khales");

                                    } else if (call.method.contains(Constants.Damen)) {
                                        Log.e("VerifoneWriteGas: ", "Damen");
                                        damenVerifoneGasOperations.writeGasCharge(cardData, cardId);
                                    }
                                }

                            }
                            else if (call.method.contains("readWater")) {
                                handleElecLib = new HandleElecLib();
//                                if (call.method.contains(Constants.Khales)){
                                Log.e("KhalesReadWater: ", "Khales");
                                if (call.method.contains("Verifone")) {
                                    waterKhalesLibVeri.inquiryEFinanceWater();
                                } else if (call.method.contains("SUNMI")) {
                                    waterKhalesLib.inquiryEFinanceWater();
                                }

//                                } else if (call.method.contains(Constants.Damen)) {
//                                    Log.e("DamenReadWater: ", "Damen");
//                                    if (call.method.contains("Verifone")) {
//
//                                    } else if (call.method.contains("SUNMI")) {
//
//                                    }
//                                }


                            }
                            else if (call.method.contains("writeWater")) {
                                handleElecLib = new HandleElecLib();
                                ArrayList<String> list = (ArrayList<String>) call.arguments;
                                String charge = list.get(0);
                                String cardId = list.get(1);
                                String cardData = list.get(2);
                                Log.d("writeWater : ", charge + cardId + cardData);
//                                if (call.method.contains(Constants.Khales)){
                                Log.e("KhalesReadWater: ", "Khales");
                                if (call.method.contains("Verifone")) {
                                    CurrentData.getInstance().setUnifiedCardcharge(charge);
                                    waterKhalesLibVeri.writeWaterCharge(cardId, charge);
                                } else if (call.method.contains("SUNMI")) {
                                    waterKhalesLib.writeWaterCharge(cardId, charge);
                                }

//                                } else if (call.method.contains(Constants.Damen)) {
//                                    Log.e("DamenReadWater: ", "Damen");
//                                    if (call.method.contains("Verifone")) {
//
//                                    } else if (call.method.contains("SUNMI")) {
//
//                                    }
//                                }
//                                if (call.method.contains("Verifone")) {
//                                    CurrentData.getInstance().setUnifiedCardcharge(charge);
////                                    electricityKhalesLibVeri.navigate2_ELEC_WATER_LIB(MainActivity.this, WRITE_WATER_CARD_CMD, charge);
//                                    waterKhalesLibVeri.writeWaterCharge(cardId,charge);
//                                } else if (call.method.contains("SUNMI")) {
//                                    waterKhalesLib.writeWaterCharge(cardId, charge);
//
//                                }

//                                Map<String, Object> map = new HashMap<>();
//                                map.put("statusCode", returnedStatusCode);
//                                result.success(map);
                            }
                            else if (call.method.contains("uninstall")) {
                                String app_pkg_name = "com.updateprintmoga";


                                Intent intent = new Intent(Intent.ACTION_UNINSTALL_PACKAGE);
                                intent.setData(Uri.parse("package:" + app_pkg_name));
                                intent.putExtra(Intent.EXTRA_RETURN_RESULT, true);
                                startActivityForResult(intent, 10);
                            }
                            else if (call.method.contains("getSerial")) {
                                String brand = Build.BRAND;
//                                String serial = "";
                                String fullSerial = "";
                                if (brand.equals("SUNMI")) {
                                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                                        // For Android 8.0 (API level 26) and above
                                        if (ContextCompat.checkSelfPermission(this, READ_PHONE_STATE)
                                                != PackageManager.PERMISSION_GRANTED) {
                                            // Permission not granted, request it
                                            ActivityCompat.requestPermissions(this,
                                                    new String[]{READ_PHONE_STATE},
                                                    PERMISSION_REQUEST_READ_PHONE_STATE);
                                        } else {
                                            // Permission already granted, retrieve serial number
                                            serial = Build.getSerial();
                                        }

                                    } else {
                                        // For Android versions prior to 8.0
                                        serial = Build.SERIAL;
                                    }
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
                                System.out.println(fullSerial);
                                System.out.println(brand);

                            }
                            else if (call.method.contains("scanQRCode")) {
                                startQRScanner();
                            }
                            else {
                                // This method is invoked on the main thread.
                                if (call.method.contains("print")) {
                                    String type = "";
                                    if (call.method.contains("Verifone")) {
                                        type = "Verifone";
                                        startUpdatePrintApp(MainActivity.this, "Print", (ArrayList<ArrayList<String>>) call.arguments, "moga", type);
                                    } else if (call.method.contains("MobiWire")) {
                                        type = "MobiWire";
                                        startUpdatePrintApp(MainActivity.this, "Print", (ArrayList<ArrayList<String>>) call.arguments, "moga", type);

                                    } else if (call.method.contains("SUNMI")) {
                                        type = "Sunmi";
                                        Log.e( "Sunmi Printer Call: ", "Sunmi");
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

                                } else if (call.method.contains("update")) {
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

                                } else if (call.method.contains("SelfUpdatePrinter")) {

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
                                } else {

                                    result.notImplemented();
                                }
                            }
                        }
                );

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
        result.success(map);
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
            case "Put card on meter":
                message = "يوجد شحنة بالكارت , من فضلك ادخل الكارت بالعداد و أعد المحاولة"
                ;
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
        result.success(map);

    }

    @Override
    public void afterWriteSuccessEleCard() {
        returnedStatusCode = 100;
        Map<String, Object> map = new HashMap<>();
        map.put("statusCode", returnedStatusCode);
        result.success(map);
    }

    @Override
    public void afterWriteFailEleCard(int res) {

        returnedStatusCode = res;
        Map<String, Object> map = new HashMap<>();
        map.put("statusCode", returnedStatusCode);
        result.success(map);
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
        result.success(map);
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
        }else if (requestCode == QR_REQUEST_CODE && data != null) {
            String qrCode = data.getStringExtra("SCAN_RESULT");

            if (this.result != null) {
                this.result.success(qrCode != null ? qrCode : "No QR code found");
                this.result = null;
            }
        }
    }


    @Override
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
    }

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

//    @Override
//    protected void onStop() {
//        super.onStop();
//        fawryServices.closeConnection();
//    }


//    @Override
//    protected void onCreate(@Nullable Bundle savedInstanceState) {
//        super.onCreate(savedInstanceState);
//        System.out.println("Hawash*** onCreate Android Main activity");
//    }
//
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
