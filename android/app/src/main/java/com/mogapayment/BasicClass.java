package com.mogapayment;

import android.app.Application;
import android.content.Context;

import com.mogapayment.FawryServices.InitBindServiceFawry;
import com.mogapayment.Test.InitBindService;
import com.pax.dal.IDAL;
import com.pax.neptunelite.api.NeptuneLiteUser;

public
class BasicClass extends Application {

    private static IDAL idal;
    private static Context appContext;
    private InitBindService initBindService;
    private InitBindServiceFawry initBindServiceFawry;

    @Override
    public void onCreate() {
        super.onCreate();
        appContext = getApplicationContext();
        idal=getDal();
        initBindService = new InitBindService(appContext);
        initBindService.bind_ELECT_WATER_Service();

    }

    public static IDAL getDal() {
        if (idal==null){
            try {
                long start=System.currentTimeMillis();
                idal= NeptuneLiteUser.getInstance().getDal(appContext);
            }catch (Exception e){
                e.printStackTrace();
            }
        }
        return idal;
    }
}
