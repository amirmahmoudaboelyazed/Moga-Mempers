package com.pioneers.newpaymogapay;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import android.util.Log;

import com.pioneers.newpaymogapay.Test.InitBindService;


import java.lang.ref.WeakReference;

public class ElectricityKhalesLibVeri {
    Context context;
    Operations operations;
    static final String FAIL_MESSAGE = "FAIL_MESSAGE";
    private Messenger mActivityMessenger;

    static final String LIBRARY_STATUS = "LIBRARY_STATUS";
    //electricity and water
    static final String READ_ELEC_WATER_CARD_TAG_UnifiedCardID = "READ_ELEC_WATER_CARD_TAG_UnifiedCardID";
    static final String READ_ELEC_WATER_CARD_TAG_UnifiedCardData = "READ_ELEC_WATER_CARD_TAG_UnifiedCardData";
    static final String WRITE_ELEC_WATER_CARD_TAG = "WRITE_ELEC_WATER_CARD_TAG";
    //gas
    static final String READ_GAS_CARD_TAG_UnifiedCardID = "READ_GAS_CARD_TAG_UnifiedCardID";
    static final String READ_GAS_CARD_TAG_UnifiedCardData = "READ_GAS_CARD_TAG_UnifiedCardData";
    static final String WRITE_GAS_CARD_TAG = "WRITE_GAS_CARD_TAG";
    static final String LIBRARY_RESPONSE_CODE = "LIBRARY_RESPONSE_CODE";
    static final int READ_ELEC_CARD_CMD = 1000;
    static final int WRITE_ELEC_CARD_CMD = 2000;
    static final int READ_WATER_CARD_CMD = 3000;
    static final int WRITE_WATER_CARD_CMD = 4000;
    static final int READ_GAS_CARD_CMD = 5000;
    static final int WRITE_GAS_CARD_CMD = 6000;


    public ElectricityKhalesLibVeri(Context c) {
        this.context = c;
        this.operations = (Operations) context;
        this.mActivityMessenger = new Messenger(
                new ActivityHandler(context));
    }

    public void navigate2_ELEC_WATER_LIB(Context context, int SERV_TYPE, String charge) {

        if (InitBindService.getBoundServiceMessenger() == null) {
            CurrentData.getInstance().setELEC_WATER_LIB_Status(0);
            CurrentData.getInstance().setTransFailResultMsg("Confirm On Library Service");
//                navigatorTo(context2);
            operations.afterReadFailEleCard("Confirm On Library Service");
            return;
        }
        try {
            Message msg = Message.obtain(null, SERV_TYPE, 0, 0);
            msg.replyTo = mActivityMessenger;
            if ((SERV_TYPE == WRITE_ELEC_CARD_CMD) || (SERV_TYPE == WRITE_WATER_CARD_CMD)) {
                String CARD_Charge = charge;
                Bundle b2 = new Bundle();
                Log.e("** charge inside Lib", charge);
                b2.putString(WRITE_ELEC_WATER_CARD_TAG, charge);
                msg.setData(b2);
            } else if ((SERV_TYPE == WRITE_GAS_CARD_CMD)) {
                String CARD_Charge = CurrentData.getInstance().getUnifiedCardcharge();
                Bundle b2 = new Bundle();
                b2.putString(WRITE_GAS_CARD_TAG, CARD_Charge);
                msg.setData(b2);
            } else {
                Bundle b2 = new Bundle();
                b2.putString("Dumy", "Dumy_DATA");
                msg.setData(b2);
            }

            Messenger mBoundServiceMessenger = InitBindService.getBoundServiceMessenger();
            mBoundServiceMessenger.send(msg);
        } catch (RemoteException e) {
            e.printStackTrace();
            //  Toast.makeText(context, e.getMessage(), Toast.LENGTH_LONG).show();
        }


    }


    class ActivityHandler extends Handler {
        private final WeakReference<Context> mActivity;

        public ActivityHandler(Context activity) {
            mActivity = new WeakReference<Context>(activity);
        }

        @Override
        public void handleMessage(Message msg) {
            switch (msg.what) {
                case READ_ELEC_CARD_CMD:
                case READ_WATER_CARD_CMD: {
                    String LIB_Status = msg.getData().getString(LIBRARY_STATUS);
                    String RESPONSE_CODE = "RESPONSE_CODE: " + msg.getData().getString(LIBRARY_RESPONSE_CODE);
                    if (LIB_Status.compareTo("PASS") == 0) {
                        Log.e("** ID", msg.getData().getString(READ_ELEC_WATER_CARD_TAG_UnifiedCardID));
                        Log.e("** Data", msg.getData().getString(READ_ELEC_WATER_CARD_TAG_UnifiedCardData));
//                        CurrentData.getInstance().setELEC_WATER_LIB_Status(1);
                        CurrentData.getInstance().setUnifiedCardID(msg.getData().getString(READ_ELEC_WATER_CARD_TAG_UnifiedCardID));
                        CurrentData.getInstance().setUnifiedCardData(msg.getData().getString(READ_ELEC_WATER_CARD_TAG_UnifiedCardData));
                        operations.afterReadSuccessEleCard(msg.getData().getString(READ_ELEC_WATER_CARD_TAG_UnifiedCardID), msg.getData().getString(READ_ELEC_WATER_CARD_TAG_UnifiedCardData),"");
                    } else {
                        operations.afterReadFailEleCard("حدث خطأ في قراءة الكارت"
                                + "\n" + " RESPONSE_CODE : " +
                                msg.getData().getString(LIBRARY_RESPONSE_CODE)
                                + "\n" + ", LIBRARY_STATUS : " +
                                msg.getData().getString(LIBRARY_STATUS)
                                + ", FAIL_MESSAGE : "
                                +msg.getData().getString(FAIL_MESSAGE));
//                        CurrentData.getInstance().setELEC_WATER_LIB_Status(0);
                        CurrentData.getInstance().setTransFailResultMsg(msg.getData().getString(FAIL_MESSAGE));
//                        Toast.makeText(context, "حدث خطأ في قرأة الكارت", Toast.LENGTH_SHORT).show();
//                        Toast.makeText(context, "RESPONSE_CODE:"+RESPONSE_CODE, Toast.LENGTH_SHORT).show();

                    }
                    break;
                }
                case READ_GAS_CARD_CMD: {
                    String LIB_Status = msg.getData().getString(LIBRARY_STATUS);
                    String RESPONSE_CODE = "RESPONSE_CODE: " + msg.getData().getString(LIBRARY_RESPONSE_CODE);
                    if (LIB_Status.compareTo("PASS") == 0) {
                        Log.e("** ID", msg.getData().getString(READ_GAS_CARD_TAG_UnifiedCardID));
                        Log.e("** Data", msg.getData().getString(READ_GAS_CARD_TAG_UnifiedCardData));
//                        CurrentData.getInstance().setELEC_WATER_LIB_Status(1);
                        CurrentData.getInstance().setUnifiedCardID(msg.getData().getString(READ_GAS_CARD_TAG_UnifiedCardID));
                        CurrentData.getInstance().setUnifiedCardData(msg.getData().getString(READ_GAS_CARD_TAG_UnifiedCardData));
                        operations.afterReadSuccessEleCard(msg.getData().getString(READ_GAS_CARD_TAG_UnifiedCardID), msg.getData().getString(READ_GAS_CARD_TAG_UnifiedCardData),"");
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
    }


}
