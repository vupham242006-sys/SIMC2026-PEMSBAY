# Changelog — review fixes applied

## Đã sửa trong phiên làm việc này (dựa trên Cac_diem_can_sua.docx)
1. 5-seed run + Diebold-Mariano test + block bootstrap (day-level) cho PICP
   - script: src/significance.py, kết quả: artifacts/significance_h3.csv,
     artifacts/dm_test_h3.txt, artifacts/bootstrap_picp_h3.csv
   - đưa vào main.tex: Kết luận (Sect. 5)
2. Thí nghiệm 15 nhóm (giờ x tầng tắc cảm biến) cho trục không gian
   - script: src/regime15.py (đã sửa lỗi dtype sensor_id khiến lần chạy đầu sai),
     kết quả: artifacts/persensor_15group_h3.csv
   - đưa vào main.tex: Sect. 4.3 (Regime-Conditioned Calibration) — báo cáo trung thực:
     sửa được thiên lệch trung bình theo tầng (0.867->0.898, 0.928->0.900) nhưng KHÔNG
     thu hẹp được std hay trường hợp tệ nhất (0.428->0.356)
3. Validation split + 20-config hyperparameter random search
   - script: src/hparam_search.py, kết quả: artifacts/hparam_search_h3.csv,
     artifacts/hparam_best_h3.txt
   - đưa vào main.tex: Sect. 3.5 (Experimental Setup)
4. Vị trí Hình 2 (fig:pipeline) và gạch nối "spatio-temporal" — đã kiểm tra bằng cách
   render main.pdf, không có vấn đề gì, không cần sửa code/text.

## Các điểm khác trong Cac_diem_can_sua.docx — xác nhận đã được sửa từ bản
SIMC2026_PEMSBAY_updated.zip (trước khi làm việc này), không cần đổi thêm:
- sensor_mean leakage (train-only mean, comment "no leakage" trong 7 file)
- Nhãn bộ phân loại sửa thành onset (không còn persistence label)
- 3 baseline bắt buộc cho bộ phân loại + 5 model bổ sung cho bộ dự báo
  (LightGBM, NGBoost, Quantile Regression Forest, Quantile Regression XGBoost)
- AUPRC vs ROC-AUC trong caption Hình 4; "44 hour window" thay "five days"
- Table 1/4/5 làm tròn 3 chữ số; Table 3 caption nói rõ khác split, bỏ AGCRN/STGCN
- Interval Score + coverage theo cảm biến đã báo cáo đầy đủ, không còn câu tự khen
  "trung thực"/"exact"
- Số liệu 2.5 triệu / six months / deviation 0.003 đã sửa đúng
- METR-LA 18% row loss đã công bố
- refs.bib: 41/41 mục được trích dẫn
- Hàm gán nhóm dùng đúng biến tgt_hour (giờ đích, không phải giờ phát)
- Table caption "(60 min)" + tabcolsep 5pt cho bảng tràn lề
- Không còn nhãn mục (\label) treo không có \subsection thật; không còn mục
  Discussion trùng lặp với Conclusion
