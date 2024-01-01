package com.pioneers.newpaymogapay;

import android.app.Activity;

import java.util.ArrayList;

public class GenericPrint {
    Activity activity;

    ArrayList<ArrayList<String>> list;
    String posType;

    public GenericPrint(Activity activity, ArrayList<ArrayList<String>> list, String posType) {
        this.activity = activity;
        this.list = list;
        this.posType = posType;
    }
}
