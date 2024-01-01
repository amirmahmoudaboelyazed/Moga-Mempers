package com.pioneers.newpaymogapay;

import android.app.Application;
import android.content.Context;

import com.pioneers.newpaymogapay.Test.InitBindService;

public
class BasicClass extends Application {
    private static Context appContext;
    private InitBindService initBindService;

    @Override
    public void onCreate() {
        super.onCreate();
        appContext = getApplicationContext();
        initBindService = new InitBindService(appContext);
        initBindService.bind_ELECT_WATER_Service();
    }


}
