package com.mogapayment.KhalesGas;

import android.content.Context;
import android.util.Log;

import com.electrometer.gas.Electrometer_implementation.CardProperties;
import com.electrometer.gas.Electrometer_implementation.ElectrometerGas;
import com.electrometer.gas.Electrometer_implementation.SewedyElectrometerModel;
import com.mogapayment.Operations;
import com.sunmi.pay.hardware.aidlv2.readcard.ReadCardOptV2;


public class KhalesSunmiGasOperations {
    private String companyId;
    private String cardData;
    private Context KhalesGasContext;
    private String cardId;
    private final Operations operation;
    private ElectrometerGas electrometerSunmiGas;
    ReadCardOptV2 readCardOptV2 = null;
    SewedyElectrometerModel sewedyElectrometerModel;

    public KhalesSunmiGasOperations(Context gasContext) {

        KhalesGasContext = gasContext;
        operation = (Operations) gasContext;
        readCardOptV2 = SunmiP2Application.getSunmiApplicationInstance(KhalesGasContext).readCardOptV2;
        electrometerSunmiGas = ElectrometerGas.getInstance(KhalesGasContext, readCardOptV2);

    }


    private void initVariables() {

        cardId = "";
        companyId = "";
        cardData = "";


    }

    /**
     * Making the Damen Magentic Card Inquiry
     */
    public void inquiryKhalesSunmiGas() {
        Log.e("inquiryKhalesGas: ", "Inside Inquiry");
        initVariables();
        sewedyElectrometerModel = electrometerSunmiGas.readCardData();
        int code = sewedyElectrometerModel.getStatusCode();
        if (code == 0) {
            CardProperties cardProperties = sewedyElectrometerModel.getCardProperties();
            cardId = cardProperties.getCardId();
            companyId = cardProperties.getCompanyIdentifier();
            cardData = cardProperties.getCardBuffer();
            Log.e("inquiryKhalesGas: ", "cardId: " + cardId + " companyId: " + companyId + " cardData: " + cardData);
        } else {
            handleMagneticCardError(sewedyElectrometerModel.getReason());
            return;
        }

        operation.afterReadSuccessEleCard(cardId, cardData, companyId);

    }

    public void writeKhalesSunmiGasCharge(String charge, String returnedCardId) {


        sewedyElectrometerModel = ElectrometerGas.getInstance(KhalesGasContext, readCardOptV2).writeData(charge, returnedCardId);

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
        Log.e("inquiryKhalesGas", "handleGasCardError: " + message);
        operation.afterReadFailEleCard(message);
    }


}
