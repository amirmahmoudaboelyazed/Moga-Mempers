package com.mogapayment.FawryServices;

import static com.example.iskrawater.UtilitiesStatus.SUCCESSFUL;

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
import java.util.function.Consumer;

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

    static int currentState = 0;
    int serviceType;
    private Context fawryContext;
    Operations operations;
    private Activity activity;

    public FawryServices(Context context, int serviceType) {
        this.serviceType = serviceType;
        this.currentState = serviceType;
        Log.e(TAG, "fawry service constructor currentState " + currentState);

        this.fawryContext = context;
        this.activity = (Activity) context;
        this.operations = (Operations) context;

        if (serviceType != 5) {
            initializeFawryUtilities(serviceType);
        }

    }

//    public void initializeAppVerifone() {
//        Intent intent = new Intent();
//        intent.setComponent(new ComponentName("com.seegypt.mogafawryservice", "com.seegypt.mogafawryservice.MogaService"));
//        fawryContext.bindService(intent, serviceConnection, Context.BIND_AUTO_CREATE);
//    }

    public void initializeFawryUtilities(int serviceType) {
        Log.e(TAG, "Inside initializeFawryUtilities: ");
        Log.e(TAG, "Inside serviceType: " + serviceType);
//        try {
//            activity.runOnUiThread(() -> {
        Message message = new Message();

        message.what = serviceType;
        Log.e(TAG, "initializeFawryUtilities: currentState " + currentState);
        message.replyTo = myAppMessenger;
        try {
            if (serviceMessenger != null)
                serviceMessenger.send(message);
            else
                Log.e(TAG, "handleMessageError: " + message);
        } catch (RemoteException e) {
            Log.e(TAG, "FawryUtilitiesRemoteException: " + e.getMessage());
        }

//                countDownLatch.countDown();
//            });
//        }
//        catch (Exception e) {
//            Log.e("VeriFawry Exception : ", "error" + e.getMessage());
//            e.printStackTrace();
//            countDownLatch.countDown();
//
//        }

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
        Log.e(TAG, "Inside readCardMetaData: ");
        Message message = new Message();
        message.what = READ_CARD_CMD;
        currentState = READ_CARD_CMD;
        message.replyTo = myAppMessenger;
        if (serviceMessenger != null) {
            try {
                serviceMessenger.send(message);
            } catch (RemoteException e) {
                throw new RuntimeException(e);
            }
//            handleReadCardResponse(message);
        } else {
            Log.e(TAG, "handleMessage: " + message);
            operations.afterReadFailEleCard("handleMessage: " + message);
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
            if (serviceMessenger != null) {
                serviceMessenger.send(message);
            } else {
                Log.e(TAG, "handleMessageWriteFail: " + message);
            }


        } catch (RemoteException e) {
            Log.e(TAG, "readCardMetaDataWriteException: " + e.getMessage());
        }
    }

    private void handleReadCardResponse(Message msg) {
        Bundle cardData = msg.getData();
        UtilitiesStatus status = getStatusByOrdinal(msg.getData().getInt(Keys.status));
        String libMessage;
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

            operations.afterReadSuccessFawryCard(cardId, clientId, companyId, vendor, metadata == null ? "" : metadata, sectorId, meterId, meterFeedback);
//            operations.afterReadSuccessEleCard(cardId,metadata,companyId);
        } else if (status == UtilitiesStatus.CHARGE_EXIST) {
            operations.afterReadFailEleCard("يوجد شحنة بالكارت" + "\n" + "RESPONSE_CODE : " +
                    status.name() + "\n");

            Log.e(TAG, "handleMessage: " + status.name());

        } else {
            operations.afterReadFailEleCard("حدث خطأ في قراءة الكارت" + "\n" + "RESPONSE_CODE : " +
                    status.name() + "\n");

            Log.e(TAG, "handleMessage: " + status.name());
        }
    }

    public UtilitiesStatus getStatusByOrdinal(int ordinal) {
        return UtilitiesStatus.getEnumByOrdinal(ordinal);
    }

    private void handleWriteCardChargeResponse(String msg) {
//        Bundle cardData = msg.getData();
//        try {
//            UtilitiesStatus status = getStatusByOrdinal(msg.getData().getInt(Keys.status));
//            Log.e(TAG, "handleWriteCardChargeResponse: " + status);
//            if (status == UtilitiesStatus.SUCCESSFUL) {
//                operations.afterWriteSuccessEleCard();
//            } else {
//                operations.afterWriteFailEleCard(-1);
//            }
//        } catch (Exception e) {
//            e.printStackTrace();
//        }

        try {
//            String status = cardData.getString(Keys.status);
            Log.e(TAG, "handleWriteCardChargeResponse: " + msg);
            if (msg.equals("SUCCESSFUL")) {
                operations.afterWriteSuccessEleCard();
            } else {
                operations.afterWriteFailEleCard(-1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

//        try {
//            int status = cardData.getInt(Keys.status);
//            Log.e(TAG, "handleWriteCardChargeResponse: " + status);
//            Log.e(TAG, "UtilitiesStatus.SUCCESSFUL.ordinal(): " + UtilitiesStatus.SUCCESSFUL.ordinal());
//            if (status == UtilitiesStatus.SUCCESSFUL.ordinal()) {
//                operations.afterWriteSuccessEleCard();
//            } else {
//                operations.afterWriteFailEleCard(-1);
//            }
//        }
//        catch (Exception e){
//            e.printStackTrace();
//        }

//        UtilitiesStatus status = getStatusByOrdinal(cardData.getInt(Keys.status));
//        Log.e(TAG, "handleMessage: " + status.name());


    }

    // Handler to handle messages from the service
    private class IncomingHandler extends Handler {
        @Override
        public void handleMessage(Message msg) {

            Log.e(TAG, "handleMessageString: " + msg.toString());
            Log.e(TAG, "handleMessageData: " + msg.getData().toString());
            Bundle data = msg.getData();
            if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.N) {
                msg.getData().keySet().forEach(new Consumer<String>() {
                    @Override
                    public void accept(String s) {
                        if (data.get(s) != null)
                            Log.e(TAG, "key: " + s + " & value:" + data.get(s).toString());
                    }
                });
            }
            Log.e(TAG, "currentState: " + currentState);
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
                    if (msg.getData().getBoolean(Keys.isInitialized)) {
                        Log.e(TAG, "handleMessageisInitialized: " + "Initialized Successful");
                        readCardMetaData();
                    } else
                        Log.e(TAG, "handleMessageisInitialized: " + "Initialized Failure");

                    break;

                }
                case READ_CARD_CMD: {
                    handleReadCardResponse(msg);
                    break;
                }
                case WRITE_CARD_CMD: {
                    String status=data.get(Keys.status).toString();
                    handleWriteCardChargeResponse(status);
                    break;
                }
                default:
                    Log.e(TAG, "handleMessageisInitializedFalse: ");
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
