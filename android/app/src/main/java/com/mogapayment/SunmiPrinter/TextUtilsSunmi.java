package com.mogapayment.SunmiPrinter;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;

import androidx.core.content.res.ResourcesCompat;

import com.mogapayment.R;


public class TextUtilsSunmi {
    private final Canvas canvas;
    private final Paint paint;
    private final int TotalWidth = 400;
    private Context context;

    public TextUtilsSunmi(Canvas canvas) {
        this.canvas = canvas;
        paint = new Paint();
        paint.setAntiAlias(true);
        paint.setColor(-16777216);
    }

    public TextUtilsSunmi(Canvas canvas, Context context) {
        this.context = context;
        this.canvas = canvas;
        paint = new Paint();
        paint.setAntiAlias(true);
        paint.setColor(-16777216);
        paint.setTypeface(Typeface.defaultFromStyle(Typeface.NORMAL));
    }
    public void setStaticFont() {
        paint.setTypeface(ResourcesCompat.getFont(context, R.font.noto));

    }
    public void initCanvas(Bitmap src) {

        canvas.drawColor(-1);
        canvas.drawBitmap(src, 0f, 0f, null);
    }

    public void drawTextCenterSunmi(String txtCard, int lineIndex) {
        float width = paint.measureText(txtCard);
        float x_coord = (TotalWidth / 2) - (width / 2);
        canvas.drawText(txtCard, x_coord, lineIndex, paint);
    }

    public void drawTextRight(String txtCard, int lineIndex) {
        float width = paint.measureText(txtCard);
        float x_coord = (TotalWidth) - (width + 20);
        canvas.drawText(txtCard, x_coord, lineIndex, paint);
    }
    public void drawTextBetweenFromOneString(String text, int lineIndex) {
        if (text == null || !text.contains("#")) return;

        // تقسيم النص
        String[] parts = text.split("#");
        String label = parts[0].trim();  // اسم العميل
        String value = parts.length > 1 ? parts[1].trim() : "";

        // عرض label
        float labelWidth = paint.measureText(label);

        // مكان اليمين
        float xRight = TotalWidth - (labelWidth + 20);

        // مكان الشمال
        float xLeft = 20;

        // رسم
        canvas.drawText(label, xRight, lineIndex, paint); // يمين
        canvas.drawText(value, xLeft, lineIndex, paint);  // شمال
    }
    public void setTextSize(int size) {
        paint.setTextSize(size);

    }




    public void drawSunmi(int width, int logo_sunmi) {
        // draw logo
        Bitmap btm = BitmapFactory.decodeResource(context.getResources(), logo_sunmi);
        try {
            int left_space;
            int top_space;
//            if (width < 700) {
//                left_space = 0;
//                top_space = 0;
//            } else {
            left_space = 50;
            top_space = 0;
//            }
            canvas.drawBitmap(btm, left_space, top_space, null);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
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
    public void drawSunmiSky(int width, Bitmap logo) {

//        Bitmap logo = decodeBase64(obj.optString("logo"));
        if (logo != null) {
            logo = getResizedBitmap(logo, 200);
            canvas.drawBitmap(logo, (width - logo.getWidth()) / 2f, 20, paint);
//            y += logo.getHeight() + 30;
        }


        // draw logo
//        Bitmap btm = BitmapFactory.decodeResource(context.getResources(), logo_sunmi);
//        try {
//            int left_space;
//            int top_space;
////            if (width < 700) {
////                left_space = 0;
////                top_space = 0;
////            } else {
//            left_space = 25;
//            top_space = 0;
////            }
//            canvas.drawBitmap(btm, left_space, top_space, null);
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
    }

    public void drawSunmiUrl(Bitmap btm, int top_space) {
        // draw logo
        try {
            int left_space;
            //            if (width < 700) {
//                left_space = 0;
 //            } else {
            left_space = 100;
//                top_space = 0;
//            }
            canvas.drawBitmap(btm, left_space, top_space, null);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}
