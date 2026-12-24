# box_ver2 (Cách 1: Python Portable + thư viện .zip)

Không dùng `uv.exe`, không cần máy đích cài sẵn `py` hay `python3`.

## Thành phần
- `python_portable.zip`: Python 3.12 Portable đã cài sẵn `tkinter`, `pillow`, `keyboard`, `cryptography`.
- `run.ps1`: Giải nén `python_portable.zip` (từ local nếu có, hoặc tải từ `$PORTABLE_PY_URL`), giải mã `encrypted.txt` và chạy `app_lite.py`, sau đó dọn dẹp `$workDir`.
- `boot.ps1`, `launcher.vbs`: Script khởi chạy giống bản gốc.
- `encrypted.txt`: File đã mã hóa từ `box-main.zip`.
- `encrypt.py`: Script hỗ trợ mã hóa lại `app_lite.py` -> `encrypted.txt` khi bạn sửa code.

## Cách triển khai lên GitHub
1. Upload `python_portable.zip` lên GitHub Releases (ví dụ repo `taphoclaptrinh/box_ver2`).
2. Cập nhật `$PORTABLE_PY_URL` và `$APP_ENC_URL` trong `run.ps1` (và URL trong `boot.ps1`) cho đúng repo của bạn.
3. Khi sửa code Python, chỉ cần chạy `python encrypt.py app_lite.py encrypted.txt` rồi push `encrypted.txt` mới lên GitHub.
