package com.mogapayment;

import android.app.Application;
import android.content.Context;

import com.mogapayment.FawryServices.InitBindServiceFawry;
import com.mogapayment.Test.InitBindService;

public
class BasicClass extends Application {
    private static Context appContext;
    private InitBindService initBindService;
    private InitBindServiceFawry initBindServiceFawry;

    @Override
    public void onCreate() {
        super.onCreate();
        appContext = getApplicationContext();
        initBindService = new InitBindService(appContext);
        initBindService.bind_ELECT_WATER_Service();

//        initBindServiceFawry = new InitBindServiceFawry(appContext);
//        initBindServiceFawry.bind_FAWRY_Service();

    }



}
