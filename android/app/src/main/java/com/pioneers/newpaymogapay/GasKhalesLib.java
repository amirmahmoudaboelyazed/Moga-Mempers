//package com.pioneers.newpaymogapay;
//
//import android.content.Context;
//import android.util.Log;
//
//import com.efinance.eppclibwater.cardHandlers.WPrePaidCard;
//import com.electrometer.gas.Electrometer_implementation.CardProperties;
//import com.electrometer.gas.Electrometer_implementation.ElectrometerGas;
//import com.electrometer.gas.Electrometer_implementation.SewedyElectrometerModel;
//import com.electrometer.gas.pax_handheld.PaxElectrometerGas;
//import com.sunmi.pay.hardware.aidlv2.readcard.ReadCardOptV2;
//
//
//public class GasKhalesLib {
//    private String companyId;
//    private String cardData;
//    private Context context;
//    private boolean session = false;
//    ReadCardOptV2 readCardOptV2;
//    private String cardId;
//    private int responseCodeResult;
//    private final Operations operation;
//    PaxElectrometerGas paxElectrometerGas;
//
//    public GasKhalesLib(Operations c) {
//        this.operation = (Operations) c;
//
//    }
//
//    private void initVariables() {
//
//        cardId = "";
//        companyId = "";
//        cardData = "";
//
//    }
//
//    /**
//     * Making the Efinance Magentic Card Inquiry
//     */
//    public void inquiryEFinanceGas() {
//         initVariables();
//        readCardOptV2 = SunmiP2Application.GetSunmiApplicationInstance(context).readCardOptV2;
//        ElectrometerGas electrometerGas = ElectrometerGas.getInstance(context, readCardOptV2);
//        SewedyElectrometerModel sewedyElectrometerModel = electrometerGas.readCardData();
//        if (sewedyElectrometerModel.getStatusCode() == 000) {
//            CardProperties cardProperties = sewedyElectrometerModel.getCardProperties();
//            cardId = cardProperties.getCardId();
//            companyId = cardProperties.getCompanyIdentifier();
//            cardData = cardProperties.getCardBuffer();
//        } else {
//            handleMagneticCardError(sewedyElectrometerModel.getReason());
//            return;
//        }
//        //Start Inquiry
////                makeElectricityInquiry(cardId, cardData, prePaidCard, cardResponse);
//        session = true;
//        operation.afterReadSuccessEleCard(cardId, cardData, companyId);
//
//    }
//
//    private void handleMagneticCardError(String message) {
//        Log.e("Efinance", "handleGasCardError: " + message);
//        operation.afterReadFailEleCard(message);
//    }
//
//
//    public void writeGasCharge(String returnedCardId, String charge) {
//
//        SewedyElectrometerModel sewedyElectrometerModel = ElectrometerGas.getInstance(context, readCardOptV2).writeData("", "");
//
//
//        int iRet = sewedyElectrometerModel.getStatusCode();
//
//
//        Log.d("CARD BASE 64 : ", charge);
//        Log.d("CARD Write Status : ", String.valueOf(iRet));
//
//        if (iRet == 000) { // Success To Write Charge
//            // clear transaction id from shared pref
//            // Print Receipt
//            operation.afterWriteSuccessEleCard();
//        } else { // Fail to write Charge
//            //Start Cancellation
//            operation.afterWriteFailEleCard();
//        }
//    }
//
//
//}
