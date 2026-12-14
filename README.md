# SysReport

Công cụ dòng lệnh mã nguồn mở thu thập thông tin hệ thống Linux và xuất ra báo cáo chi tiết.

## Cài đặt

```bash
git clone [https://github.com/](https://github.com/)<username>/sysreport-2400157.git
cd sysreport-2400157
chmod +x sysreport.sh
./sysreport.sh report_output.txt
git add .gitignore
git commit -m "chore: add gitignore rules for report files, tmp directory and logs"

git add sysreport.sh
git commit -m "feat: implement sysreport script for system metrics collection"

cat << 'EOF' > README.md
# SysReport

Công cụ dòng lệnh mã nguồn mở thu thập thông tin hệ thống Linux và xuất ra báo cáo chi tiết.

## Cài đặt

```bash
git clone [https://github.com/](https://github.com/)<username>/sysreport-2400157.git
cd sysreport-2400157
chmod +x sysreport.sh
```

## Cách sử dụng

Chạy script và truyền đường dẫn tệp báo cáo đầu ra:

```bash
./sysreport.sh report_output.txt
```
