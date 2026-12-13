@echo off
setlocal
cd /d "%~dp0.."
echo ==== Flutter version ==== > stage1_report.txt
flutter --version >> stage1_report.txt 2>&1
echo ==== Flutter doctor ==== >> stage1_report.txt
flutter doctor -v >> stage1_report.txt 2>&1
echo ==== Dependencies ==== >> stage1_report.txt
flutter pub get >> stage1_report.txt 2>&1
echo ==== Analyze ==== >> stage1_report.txt
flutter analyze >> stage1_report.txt 2>&1
echo ==== Tests ==== >> stage1_report.txt
flutter test >> stage1_report.txt 2>&1
echo Report saved to stage1_report.txt
