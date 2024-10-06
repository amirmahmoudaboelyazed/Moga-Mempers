package com.mogapayment;

import android.content.Context;
import android.util.Log;

import com.efinance.eppclib.cardHandlers.CardResponse;
import com.efinance.eppclib.cardHandlers.PrePaidCard;
//import com.globaltronics.gtliba4.GTElectricityLib;

import java.util.Objects;

public class ElectricityKhalesLib {
    private String vendorCode;
    private String cardData;
    private boolean session = false;

    private String cardId;
    private int responseCodeResult;
    private PrePaidCard prePaidCard;
    private final Operations operation;

    public ElectricityKhalesLib(Operations c) {
        this.operation = (Operations) c;

    }

    private void initVariables() {
        cardId = "";
        vendorCode = "";
        cardData = "";
        prePaidCard = null;

    }

    /**
     * Making the Efinance Magentic Card Inquiry
     */
    public void inquiryEFinanceElectricity() {
        String err = "";
        initVariables();
        try {

            prePaidCard = PrePaidCard.createCardObject();

            if (prePaidCard != null) {
                CardResponse cardResponse = new CardResponse();

                cardResponse = prePaidCard.checkCardExists();

                if (cardResponse.responseCode == 0) {

//                    //region Reading Version
//                    GTElectricityLib gt = new GTElectricityLib();
//                    String version = gt.getLibVersion();
////                    Utils.log("Lib Version : " + version);
//                    Log.d("Efinance", "Lib Version : " + version);
//                    //endregion

                    //region Reading Vendor
                    cardResponse = prePaidCard.getVendorName();
                    vendorCode = cardResponse.responseData;
                    //endregion
                    Log.d("EFinanceSteps", "region Reading Vendor : " + vendorCode);
                    //region Reading Data
                    cardResponse = prePaidCard.readCardDataUnified();
                    cardData = cardResponse.responseData;
                    responseCodeResult = cardResponse.responseCode;
                    Log.d("EFinanceSteps", "region Reading Data : " + cardData);

                    if (responseCodeResult != 0) {
                        System.out.println("responseCodeResult");
                        System.out.println(responseCodeResult);
                        Log.d("Response Code", "region Reading Data : " + responseCodeResult);
                        if (responseCodeResult == 200) {
                            //charge exist
                            err = "charge_exist";
                        } else if (responseCodeResult == 18) {
                            //serial not exist
                            err = "serial_not_exist";
                        } else {
                            err = "Vendor : " + vendorCode
                                    + "\nResponse Code : " + responseCodeResult
                                    + "\nMSG : " + cardResponse.responseMessage;


                        }
                        Log.e( "errInquiryElectricity: ",err );
                        handleMagneticCardError("readCardDataUnified: "+err);
                        return;
                    }
                    //endregion

                    //region Reading Card Id
                    cardResponse = prePaidCard.getCardID();
                    cardId = cardResponse.responseData;
                    responseCodeResult = cardResponse.responseCode;
                    Log.d("EFinanceSteps", "region Reading Card Id : " + cardId);
//                    Log.d("Efinance", "CardID Response Code : " + cardResponse.responseCode);
                    if (responseCodeResult != 0) {
                        System.out.println("responseCodeResult");
                        System.out.println(responseCodeResult);
                        Log.d("Response Code", "region Reading Data : " + responseCodeResult);
                        if (responseCodeResult == 200) {
                            //charge exist
                            err = "charge_exist";
                        } else if (responseCodeResult == 18) {
                            //serial not exist
                            err = "serial_not_exist";
                        } else {

                            err = "Vendor : " + vendorCode
                                    + "\nResponse Code : " + responseCodeResult
                                    + "\nMSG : " + cardResponse.responseMessage;
                        }
                        handleMagneticCardError("getCardID: "+err);
                        return;
                    }
                    //endregion
                    //read success
//                    operation.afterReadSuccessEleCard(cardId, cardData);

                } else {
                    //Check Any Errors While Reading Card Data
                    //show error dialog
                    handleMagneticCardError("checkCardExists: "+cardResponse.responseCode + cardResponse.responseMessage);
                    return;
                }

                //Start Inquiry
//                makeElectricityInquiry(cardId, cardData, prePaidCard, cardResponse);
                session = true;
                operation.afterReadSuccessEleCard(cardId, cardData,"");
            } else {
                //show error dialog
                handleMagneticCardError("error createCardObject");

            }

            // result 0 is success another result is failed
        } catch (Exception ex) {
            Log.e("Efinance", "Error Inquiry Magnetic Card => " + ex.getMessage());
            if (Objects.requireNonNull(ex.getMessage()).contains("Constants.ERR_NO_EXISTING_CARD")) {
                handleMagneticCardError("err_no_existing_card");
                //call where card is not existed

            } else {
                handleMagneticCardError("Exception: "+ex.getMessage());
            }

        } finally {
            if (prePaidCard != null && !session) {
//                int res_power = prePaidCard.Powerdowncard();  // must to call finally after write or read fail
//                Log.e("Efinance", "Res Power Inquiry : " + res_power);
//                operation.powerOffEleCard(res_power);
            }
        }
    }

