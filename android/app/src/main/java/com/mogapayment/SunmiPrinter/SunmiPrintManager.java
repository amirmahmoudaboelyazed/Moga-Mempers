package com.mogapayment.SunmiPrinter;

import android.content.Context;
import android.graphics.*;
import android.util.Base64;
import android.util.Log;

import com.mogapayment.R;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.Map;

public class SunmiPrintManager  {

    private final Context context;

    public SunmiPrintManager(Context context) {
        this.context = context;
    }

    // =========================
    // INIT
    // =========================
    public void init() {
        SunmiPrintHelper.getInstance().initSunmiPrinterService(context);
    }

    // =========================
    // ENTRY POINT
    // =========================
    public void printFromJson(Map<String, Object> json, PrintCallback callback) {

        try {
            JSONObject obj = new JSONObject(json);
            printSingle(obj, callback);
        } catch (Exception e) {
            callback.onError(e.getMessage());
        }
    }

    // =========================
    // SINGLE PRINT
    // =========================
    private void printSingle(JSONObject data, PrintCallback callback) {

        try {

            Bitmap bitmap = buildBitmap(data);

            if (bitmap == null) {
                callback.onError("Bitmap is null");
                return;
            }

            Bitmap gray = convertGreyImg(bitmap);

            SunmiPrintHelper.getInstance().printBitmap(gray, 1);
            SunmiPrintHelper.getInstance().feedPaper();

            int status = SunmiPrintHelper.getInstance().updatePrinterStatus();

            if (status == 4) {
                callback.onOutOfPaper(0);
                return;
            }

            callback.onSuccess(0);
//            callback.onDone();

        } catch (Exception e) {
            callback.onError(e.getMessage());
        }
    }

    // =========================
    // BUILD BITMAP FROM JSON
    // =========================
    private Bitmap buildBitmap(JSONObject obj) throws Exception {
        Bitmap src = BitmapFactory.decodeResource(context.getResources(), R.drawable.newimage);

        int finalWidth = src.getWidth() - 90;
        Bitmap bm = Bitmap.createBitmap(finalWidth, 3000, Bitmap.Config.ARGB_8888);

        Canvas canvas = new Canvas(bm);
        TextUtilsSunmi textUtils = new TextUtilsSunmi(canvas, context);
        textUtils.initCanvas(bm);
        textUtils.setStaticFont();

        int startY = 20;
        int maxHeightHeader = 0;

        Paint paint = new Paint();
        paint.setAntiAlias(true);

        // ================= تعديل المقاسات ومسافات الأمان =================

        // 1. زيادة حجم الـ QR إلى 200 وزيادة الترحيل عن الحافة اليمنى لـ 50 بكسل
        int qrSize = 220;
        float qrX = 0;
        Bitmap qrBitmap = null;

        if (obj.has("qr")) {
            String qrValue = obj.optString("qr", "");
            if (!qrValue.isEmpty()) {
                qrBitmap = generateQRCode(qrValue, qrSize, qrSize);
                if (qrBitmap != null) {
                    // ترحيل 50 بكسل لمنع القص تماماً في الطابعات الحرارية
                    qrX = finalWidth - qrBitmap.getWidth() - 50;

                    canvas.drawBitmap(qrBitmap, qrX, startY, paint);
                    maxHeightHeader = qrBitmap.getHeight();
                }
            }
        }

        // 2. زيادة حجم الـ Logo وتعديل مكانه ليقترب من الـ QR
        if (obj.has("logo")) {
            Bitmap logo = decodeBase64(obj.optString("logo"));
            if (logo != null) {
                // تكبير عرض اللوجو إلى 200 ليتناسب مع حجم الـ QR الجديد
                int logoWidth = 200;
                int logoHeight = (logo.getHeight() * logoWidth) / logo.getWidth();
                Bitmap resizedLogo = Bitmap.createScaledBitmap(logo, logoWidth, 190, true);

                // لحل مشكلة "المسافة الكبيرة بينهم":
                // بدلاً من بدء اللوجو من أقصى الشمال (0 أو 20)، سنرحله لليمين قليلاً ليقترب من الـ QR
                // سنجعل المسافة (الفراغ) بين اللوجو والـ QR تساوي 40 بكسل فقط
                int spaceBetween = 50;
                float logoX = qrX - resizedLogo.getWidth() - spaceBetween;

                // حماية احتياطية: إذا كانت الحسبة ستخرج باللوجو خارج الشاشة يساراً
                if (logoX < 30) {
                    logoX = 30; // اتركه عند مسافة أمان مناسبة من اليسار
                }

                canvas.drawBitmap(resizedLogo, logoX, startY, paint);

                maxHeightHeader = Math.max(maxHeightHeader, resizedLogo.getHeight());
            }
        }

        // الـ Body يبدأ بأمان أسفل العناصر الفوقية
        int y = startY + maxHeightHeader;

        // ================= الـ BODY =================
        JSONArray body = obj.getJSONArray("body");
        for (int i = 0; i < body.length(); i++) {
            JSONArray row = body.getJSONArray(i);
            for (int j = 0; j < row.length(); j++) {
                JSONObject item = row.getJSONObject(j);
                String text = item.optString("text", "");
                String dir = item.optString("dir", "center");
                int size = parseSize(item.optString("size", "20"));

                if ("center".equals(dir)) {
                    textUtils.setTextSize(size);
                    textUtils.drawTextCenterSunmi(text, y);
                } else {
                    textUtils.setTextSize(size);
                    textUtils.drawTextRight(text, y);
                }
                y += size + 15;
            }
        }

//        y += 30;
        return Bitmap.createBitmap(bm, 0, 0, finalWidth, Math.min(y, bm.getHeight()));
    }

