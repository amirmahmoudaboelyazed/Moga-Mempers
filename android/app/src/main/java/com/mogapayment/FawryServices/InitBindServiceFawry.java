package com.mogapayment.FawryServices;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.Messenger;
import android.util.Log;

public
class InitBindServiceFawry {
    Context AppContext;

    public InitBindServiceFawry(Context context) {
        this.AppContext = context;
    }

    public static Messenger getBoundServiceMessenger() {
        return mBoundServiceMessenger;
    }

     public static Messenger mBoundServiceMessenger;
    ServiceConnection serviceConnection;
    public void bind_FAWRY_Service() {

        serviceConnection = new ServiceConnection() {
            @Override
            public void onServiceConnected(ComponentName name, IBinder service) {
                mBoundServiceMessenger = new Messenger(service);

//            // Send data to the service
//            sendDataToService("Hello from Client!");
            }

            @Override
            public void onServiceDisconnected(ComponentName name) {
                mBoundServiceMessenger = null;
             }
        };

        //@Override
        //protected void onStart()
        {
            //super.onStart();
            //Intent intent = new Intent(this, BoundService.class);
            Intent intent = new Intent();
            intent.setComponent(new ComponentName("com.seegypt.mogafawryservice", "com.seegypt.mogafawryservice.MogaService"));
            AppContext.bindService(intent, serviceConnection, Context.BIND_AUTO_CREATE);
            Log.e( "bind_FAWRY_Service: ", "Success");


        }



        }
    public void unbind() {

        AppContext.unbindService(serviceConnection);
        Log.e( "unBind_FAWRY_Service: ", "Success");
    }
    }

