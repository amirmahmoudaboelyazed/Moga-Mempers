package com.mogapayment;

public interface Operations {
    void afterReadSuccessEleCard(String cardID, String cardData,String companyId);

    void afterReadFailEleCard(String msg);

    void afterWriteSuccessEleCard();

    void afterWriteFailEleCard(int responseCode);

    void powerOffEleCard(int res_power);
}

