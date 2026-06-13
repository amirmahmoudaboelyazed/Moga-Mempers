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

import androidx.activity.result.ActivityResultLauncher;
import androidx.annotation.NonNull;
import androidx.core.app.ActivityCompat;
import androidx.core.content.ContextCompat;

import com.fawry.nfc.NFC.Main.NFCFawry;
import com.fawry.nfc.NFC.interfaces.NFCReadCallbackResponse;
import com.fawry.nfc.NFC.models.FawryWrapperResponse;
import com.journeyapps.barcodescanner.CaptureActivity;
import com.mogapayment.CM.CMResponseModel;
import com.mogapayment.CM.JsonParserUtil;
import com.mogapayment.DamenGas.DamenSunmiGasOperations;
import com.mogapayment.DamenGas.DamenVerifoneGasOperations;
import com.mogapayment.DamenWater.WaterDamenLib;
import com.mogapayment.FawryServices.FawryServices;
import com.mogapayment.FawryServices.InitBindServiceFawry;
import com.mogapayment.KhalesGas.KhalesSunmiGasOperations;
import com.mogapayment.NFC.FawryService;
import com.mogapayment.NFC.FeedBackResponse;
import com.mogapayment.NFC.NFCReadCallback1;
import com.mogapayment.PaxPrinter.PaxPrintManager;
import com.mogapayment.SunmiPrinter.SunmiPrintHelper;
import com.mogapayment.SunmiPrinter.SunmiPrintManager;
import com.mogapayment.VerifonePrinter.PrinterVerifone;

import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.Executors;

import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodChannel;

public class MainActivity extends FlutterActivity implements Operations, FawryService.FawryCallable, NFCReadCallback1 {
    private static final String TAG = "MogaMainActivity";
    static int REQUEST_PHONE_STATE = 1;
    private static final int QR_REQUEST_CODE = 101;
    private static final int ZaynElc_REQUEST_CODE = 250;
    HandleElecLib handleElecLib;
    HandleFawryLib handleFawryLib;
    int returnedStatusCode = 0;
    MethodChannel.Result pendingResult;
    private static int TYPE = 0;
    private FawryService fawryService;
    ArrayList<FeedBackResponse> properties;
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
        khalesSunmiGasOperations = new KhalesSunmiGasOperations(this);
        SunmiPrintHelper.getInstance().initSunmiPrinterService(this);
//        gasKhalesLib = new GasKhalesLib(this);
        initBindServiceFawry = new InitBindServiceFawry(this);
        // cm

