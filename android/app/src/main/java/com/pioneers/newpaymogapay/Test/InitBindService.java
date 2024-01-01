package com.pioneers.newpaymogapay.Test;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.Messenger;

public
class InitBindService {
    Context AppContext;

    public InitBindService(Context context) {
        this.AppContext = context;
    }

    public static Messenger getBoundServiceMessenger() {
        return mBoundServiceMessenger;
    }

    private boolean mServiceConnected = false;
    public static Messenger mBoundServiceMessenger;

    public void bind_ELECT_WATER_Service() {

        ServiceConnection mServiceConnection = new ServiceConnection() {

            @Override
            public void onServiceDisconnected(ComponentName name) {
                mBoundServiceMessenger = null;
                mServiceConnected = false;
            }

            @Override
            public void onServiceConnected(ComponentName name, IBinder service) {
                mBoundServiceMessenger = new Messenger(service);
            }
        };

        //@Override
        //protected void onStart()
        {
            //super.onStart();
            //Intent intent = new Intent(this, BoundService.class);
            ComponentName componentName = new ComponentName("com.example.unified_moga", "com.example.unified_moga.UnifiedService");
            Intent intent = new Intent();
            intent.setComponent(componentName);
            AppContext.startService(intent);
            AppContext.bindService(intent, mServiceConnection, Context.BIND_AUTO_CREATE);
        }

/*       // @Override
        protected void onStop() {
            //super.onStop();
            if (mServiceConnected) {
                AppContext.getContext().unbindService(mServiceConnection);
                mServiceConnected = false;
            }
        }*/

    }
}
