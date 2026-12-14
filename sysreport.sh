#!/bin/bash
# Tác giả: Nguyen Viet Anh
# MSSV: 2400157
# Mô tả: Công cụ thu thập thông tin hệ thống Linux và xuất ra tệp báo cáo

if [ $# -lt 1 ] || [ -z "$1" ]; then
    echo "Usage: ./sysreport.sh <output_file>"
    exit 1
fi

OUTPUT_FILE="$1"

list_regular_users() {
    local users
    users=$(awk -F: '$3 >= 1000 {print $1 ":" $3}' /etc/passwd)
    for entry in $users; do
        local uname="${entry%%:*}"
        local uid="${entry##*:}"
        echo "- $uname (UID: $uid)"
    done
}

generate_report() {
    {
        echo "=== BÁO CÁO TỔNG QUAN HỆ THỐNG LINUX ==="
        echo "Thời điểm tạo báo cáo: $(date '+%Y-%m-%d %H:%M:%S')"
        echo "Tên máy (Hostname): $(hostname)"
        echo "Phiên bản Kernel: $(uname -r)"
        echo ""

        echo "--- DUNG LƯỢNG RAM ---"
        free -h
        echo ""

        echo "--- DUNG LƯỢNG Ổ ĐĨA (/) ---"
        df -h /
        echo ""

        echo "--- TIẾN TRÌNH HỆ THỐNG ---"
        echo "Tổng số tiến trình đang chạy: $(ps -e --no-headers | wc -l)"
        echo "Top 5 tiến trình chiếm nhiều RAM nhất:"
        ps aux --sort=-%mem | head -n 6
        echo ""

        echo "--- NGƯỜI DÙNG CÓ UID >= 1000 ---"
        list_regular_users
        echo ""

        echo "--- THÔNG TIN MẠNG ---"
        echo "Địa chỉ IP các card mạng:"
        ip -br addr
        echo ""
        echo "Các cổng đang lắng nghe:"
        ss -tuln
    } > "$OUTPUT_FILE"
}

generate_report

DISK_USAGE=$(df / | awk 'NR==2 {gsub("%",""); print $5}')
if [ "$DISK_USAGE" -gt 80 ]; then
    echo "CẢNH BÁO: Ổ đĩa sắp đầy (${DISK_USAGE}%)"
else
    echo "Ổ đĩa ổn định (${DISK_USAGE}%)"
fi
