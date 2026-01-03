package com.mogapayment.CM;

import com.google.gson.Gson;

public class JsonParserUtil {

    public static CMResponseModel parseJson(String json) {
        try {
            Gson gson = new Gson();
            return gson.fromJson(json, CMResponseModel.class);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
