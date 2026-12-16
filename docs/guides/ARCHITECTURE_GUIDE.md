# Hướng dẫn kiến trúc ứng dụng

> Người thực hiện: [Tên – GitHub username]  
> Issue: [#2](https://github.com/Txtien-225/UngDungDaNenTang/issues/2)  
> Ngày cập nhật: [YYYY-MM-DD]

## 1. Tổng quan
Mô tả mục đích ứng dụng dựa trên README và source code hiện tại.

## 2. Cấu trúc thư mục
Liệt kê các thư mục quan trọng đang tồn tại và trách nhiệm thực tế của chúng.
| Đường dẫn | Trách nhiệm | File/class minh chứng |
|---|---|---|
| [lib/...] | [Điền] | [Điền] |

## 3. Kiến trúc và phân lớp
Mô tả các lớp/module thực tế. Chỉ nêu Data, Domain, Presentation, Cubit/Bloc, Repository, Use Case hoặc DI nếu đã xác nhận trong code.
| Thành phần | Vai trò | Ví dụ file/class |
|---|---|---|
| [Điền] | [Điền] | [Điền] |

## 4. Luồng dữ liệu
Mô tả một luồng tiêu biểu từ UI đến xử lý nghiệp vụ và lưu trữ. Ghi tên class/method thực tế.

## 5. Lưu trữ và dịch vụ bên ngoài
Mô tả Isar, Drift, Supabase hoặc dịch vụ khác chỉ trong phạm vi được source xác nhận.

## 6. Sơ đồ
Thêm Mermaid sau khi xác minh các thành phần và quan hệ:
```mermaid
flowchart TD
  A[Presentation - cập nhật theo source] --> B[Domain - cập nhật theo source]
  B --> C[Data - cập nhật theo source]
```

## 7. Cách chạy dự án
Ghi lệnh và cấu hình lấy từ README/source hiện tại. Không đưa khóa API hoặc file .env vào tài liệu.

## 8. Tài liệu tham chiếu
- [README](../../README.md)
- [Đường dẫn source liên quan](../../lib/)

## 9. Bằng chứng
Lưu ảnh/sơ đồ thực tế trong `docs/guides/evidence/architecture/` và liên kết tại đây.

> Lưu ý: Đây là khung điền nội dung. Xóa hướng dẫn trong ngoặc vuông và xác minh từng mô tả trước khi hoàn thành.
