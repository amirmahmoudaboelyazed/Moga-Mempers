package com.mogapayment.PaxPrinter;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.os.Build;

import com.mogapayment.R;


public class TextUtils {
    private Canvas canvas;
    private Paint paint;
    private int TotalWidth = 400;
    private Context context;

    public TextUtils(Canvas canvas) {
        this.canvas = canvas;
        paint = new Paint();
        paint.setAntiAlias(true);
        paint.setColor(-16777216);
    }

    public TextUtils(Canvas canvas, Context context) {
        this.context = context;
        this.canvas = canvas;
        paint = new Paint();
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            paint.setTypeface(context.getResources().getFont(R.font.cairo_semi));
        }
        paint.setAntiAlias(true);
        paint.setColor(-16777216);
    }

    public void initCanvas(Bitmap src) {

        canvas.drawColor(-1);
        canvas.drawBitmap(src, 0f, 0f, null);
    }

    public void drawTextCenter(String txtCard, int lineIndex) {
        float width = paint.measureText(txtCard);
        float x_coord = (TotalWidth / 2) - (width / 2) + 90;

        canvas.drawText(txtCard, x_coord, lineIndex, paint);
    }
    public void drawTextCenterA26(String txtCard, int lineIndex) {
        float width = paint.measureText(txtCard);
        float x_coord = (TotalWidth / 2) - (width / 2);
        canvas.drawText(txtCard, x_coord, lineIndex, paint);
    }
    public void drawTextRightA26(String txtCard, int lineIndex) {
        float width = paint.measureText(txtCard);
        float x_coord = (TotalWidth) - (width + 20);
        canvas.drawText(txtCard, x_coord, lineIndex, paint);
    }

    public void drawTextRight(String txtCard, int lineIndex) {
        float width = paint.measureText(txtCard);
        float x_coord = (TotalWidth) - (width - 150);

        canvas.drawText(txtCard, x_coord, lineIndex, paint);
    }

    public void drawTextHeader(String txtCard, int lineIndex) {
        float width = paint.measureText(txtCard);
        float x_coord = (TotalWidth) - (width - 150);

        canvas.drawText(txtCard, x_coord, lineIndex, paint);
    }

    public void drawTextCard(String txtCard, int lineIndex) {
        float width = paint.measureText(txtCard);
        float x_coord = (TotalWidth / 2) - (width / 2) + 70;

        canvas.drawText(txtCard, x_coord, lineIndex, paint);
    }

    public void setTextSize(int size) {
        paint.setTextSize(size);

    }


    public void drawImageUrl(Bitmap btm,int top) {
        // draw logo
         try {
            int left_space;
 //            if (width < 700) {
//                left_space = 40;
//                top_space = -10;
//            } else {
            left_space = 150;
 //            }
            canvas.drawBitmap(btm, left_space, top, null);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void drawImageUrlCiontek(Bitmap btm, int top,int width) {
        // draw logo
        try {
            int left_space;
            if (width < 700) {
                left_space = 130;
            } else {
                left_space = 180;
                   }
            canvas.drawBitmap(btm, left_space, top, null);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void drawImageUrlCiontek(Bitmap btm, int top) {
        // draw logo
        try {
            int left_space,top_space;
            //            if (width < 700) {
//                left_space = 40;
//                top_space = -10;
//            } else {
            left_space = 150;
            //            }
            canvas.drawBitmap(btm, left_space, top, null);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }




}