        new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), CHANNEL).setMethodCallHandler((call, result) -> {
            this.pendingResult = result;

            if (call.method.contains("Electricity")) {
                TYPE = 1;
            } else if (call.method.contains("Water")) {
                TYPE = 2;
            } else if (call.method.contains("Gas")) {
                TYPE = 3;
            }


            if (call.method.contains("NFC")) {

                if (call.method.contains("Electricity") || call.method.contains("Water") || call.method.contains("Gas")) {


                    if (call.method.contains("read")) {

                        init();
                        readElectricity();

                    } else if (call.method.contains("write")) {
                        ArrayList<String> list = (ArrayList<String>) call.arguments;
                        String cardData = list.get(0);
                        String cardMetaData = list.get(1);
                        String originalBillingAccount = list.get(2);
                        Log.d("write : ", cardData + cardMetaData);

                        writeElectricity(cardData, cardMetaData, originalBillingAccount);
                    }

                }


            } else if (call.method.contains("readElectricity")) {
                if (call.method.contains(Constants.CM)) {
                    startCMReader(Constants.ELECTRICITY);
                } else {
                    handleElecLib = new HandleElecLib();
                    if (call.method.contains("Verifone")) {
                        if (call.method.contains(Constants.Khales)) {

                            Log.e("VeriReadKhalesElec: ", "Khales");
                            electricityKhalesLibVeri.navigate2_ELEC_WATER_LIB(MainActivity.this, READ_ELEC_CARD_CMD, "");
                        } else if (call.method.contains(Constants.Fawry)) {
                            Log.e("VeriReadFawryElec: ", "Fawry");
//                            handleFawryLib = new HandleFawryLib();
                            new Handler().postDelayed(() -> {
                                fawryServices = new FawryServices(this, 1);
                            }, 500);

//                        fawryServices.readCardMetaData();

                        }

                    } else if (call.method.contains("SUNMI")) {
                        if (call.method.contains(Constants.Khales)) {
                            handleElecLib = new HandleElecLib();
                            electricityKhalesLib.inquiryEFinanceElectricity();
                        } else if (call.method.contains(Constants.Fawry)) {


                            openZaynForReading("Electricity");


                        }

                    } else if (call.method.contains("PAX") || call.method.contains("qcom")) {
                        if (call.method.contains(Constants.Fawry)) {


                            openPaxElcForReading("Electricity");


                        }

                    }
                }


            } else if (call.method.contains("writeElectricity")) {

                if (call.method.contains(Constants.CM)) {

                    Map<String, Object> args = (Map<String, Object>) call.arguments;
                    int transactionId = (int) args.get("transactionId");
                    startCMWriter(transactionId);
                } else {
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
                            new Handler().postDelayed(() -> {
                                fawryServices = new FawryServices(this, 5);
                                fawryServices.writeCardCharge(charge, cardData);
                            }, 500);

                            // count down try with one and try read
//                                        CountDownLatch countDownLatch = new CountDownLatch(1);
//                                        fawryServices.initializeFawryUtilities(countDownLatch);


                        }
                    } else if (call.method.contains("SUNMI")) {

                        if (call.method.contains(Constants.Khales)) {
                            electricityKhalesLib.writeElectricityCharge(cardId, charge);
                        } else if (call.method.contains(Constants.Fawry)) {


                            openZaynForWriting(charge, cardData, "Electricity");


                        }


                    } else if (call.method.contains("PAX") || call.method.contains("qcom")) {

                        if (call.method.contains(Constants.Fawry)) {


                            openPaxElcForWriting(charge, cardData, "Electricity");


                        }


                    }
                }


            }

            // Gas Functions
            else if (call.method.contains("readGas")) {
                if (call.method.contains(Constants.CM)) {
                    startCMReader(Constants.GAS);
                } else {
                    if (call.method.contains(Constants.Fawry) && call.method.contains("SUNMI")) {


                        openZaynForReading("Gas");


                    } else if (call.method.contains(Constants.Fawry) && (call.method.contains("PAX") || call.method.contains("qcom"))) {
                        openPaxElcForReading("Gas");

                    } else {


                        handleElecLib = new HandleElecLib();
                        if (call.method.contains("SUNMI") || call.method.contains("PAX") || call.method.contains("qcom")) {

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
                                new Handler().postDelayed(() -> fawryServices = new FawryServices(this, 3), 500);
//                            fawryServices = new FawryServices(this, 3);

                            }
                        }
                    }
                }

            } else if (call.method.contains("writeGas")) {
                if (call.method.contains(Constants.CM)) {
                    Map<String, Object> args = (Map<String, Object>) call.arguments;
                    int transactionId = (int) args.get("transactionId");
                    startCMWriter(transactionId);
                } else if (call.method.contains(Constants.Fawry) && call.method.contains("SUNMI")) {
                    ArrayList<String> list = (ArrayList<String>) call.arguments;
                    handleElecLib = new HandleElecLib();
                    String charge = list.get(0);
                    String cardId = list.get(1);
                    String cardData = list.get(2);

                    openZaynForWriting(charge, cardData, "Gas");


                } else if (call.method.contains(Constants.Fawry) && (call.method.contains("PAX") || call.method.contains("qcom"))) {
                    ArrayList<String> list = (ArrayList<String>) call.arguments;
                    handleElecLib = new HandleElecLib();
                    String charge = list.get(0);
                    String cardId = list.get(1);
                    String cardData = list.get(2);

                    openPaxElcForWriting(charge, cardData, "Gas");


                } else {
                    ArrayList<String> list = (ArrayList<String>) call.arguments;

                    handleElecLib = new HandleElecLib();
                    String charge = list.get(0);
                    String cardId = list.get(1);
                    String cardData = list.get(2);
                    Log.d("writeGas : ", cardId + charge);

                    if (call.method.contains("SUNMI") || call.method.contains("PAX") || call.method.contains("qcom")) {

                        Log.i("SunmiGas :", "writeSunmiGas");
                        damenSunmiGasOperations.writeDamenSunmiGasCharge(charge, cardId);


                    } else if (call.method.contains("Verifone")) {
                        if (call.method.contains(Constants.Khales)) {
                            Log.e("VerifoneWriteGas: ", "Khales");
                            damenVerifoneGasOperations.writeGasCharge(charge, cardId);
//                            electricityKhalesLibVeri.navigate2_ELEC_WATER_LIB(MainActivity.this, WRITE_GAS_CARD_CMD, charge);
                        } else if (call.method.contains(Constants.Damen)) {
                            Log.e("VerifoneWriteGas: ", "Damen");
                            damenVerifoneGasOperations.writeGasCharge(charge, cardId);
                        } else if (call.method.contains(Constants.Fawry)) {
                            Log.e("VerifoneWriteGas: ", "Fawry");
                            Log.d("writeFawryGas : ", charge + cardId + cardData);
//                            fawryServices = new FawryServices(this, 5);
                            new Handler().postDelayed(() -> {
                                fawryServices = new FawryServices(this, 5);
                                fawryServices.writeCardCharge(charge, cardData);
                            }, 500);


                        }
                    }
                }
            }

            // Water Functions
            else if (call.method.contains("readWater")) {
                if (call.method.contains(Constants.CM)) {
                    startCMReader(Constants.WATER);
                } else if (call.method.contains(Constants.Fawry) && call.method.contains("SUNMI")) {


                    openZaynForReading("Water");


                } else if (call.method.contains(Constants.Fawry) && (call.method.contains("PAX") || call.method.contains("qcom"))) {


                    openPaxElcForReading("Water");


                } else {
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
//                            handleFawryLib = new HandleFawryLib();
//                            fawryServices = new FawryServices(this, 2);
                            new Handler().postDelayed(() -> fawryServices = new FawryServices(this, 2), 500);

                        }
                    } else if (call.method.contains("SUNMI")) {
                        waterKhalesLib.inquiryEFinanceWater();
                    }
                }


            } else if (call.method.contains("writeWater")) {

                if (call.method.contains(Constants.CM)) {
                    Map<String, Object> args = (Map<String, Object>) call.arguments;
                    int transactionId = (int) args.get("transactionId");
                    startCMWriter(transactionId);
                } else if (call.method.contains(Constants.Fawry) && call.method.contains("SUNMI")) {
                    ArrayList<String> list = (ArrayList<String>) call.arguments;
                    handleElecLib = new HandleElecLib();
                    String charge = list.get(0);
                    String cardId = list.get(1);
                    String cardData = list.get(2);

                    openZaynForWriting(charge, cardData, "Water");


                } else if (call.method.contains(Constants.Fawry) && (call.method.contains("PAX") || call.method.contains("qcom"))) {
                    ArrayList<String> list = (ArrayList<String>) call.arguments;
                    handleElecLib = new HandleElecLib();
                    String charge = list.get(0);
                    String cardId = list.get(1);
                    String cardData = list.get(2);

                    openPaxElcForWriting(charge, cardData, "Water");


                } else {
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
                            waterDamenLib.writeWaterCharge(cardId, charge);
                        } else if (call.method.contains(Constants.Fawry)) {
                            Log.e("VerifoneWriteWater: ", "Fawry");
                            Log.d("writeFawryWater : ", charge + cardId + cardData);
                            new Handler().postDelayed(() -> {
                                fawryServices = new FawryServices(this, 5);
                                fawryServices.writeCardCharge(charge, cardData);
                            }, 500);
//                            fawryServices = new FawryServices(this, 5);
//                            fawryServices.writeCardCharge(charge, cardData);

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

                    serial = PaxService.getInstance().getPaxSerial().toString();
                    Log.e("Pax serial number: ", serial);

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

                pendingResult.success(serial);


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
            } else if (call.method.contains("BindFAWRY")) {
                initBindServiceFawry.bind_FAWRY_Service();
            }

            // POS Functions
            else {
                // This method is invoked on the main thread.
                if (call.method.contains("printCM")) {

                    Map<String, Object> args = (Map<String, Object>) call.arguments;
                    String PrintBody = (String) args.get("PrintBody");
                    Log.e("PrintBody: ", PrintBody);
                    startCMPrinterInvoiceBase64(PrintBody);

                } else if (call.method.contains("printMoga")) {
                    String type = "";
                    if (call.method.contains("Verifone")) {
//                        type = "Verifone";
//                        startUpdatePrintApp(MainActivity.this, "Print", (ArrayList<ArrayList<String>>) call.arguments, "moga", type);

                        PrinterVerifone printer =
                                PrinterVerifone.getInstance(MainActivity.this);

                        printer.init(new PrinterVerifone.InitCallback() {

                            @Override
                            public void onReady() {

                                printer.printFromJson(
                                        (Map<String, Object>) call.arguments,
                                        new PrinterVerifone.PrintCallback() {

                                            @Override
                                            public void onSuccess() {
                                                // تمت الطباعة
                                            }

                                            @Override
                                            public void onError(String error) {

                                                System.out.println(error);

                                                MainActivity.this.runOnUiThread(() -> {
                                                    Toast.makeText(
                                                            MainActivity.this,
                                                            error,
                                                            Toast.LENGTH_SHORT
                                                    ).show();
                                                });
                                            }
                                        }
                                );
                            }

                            @Override
                            public void onError(String error) {
                                // فشل الاتصال بالطابعة
                            }
                        });




                    } else if (call.method.contains("MobiWire")) {
                        type = "MobiWire";
                        startUpdatePrintApp(MainActivity.this, "Print", (ArrayList<ArrayList<String>>) call.arguments, "moga", type);

                    } else if (call.method.contains("SUNMI")) {
//                        type = "Sunmi";
//                        Log.e("Sunmi Printer Call: ", "Sunmi");
//                        startUpdatePrintApp(MainActivity.this, "Print", (ArrayList<ArrayList<String>>) call.arguments, "moga", type);


                        SunmiPrintManager manager = new SunmiPrintManager(this);
                        manager.init();


                        manager.printFromJson((Map<String, Object>) call.arguments, new SunmiPrintManager.PrintCallback() {
                            @Override
                            public void onSuccess(int index) {
                                Log.d("SUNMI", "Printed: " + index);
                                pendingResult.success("MogaDialogClose");
//                                loadingDialog.update("تم طباعة ");
                            }

                            @Override
                            public void onError(String error) {
                                pendingResult.success("MogaDialogClose");
                                Log.d("SUNMI", "error: " + error);
                                Toast.makeText(MainActivity.this, error, Toast.LENGTH_SHORT).show();
                            }

                            @Override
                            public void onDone() {

//                                Log.d("SUNMI", "onDone: " + "onDone");
//                                loadingDialog.dismiss();
//                                Toast.makeText(MainActivity.this, "تمت الطباعة", Toast.LENGTH_SHORT).show();
////                                finish();
                            }

                            @Override
                            public void onOutOfPaper(int index) {
                                pendingResult.success("MogaDialogClose");
                                Log.d("SUNMI", "onOutOfPaper: " + "onOutOfPaper");
                                Toast.makeText(MainActivity.this, "Out of paper: " + index, Toast.LENGTH_SHORT).show();
                            }
                        });


                    } else if (call.method.contains("PAX") || call.method.contains("qcom")) {

                        PaxPrintManager manager = new PaxPrintManager(this);
                        manager.init();


                        manager.printFromJson((Map<String, Object>) call.arguments, new PaxPrintManager.PrintCallback() {
                            @Override
                            public void onSuccess(int index) {
                                Log.d("Pax", "Printed: " + index);
                                pendingResult.success("MogaDialogClose");
//                                loadingDialog.update("تم طباعة ");
                            }

                            @Override
                            public void onError(String error) {
                                pendingResult.success("MogaDialogClose");
                                Log.d("Pax", "error: " + error);
                                Toast.makeText(MainActivity.this, error, Toast.LENGTH_SHORT).show();
                            }

                            @Override
                            public void onDone() {

//                                Log.d("SUNMI", "onDone: " + "onDone");
//                                loadingDialog.dismiss();
//                                Toast.makeText(MainActivity.this, "تمت الطباعة", Toast.LENGTH_SHORT).show();
////                                finish();
                            }

                            @Override
                            public void onOutOfPaper(int index) {
                                pendingResult.success("MogaDialogClose");
                                Log.d("Pax", "onOutOfPaper: " + "onOutOfPaper");
                                Toast.makeText(MainActivity.this, "Out of paper: " + index, Toast.LENGTH_SHORT).show();
                            }
                        });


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
        });

    }



    //NFC

    private void init() {
        String model = Build.BRAND;
        fawryService = new FawryService(this, TYPE, this, model);

    }

    void writeElectricity(String cardData, String cardMetaData, String originalBillingAccount) {

        fawryService.writeCharge(cardData, cardMetaData, originalBillingAccount);

    }

    void readElectricity() {

        Executors.newSingleThreadExecutor().execute(() -> {
                    countDownLatch = new CountDownLatch(1);
                    fawryService.verifyPermission();
                    NFCFawry fawryUtilities = fawryService.setupFawryUtilitiesSunmi(countDownLatch);
                    try {
                        countDownLatch.await();
                    } catch (InterruptedException e) {
                        Log.i("fawry Interrupted :", e.getMessage());
                        e.printStackTrace();
                    }
                    Log.i("fawry readCarddata :", "readCardMetadata");

                    if (fawryUtilities != null) {
                        fawryService.readCardMetadataSunmi();
//                    } else {
//                        readElectricity();
                    }
                }
        );

    }


    private String safe(String value) {
        return value != null ? value : "";
    }

    @Override
    public void readSuccess(NFCReadCallbackResponse utilitiesEntity) {
        String identifierId = safe(utilitiesEntity.getBilingAccount());
        String vendor = safe(utilitiesEntity.getCompanyVendor());
        String clientIdentifier = safe(utilitiesEntity.getClientIdentifier());
        String companyIdentifier = safe(utilitiesEntity.getCompanyIdentifier());
        String metadata = safe(utilitiesEntity.getCardMetadata());
        String sectorIdentifier = safe(utilitiesEntity.getSectorIdentifier());
        String meterIdentifier = safe(utilitiesEntity.getMeterIdentifier());

        properties = new ArrayList<>();

        if (utilitiesEntity.getESCFBT01() != null) {
            properties.add(new FeedBackResponse("ESCFBT01", utilitiesEntity.getESCFBT01()));
        }
        if (utilitiesEntity.getESCFBT02() != null) {
            properties.add(new FeedBackResponse("ESCFBT02", utilitiesEntity.getESCFBT02()));
        }
        if (utilitiesEntity.getESCFBT03() != null) {
            properties.add(new FeedBackResponse("ESCFBT03", utilitiesEntity.getESCFBT03()));
        }
        if (utilitiesEntity.getESCFBT04() != null) {
            properties.add(new FeedBackResponse("ESCFBT04", utilitiesEntity.getESCFBT04()));
        }


        Map<String, Object> map = new HashMap<>();
        map.put("statusCode", 200);
        map.put("ClientIdentifier", clientIdentifier);
        map.put("ElectrictyCompany", companyIdentifier == null ? "" : companyIdentifier);
        map.put("CardMetadata", metadata);
        map.put("billingAcct", identifierId);

        ArrayList<Map<String, String>> list = new ArrayList<>();
        for (FeedBackResponse feedBackResponse : properties) {
            Map<String, String> map2 = new HashMap<>();
            map2.put("Key", feedBackResponse.getKey());
            map2.put("Value", feedBackResponse.getValue());
            list.add(map2);
        }

        map.put("ESCFBTList", list);
        map.put("KEY1", vendor);
        map.put("KEY2", sectorIdentifier);
        map.put("KEY3", meterIdentifier);
        map.put("message", "Read Success");

        pendingResult.success(map);
    }


    @Override
    public void readFail(String e) {
        String message = "";
        if (Objects.equals(e, "CHARGE_EXIST")) {
            message = "الكارت مشحون بالفعل ..يرجي وضع الكارت في العداد اولا ..واعادة شحنه علي الماكينة";
        } else if (Objects.equals(e, "UNSUPPORTED_CARD")) {
            message = "يوجد مشكله بالكارت او الكارت غير موجود , " + e;
        } else {
            message = e;
        }
        Map<String, Object> map = new HashMap<>();
        map.put("statusCode", 300);
        map.put("message", message);
        pendingResult.success(map);

    }

    @Override
    public void writeSuccess(FawryWrapperResponse status) {
        Map<String, Object> map = new HashMap<>();
        map.put("statusCode", 100);
        pendingResult.success(map);
    }

    @Override
    public void writeFail() {
        Map<String, Object> map = new HashMap<>();
        map.put("statusCode", -1);
        pendingResult.success(map);

    }

    private void checkMeterFeedback(String feedback) {
        properties = new ArrayList<>();
        Log.e("** Feedback", feedback);
        if (feedback.length() < 1024) {
            properties.add(new FeedBackResponse("ESCFBT01", feedback));
            Log.e("** Feedb length 1024 ", feedback);

        } else {
            Log.e("** Feedback", feedback);

            int chunksNum;

            if (feedback.length() % 1024 == 0)
                chunksNum = feedback.length() / 1024;
            else {
                chunksNum = (feedback.length() / 1024) + 1;
            }

            for (int i = 1; i <= chunksNum; i++) {

                String meterFeedbackKey = "ESCFBT0";
                meterFeedbackKey += i;
                int chunkLength = i * 1024;
                int previousChunkLength = (i - 1) * 1024;
                if (chunkLength > feedback.length())
                    chunkLength = feedback.length();

                String chunkData = feedback.substring(previousChunkLength, chunkLength);
                Log.e("** Feedback", meterFeedbackKey + chunkData);

                properties.add(new FeedBackResponse(meterFeedbackKey, chunkData));


            }
        }


    }

    @Override
    public void onStartReadNFCCard() {

    }

    @Override
    public void onCardNotSupported() {

    }

    @Override
    public void onCardReadError(Exception... var1) {

    }

    @Override
    public void onChargeExist() {

    }

    @Override
    public void onSuccessReadNFCCard(NFCReadCallbackResponse var1) {

    }

    @Override
    public void onUnifiedCardDetection(boolean var1) {

    }























    private void openZaynForReading(String serviceType) {
        try {
            // نستخدم الأكشن المخصص المسجل في مانيفست زين
            Intent intent = new Intent("com.zainpay.egypt.action.OPEN_CARD_ACTIVITY");
            intent.setPackage("com.zainpay.egypt");

            intent.putExtra("action", "read");
            intent.putExtra("type", serviceType); // (Electricity / Water / Gas)

            startActivityForResult(intent, ZaynElc_REQUEST_CODE);
        } catch (Exception e) {
            if (pendingResult != null) {
                pendingResult.error("ERROR", "تطبيق زين غير مثبت أو لا يدعم هذه العملية: " + e.getMessage(), null);
                pendingResult = null;
            }
        }
    }

    private void openZaynForWriting(String cardData, String cardMetaData, String serviceType) {
        try {
            Intent intent = new Intent("com.zainpay.egypt.action.OPEN_CARD_ACTIVITY");
            intent.setPackage("com.zainpay.egypt");

            intent.putExtra("action", "write");
            intent.putExtra("type", serviceType);
            intent.putExtra("cardData", cardData);
            intent.putExtra("cardMetaData", cardMetaData);

            startActivityForResult(intent, ZaynElc_REQUEST_CODE);
        } catch (Exception e) {
            if (pendingResult != null) {
                pendingResult.error("ERROR", "تطبيق زين غير مثبت أو لا يدعم هذه العملية: " + e.getMessage(), null);
                pendingResult = null;
            }
        }
    }


    private void openPaxElcForReading(String serviceType) {
        try {
            // نستخدم الأكشن المخصص المسجل في مانيفست زين
            Intent intent = new Intent("com.pioneers.onpay.action.OPEN_CARD_ACTIVITY");
            intent.setPackage("com.pioneers.onpay");

            intent.putExtra("action", "read");
            intent.putExtra("type", serviceType); // (Electricity / Water / Gas)

            startActivityForResult(intent, ZaynElc_REQUEST_CODE);
        } catch (Exception e) {
            if (pendingResult != null) {
                pendingResult.error("ERROR", "تطبيق زين غير مثبت أو لا يدعم هذه العملية: " + e.getMessage(), null);
                pendingResult = null;
            }
        }
    }

    private void openPaxElcForWriting(String cardData, String cardMetaData, String serviceType) {
        try {
            Intent intent = new Intent("com.pioneers.onpay.action.OPEN_CARD_ACTIVITY");
            intent.setPackage("com.pioneers.onpay");

            intent.putExtra("action", "write");
            intent.putExtra("type", serviceType);
            intent.putExtra("cardData", cardData);
            intent.putExtra("cardMetaData", cardMetaData);

            startActivityForResult(intent, ZaynElc_REQUEST_CODE);
        } catch (Exception e) {
            if (pendingResult != null) {
                pendingResult.error("ERROR", "تطبيق زين غير مثبت أو لا يدعم هذه العملية: " + e.getMessage(), null);
                pendingResult = null;
            }
        }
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
            startActivityForResult(intent, Constants.OPERATION_PRINT_REQUEST_CODE);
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
        handleFawryLib = new HandleFawryLib();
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
                String resultData = data.getStringExtra(Constants.READ_CARD_RESULT);
                CMResponseModel model = JsonParserUtil.parseJson(resultData);
                if (resultData != null) {
                    Map<String, Object> map = new HashMap<>();
                    if (model.getSt() == 0) {
                        map.put("statusCode", model.getSt());
                        map.put("cardData", model.getData());
                    } else if (model.getSt() == 2) {
                        map.put("statusCode", model.getSt());
                        map.put("message", model.getSMS());
                    }
                    pendingResult.success(map);
                }
            }

        } else if (requestCode == Constants.OPERATION_WRITE_REQUEST_CODE) {
            if (resultCode == RESULT_OK) {
                String resultData = data.getStringExtra(Constants.WRITE_CARD_RESULT);
                CMResponseModel model = JsonParserUtil.parseJson(resultData);
                if (resultData != null) {
                    Log.e("onActivityResult: ", resultData.toString());
                    Map<String, Object> map = new HashMap<>();
                    if (model != null) {
                        if (model.getSt() == 0) {
                            map.put("statusCode", 100);
                        } else {
                            map.put("statusCode", model.getSt());
                            map.put("message", model.getSMS());
                        }
                        pendingResult.success(map);
                    }
                } else {
                    Log.e("onActivityResult: ", "No Write Response");
                }

            }
        } else if (requestCode == Constants.OPERATION_PRINT_REQUEST_CODE) {
            Map<String, Object> map = new HashMap<>();
            map.put("statusCode", 100);
            pendingResult.success(map);

        }
        // =======================================================
        // 🌟 الجزء الجديد الخاص بتطبيق زين (ZaynElc_REQUEST_CODE = 250)
        // =======================================================
        else if (requestCode == ZaynElc_REQUEST_CODE) {
            if (pendingResult == null) return;

            // 1. لو المستخدم عمل Back أو العملية فشلت/أُلغيت داخل تطبيق زين
            if (resultCode != RESULT_OK) {
                Map<String, Object> errorMap = new HashMap<>();
                errorMap.put("statusCode", 300);
                errorMap.put("message", "تم إلغاء العملية أو الضغط على زر الرجوع");
                pendingResult.success(errorMap);
                pendingResult = null;
                return;
            }

            // 2. لو مفيش Intent رجع
            if (data == null) {
                Map<String, Object> errorMap = new HashMap<>();
                errorMap.put("statusCode", 300);
                errorMap.put("message", "العملية تمت ولكن لم يتم إرجاع أي بيانات من تطبيق Moga Elc");
                pendingResult.success(errorMap);
                pendingResult = null;
                return;
            }

            Bundle bundle = data.getExtras();
            if (bundle != null) {
                Map<String, Object> resultMap = new HashMap<>();
                for (String key : bundle.keySet()) {
                    resultMap.put(key, bundle.get(key));
                }
                pendingResult.success(resultMap);
            } else {
                Map<String, Object> errorMap = new HashMap<>();
                errorMap.put("statusCode", 300);
                errorMap.put("message", "فشل استقبال البيانات (Bundle Is Empty)");
                pendingResult.success(errorMap);
            }
            pendingResult = null;
        }
    }
