# Changelog — sửa theo file "Cac_diem_can_sua_Paper_PEMSBAY.docx"

## Đã hoàn thành

1. **Số liệu 54 vs 55 sensor không nhất quán** — thống nhất về 55 (nguồn
   `persensor_15group_h3.csv`) tại caption Hình 1 và đoạn đầu §Calibration,
   khớp với đoạn joint 55→46 đã có sẵn.
2. **Bảng so sánh model-family** (Ridge / Random Forest / Gradient Boosting)
   — thêm Table "Model family comparison" dùng số liệu từ `model_compare.csv`,
   thay cho câu văn liệt kê số liệu. Có ghi chú vì sao số GBT ở bảng này khác
   nhẹ so với Table baseline (subsample khác nhau).
3. **Bảng joint 15-group** — thêm Table "Per-sensor coverage... before/after
   congestion tier" thay đoạn văn dày đặc số liệu.
4. **Mục "Data and Code Availability"** — đã thêm trước phần tham khảo.
   ⚠️ **Cần điền link repo thật** vào chỗ `[REPO URL]` trong `main.tex`.
5. Sửa "0.0 percent" → "under 0.1 percent" (số liệu missing data).
6. Làm rõ median (0.05) vs mean (0.06) của congestion rate — không còn mâu
   thuẫn với Table cross-dataset.
7. Thống nhất khoảng cách (gap) với Graph WaveNet: "0.2 to 0.5 mph" xuyên
   suốt bài (mục SOTA + Kết luận + caption Table SOTA).
8. Sửa Abstract: số liệu so với DCRNN "about 0.1 mph at 15 min, 0.2 by 30
   min" cho khớp Table SOTA; rút ngắn abstract còn ~190 từ.
9. Giảm câu lặp "indicative rather than controlled" từ 4 lần còn 1 lần
   (giữ ở đoạn SOTA chính, các chỗ khác diễn đạt lại).
10. **Chuyển 2 hình (SHAP explanation, case study 2 ngày)** ra tài liệu bổ
    sung trực tuyến — không còn nằm trong PDF chính (tiết kiệm không gian
    nhiều nhất theo đề xuất trong file docx). Các chỗ tham chiếu trong bài
    đã đổi thành "Supp. Fig. S1 / S2".

## Rút gọn để giảm số trang (19 → 15 trang)

- Rút gọn: Introduction, Related Work, Experimental Setup, Why Conformal,
  Cross-dataset Generalisation, Regime-Conditioned Calibration, Incident
  Risk results, Conclusion.
- Gộp Table "Speed statistics by regime" vào Table "Forecasting error and
  coverage by regime" (bớt 1 bảng, cùng cấu trúc theo regime).
- Thu nhỏ hình `fig_pipeline.pdf` (0.97→0.62 textwidth — hình này vốn chiếm
  ~70% chiều cao trang do tỉ lệ khung hình dọc); thu nhỏ nhẹ 3 hình còn lại.
- Rút gọn caption ở tất cả bảng/hình dài.
- Font bảng: `\small` → `\footnotesize`; font tài liệu tham khảo →
  `\footnotesize`; giảm khoảng cách section/subsection, floatsep,
  caption skip; `\linespread{0.94}` (rất nhẹ, khó nhận ra bằng mắt).
- Sửa 3 lỗi **Overfull \hbox** (bảng tràn lề) bằng `\resizebox{\textwidth}{!}{...}`
  cho các bảng: model comparison alternatives, conformal-variant comparison,
  cross-dataset.

## Còn tồn đọng — cần quyết định thêm

- **Chưa đạt đúng 12 trang** (hiện 15 trang). Thân bài (Introduction → Data
  and Code Availability) chỉ còn ~12.9 trang — khá sát 12 nếu KHÔNG tính
  phần Tài liệu tham khảo (chiếm thêm ~2.7 trang với 41 mục, tất cả đều
  đang được trích dẫn, không có mục nào "chết" để xóa miễn phí).
- Để xuống đúng 12 trang tổng, cần một trong hai đánh đổi:
  (a) bỏ bớt một bảng/phần trong số các phần "trụ cột" (SOTA, why-conformal,
  joint-calibration, cross-dataset, incident risk), hoặc
  (b) cắt bớt đáng kể số trích dẫn tham khảo.
  → Chưa thực hiện vì mâu thuẫn với yêu cầu giữ nguyên nội dung 4 phần trụ
  cột trong file docx gốc.
- Chưa rà soát priority-3 (tùy chọn) trong file docx: kiểm tra kỹ hơn liệu
  Related Work có ngụ ý AGCRN/STGCN là baseline trên PEMS-BAY hay không
  (hiện đã có ghi chú rõ trong caption Table SOTA).
- `[REPO URL]` trong mục Data and Code Availability vẫn là placeholder,
  cần điền link thật.

## Cách biên dịch lại

```
pdflatex main.tex
bibtex main
pdflatex main.tex
pdflatex main.tex
```
