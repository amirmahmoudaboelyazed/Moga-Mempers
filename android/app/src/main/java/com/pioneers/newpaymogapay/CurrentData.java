package com.pioneers.newpaymogapay;

public class CurrentData {
    static int WATER_LIB_Status;
    static String TransFailResultMsg;
    static String UnifiedCardcharge;
    static String UnifiedCardID;
    static String UnifiedCardData;

    public static CurrentData getInstance() {
        CurrentData currentData = null;
        if (currentData == null) {
            currentData = new CurrentData();
        }
        return currentData;
    }

    public static void setELEC_WATER_LIB_Status(int status) {
        WATER_LIB_Status = status;
    }

    public static void setTransFailResultMsg(String Msg) {
        TransFailResultMsg = Msg;
    }

    public static String getTransFailResultMsg() {
        return TransFailResultMsg;
    }

    public static void setUnifiedCardcharge(String Charge) {
        UnifiedCardcharge = Charge;
    }

    public static void setUnifiedCardData(String CardData) {
        UnifiedCardcharge = CardData;
    }

    public static void setUnifiedCardID(String CardId) {
        UnifiedCardID = CardId;
    }

    public static String getUnifiedCardcharge() {
        return UnifiedCardcharge;
    }
}
