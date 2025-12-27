//package com.mogapayment.FawryServices;
//
//import static android.content.pm.PackageManager.PERMISSION_DENIED;
//
//import android.Manifest;
//import android.app.Activity;
//import android.content.Context;
//import android.util.Log;
//
//import androidx.core.app.ActivityCompat;
//import androidx.core.content.ContextCompat;
//
//import com.fawry.utilities.UtilitiesEntity;
//import com.fawry.utilities.sdk.FawryUtilities;
//import com.fawry.utilities.sdk.OnInitializeUtilitiesServiceCallback;
//import com.fawry.utilities.sdk.UtilitiesType;
//import com.fawry.utilities.vendor.UtilitiesStatus;
//
//import java.util.concurrent.CountDownLatch;
//
//import sunmi.paylib.SunmiPayKernel;
//
//public
//class FawryServiceSunmi {
//
//    private final String TAG = "** UtilitiesDemo";
//    private FawryUtilities fawryUtilities0;
//    private Context context;
//    private Activity activity;
//    private FawryCallable fawryCallable;
//    private final int service_flag;
//
//
//    public FawryServiceSunmi(Context context, int service_flag, FawryCallable fawryCallable) {
//        this.service_flag = service_flag;
//        this.context = context;
//        this.activity = (Activity) context;
//        this.fawryCallable = fawryCallable;
//            bindPaySDKService();
//
//    }
//
//    public void setupFawryUtilities(CountDownLatch countDownLatch) {
////        String license = "TaPBntpDn4kULilKw63toG9j2dciObsoJuX/x4fjw4/J3A+0vnWpOcNvTYY8kTdvsFPBJt1z2rJQpmjuwjBrsbSDjwx+YwbI1bRUE9BjGsWOWmdhad6zV61rKsLBF0FQb89WNVcTfTsCj40RjX3zeo5AQcKcziilA0sgeNPqY3ExgEzRalQ8g9NzeQ1o+b5+9cx3lTc0K8cEUuLSofXDM5Z5ZA/2Vvw79/toY8AstdQ+qvLyD9wLVoLDZSKaIYJtt8HgfvMO53BV0VpQdc7F8odqLEbJIfvt62g1NgKOJir65vO/Cb6eUEvxeFwqXDyxdhScvbaQHhkkBZfEELjEFJP5twxbV+U/EvdSK8XxEJMnFEIMRsLRSefnXrgMEqVo/yMMv2K2sSEVw1EZUYQDaTvDy0Q6KHSn0cppAiUsXzKoIp9XG6+ZF5ZJJEcOg4YiZXiqHiqxnGqnd9JLFkO3fDCzYgGtlgVxRYpiqQ4ASoKopPpLHPfAs3ucmP6ni1FfqapD4JUuvuFJ+ujG0iGqD9SUiQ2ZpgpZn4mKAZ6IdwCKEP7lBMPURlqB20XzHya3U7UIkA2mXw1qd25dyt2VRkHpWs776fs6WTrgDHxuhNzK7wHpjHL7xesvZhoT0yyhOkx/BSdYYpRujdSt+duMKr1gGUiuctfiAaJiodsC5lnA2r0HDKKWaV4o3Ed80b26";
//        String license = "TaPBnnzRvbpgW/atZXO2Yyk03qnAZsUBAo5Ovuy0SfU8Tjtl7ZgPfImec9kWNEIyF1Jg+fXLVds7pO+k7fvWapVAFM3M7zIDfwqijjd+GKI8+8RAX8PiEhXLB2ixi3bQDbw5uO8gT/owTkyQx5CauZ7FqkdQKeICbemKq9FhP2xeSvVwMXQyum1C7eConfFqZAZkOWOwrHNqiUqk9J+EryEpw64GMFZZvAZAu6yVB+kb6piEtWaf1Y1cgREh7N0oq+exPl7K5sQUmeojEAHimCifOeCDm1kFFaa4tvrK3VrR+Mz9xh/GvfiFFuLxCZiHW8vXknoh7fTsthp1+D2lQXv80fhfPTZRyhPh/mnPi3Mv6zECN2w7p/eptLwUb9JQB7qwgg9fcuMeezMcr+mXqtCqih5JoiM/d8jMZls/v/sDjTaXu+VTXGAF7+l8IJ8YjAQG2IfH96nQk8mPKXs0EiXh1XlG7gFSQFUdrlFyW5wkUOKrL8fBp4BlNQPiVlW1Oyo9Tzt/PzUJAHDus0necZh2JGeFyMiuHIJT3YziMJI56NzIg7RQGk5ngQJkEsvKUcUj1qNSwciv9xetFVUhUtMHrRkWmzT5zDlbgLUN2Zpea9u79cm3i+ARkfu07TAWHPH1DInNdHkPVOCwqLhxT7s+0NVSi0jLWughhd+2HByU8BMBEYI4Jl4o3EfaQ5+J";
////        Log.e("** Service ID",service_flag+"");
//        UtilitiesType service_name;
//        if (service_flag == 1) {
//            Log.e("ServiceFlag**", "Fawry ُElectricity Flag : " + service_flag);
//            service_name = UtilitiesType.ELECTRICITY;
//        } else if (service_flag == 2) {
//            Log.e("ServiceFlag**", "Fawry Water Flag : " + service_flag);
//            service_name = UtilitiesType.WATER;
//        } else {
//            Log.e("ServiceFlag**", "Fawry Gas Flag : " + service_flag);
//            service_name = UtilitiesType.GAS;
//        }
//        try {
//            new FawryUtilities.Builder(context, license)
//                    .utilitiesType(service_name)
//                    .build(new OnInitializeUtilitiesServiceCallback() {
//
//                        @Override
//                        public void onUtilitiesServiceInitialized(FawryUtilities fawryUtilities) {
//                            Log.e(TAG, "Fawry Utilities is ready for usage : ");
//                            fawryUtilities0 = fawryUtilities;
//                            countDownLatch.countDown();
//                        }
//
//                        @Override
//                        public void onUtilitiesServiceShutdown() {
//                            Log.e(TAG, "Fawry Utilities shutdown");
////                            Toast.makeText(context, "Fawry Utilities is not for usage : ", Toast.LENGTH_LONG).show();
//                            countDownLatch.countDown();
//                        }
//                    });
//        } catch (Exception e) {
//            Log.e(TAG, e.getMessage());
//            fawryCallable.readFail(e.getMessage());
//
//            e.printStackTrace();
//            countDownLatch.countDown();
//        }
//    }
//
//    public FawryUtilities setupFawryUtilitiesSunmi(CountDownLatch countDownLatch) {
////        String license = "TaPBntpDn4kULilKw63toG9j2dciObsoJuX/x4fjw4/J3A+0vnWpOcNvTYY8kTdvsFPBJt1z2rJQpmjuwjBrsbSDjwx+YwbI1bRUE9BjGsWOWmdhad6zV61rKsLBF0FQb89WNVcTfTsCj40RjX3zeo5AQcKcziilA0sgeNPqY3ExgEzRalQ8g9NzeQ1o+b5+9cx3lTc0K8cEUuLSofXDM5Z5ZA/2Vvw79/toY8AstdQ+qvLyD9wLVoLDZSKaIYJtt8HgfvMO53BV0VpQdc7F8odqLEbJIfvt62g1NgKOJir65vO/Cb6eUEvxeFwqXDyxdhScvbaQHhkkBZfEELjEFJP5twxbV+U/EvdSK8XxEJMnFEIMRsLRSefnXrgMEqVo/yMMv2K2sSEVw1EZUYQDaTvDy0Q6KHSn0cppAiUsXzKoIp9XG6+ZF5ZJJEcOg4YiZXiqHiqxnGqnd9JLFkO3fDCzYgGtlgVxRYpiqQ4ASoKopPpLHPfAs3ucmP6ni1FfqapD4JUuvuFJ+ujG0iGqD9SUiQ2ZpgpZn4mKAZ6IdwCKEP7lBMPURlqB20XzHya3U7UIkA2mXw1qd25dyt2VRkHpWs776fs6WTrgDHxuhNzK7wHpjHL7xesvZhoT0yyhOkx/BSdYYpRujdSt+duMKr1gGUiuctfiAaJiodsC5lnA2r0HDKKWaV4o3Ed80b26";
//        String license = "TaPBnnzRvbpgW/atZXO2Yyk03qnAZsUBAo5Ovuy0SfU8Tjtl7ZgPfImec9kWNEIyF1Jg+fXLVds7pO+k7fvWapVAFM3M7zIDfwqijjd+GKI8+8RAX8PiEhXLB2ixi3bQDbw5uO8gT/owTkyQx5CauZ7FqkdQKeICbemKq9FhP2xeSvVwMXQyum1C7eConfFqZAZkOWOwrHNqiUqk9J+EryEpw64GMFZZvAZAu6yVB+kb6piEtWaf1Y1cgREh7N0oq+exPl7K5sQUmeojEAHimCifOeCDm1kFFaa4tvrK3VrR+Mz9xh/GvfiFFuLxCZiHW8vXknoh7fTsthp1+D2lQXv80fhfPTZRyhPh/mnPi3Mv6zECN2w7p/eptLwUb9JQB7qwgg9fcuMeezMcr+mXqtCqih5JoiM/d8jMZls/v/sDjTaXu+VTXGAF7+l8IJ8YjAQG2IfH96nQk8mPKXs0EiXh1XlG7gFSQFUdrlFyW5wkUOKrL8fBp4BlNQPiVlW1Oyo9Tzt/PzUJAHDus0necZh2JGeFyMiuHIJT3YziMJI56NzIg7RQGk5ngQJkEsvKUcUj1qNSwciv9xetFVUhUtMHrRkWmzT5zDlbgLUN2Zpea9u79cm3i+ARkfu07TAWHPH1DInNdHkPVOCwqLhxT7s+0NVSi0jLWughhd+2HByU8BMBEYI4Jl4o3EfaQ5+J";
////        Log.e("** Service ID",service_flag+"");
//        UtilitiesType service_name;
//        if (service_flag == 1) {
//            Log.e("ServiceFlag**", "Fawry ُElectricity Flag : " + service_flag);
//            service_name = UtilitiesType.ELECTRICITY;
//        } else if (service_flag == 2) {
//            Log.e("ServiceFlag**", "Fawry Water Flag : " + service_flag);
//            service_name = UtilitiesType.WATER;
//        } else {
//            Log.e("ServiceFlag**", "Fawry Gas Flag : " + service_flag);
//            service_name = UtilitiesType.GAS;
//        }
//        try {
//            fawryUtilities0 = new FawryUtilities.Builder(context, license)
//                    .utilitiesType(service_name)
//                    .build();
//            countDownLatch.countDown();
////            if (fawryUtilities0)
////            Toast.makeText(context, "+++++"+fawryUtilities0, Toast.LENGTH_SHORT).show();
//            return fawryUtilities0;
//        } catch (Exception e) {
////            Toast.makeText(context, "+++++"+fawryUtilities0, Toast.LENGTH_SHORT).show();
//
//            countDownLatch.countDown();
//            Log.e(TAG + "1", e.getMessage());
//            fawryCallable.readFail(e.getMessage());
//            e.printStackTrace();
//            return null;
//        }
//    }
//
//    public void verifyPermission() {
//        int permissionCheck = ContextCompat.checkSelfPermission(context,
//                Manifest.permission.READ_PHONE_STATE);
//        if (permissionCheck == PERMISSION_DENIED) {
//            int MY_PERMISSIONS_REQUEST_READ_PHONE_STATE = 0;
//            ActivityCompat.requestPermissions((Activity) context,
//                    new String[]{Manifest.permission.READ_PHONE_STATE},
//                    MY_PERMISSIONS_REQUEST_READ_PHONE_STATE);
//        }
//    }
//
//    public void readCardMetadataSunmi() {
//        try {
//            activity.runOnUiThread(new Runnable() {
//                @Override
//                public void run() {
//                    UtilitiesEntity utilitiesEntity = fawryUtilities0.readCardMetadata();
//                    Log.e(TAG + "2", "fawryUtilities0 :" + utilitiesEntity.vendor());
//                    Log.e(TAG + "3", "readSuccess :");
//
//                    fawryCallable.readSuccess(utilitiesEntity);
//
//                }
//            });
//
//
//        } catch (Exception e) {
//            fawryCallable.readFail(e.getMessage());
//            e.printStackTrace();
//            Log.e("ReadFail", e.getMessage());
//        }
//    }
//
//    public void readCardMetadata() {
//        try {
//            UtilitiesEntity utilitiesEntity = null;
//            for (int i = 0; i < 3; i++) {
//                utilitiesEntity = fawryUtilities0.readCardMetadata();
//                if (utilitiesEntity.status() == UtilitiesStatus.SUCCESSFUL) {
//                    break;
//                }
//            }
//            UtilitiesEntity finalUtilitiesEntity1 = utilitiesEntity;
//            if (utilitiesEntity.status() == UtilitiesStatus.SUCCESSFUL) {
//                activity.runOnUiThread(new Runnable() {
//                    @Override
//                    public void run() {
//
//                        Log.e(TAG + "2", "fawryUtilities0 :" + finalUtilitiesEntity1.vendor());
//                        Log.e(TAG + "3", "readSuccess :");
//
//                        fawryCallable.readSuccess(finalUtilitiesEntity1);
//
//                    }
//                });
//            } else {
//                fawryCallable.readFail(utilitiesEntity.status().name());
//            }
//
//
//        } catch (Exception e) {
//            fawryCallable.readFail(e.getMessage());
//            e.printStackTrace();
//            Log.e("ReadFail", e.getMessage());
//        }
//    }
//
//    public void writeCharge(String chargeValue, String metaData) {
//
//        try {
//            UtilitiesStatus status = this.fawryUtilities0.writeCardCharge(chargeValue, metaData);
//            Log.e(TAG + "4", status.name());
//
//            if (status == UtilitiesStatus.SUCCESSFUL) {
//                fawryCallable.writeSuccess(status);
//
//            } else {
//                fawryCallable.writeFail(status.name());
//            }
//        } catch (Exception e) {
//            Log.e(TAG + "5", e.getMessage(), e);
//            fawryCallable.writeFail(e.getMessage());
//        }
//
//    }
//
//    public interface FawryCallable {
//        void readSuccess(UtilitiesEntity utilitiesEntity);
//
//        void readFail(String e);
//
//        void writeSuccess(UtilitiesStatus status);
//
//        void writeFail(String message);
//
//    }
//
//    public void bindPaySDKService() {
//        final SunmiPayKernel payKernel = SunmiPayKernel.getInstance();
//        payKernel.initPaySDK(context, new SunmiPayKernel.ConnectCallback() {
//            @Override
//            public void onConnectPaySDK() {
//                Log.e(TAG, "read success  :onConnectPaySDK");
//            }
//
//            @Override
//            public void onDisconnectPaySDK() {
//                Log.e(TAG, "read success  :onDisconnectPaySDK");
//            }
//        });
//    }
//}
