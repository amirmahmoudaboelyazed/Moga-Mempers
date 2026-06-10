package com.mogapayment.DamenGas;

import android.content.Context;
import android.util.Log;

import com.electrometer.gas_verifonex990.Electrometer_implementation.CardProperties;
import com.electrometer.gas_verifonex990.Electrometer_implementation.ElectrometerVerifoneGas;
import com.electrometer.gas_verifonex990.Electrometer_implementation.SewedyElectrometerModel;
import com.mogapayment.Operations;

public class DamenVerifoneGasOperations {
    private String companyId;
    private String cardData;
    private Context GasDamenContext;
    private String cardId,cardType;
    private final Operations operation;
    private ElectrometerVerifoneGas electrometerVerifoneGas;

    public DamenVerifoneGasOperations(Context gasDamenContext) {
        GasDamenContext = gasDamenContext;
        operation = (Operations) gasDamenContext;
        electrometerVerifoneGas = ElectrometerVerifoneGas.getInstance(GasDamenContext);
    }

    private void initVariables() {

        cardId = "";
        companyId = "";
        cardData = "";
        cardType = "";
    }

    /**
     * Making the Damen Magentic Card Inquiry
     */
    public void inquiryDamenGas() {
        Log.e("inquiryDamenGas: ", "Inside Inquiry");
        initVariables();
        SewedyElectrometerModel sewedyElectrometerModel = electrometerVerifoneGas.readCardData();
        int code = sewedyElectrometerModel.getStatusCode();
        Log.e( "inquiryDamenGas: ", code+"");
        if (code == 0) {
            CardProperties cardProperties = sewedyElectrometerModel.getCardProperties();
            cardId = cardProperties.getCardId();
            companyId = cardProperties.getCompanyIdentifier();
            cardData = cardProperties.getCardBuffer();
            cardType = cardProperties.getCardType() == null
                    ? "UNKNOWN"
                    : cardProperties.getCardType().name();
            Log.e("inquiryDamenGas: ", "cardId: " + cardId + " companyId: " + companyId + " cardData: " + cardData + " cardType: " + cardType);
        } else {
            handleMagneticCardError(sewedyElectrometerModel.getReason());
            return;
        }

        operation.afterReadSuccessEleCard(cardId, cardData, companyId);

    }

    private void handleMagneticCardError(String message) {
        Log.e("inquiryDamenGas", "handleGasCardError: " + message);
        operation.afterReadFailEleCard(message);
    }


    public void writeGasCharge(String charge, String returnedCardId) {
        Log.d("returnedCardId : ", returnedCardId);
        String cardId = "";

        if (returnedCardId != null && returnedCardId.contains("-")) {
            String[] parts = returnedCardId.split("-");
            if (parts.length > 1) {
                cardId = parts[1];
            }
        }
        SewedyElectrometerModel sewedyElectrometerModel = electrometerVerifoneGas.writeData(charge, returnedCardId);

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
}
