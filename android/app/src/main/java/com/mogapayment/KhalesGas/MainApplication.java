package com.mogapayment.KhalesGas;

import android.app.Application;
import android.content.Context;

public class MainApplication extends Application {
    Context context = null;

    @Override
    public void onCreate() {
        super.onCreate();
        context = getApplicationContext();

        SunmiP2Application.getSunmiApplicationInstance(context);
    }
}
