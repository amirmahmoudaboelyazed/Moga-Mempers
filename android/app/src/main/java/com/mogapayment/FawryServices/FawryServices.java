package com.mogapayment.FawryServices;

import android.app.Activity;
import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import android.util.Log;

import com.mogapayment.Operations;

import java.util.concurrent.CountDownLatch;
import com.mogapayment.FawryServices.InitBindServiceFawry;

public class FawryServices {
    private static final String TAG = "FawryServices";
    static final int INITIALIZE_ELEC_UTILS = 1;
    static final int INITIALIZE_WATER_UTILS = 2;
    static final int INITIALIZE_GAS_UTILS = 3;
    static final int READ_CARD_CMD = 4;
    static final int WRITE_CARD_CMD = 5;
    static final int FAIL = 6;

    private Messenger serviceMessenger = InitBindServiceFawry.getBoundServiceMessenger();

    int currentState , serviceType;
    private Context fawryContext;
    Operations operations;
    private Activity activity;
    public FawryServices(Context context, int serviceType) {
        this.serviceType = serviceType;
        this.fawryContext = context;
        this.activity = (Activity) context;
        this.operations = (Operations) context;


    }

//    public void initializeAppVerifone() {
//        Intent intent = new Intent();
//        intent.setComponent(new ComponentName("com.seegypt.mogafawryservice", "com.seegypt.mogafawryservice.MogaService"));
//        fawryContext.bindService(intent, serviceConnection, Context.BIND_AUTO_CREATE);
//    }

    public void initializeFawryUtilities(CountDownLatch countDownLatch) {
        Log.e(TAG, "Inside initializeFawryUtilities: " );
        Log.e(TAG, "Inside serviceType: " +serviceType);
        try {
            activity.runOnUiThread(() -> {
                Message message = new Message();

                message.what =  serviceType;
                message.replyTo = myAppMessenger;
                try {
                    if (serviceMessenger != null)
                        serviceMessenger.send(message);
                    else
                        Log.e(TAG, "handleMessage: " + message);
                } catch (RemoteException e) {
                    Log.e(TAG, "initializeFawryUtilities: " + e.getMessage());
                }
                countDownLatch.countDown();
            });
        } catch (Exception e) {
            Log.e("VeriFawry Exception : ", "error" + e.getMessage());
            e.printStackTrace();
            countDownLatch.countDown();

        }

    }

    private final Messenger myAppMessenger = new Messenger(new IncomingHandler());

    // Service connection to manage the connection to the service
//    private ServiceConnection serviceConnection = new ServiceConnection() {
//        @Override
//        public void onServiceConnected(ComponentName name, IBinder service) {
//            serviceMessenger = new Messenger(service);
////            isBound = true;
//
////            // Send data to the service
////            sendDataToService("Hello from Client!");
//        }
//
//        @Override
//        public void onServiceDisconnected(ComponentName name) {
//            serviceMessenger = null;
////            isBound = false;
//        }
//    };

//    public void closeConnection() {
//        if (isBound) {
//            fawryContext.unbindService(serviceConnection);
//            isBound = false;
//        }
//    }

    public void readCardMetaData() {
        Log.e(TAG, "Inside readCardMetaData: " );
        Message message = new Message();
        message.what = READ_CARD_CMD;
        currentState = READ_CARD_CMD;
        message.replyTo = myAppMessenger;
        try {
            if (serviceMessenger != null)
                serviceMessenger.send(message);

            else
                Log.e(TAG, "handleMessage: " + message);
            operations.afterReadFailEleCard("handleMessage: " + message);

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
            Log.e(TAG, "metadata= " + metadata);//CardMetadata

            Log.e(TAG, "clientId= " + clientId);//ClientIdentifier

            Log.e(TAG, "companyId= " + companyId);//ElectrictyCompany

            Log.e(TAG, "vendor= " + vendor);//Key1
            Log.e(TAG, "sectorId= " + sectorId);//Key2
            Log.e(TAG, "meterId= " + meterId);//Key3
            Log.e(TAG, "meterFeedback= " + meterFeedback);
            // if(Integer.parseInt(serviceFlag)==2){ send KEEEEYYYY CustomPropertiesItem("WaterCompany", electrictyCompany));
            //                }
            //                else {
            //                    customProperties.add(new CustomPropertiesItem("ElectrictyCompany", electrictyCompany));
            //
            //                }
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
                    if (msg.getData().getBoolean(Keys.isInitialized)){
                        Log.e(TAG, "handleMessage: " + "Initialized Successful");
                        readCardMetaData();
                    } else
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

    private int determineInitializeType() {
        if (serviceType == UtilitiesType.ELECTRICITY.ordinal())
            return INITIALIZE_ELEC_UTILS;
        else if (serviceType == UtilitiesType.WATER.ordinal())
            return INITIALIZE_WATER_UTILS;
        else
            return INITIALIZE_GAS_UTILS;
    }
    //handle data of meter
/*
    private void checkMeterFeedback(String feedback) {
//ESCFBTList
        Log.e("** Feedback", feedback);
        if (feedback.length() < 1024) {
            customProperties.add(new CustomPropertiesItem("ESCFBT01", feedback));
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

                customProperties.add(new CustomPropertiesItem(meterFeedbackKey, chunkData));
            }
        }


    }
*/

}