    // =========================
    // BASE64
    // =========================

    private Bitmap generateQRCode(String text, int width, int height) {
        try {
            com.google.zxing.MultiFormatWriter writer = new com.google.zxing.MultiFormatWriter();
            com.google.zxing.common.BitMatrix bitMatrix = writer.encode(text, com.google.zxing.BarcodeFormat.QR_CODE, width, height);
            int[] pixels = new int[width * height];
            for (int y = 0; y < height; y++) {
                int offset = y * width;
                for (int x = 0; x < width; x++) {
                    pixels[offset + x] = bitMatrix.get(x, y) ? Color.BLACK : Color.WHITE;
                }
            }
            Bitmap bitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
            bitmap.setPixels(pixels, 0, width, 0, 0, width, height);
            return bitmap;
        } catch (Exception e) {
            Log.e("SUNMI", "QR Generation failed: " + e.getMessage());
            return null;
        }
    }

    private Bitmap decodeBase64(String base64) {
        try {
            byte[] decoded = Base64.decode(base64, Base64.DEFAULT);
            return BitmapFactory.decodeByteArray(decoded, 0, decoded.length);
        } catch (Exception e) {
            return null;
        }
    }

    // =========================
    // SIZE SAFE PARSE
    // =========================
    private int parseSize(String size) {
        try {
            return Integer.parseInt(size);
        } catch (Exception e) {
            return 20;
        }
    }

    // =========================
    // RESIZE IMAGE
    // =========================
    public static Bitmap getResizedBitmap(Bitmap image, int maxSize) {

        if (image == null) return null;

        int width = image.getWidth();
        int height = image.getHeight();

        float ratio = (float) width / height;

        if (ratio > 1) {
            width = maxSize;
            height = (int) (width / ratio);
        } else {
            height = maxSize;
            width = (int) (height * ratio);
        }

        return Bitmap.createScaledBitmap(image, width, height, true);
    }

    // =========================
    // GRAYSCALE SAFE
    // =========================
    public static Bitmap convertGreyImg(Bitmap img) {
        if (img == null) {
            return null; // أو throw IllegalArgumentException("img cannot be null")
        }

        int width = img.getWidth();
        int height = img.getHeight();

        int[] pixels = new int[width * height];
        img.getPixels(pixels, 0, width, 0, 0, width, height);

        int m = getM(width, height, pixels);

        for (int i = 0; i < height; i++) {
            for (int j = 0; j < width; j++) {
                int grey = pixels[width * i + j];
                int alpha1 = 0xFF << 24;
                int red = ((grey & 0x00FF0000) >> 16);
                int green = ((grey & 0x0000FF00) >> 8);
                int blue = (grey & 0x000000FF);

                if (red >= m) {
                    red = green = blue = 255;
                } else {
                    red = green = blue = 0;
                }
                grey = alpha1 | (red << 16) | (green << 8) | blue;
                pixels[width * i + j] = grey;
            }
        }

        Bitmap mBitmap = Bitmap.createBitmap(width, height, Bitmap.Config.RGB_565);
        mBitmap.setPixels(pixels, 0, width, 0, 0, width, height);

        return mBitmap;
    }
    private static int getM(int width, int height, int[] pixels) {
        double redSum = 0, greenSum = 0, blueSun = 0;
        double total = width * height;

        for (int i = 0; i < height; i++) {
            for (int j = 0; j < width; j++) {
                int grey = pixels[width * i + j];

                int red = ((grey & 0x00FF0000) >> 16);
                int green = ((grey & 0x0000FF00) >> 8);
                int blue = (grey & 0x000000FF);


                redSum += red;
                greenSum += green;
                blueSun += blue;


            }
        }
        return (int) (redSum / total);
    }

    // =========================
    // CALLBACK
    // =========================
    public interface PrintCallback {
        void onSuccess(int index);
        void onError(String error);
        void onOutOfPaper(int index);
        void onDone();
    }
}