package com.mogapayment;

import static com.mogapayment.ElectricityKhalesLibVeri.LIBRARY_RESPONSE_CODE;
import static com.mogapayment.ElectricityKhalesLibVeri.LIBRARY_STATUS;
import static com.mogapayment.ElectricityKhalesLibVeri.READ_GAS_CARD_CMD;

import android.content.Context;
import android.os.Handler;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import android.util.Log;

import com.electrometer.gas_verifonex990.Electrometer_implementation.CardProperties;
import com.electrometer.gas_verifonex990.Electrometer_implementation.ElectrometerVerifoneGas;
import com.electrometer.gas_verifonex990.Electrometer_implementation.SewedyElectrometerModel;
import com.mogapayment.Test.InitBindService;

import java.lang.ref.WeakReference;

public class GasDamenLibOperations {
    private String companyId;
    private String cardData;
    private Context GasDamenContext;
    private boolean session = false;
    private String cardId;
    private int responseCodeResult;
    private final Operations operation;
    private ElectrometerVerifoneGas electrometerGas;
    private Messenger mActivityMessenger;

    public GasDamenLibOperations(Context gasDamenContext) {
        GasDamenContext = gasDamenContext;
        operation = (Operations) gasDamenContext;
//        this.mActivityMessenger = new Messenger(
//                new GasDamenLibOperations.ActivityHandler(GasDamenContext));
        electrometerGas = ElectrometerVerifoneGas.getInstance(GasDamenContext);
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
        Log.e( "inquiryDamenGas: ", "Inside Inquiry");
//        if (InitBindService.getBoundServiceMessenger() == null) {
//            CurrentData.getInstance().setELEC_WATER_LIB_Status(0);
//            CurrentData.getInstance().setTransFailResultMsg("Confirm On Library Service");
////                navigatorTo(context2);
//            operation.afterReadFailEleCard("Confirm On Library Service");
//            return;
//        }
        initVariables();
        SewedyElectrometerModel sewedyElectrometerModel = electrometerGas.readCardData();
        int code=sewedyElectrometerModel.getStatusCode();
        if (code == 0) {
            CardProperties cardProperties = sewedyElectrometerModel.getCardProperties();
            cardId = cardProperties.getCardId();
            companyId = cardProperties.getCompanyIdentifier();
            cardData = cardProperties.getCardBuffer();
            Log.e("inquiryDamenGas: ","cardId: "+cardId+" companyId: "+companyId+" cardData: "+cardData );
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


    public void writeGasCharge(String returnedCardId, String charge) {


        SewedyElectrometerModel sewedyElectrometerModel = electrometerGas.writeData(charge, returnedCardId);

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

    /*class ActivityHandler extends Handler {
        private final WeakReference<Context> mActivity;

        public ActivityHandler(Context activity) {
            mActivity = new WeakReference<Context>(activity);
        }

        @Override
        public void handleMessage(Message msg) {
            switch (msg.what) {
                case READ_GAS_CARD_CMD: {
                    String LIB_Status = msg.getData().getString(LIBRARY_STATUS);
                    String RESPONSE_CODE = "RESPONSE_CODE: " + msg.getData().getString(LIBRARY_RESPONSE_CODE);
                    if (LIB_Status.compareTo("PASS") == 0) {
                        String READ_GAS_CARD_TAG_UnifiedCardID;
                        Log.e("** ID", msg.getData().getString(READ_GAS_CARD_TAG_UnifiedCardID));
                        Log.e("** Data", msg.getData().getString(READ_GAS_CARD_TAG_UnifiedCardData));
//                        CurrentData.getInstance().setELEC_WATER_LIB_Status(1);
                        CurrentData.getInstance().setUnifiedCardID(msg.getData().getString(READ_GAS_CARD_TAG_UnifiedCardID));
                        CurrentData.getInstance().setUnifiedCardData(msg.getData().getString(READ_GAS_CARD_TAG_UnifiedCardData));
                        operations.afterReadSuccessEleCard(msg.getData().getString(READ_GAS_CARD_TAG_UnifiedCardID), msg.getData().getString(READ_GAS_CARD_TAG_UnifiedCardData), "");
                    } else {
                        operations.afterReadFailEleCard("حدث خطأ في قراءة الكارت" + "\n" + "RESPONSE_CODE : " +
                                msg.getData().getString(LIBRARY_RESPONSE_CODE) + "\n" + "LIBRARY_STATUS : " +
                                msg.getData().getString(LIBRARY_STATUS));
//                        CurrentData.getInstance().setELEC_WATER_LIB_Status(0);
                        CurrentData.getInstance().setTransFailResultMsg(msg.getData().getString(FAIL_MESSAGE));
//                        Toast.makeText(context, "حدث خطأ في قرأة الكارت", Toast.LENGTH_SHORT).show();
//                        Toast.makeText(context, "RESPONSE_CODE:"+RESPONSE_CODE, Toast.LENGTH_SHORT).show();

                    }
                    break;
                }

                case WRITE_ELEC_CARD_CMD:
                case WRITE_WATER_CARD_CMD:
                case WRITE_GAS_CARD_CMD: {
                    String LIB_Status = msg.getData().getString(LIBRARY_STATUS);
                    if (LIB_Status.compareTo("PASS") == 0) {
//                        Toast.makeText(context, "تم الدفع بنجاح", Toast.LENGTH_SHORT).show();
                        CurrentData.getInstance().setELEC_WATER_LIB_Status(1);
                        Log.e("** ID", "تم كتابة الشحنة بنجاح");
                        operations.afterWriteSuccessEleCard();
                    } else {
                        CurrentData.getInstance().setELEC_WATER_LIB_Status(0);
                        CurrentData.getInstance().setTransFailResultMsg(msg.getData().getString(FAIL_MESSAGE));
//                        Toast.makeText(context, "حدث خطأ في كتابة الشحنة", Toast.LENGTH_SHORT).show();
                        operations.afterWriteFailEleCard();
                    }
                    break;
                }


            }


//                navigatorTo(context2);

        }
    }*/
}
