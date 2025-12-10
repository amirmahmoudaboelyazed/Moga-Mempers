//package com.mogapayment;
//
//import android.content.Context;
//import android.util.Log;
//
//import com.electrometer.gas.Electrometer_implementation.ElectrometerGas;
//import com.electrometer.gas_verifonex990.Electrometer_implementation.CardProperties;
//import com.electrometer.gas_verifonex990.Electrometer_implementation.ElectrometerVerifoneGas;
//import com.electrometer.gas_verifonex990.Electrometer_implementation.SewedyElectrometerModel;
//
//
//public class GasKhalesLib {
//    private String companyId;
//    private String cardData;
//    private Context GasDamenContext;
//    private boolean session = false;
////    ReadCardOptV2 readCardOptV2;
//    private String cardId;
//    private int responseCodeResult;
//    // gas intialization
//    private ElectrometerVerifoneGas electrometerGas;
//    public GasKhalesLib(Context context) {
//        this.GasDamenContext =  context;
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
//         electrometerGas = ElectrometerGas.getInstance(GasDamenContext, readCardOptV2);
//        SewedyElectrometerModel sewedyElectrometerModel = electrometerGas.readCardData();
//        if (sewedyElectrometerModel.getStatusCode() == 0) {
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
//
//    private void handleMagneticCardError(String message) {
//        Log.e("Efinance", "handleGasCardError: " + message);
//        operation.afterReadFailEleCard(message);
//    }
//
//
//    public void writeGasCharge(String returnedCardId, String charge) {
//
//        SewedyElectrometerModel sewedyElectrometerModel = ElectrometerGas.getInstance(context, readCardOptV2).writeData(charge, returnedCardId);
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
