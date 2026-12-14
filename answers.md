# Câu hỏi lý thuyết

## Phần 3.6: Sự khác nhau giữa `git revert` và `git reset --hard`
- **`git revert`**: Tạo ra một commit mới có nội dung đảo ngược lại thay đổi của commit cũ. Lịch sử commit trước đó vẫn được giữ nguyên vẹn, an toàn khi làm việc nhóm trên các nhánh đã đẩy lên remote.
- **`git reset --hard`**: Di chuyển con trỏ HEAD lùi về một commit cũ và xóa bỏ hoàn toàn các commit phía sau cũng như mọi thay đổi chưa lưu trong working directory. Lịch sử bị viết lại, dễ gây xung đột nếu nhánh đã được chia sẻ với người khác.
