# SIMC2026 — PEMS-BAY Traffic Forecasting

Bản tách riêng, độc lập hoàn toàn khỏi project METR-LA gốc — cùng pipeline
phân tích/dự báo/conformal prediction, nhưng chạy trên bộ dữ liệu **PEMS-BAY**
(325 cảm biến, vùng Vịnh San Francisco, 01/2017–06/2017, 5 phút/lần).

Không cần biến môi trường hay file config nào — mọi đường dẫn đã hardcode sẵn.

## Cấu trúc

```
SIMC2026_PEMSBAY_project/
├── data/
│   ├── pems-bay.h5            # ma trận tốc độ (timestamp x sensor)
│   ├── sensor_loc_bay.csv     # toạ độ 325 cảm biến
│   └── distances_bay.csv      # khoảng cách đường bộ giữa các cặp cảm biến
├── src/                        # 17 script phân tích/mô hình/vẽ hình (đã sửa cho PEMS-BAY)
├── run_pipeline.sh             # chạy toàn bộ pipeline bằng 1 lệnh
└── requirements.txt
```

## Chạy

```bash
pip install -r requirements.txt
./run_pipeline.sh
```

Kết quả:
- Artifacts (CSV số liệu): `/home/claude/pemsbay/artifacts/`
- Hình vẽ (PDF + PNG): `/home/claude/pemsbay/figs/`

(Muốn đổi 2 đường dẫn này, sửa trực tiếp trong từng file `src/*.py` — mỗi
file có 1-2 dòng đầu khai báo `DATA`, `OUT`, `FIG`.)

## Khác biệt so với bản METR-LA gốc

- Ngưỡng tắc nghẽn giữ nguyên `CONG = 45 mph` (cùng đơn vị, cùng loại đường cao tốc).
- `plots_maps.py`: không có sẵn file GeoJSON đường viền cao tốc thật cho Bay Area
  (khác với `la_highways.json` của bản LA), nên bản đồ chỉ vẽ theo đồ thị khoảng
  cách cảm biến (`distances_bay.csv`) — không lỗi, chỉ đơn giản hơn về hình ảnh.
- Toàn bộ nhãn/tiêu đề trên biểu đồ và docstring đã cập nhật lại cho đúng PEMS-BAY
  (325 detectors, SF Bay Area) thay vì METR-LA (207 detectors, Los Angeles).

## Lưu ý khi chạy lần đầu

Cần cài đủ `pytables`/`h5py` (đã có trong `requirements.txt`) để đọc file `.h5` —
môi trường của bạn cần có kết nối mạng khi `pip install`.
