package com.pioneers.amwalpay;

interface Operations {
    void afterReadSuccessEleCard(String cardID, String cardData);

    void afterReadFailEleCard(String msg);

    void afterWriteSuccessEleCard();

    void afterWriteFailEleCard();

    void powerOffEleCard(int res_power);
}

