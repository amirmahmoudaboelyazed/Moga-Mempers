package com.mogapayment.CM;

import android.app.Activity;
import android.content.Intent;

import androidx.activity.result.ActivityResultLauncher;

public class CMUtilities {

    private final Activity activity;
    private final ActivityResultLauncher<Intent> readLauncher;
    private final ActivityResultLauncher<Intent> writeLauncher;

    public CMUtilities(
            Activity activity,
            ActivityResultLauncher<Intent> readLauncher,
            ActivityResultLauncher<Intent> writeLauncher
    ) {
        this.activity = activity;
        this.readLauncher = readLauncher;
        this.writeLauncher = writeLauncher;
    }

    public void openForReading() {
        Intent outIntent = new Intent(AppConstants.NFC_APP_ACTION);
        outIntent.setPackage(AppConstants.NFC_APP_PACKAGE);

        outIntent.putExtra(OperationConstants.OPERATION_KEY,
                OperationConstants.OPERATION_READ);
        outIntent.putExtra(ServiceConstants.SERVICE_TYPE_KEY,
                ServiceConstants.GAS);

        readLauncher.launch(outIntent);
    }

    public void openForWriting(int transactionID, String auth) {
        Intent outIntent = new Intent(AppConstants.NFC_APP_ACTION);
        outIntent.setPackage(AppConstants.NFC_APP_PACKAGE);

        outIntent.putExtra(OperationConstants.OPERATION_KEY,
                OperationConstants.OPERATION_WRITE);
        outIntent.putExtra(WriteConstants.TRANSACTION_ID, transactionID);
        outIntent.putExtra(WriteConstants.AUTH, auth);

        writeLauncher.launch(outIntent);
    }




public final class AppConstants {

        private AppConstants() {
            // prevent instantiation
        }

        public static final String NFC_APP_ACTION =
                "com.emisr.app.action.OPEN_CARD_ACTIVITY";

        public static final String NFC_APP_PACKAGE =
                "com.emisr.app";
    }
    public final class OperationConstants {

        private OperationConstants() {
        }

        public static final String OPERATION_KEY = "operation";
        public static final String OPERATION_READ = "read";
        public static final String OPERATION_WRITE = "write";
    }
    public final class ServiceConstants {

        private ServiceConstants() {
        }

        public static final String SERVICE_TYPE_KEY = "SRV";
        public static final String ELECTRICITY = "elecd";
        public static final String WATER = "h2od";
        public static final String GAS = "gasd";
    }
    public final class WriteConstants {

        private WriteConstants() {
        }

        public static final String TRANSACTION_ID = "transactionID";
        public static final String AUTH = "AUTH";
    }
    public final class ResultConstants {

        private ResultConstants() {
        }

        public static final String READ_CARD_RESULT = "read-card-result";
        public static final String WRITE_CARD_RESULT = "write-result";
    }

}
