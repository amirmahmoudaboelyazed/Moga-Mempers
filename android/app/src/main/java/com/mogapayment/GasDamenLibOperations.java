package com.mogapayment;

import android.content.Context;
import android.util.Log;

import com.electrometer.gas_verifonex990.Electrometer_implementation.CardProperties;
import com.electrometer.gas_verifonex990.Electrometer_implementation.ElectrometerVerifoneGas;
import com.electrometer.gas_verifonex990.Electrometer_implementation.SewedyElectrometerModel;

public class GasDamenLibOperations {
    private String companyId;
    private String cardData;
    private Context GasDamenContext;
    private boolean session = false;
    private String cardId;
    private int responseCodeResult;
    private final Operations operation;
    private ElectrometerVerifoneGas electrometerGas;

    public GasDamenLibOperations(Context gasDamenContext) {
        GasDamenContext = gasDamenContext;
        operation= (Operations) gasDamenContext;
    }

    private void initVariables() {

        cardId = "";
        companyId = "";
        cardData = "";

    }

    /**
     * Making the Damen Magentic Card Inquiry
     */
    public void inquiryDamenGas() {
        initVariables();
        electrometerGas = ElectrometerVerifoneGas.getInstance(GasDamenContext);
        SewedyElectrometerModel sewedyElectrometerModel = electrometerGas.readCardData();
        if (sewedyElectrometerModel.getStatusCode() == 0) {
            CardProperties cardProperties = sewedyElectrometerModel.getCardProperties();
            cardId = cardProperties.getCardId();
            companyId = cardProperties.getCompanyIdentifier();
            cardData = cardProperties.getCardBuffer();
        } else {
            handleMagneticCardError(sewedyElectrometerModel.getReason());
            return;
        }

        operation.afterReadSuccessEleCard(cardId, cardData, companyId);

    }


    private void handleMagneticCardError(String message) {
        Log.e("Damen", "handleGasCardError: " + message);
        operation.afterReadFailEleCard(message);
    }


    public void writeGasCharge(String returnedCardId, String charge) {


        SewedyElectrometerModel sewedyElectrometerModel;
        sewedyElectrometerModel = electrometerGas.writeData(charge, returnedCardId);

        int iRet = sewedyElectrometerModel.getStatusCode();


        Log.d("CARD BASE 64 : ", charge);
        Log.d("CARD Write Status : ", String.valueOf(iRet));

        if (iRet == 000) { // Success To Write Charge
            // clear transaction id from shared pref
            // Print Receipt
            operation.afterWriteSuccessEleCard();
        } else { // Fail to write Charge
            //Start Cancellation
            operation.afterWriteFailEleCard();
        }
    }
}
