package com.mogapayment.DamenGas;

import android.app.Activity;
import android.content.Context;
import android.util.Log;

import com.electrometer.gas.Electrometer_implementation.CardProperties;
import com.electrometer.gas.Electrometer_implementation.ElectrometerGas;
import com.electrometer.gas.Electrometer_implementation.SewedyElectrometerModel;
import com.mogapayment.KhalesGas.SunmiP2Application;
import com.mogapayment.Operations;
import com.sunmi.pay.hardware.aidlv2.readcard.ReadCardOptV2;

import java.util.concurrent.CountDownLatch;


public class DamenSunmiGasOperations {
    private final String TAG = "DamenSunmiGas**";
    private String companyId;
    private String cardData;
    private Context GasDamenContext;
    private Activity activity;
    private String cardId;
    private final Operations operation;
    private ElectrometerGas electrometerSunmiGas;
    ReadCardOptV2 readCardOptV2 ;
    SewedyElectrometerModel sewedyElectrometerModel;

    public DamenSunmiGasOperations(Context gasDamenContext) {
        GasDamenContext = gasDamenContext;
        operation = (Operations) gasDamenContext;
        activity = (Activity) gasDamenContext;
//        readCardOpt = readCardOptV2;
    }
public void setupSunmiApplication(CountDownLatch countDownLatch){
    readCardOptV2 = SunmiP2Application.getSunmiApplicationInstance(GasDamenContext).readCardOptV2;
    try { activity.runOnUiThread(new Runnable() {
        @Override
        public void run() {

            electrometerSunmiGas = ElectrometerGas.getInstance(GasDamenContext, readCardOptV2);
            countDownLatch.countDown();
        }
    });
    } catch (Exception e) {
        Log.e("SunmiDamen Exception : ", "error" + e.getMessage());
        e.printStackTrace();
        countDownLatch.countDown();

    }
}

    private void initVariables() {

        cardId = "";
        companyId = "";
        cardData = "";

    }
    /**
     * Making the Damen Magentic Card Inquiry
     */
    public void inquirySunmiDamenGas() {
        Log.e("inquiryDamenGas: ", "Inside Inquiry");
        initVariables();
         sewedyElectrometerModel = electrometerSunmiGas.readCardData();
        int code = sewedyElectrometerModel.getStatusCode();
        if (code == 0) {
            CardProperties cardProperties = sewedyElectrometerModel.getCardProperties();
            cardId = cardProperties.getCardId();
            companyId = cardProperties.getCompanyIdentifier();
            cardData = cardProperties.getCardBuffer();
            Log.e("inquiryDamenGas: ", "cardId: " + cardId + " companyId: " + companyId + " cardData: " + cardData);
        } else {
            handleMagneticCardError(sewedyElectrometerModel.getReason());
            return;
        }
        activity.runOnUiThread(new Runnable() {
            @Override
            public void run() {
                Log.e(TAG, "read success  ");

                operation.afterReadSuccessEleCard(cardId, cardData, companyId);
            }
        });


    }
    public void writeDamenSunmiGasCharge(String charge, String returnedCardId) {
        String cardId = "";

        if (returnedCardId != null && returnedCardId.contains("-")) {
            String[] parts = returnedCardId.split("-");
            if (parts.length > 1) {
                cardId = parts[1];
            }
        }
        try{
            sewedyElectrometerModel = ElectrometerGas.getInstance(GasDamenContext, readCardOptV2).writeData(charge, returnedCardId);

            int iRet = sewedyElectrometerModel.getStatusCode();


            Log.d("CARD BASE 64 : ", charge);
            Log.d("CARD Write Status : ", String.valueOf(iRet));

            if (iRet == 000) { // Success To Write Charge
                // clear transaction id from shared pref
                // Print Receipt
                operation.afterWriteSuccessEleCard();
            } else { // Fail to write Charge
                //Start Cancellation
                operation.afterWriteFailEleCard(iRet);
            }
        }catch (Exception e) {
            Log.e("SunmiWrite Exception : ", "error" + e.getMessage());
            e.printStackTrace();


        }


    }


    private void handleMagneticCardError(String message) {
        Log.e("inquiryDamenGas", "handleGasCardError: " + message);
        operation.afterReadFailEleCard(message);
    }





}
