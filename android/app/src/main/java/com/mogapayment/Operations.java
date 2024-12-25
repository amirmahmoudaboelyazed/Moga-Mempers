package com.mogapayment;

public interface Operations {
    void afterReadSuccessEleCard(String cardID, String cardData,String companyId);


    void afterReadFailEleCard(String msg);

    void afterWriteSuccessEleCard();

    void afterWriteFailEleCard(int responseCode);

    void powerOffEleCard(int res_power);

    void afterReadSuccessFawryCard(String cardID, String clientId,String companyId,String vendor,String cardData,String sectorId,String meterId,String meterFeedback);
}

