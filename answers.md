# Câu hỏi lý thuyết

## Phần 3.6: Sự khác nhau giữa `git revert` và `git reset --hard`
- **`git revert`**: Tạo ra một commit mới có nội dung đảo ngược lại thay đổi của commit cũ. Lịch sử commit trước đó vẫn được giữ nguyên vẹn, an toàn khi làm việc nhóm trên các nhánh đã đẩy lên remote.
- **`git reset --hard`**: Di chuyển con trỏ HEAD lùi về một commit cũ và xóa bỏ hoàn toàn các commit phía sau cũng như mọi thay đổi chưa lưu trong working directory. Lịch sử bị viết lại, dễ gây xung đột nếu nhánh đã được chia sẻ với người khác.

## Phần 5.1: Giấy phép mã nguồn mở
- **(a) Phân loại giấy phép đã chọn:** Giấy phép **MIT** thuộc nhóm **permissive** (giấy phép thoáng).
- **(b) Điểm khác biệt chính giữa MIT và GPL-3.0:**
  - **MIT** (*permissive*): Cho phép tái sử dụng, chỉnh sửa và phân phối mã nguồn trong cả dự án mã nguồn mở lẫn phần mềm thương mại mã nguồn đóng mà không bắt buộc phải công khai mã nguồn phái sinh (chỉ cần giữ lại thông báo bản quyền gốc).
  - **GPL-3.0** (*copyleft*): Bắt buộc mọi sản phẩm phái sinh có sử dụng hoặc chỉnh sửa mã nguồn GPL-3.0 khi phân phối lại đều phải mở mã nguồn và phát hành dưới cùng giấy phép GPL-3.0.
- **(c) 3 phần mềm mã nguồn mở đã sử dụng trong bài và giấy phép của chúng:**
  1. **Linux Kernel** – Giấy phép **GPL-2.0** (GNU General Public License v2.0).
  2. **Git** – Giấy phép **GPL-2.0** (GNU General Public License v2.0).
  3. **GNU Bash** – Giấy phép **GPL-3.0** (GNU General Public License v3.0).
