package com.mogapayment;

import com.pax.dal.ISys;
import com.pax.dal.entity.ETermInfoKey;

import java.util.Map;

public class PaxService {

    private static PaxService paxService;
    private ISys iSys=null;

    public PaxService() {
        iSys = BasicClass.getDal().getSys();

    }

    public static PaxService getInstance(){
        if (paxService==null){
            paxService=new PaxService();
        }
        return paxService;
    }

    public String getPaxSerial(){
        Map<ETermInfoKey,String> termInfo=iSys.getTermInfo();
        return termInfo.get(ETermInfoKey.SN);
    }
}
