# PEMS-BAY — Paper (LaTeX, template + auto-fill)

Chuyển thể từ `main.tex` gốc (METR-LA) sang PEMS-BAY. Toàn bộ **cấu trúc, lập
luận khoa học, phương pháp (regime-conditioned conformal prediction), thiết
kế thí nghiệm** giữ nguyên — chỉ số liệu (88 số) được thay bằng placeholder
dạng `{{TEN_BIEN}}`, vì tôi chưa chạy được pipeline thật trên PEMS-BAY (thiếu
`pytables`/mạng trong sandbox — xem giải thích ở các lượt chat trước).

## Cách hoàn thiện bài báo

1. Chạy pipeline thật trên máy có mạng (đã chuẩn bị sẵn ở `SIMC2026_PEMSBAY_project/`):
   ```bash
   pip install -r requirements.txt
   ./run_pipeline.sh
   ```
   → sinh ra `/home/claude/pemsbay/artifacts/*.csv` và `figs/*.pdf`.

2. Copy các file `.pdf` từ `figs/` (do `plots_*.py` sinh ra) vào `paper/figs/`
   ở đây (đè lên file `PLACEHOLDER.txt`).

3. Chạy script tự động điền số liệu:
   ```bash
   python3 fill_paper.py /home/claude/pemsbay/artifacts
   ```
   → sinh ra `main.tex` (đã điền số liệu thật, sẵn sàng biên dịch).

4. Biên dịch:
   ```bash
   pdflatex main.tex && bibtex main && pdflatex main.tex && pdflatex main.tex
   ```

## Đã kiểm thử

`fill_paper.py` đã chạy thử với `artifacts/` thật của bản mẫu METR-LA gốc —
điền đủ **88/88 token**, khớp chính xác với số liệu gốc trong `main.tex` mẫu
(vd: RMSE 15 phút 5.59, AUC sự cố 0.97, F1 0.80...). Script đọc trực tiếp các
cột trong `sensor_stats.csv`, `baselines.csv`, `summary_h3/h12.csv`,
`perregime_h3/h12.csv`, `conformal_compare.csv`, `regime_speed.csv`,
`incident_metrics.csv` — đúng schema thật của pipeline `src/`, không đoán mò.

## Giới hạn

- 1 câu ước lượng "roughly 0.8 million test forecasts" chưa được tự động tính
  (để nguyên như gốc) — có thể tính tay từ `n` trong `perregime_h*.csv`.
- Bảng Table 1 (regime speed stats) dựa vào `regime_speed.csv` — nếu file này
  không tồn tại (một số phiên bản pipeline cũ), script sẽ cảnh báo và bạn cần
  điền tay 15 số trong bảng đó.
- Toàn bộ câu chuyện định tính (Related Work, Method, Conclusion...) viết cho
  METR-LA nhưng đúng về mặt phương pháp luận cho PEMS-BAY — không cần sửa,
  trừ khi kết quả thật cho ra kết luận khác (vd nếu regime-conditioned không
  còn vượt trội split conformal trên PEMS-BAY, cần viết lại đoạn kết luận
  tương ứng).
