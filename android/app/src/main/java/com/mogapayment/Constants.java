package com.mogapayment;

public class Constants {

    static final String Khales = "KHALES";
    static final String Damen = "DAMEN";
    static final String Fawry = "FAWRY";
    static final String CM = "CM";

    // Cash Masr
    static final String NFC_APP_ACTION = "com.emisr.app.action.OPEN_CARD_ACTIVITY";
    static final String NFC_APP_PACKAGE = "com.emisr.app";
    //OperationConstants
    static final String OPERATION_KEY = "operation";
    static final String OPERATION_READ = "read";
    static final String OPERATION_WRITE = "write";
    static final int OPERATION_READ_REQUEST_CODE = 1111;
    static final int OPERATION_WRITE_REQUEST_CODE = 11111;
    static final int OPERATION_PRINT_REQUEST_CODE = 111111;
    //ServiceConstants
    static final String SERVICE_TYPE_KEY = "SRV";
    static final String ELECTRICITY = "elecd";
    static final String WATER = "h2od";
    static final String GAS = "gasd";
    //WriteConstants
    static final String TRANSACTION_ID = "transactionID";
    static final String AUTH = "AUTH";
    static final String AUTH_VALUE = "QVBJXzEwMDA3";
    //ResultConstants
    static final String READ_CARD_RESULT = "read-card-result";
    static final String WRITE_CARD_RESULT = "write-result";

    //PrintConstants
    static final String PRINT_INVOICE_ACTION = "com.emisr.app.action.PRINT_INVOICE";
    static final String PRINT_BODY = "base64Json";


}
