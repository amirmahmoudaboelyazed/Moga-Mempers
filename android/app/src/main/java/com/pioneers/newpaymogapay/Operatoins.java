package com.pioneers.newpaymogapay;

interface Operations {
    void afterReadSuccessEleCard(String cardID, String cardData,String companyId);

    void afterReadFailEleCard(String msg);

    void afterWriteSuccessEleCard();

    void afterWriteFailEleCard();

    void powerOffEleCard(int res_power);
}

