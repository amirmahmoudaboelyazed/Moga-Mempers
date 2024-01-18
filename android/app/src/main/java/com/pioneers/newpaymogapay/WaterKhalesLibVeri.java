package com.pioneers.newpaymogapay;
import android.util.Log;

//import com.efinance.eppclib.cardHandlers.WPrePaidCard;


import java.util.Objects;

public class WaterKhalesLibVeri {}

//    private String companyId;
//    private String cardData;
//    private boolean session = false;
//
//    private String cardId;
//    private int responseCodeResult;
//    private WPrePaidCard prePaidCard;
//    private final Operations operation;
//
//    public WaterKhalesLibVeri(Operations c) {
//        this.operation = (Operations) c;
//
//    }
//
//    private void initVariables() {
//        cardId = "";
//        companyId = "";
//        cardData = "";
//        prePaidCard = null;
//
//    }
//
//    /**
//     * Making the Efinance Magentic Card Inquiry
//     */
//    public void inquiryEFinanceWater() {
//        String err = "";
//        initVariables();
//        try {
//
//            prePaidCard = WPrePaidCard.WcreateCardObject();
//
//            if (prePaidCard != null) {
//                com.efinance.eppclibwater.cardHandlers.CardResponse cardResponse = new com.efinance.eppclibwater.cardHandlers.CardResponse();
//
//                cardResponse = prePaidCard.WcheckCardExists();
//
//                if (cardResponse.responseCode == 0) {
//
//                    //region Reading Card Id
//                    cardResponse = prePaidCard.WgetCardID();
//                    cardId = cardResponse.responseData;
//                    responseCodeResult = cardResponse.responseCode;
//                    Log.d("EFinanceSteps", "region Reading Card Id : " + cardId);
////                    Log.d("Efinance", "CardID Response Code : " + cardResponse.responseCode);
//                    if (responseCodeResult != 0) {
//                        System.out.println("responseCodeResult");
//                        System.out.println(responseCodeResult);
//                        Log.d("Response Code", "region Reading Data : " + responseCodeResult);
//                        if (responseCodeResult == 200) {
//                            //charge exist
//                            err = "charge_exist";
//                        } else if (responseCodeResult == 18) {
//                            //serial not exist
//                            err = "serial_not_exist";
//                        } else {
//
//                            err = "companyId : " + companyId
//                                    + "\nResponse Code : " + responseCodeResult
//                                    + "\nMSG : " + cardResponse.responseMessage;
//                        }
//                        handleMagneticCardError(err);
//                        return;
//                    }
//                    //endregion
//                    //region Reading Vendor
//                    cardResponse = prePaidCard.WgetCompanyID();
//                    companyId = cardResponse.responseData;
//                    //endregion
//                    Log.d("EFinanceSteps", "region Reading companyId : " + companyId);
//                    //region Reading Data
//                    cardResponse = prePaidCard.WreadCardData();
//                    cardData = cardResponse.responseData;
//                    responseCodeResult = cardResponse.responseCode;
//                    Log.d("EFinanceSteps", "region Reading Data : " + cardData);
//
//                    if (responseCodeResult != 0) {
//                        System.out.println("responseCodeResult");
//                        System.out.println(responseCodeResult);
//                        Log.d("Response Code", "region Reading Data : " + responseCodeResult);
//                        if (responseCodeResult == 200) {
//                            //charge exist
//                            err = "charge_exist";
//                        } else if (responseCodeResult == 18) {
//                            //serial not exist
//                            err = "serial_not_exist";
//                        } else {
//                            err = "companyId : " + companyId
//                                    + "\nResponse Code : " + responseCodeResult
//                                    + "\nMSG : " + cardResponse.responseMessage;
//
//
//                        }
//                        handleMagneticCardError(err);
//                        return;
//                    }
//                    //endregion
//
//
//                    //read success
////                    operation.afterReadSuccessEleCard(cardId, cardData);
//
//                } else {
//                    //Check Any Errors While Reading Card Data
//                    //show error dialog
//                    handleMagneticCardError(cardResponse.responseCode + cardResponse.responseMessage);
//                    return;
//                }
//
//                //Start Inquiry
////                makeElectricityInquiry(cardId, cardData, prePaidCard, cardResponse);
//                session = true;
//                operation.afterReadSuccessEleCard(cardId, cardData,companyId);
//            } else {
//                //show error dialog
//                handleMagneticCardError("error createCardObject");
//
//            }
//
//            // result 0 is success another result is failed
//        } catch (Exception ex) {
//            Log.e("Efinance", "Error Inquiry Water Card => " + ex.getMessage());
//            if (Objects.requireNonNull(ex.getMessage()).contains("Constants.ERR_NO_EXISTING_CARD")) {
//                handleMagneticCardError("err_no_existing_card");
//                //call where card is not existed
//
//            } else {
//                handleMagneticCardError(ex.getMessage());
//            }
//
//        } finally {
//            if (prePaidCard != null && !session) {
////                int res_power = prePaidCard.Powerdowncard();  // must to call finally after write or read fail
////                Log.e("Efinance", "Res Power Inquiry : " + res_power);
////                operation.powerOffEleCard(res_power);
//            }
//        }
//    }
//
//    private void handleMagneticCardError(String message) {
//        Log.e("Efinance", "handleWaterCardError: " + message);
//        operation.afterReadFailEleCard(message);
//    }
//
//    /**
//     * Write Charge From E-finance
//     * 0- Charging Arrived and prepared to write it
//     * 1- Reading Card Id | Data | companyId
//     * 2- Check Any Errors While Reading Card Data -> Cancel Transaction
//     * 3- Card Is Changed -> Cancel Transaction
//     * 4- Every thing works fine Start Writing The Charge
//     * 5- Failed To Write Charge -> Cancel Transaction
//     * 6- Catch Any Errors -> Cancel Transaction
//     */
//    public void writeWaterCharge(String returnedCardId, String charge) {
//
////        prgDialog.get().show();
//
//
//        try {
//            //prePaidCard = PrePaidCard.createCardObject();
//
//            if (prePaidCard != null) {
//
//                CardResponse cardResponse = new CardResponse();
//
//                cardResponse = prePaidCard.WcheckCardExists();
//
//                //Check Any Errors While Reading Card Data
//                if (cardResponse.responseCode != 0) {
//
////                    prgDialog.get().cancel();
//                    //show error dialog like : Card is removed
//                    operation.afterWriteFailEleCard();
//                    return;
//
//                } else {
//                    cardResponse = prePaidCard.WgetCompanyID();
//                    companyId = cardResponse.responseData;
//
//                    cardResponse = prePaidCard.WreadCardData();
//                    cardData = cardResponse.responseData;
//
//                    cardResponse = prePaidCard.WgetCardID();
//                    cardId = cardResponse.responseData;
//
//                    // handle card is changed
//                    if (!cardId.equals(returnedCardId)) {
//
//                        // Show error dialog
//                        // Start Cancellation
//                        //another card has been used
//                        operation.afterWriteFailEleCard();
//                        return;
//                    }
//                }
//                // Every thing works fine Start Writing
//                int iRet = prePaidCard.WwriteCardCharge(charge);
//
//                Log.d("CARD BASE 64 : ", charge);
//                Log.d("CARD Write Status : ", String.valueOf(iRet));
//
//                if (iRet == 0) { // Success To Write Charge
//                    // clear transaction id from shared pref
//                    // Print Receipt
//                    operation.afterWriteSuccessEleCard();
//                } else { // Fail to write Charge
//                    //Start Cancellation
//                    operation.afterWriteFailEleCard();
//                }
//                if (prePaidCard != null) {
////                    int res_power = prePaidCard.Powerdowncard();  // must to call finally
//////                Utils.log("Res Power Payment : " + res_power);
////                    operation.powerOffEleCard(res_power);
//                }
//            }
//
//        } catch (Exception ex) {
//
//            // Start Cancellation
//            operation.afterWriteFailEleCard();
//            if (prePaidCard != null) {
////                int res_power = prePaidCard.Powerdowncard();  // must to call finally
//////                Utils.log("Res Power Payment : " + res_power);
////                operation.powerOffEleCard(res_power);
//            }
//        } finally {
//            if (prePaidCard != null) {
////                int res_power = prePaidCard.Powerdowncard();  // must to call finally
//////                Utils.log("Res Power Payment : " + res_power);
////                operation.powerOffEleCard(res_power);
//            }
//        }
//
//    }
//
//
//}
