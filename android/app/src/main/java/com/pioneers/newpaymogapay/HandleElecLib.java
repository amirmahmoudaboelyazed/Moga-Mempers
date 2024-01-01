package com.pioneers.newpaymogapay;

public class HandleElecLib {
    int statusCode=0;
    String cardId="";
    String cardData="";
    String companyId="";
    String message="";

    public HandleElecLib() {
    }

    public HandleElecLib(int statusCode, String cardId, String cardData, String companyId, String message) {
        this.statusCode = statusCode;
        this.cardId = cardId;
        this.cardData = cardData;
        this.companyId = companyId;
        this.message = message;
    }

    public String getCompanyId() {
        return companyId;
    }

    public void setCompanyId(String companyId) {
        this.companyId = companyId;
    }

    public int getStatusCode() {
        return statusCode;
    }

    public void setStatusCode(int statusCode) {
        this.statusCode = statusCode;
    }

    public String getCardId() {
        return cardId;
    }

    public void setCardId(String cardId) {
        this.cardId = cardId;
    }

    public String getCardData() {
        return cardData;
    }

    public void setCardData(String cardData) {
        this.cardData = cardData;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }
}
