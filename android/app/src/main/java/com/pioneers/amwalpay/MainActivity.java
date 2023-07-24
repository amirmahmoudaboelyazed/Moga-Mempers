package com.pioneers.amwalpay;

import static com.pioneers.amwalpay.ElectricityKhalesLibVeri.READ_ELEC_CARD_CMD;
import static com.pioneers.amwalpay.ElectricityKhalesLibVeri.WRITE_ELEC_CARD_CMD;

import android.app.Activity;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.Uri;
import android.os.BatteryManager;
import android.os.Build;
import android.os.Bundle;
import android.provider.Settings;
import android.util.Log;
import android.widget.Toast;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodChannel;

public class MainActivity extends FlutterActivity implements Operations {
    HandleElecLib handleElecLib;
    int returnedStatusCode = 0;
    MethodChannel.Result result;
    private static final String CHANNEL = "pioneers.flutter.dev/print";
    ElectricityKhalesLib electricityKhalesLib;
    ElectricityKhalesLibVeri electricityKhalesLibVeri;

    @Override
    public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        super.configureFlutterEngine(flutterEngine);
        electricityKhalesLib = new ElectricityKhalesLib(this);
        electricityKhalesLibVeri = new ElectricityKhalesLibVeri(this);

        new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), CHANNEL)
                .setMethodCallHandler(
                        (call, result) -> {
                            this.result=result;
                            if (call.method.contains("readElectricity")) {//call when press read
                                handleElecLib = new HandleElecLib();
                                if (call.method.contains("Verifone")) {
                                    electricityKhalesLibVeri.navigate2_ELEC_WATER_LIB(MainActivity.this, READ_ELEC_CARD_CMD);

                                } else if (call.method.contains("PAX") || call.method.contains("qcom")) {
                                    electricityKhalesLib.inquiryEfinanceMagneticCard();

                                }
//                                Toast.makeText(MainActivity.this, electricity(), Toast.LENGTH_SHORT).show();
//                                Map<String, Object> map = new HashMap<>();
//                                map.put("statusCode", handleElecLib.statusCode);
//                                map.put("cardId", handleElecLib.cardId);
//                                map.put("cardData", handleElecLib.cardData);
//                                map.put("message", handleElecLib.message);
//                                result.success(map);

                            } else if (call.method.contains("writeElectricity")) {
                                ArrayList<String> list = (ArrayList<String>) call.arguments;
                                String charge = list.get(0);
                                String cardId = list.get(1);
                                String cardData = list.get(2);
                                Log.d("writeElectricity", charge + cardId + cardData);
                                if (call.method.contains("Verifone")) {
                                    CurrentData.getInstance().setUnifiedCardcharge(charge);
                                    electricityKhalesLibVeri.navigate2_ELEC_WATER_LIB(MainActivity.this, WRITE_ELEC_CARD_CMD);


                                } else if (call.method.contains("PAX") || call.method.contains("qcom")) {
                                    electricityKhalesLib.writeEfinanceMagneticCardCharge(cardId, charge);

                                }

//                                Map<String, Object> map = new HashMap<>();
//                                map.put("statusCode", returnedStatusCode);
//                                result.success(map);
                            } else {

                                // This method is invoked on the main thread.
                                if (call.method.contains("print")) {
                                    String type = "";
                                    if (call.method.contains("Verifone")) {
                                        type = "";
                                        startUpdatePrintApp(MainActivity.this, "Print", (ArrayList<String>) call.arguments, "Amwal", type);
                                    } else if (call.method.contains("MobiWire")) {
                                        type = "mobiWire";
                                        startUpdatePrintApp(MainActivity.this, "Print", (ArrayList<String>) call.arguments, "Amwal", type);

                                    } else if (call.method.contains("PAX") || call.method.contains("qcom")) {
                                        type = "pax";
                                        startUpdatePrintApp(MainActivity.this, "Print", (ArrayList<String>) call.arguments, "Amwal", type);

                                    } else {

                                        Toast.makeText(MainActivity.this, "غير متاح الطباعة ", Toast.LENGTH_SHORT).show();

                                    }

                                } else {

                                    result.notImplemented();
                                }
                            }
                        }
                );

    }

    public static void startUpdatePrintApp(@NonNull Activity activity, String flagType, ArrayList<String> list, String appName, String posType) {
        Intent launchIntent = activity.getPackageManager().getLaunchIntentForPackage("com.pioneers.updateprintverifone");
//        Intent launchIntent = activity.getPackageManager().getLaunchIntentForPackage("com.updateprintersky");

        if (launchIntent != null) {
            launchIntent.putExtra("Domain", "");
            launchIntent.putExtra("FlagType", flagType);
            launchIntent.putExtra("ListData", list);
            launchIntent.putExtra("AppName", appName);
            launchIntent.putExtra("posType", posType);
//            launchIntent.putExtra("AppLogo", b);
            if (!flagType.isEmpty()) {
                activity.startActivity(launchIntent);//null pointer check in case package name was not found
            }
        } else {
            Toast.makeText(activity, "تأكد من وجود التطبيق المرفق ", Toast.LENGTH_SHORT).show();
        }
    }



    @Override
    public void afterReadSuccessEleCard(String cardID, String cardData) {
//after read success

        handleElecLib.setStatusCode(200);
        handleElecLib.setCardId(cardID);
        handleElecLib.setCardData(cardData);
        Map<String, Object> map = new HashMap<>();
        map.put("statusCode", handleElecLib.statusCode);
        map.put("cardId", handleElecLib.cardId);
        map.put("cardData", handleElecLib.cardData);
        map.put("message", handleElecLib.message);
        result.success(map);
    }

    @Override
    public void afterReadFailEleCard(String msg) {
        String message = "";
        switch (msg) {
            case "No Existing Card - Error Code: 299":
                message = "الكارت غير موجود";
                break;
            case "charge_exist":
                message = "يوجد شحنة بالكارت , من فضلك ادخل الكارت بالعداد و أعد المحاولة"
                ;
                break;
            case "serial_not_exist":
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
    public void afterWriteFailEleCard() {
        returnedStatusCode = -1;
        Map<String, Object> map = new HashMap<>();
        map.put("statusCode", returnedStatusCode);
        result.success(map);
    }

    @Override
    public void powerOffEleCard(int res_power) {

    }
}
