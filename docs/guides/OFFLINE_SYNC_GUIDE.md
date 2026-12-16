# Tài liệu kỹ thuật Offline-first và đồng bộ dữ liệu

> Người thực hiện: [Tên – GitHub username]  
> Issue: [#8](https://github.com/Txtien-225/UngDungDaNenTang/issues/8)  
> Ngày cập nhật: [YYYY-MM-DD]

## 1. Tổng quan
Giải thích Offline-first trong phạm vi ứng dụng hiện tại.

## 2. Thành phần liên quan
| Thành phần | Vai trò đã xác minh | File/class/method trong source |
|---|---|---|
| Local database | [Điền] | [Điền] |
| Repository | [Điền] | [Điền] |
| Sync service | [Điền] | [Điền] |
| Remote backend | [Điền] | [Điền] |

## 3. Luồng lưu dữ liệu khi offline
Mô tả bằng các bước, dẫn đường dẫn file/class liên quan.

## 4. Luồng đồng bộ khi online
Mô tả trigger, thứ tự thao tác, phản hồi và cập nhật local state theo code thực tế.

## 5. Xử lý lỗi
Chỉ mô tả retry, queue, duplicate handling hoặc conflict resolution nếu tìm thấy trong source và đã xác minh.

## 6. Sơ đồ kiến trúc/sequence
Thay sơ đồ mẫu dưới đây bằng sơ đồ đúng với source:
```mermaid
flowchart TD
  A[App action - verify] --> B[Local storage - verify]
  B --> C[Sync trigger - verify]
  C --> D[Remote backend - verify]
```

## 7. Bằng chứng
Lưu sơ đồ/ảnh thực tế trong `docs/guides/evidence/offline-sync/`:
- [Sơ đồ hoặc ảnh](evidence/offline-sync/ten-anh-thuc-te.png)

## 8. Giới hạn và vấn đề đã biết
[Điền điều đã xác minh; tách rõ giới hạn hiện tại và đề xuất tương lai.]

## 9. Tài liệu tham chiếu
- [README](../../README.md)
- [Source lib](../../lib/)

## 10. Lịch sử cập nhật
| Ngày | Người cập nhật | Nội dung |
|---|---|---|
| [YYYY-MM-DD] | [Tên] | Khởi tạo tài liệu |
