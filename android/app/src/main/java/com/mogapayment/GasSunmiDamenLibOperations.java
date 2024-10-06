package com.mogapayment;

import android.content.Context;
import android.os.Messenger;
import android.util.Log;

import com.electrometer.gas.Electrometer_implementation.CardProperties;
import com.electrometer.gas.Electrometer_implementation.ElectrometerGas;
import com.electrometer.gas.Electrometer_implementation.SewedyElectrometerModel;


public class GasSunmiDamenLibOperations {
    private String companyId;
    private String cardData;
    private Context GasDamenContext;
    private boolean session = false;
    private String cardId;
    private int responseCodeResult;
    private final Operations operation;
    private ElectrometerGas electrometerSunmiGas;
    private Messenger mActivityMessenger;

    public GasSunmiDamenLibOperations(Context gasDamenContext) {
        GasDamenContext = gasDamenContext;
        operation = (Operations) gasDamenContext;
//        this.mActivityMessenger = new Messenger(
//                new GasDamenLibOperations.ActivityHandler(GasDamenContext));
        electrometerSunmiGas = ElectrometerGas.getInstance(GasDamenContext,null);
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
        SewedyElectrometerModel sewedyElectrometerModel = electrometerSunmiGas.readCardData();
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

        operation.afterReadSuccessEleCard(cardId, cardData, companyId);

    }
    public void writeSunmiGasCharge(String charge,String returnedCardId) {


        SewedyElectrometerModel sewedyElectrometerModel = electrometerSunmiGas.writeData(charge, returnedCardId);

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
    }


    private void handleMagneticCardError(String message) {
        Log.e("inquiryDamenGas", "handleGasCardError: " + message);
        operation.afterReadFailEleCard(message);
    }





}