    private void handleMagneticCardError(String message) {
        Log.e("Efinance", "handleMagneticCardError: " + message);
        operation.afterReadFailEleCard(message);
    }

    /**
     * Write Charge From E-finance
     * 0- Charging Arrived and prepared to write it
     * 1- Reading Card Id | Data | vendor
     * 2- Check Any Errors While Reading Card Data -> Cancel Transaction
     * 3- Card Is Changed -> Cancel Transaction
     * 4- Every thing works fine Start Writing The Charge
     * 5- Failed To Write Charge -> Cancel Transaction
     * 6- Catch Any Errors -> Cancel Transaction
     */
    public void writeElectricityCharge(String returnedCardId, String charge) {

//        prgDialog.get().show();

        CardResponse cardResponse = new CardResponse();
        try {
            //prePaidCard = PrePaidCard.createCardObject();

            if (prePaidCard != null) {



                cardResponse = prePaidCard.checkCardExists();

                //Check Any Errors While Reading Card Data
                if (cardResponse.responseCode != 0) {

//                    prgDialog.get().cancel();
                    //show error dialog like : Card is removed
                    operation.afterWriteFailEleCard(cardResponse.responseCode);
                    return;

                } else {
                    cardResponse = prePaidCard.getVendorName();
                    vendorCode = cardResponse.responseData;

                    cardResponse = prePaidCard.readCardDataUnified();
                    cardData = cardResponse.responseData;

                    cardResponse = prePaidCard.getCardID();
                    cardId = cardResponse.responseData;

                    // handle card is changed
                    if (!cardId.equals(returnedCardId)) {

                        // Show error dialog
                        // Start Cancellation
                        //another card has been used
                        operation.afterWriteFailEleCard(cardResponse.responseCode);
                        return;
                    }
                }
                // Every thing works fine Start Writing
                int iRet = prePaidCard.writeCardChargeUnified(charge);

                Log.d("CARD BASE 64 : ", charge);
                Log.d("CARD Write Status : ", String.valueOf(iRet));

                if (iRet == 0) { // Success To Write Charge
                    // clear transaction id from shared pref
                    // Print Receipt
                    operation.afterWriteSuccessEleCard();
                } else { // Fail to write Charge
                    //Start Cancellation
                    operation.afterWriteFailEleCard(cardResponse.responseCode);
                }
                if (prePaidCard != null) {
//                    int res_power = prePaidCard.Powerdowncard();  // must to call finally
////                Utils.log("Res Power Payment : " + res_power);
//                    operation.powerOffEleCard(res_power);
                }
            }

        } catch (Exception ex) {

            // Start Cancellation
            operation.afterWriteFailEleCard(cardResponse.responseCode);
            if (prePaidCard != null) {
//                int res_power = prePaidCard.Powerdowncard();  // must to call finally
////                Utils.log("Res Power Payment : " + res_power);
//                operation.powerOffEleCard(res_power);
            }
        } finally {
            if (prePaidCard != null) {
//                int res_power = prePaidCard.Powerdowncard();  // must to call finally
////                Utils.log("Res Power Payment : " + res_power);
//                operation.powerOffEleCard(res_power);
            }
        }

    }


}
