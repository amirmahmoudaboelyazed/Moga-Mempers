package com.mogapayment.KhalesGas;

import android.app.Service;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Build;
import android.os.IBinder;
import android.util.DisplayMetrics;

import com.sunmi.pay.hardware.aidlv2.emv.EMVOptV2;
import com.sunmi.pay.hardware.aidlv2.etc.ETCOptV2;
import com.sunmi.pay.hardware.aidlv2.pinpad.PinPadOptV2;
import com.sunmi.pay.hardware.aidlv2.readcard.ReadCardOptV2;
import com.sunmi.pay.hardware.aidlv2.security.SecurityOptV2;
import com.sunmi.pay.hardware.aidlv2.system.BasicOptV2;
import com.sunmi.pay.hardware.aidlv2.tax.TaxOptV2;
//import com.sunmi.scanner.IScanInterface;

import sunmi.paylib.SunmiPayKernel;

public class SunmiP2Application {
    public static SunmiP2Application app = null;
    private static Context context = null;

    public BasicOptV2 basicOptV2;
    public ReadCardOptV2 readCardOptV2;
    public PinPadOptV2 pinPadOptV2;
    public SecurityOptV2 securityOptV2;
    public EMVOptV2 emvOptV2;
    public TaxOptV2 taxOptV2;
    public ETCOptV2 etcOptV2;
  //  public IScanInterface scanInterface;
    private boolean connectPaySDK;
    public boolean printerInitialized = false;

    private SunmiP2Application() {
        initLocaleLanguage();
        testBindPaySDKService();
        //bindScannerService();
    }

    public static Context getContext() {
        return context;
    }

    public static void setContext(Context context) {
        SunmiP2Application.context = context;
    }

    public static SunmiP2Application getSunmiApplicationInstance(Context context) {
        String manufacturer = Build.MANUFACTURER;
        String model = Build.MODEL;
        /*if (!manufacturer.toLowerCase().equals("sunmi") && !model.toLowerCase().equals("p2-eu")) {
            return null;
        }*/

        if (app == null) {
            SunmiP2Application.context = context;
            app = new SunmiP2Application();
        }

        return app;
    }

    public static void initLocaleLanguage() {
        Resources resources = SunmiP2Application.context.getResources();
        DisplayMetrics dm = resources.getDisplayMetrics();
        Configuration config = resources.getConfiguration();
        resources.updateConfiguration(config, dm);
    }

    public boolean isConnectPaySDK() {
        return connectPaySDK;
    }

    public void testBindPaySDKService() {
        final SunmiPayKernelHelper payKernelHelper = SunmiPayKernelHelper.getInstance();
        payKernelHelper.initPaySDK(SunmiP2Application.context, new SunmiPayKernel.ConnectCallback() {
            @Override
            public void onConnectPaySDK() {
                bindPaySDKService();
            }

            @Override
            public void onDisconnectPaySDK() {
                connectPaySDK = false;
                emvOptV2 = null;
                basicOptV2 = null;
                pinPadOptV2 = null;
                readCardOptV2 = null;
                securityOptV2 = null;
                taxOptV2 = null;
                etcOptV2 = null;
            }
        });
    }

    public void bindPaySDKService() {
        final SunmiPayKernel payKernel = SunmiPayKernel.getInstance();
        payKernel.initPaySDK(SunmiP2Application.context, new SunmiPayKernel.ConnectCallback() {
            @Override
            public void onConnectPaySDK() {
                emvOptV2 = payKernel.mEMVOptV2;
                basicOptV2 = payKernel.mBasicOptV2;
                pinPadOptV2 = payKernel.mPinPadOptV2;
                readCardOptV2 = payKernel.mReadCardOptV2;
                securityOptV2 = payKernel.mSecurityOptV2;
                taxOptV2 = payKernel.mTaxOptV2;
                etcOptV2 = payKernel.mETCOptV2;
                connectPaySDK = true;
            }

            @Override
            public void onDisconnectPaySDK() {
                connectPaySDK = false;
                emvOptV2 = null;
                basicOptV2 = null;
                pinPadOptV2 = null;
                readCardOptV2 = null;
                securityOptV2 = null;
                taxOptV2 = null;
                etcOptV2 = null;
            }
        });
    }

    public void bindScannerService() {
        Intent intent = new Intent();
        intent.setPackage("com.sunmi.scanner");
        intent.setAction("com.sunmi.scanner.IScanInterface");
        SunmiP2Application.context.bindService(intent, new ServiceConnection() {
            @Override
            public void onServiceConnected(ComponentName name, IBinder service) {
             //   scanInterface = IScanInterface.Stub.asInterface(service);
            }

            @Override
            public void onServiceDisconnected(ComponentName name) {
             //   scanInterface = null;
            }
        }, Service.BIND_AUTO_CREATE);
    }

    public void ledStatus(int ledIndex, int ledStatus) {
        try {
            SunmiP2Application.app.basicOptV2.ledStatusOnDevice(ledIndex, ledStatus);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
