package com.mogapayment.FawryServices;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import android.util.Log;

import com.mogapayment.Operations;

import java.util.concurrent.CountDownLatch;

public class FawryServices {
    private static final String TAG = "FawryServices";
    static final int INITIALIZE_ELEC_UTILS = 1;
    static final int INITIALIZE_WATER_UTILS = 2;
    static final int INITIALIZE_GAS_UTILS = 3;
    static final int READ_CARD_CMD = 4;
    static final int WRITE_CARD_CMD = 5;
    static final int FAIL = 6;


    int currentState = 0, serviceType;
    private Context fawryContext;
    Operations operations;
    private Activity activity;

    public FawryServices(Context context, int serviceType) {
        this.serviceType = serviceType;
        this.currentState = serviceType;
        this.fawryContext = context;
        this.activity = (Activity) context;
        this.operations = (Operations) context;


    }

    public void initializeAppVerifone() {
        Intent intent = new Intent();
        intent.setComponent(new ComponentName("com.seegypt.mogafawryservice", "com.seegypt.mogafawryservice.MogaService"));
        fawryContext.bindService(intent, serviceConnection, Context.BIND_AUTO_CREATE);
    }

    private Messenger serviceMessenger = null;
    private boolean isBound = false;

    private final Messenger myAppMessenger = new Messenger(new IncomingHandler());

    // Service connection to manage the connection to the service
    private ServiceConnection serviceConnection = new ServiceConnection() {
        @Override
        public void onServiceConnected(ComponentName name, IBinder service) {
            serviceMessenger = new Messenger(service);
            isBound = true;

//            // Send data to the service
//            sendDataToService("Hello from Client!");
        }

        @Override
        public void onServiceDisconnected(ComponentName name) {
            serviceMessenger = null;
            isBound = false;
        }
    };

    public void closeConnection() {
        if (isBound) {
            fawryContext.unbindService(serviceConnection);
            isBound = false;
        }
    }

    public void initializeFawryUtilities(CountDownLatch countDownLatch) {
        try {
            activity.runOnUiThread(() -> {
                Message message = new Message();

                message.what = serviceType;
                message.replyTo = myAppMessenger;
                try {
                    if (serviceMessenger != null)
                        serviceMessenger.send(message);
                    else
                        Log.e(TAG, "handleMessage: " + message);
                } catch (RemoteException e) {
                    Log.e(TAG, "initializeFawryUtilities: " + e.getMessage());
                }
            });
        } catch (Exception e) {
            Log.e("SunmiDamen Exception : ", "error" + e.getMessage());
            e.printStackTrace();
            countDownLatch.countDown();

        }
    }

    public void readCardMetaData() {
        Message message = new Message();
        message.what = READ_CARD_CMD;
        currentState = READ_CARD_CMD;
        message.replyTo = myAppMessenger;
        try {
            if (serviceMessenger != null)
                serviceMessenger.send(message);
            else
                Log.e(TAG, "handleMessage: " + message);
            operations.afterReadFailEleCard("Confirm On Library Service");

        } catch (RemoteException e) {
            Log.e(TAG, "readCardMetaData: " + e.getMessage());
        }
    }

    public void writeCardCharge(String charge, String cardData) {
        Message message = new Message();
        Bundle bundle = new Bundle();
        bundle.putString(Keys.charge, charge);
        bundle.putString(Keys.metadata, cardData);
        message.setData(bundle);
        message.what = WRITE_CARD_CMD;
        currentState = WRITE_CARD_CMD;
        message.replyTo = myAppMessenger;
        try {
            if (serviceMessenger != null)
                serviceMessenger.send(message);
            else
                Log.e(TAG, "handleMessage: " + message);
        } catch (RemoteException e) {
            Log.e(TAG, "readCardMetaData: " + e.getMessage());
        }
    }

    private void handleReadCardResponse(Message msg) {
        Bundle cardData = msg.getData();
        UtilitiesStatus status = getStatusByOrdinal(msg.getData().getInt(Keys.status));
        if (status == UtilitiesStatus.SUCCESSFUL) {
            String cardId = cardData.getString(Keys.cardId);
            String clientId = cardData.getString(Keys.clientId);
            String companyId = cardData.getString(Keys.companyId);
            String vendor = cardData.getString(Keys.vendor);
            String metadata = cardData.getString(Keys.metadata);
            String sectorId = cardData.getString(Keys.sectorId);
            String meterId = cardData.getString(Keys.meterId);
            String meterFeedback = cardData.getString(Keys.meterFeedback);
            Log.e(TAG, "cardId= " + cardId);
            Log.e(TAG, "clientId= " + clientId);
            Log.e(TAG, "companyId= " + companyId);
            Log.e(TAG, "vendor= " + vendor);
            Log.e(TAG, "metadata= " + metadata);
            Log.e(TAG, "sectorId= " + sectorId);
            Log.e(TAG, "meterId= " + meterId);
            Log.e(TAG, "meterFeedback= " + meterFeedback);
            operations.afterReadSuccessFawryCard(cardId, clientId, companyId, vendor, metadata, sectorId, meterId, meterFeedback);

        } else {
            operations.afterReadFailEleCard("حدث خطأ في قراءة الكارت" + "\n" + "RESPONSE_CODE : " +
                    msg.getData().getString(cardData.getString(Keys.status)) + "\n");

            Log.e(TAG, "handleMessage: " + status.name());

        }
    }

    public UtilitiesStatus getStatusByOrdinal(int ordinal) {
        return UtilitiesStatus.getEnumByOrdinal(ordinal);
    }

    private void handleWriteCardChargeResponse(Message msg) {
        Bundle cardData = msg.getData();
        UtilitiesStatus status = getStatusByOrdinal(cardData.getInt(Keys.status));
        Log.e(TAG, "handleMessage: " + status.name());
        if (status.ordinal() == 0) {
            operations.afterWriteSuccessEleCard();
        } else {
            operations.afterWriteFailEleCard(-1);
        }

    }

    // Handler to handle messages from the service
    private class IncomingHandler extends Handler {
        @Override
        public void handleMessage(Message msg) {

            Log.e(TAG, "handleMessage: " + msg.toString());
            Log.e(TAG, "handleMessage: " + msg.getData().toString());
            // in case of exception occurred
            if (msg.what == FAIL) {
                String failMsg = msg.getData().getString(Keys.failMsg);
                Log.e(TAG, "failMsg: " + failMsg);
                return;
            }

            switch (currentState) {
                case INITIALIZE_ELEC_UTILS:
                case INITIALIZE_WATER_UTILS:
                case INITIALIZE_GAS_UTILS: {
                    if (msg.getData().getBoolean(Keys.isInitialized))
                        Log.e(TAG, "handleMessage: " + "Initialized Successful");
                    else
                        Log.e(TAG, "handleMessage: " + "Initialized Failure");

                    break;

                }
                case READ_CARD_CMD: {
                    handleReadCardResponse(msg);
                    break;
                }
                case WRITE_CARD_CMD: {
                    handleWriteCardChargeResponse(msg);
                    break;
                }
                default:
                    Log.e(TAG, "handleMessage: ");
            }
        }
    }
}
