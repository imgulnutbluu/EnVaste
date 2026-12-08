from fastapi import FastAPI, UploadFile, File, HTTPException
from fastapi.responses import JSONResponse
from fastapi.middleware.cors import CORSMiddleware
from ultralytics import YOLO
import cv2
import numpy as np
from pathlib import Path

app = FastAPI(
    title="EnVaste Object Detection API",
    description="API สำหรับตรวจจับและจำแนกประเภทขยะด้วยโมเดล YOLOv8",
    version="1.0"
)
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["GET", "POST"],
    allow_headers=["*"],
)

MODEL_PATH = Path(__file__).resolve().parent / "debris_v2_best.pt"
if not MODEL_PATH.is_file():
    raise FileNotFoundError(f"ไม่พบไฟล์โมเดล: {MODEL_PATH}")

model = YOLO(str(MODEL_PATH))
print(f"โหลดโมเดลสำเร็จจาก: {MODEL_PATH}")

@app.get("/")
def home():
    return {"message": "EnVaste AI API is running successfully!"}

@app.post("/predict/")
async def predict_waste(file: UploadFile = File(...), conf: float = 0.4):
    """
    Endpoint สำหรับอัปโหลดรูปภาพและให้ AI ทำนายประเภทขยะ
    - file: ไฟล์รูปภาพ (jpg, png, jpeg)
    - conf: ค่าความมั่นใจขั้นต่ำ (Confidence Threshold) ค่าเริ่มต้น 0.4
    """
    # 1. ตรวจสอบนามสกุลไฟล์
    filename = file.filename or ""
    if not filename.lower().endswith((".jpg", ".jpeg", ".png")):
        raise HTTPException(status_code=400, detail="รองรับเฉพาะไฟล์รูปภาพนามสกุล .jpg, .jpeg และ .png เท่านั้น")

    try:
        # 2. อ่านข้อมูลไฟล์ภาพที่อัปโหลดเข้ามา
        image_bytes = await file.read()
        nparr = np.frombuffer(image_bytes, np.uint8)
        img = cv2.imdecode(nparr, cv2.IMREAD_COLOR)

        if img is None:
            raise HTTPException(status_code=400, detail="ไม่สามารถอ่านไฟล์รูปภาพได้ ไฟล์อาจเสียหาย")

        # 3. ให้โมเดลรันทำนายภาพ (Inference)
        results = model(img, conf=conf)

        # 4. แปลงผลลัพธ์ Bounding Boxes และ Classes ให้อยู่ในรูป JSON
        detected_objects = []
        for r in results:
            boxes = r.boxes
            for box in boxes:
                cls_id = int(box.cls[0])
                confidence = float(box.conf[0])
                class_name = model.names[cls_id]
                xyxy = box.xyxy[0].tolist()  # พิกัด [xmin, ymin, xmax, ymax]

                detected_objects.append({
                    "class_name": class_name,
                    "confidence": round(confidence, 4),
                    "bbox": {
                        "xmin": round(xyxy[0], 2),
                        "ymin": round(xyxy[1], 2),
                        "xmax": round(xyxy[2], 2),
                        "ymax": round(xyxy[3], 2)
                    }
                })

        return JSONResponse(content={
            "success": True,
            "filename": filename,
            "total_detected": len(detected_objects),
            "detections": detected_objects
        })

    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"เกิดข้อผิดพลาดภายในเซิร์ฟเวอร์: {str(e)}") from e


if __name__ == "__main__":
    import uvicorn

    uvicorn.run(app, host="0.0.0.0", port=8000)