//    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
//        super.onActivityResult(requestCode, resultCode, data);
//        if (requestCode == 10) {
//            if (resultCode == RESULT_OK) {
//                Log.d("TAG", "onActivityResult: user accepted the (un)install");
//            } else if (resultCode == RESULT_CANCELED) {
//                Log.d("TAG", "onActivityResult: user canceled the (un)install");
//            } else if (resultCode == RESULT_FIRST_USER) {
//                Log.d("TAG", "onActivityResult: failed to (un)install");
//            }
//        } else if (requestCode == QR_REQUEST_CODE && data != null) {
//            String qrCode = data.getStringExtra("SCAN_RESULT");
//
//            if (this.pendingResult != null) {
//                this.pendingResult.success(qrCode != null ? qrCode : "No QR code found");
//                this.pendingResult = null;
//            }
//        } else if (requestCode == Constants.OPERATION_READ_REQUEST_CODE) {
//            if (resultCode == RESULT_OK) {
//              String resultData=  data.getStringExtra(Constants.READ_CARD_RESULT);
//                CMResponseModel model = JsonParserUtil.parseJson(resultData);
//                if (resultData != null) {
//                    Map<String, Object> map = new HashMap<>();
//                    if (model.getSt()==0){
//                        map.put("statusCode", model.getSt());
//                        map.put("cardData", model.getData());
//                    }else if (model.getSt()==2){
//                        map.put("statusCode", model.getSt());
//                        map.put("message", model.getSMS());
//                    }
//                    pendingResult.success(map);
//                }
//            }
//
//        }else if (requestCode == Constants.OPERATION_WRITE_REQUEST_CODE) {
//            if (resultCode == RESULT_OK) {
//                String resultData=  data.getStringExtra(Constants.WRITE_CARD_RESULT);
//                CMResponseModel model = JsonParserUtil.parseJson(resultData);
//                if (resultData != null) {
//                    Log.e( "onActivityResult: ",resultData.toString() );
//                    Map<String, Object> map = new HashMap<>();
//                    if (model != null) {
//                        if (model.getSt()==0){
//                            map.put("statusCode", 100);
//                        }else {
//                            map.put("statusCode", model.getSt());
//                            map.put("message", model.getSMS());
//                        }
//                        pendingResult.success(map);
//                    }
//                }else {
//                    Log.e( "onActivityResult: ","No Write Response" );
//                }
//
//            }
//        }else if (requestCode == Constants.OPERATION_PRINT_REQUEST_CODE) {
//                    Map<String, Object> map = new HashMap<>();
//                            map.put("statusCode", 100);
//                        pendingResult.success(map);
//
//        }
//    }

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
            }
        }
    }
}
