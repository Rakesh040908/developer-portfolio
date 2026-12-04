#!/bin/bash

# Author: Rakesh Gupta

# System Information Report
echo "=================================="
echo "      SYSTEM INFORMATION REPORT"
echo "=================================="

echo "Name: Rakesh Gupta"
echo "Roll Number: 2601010088"
echo "Date: $(date)"
echo ""
echo "CPU INFORMATION"

echo "CPU Model:"
grep -m 1 "model name" /proc/cpuinfo

echo "Number of CPU Cores:"
grep -c "^processor" /proc/cpuinfo
echo ""
echo "MEMORY INFORMATION"

powershell.exe -Command "Get-CimInstance Win32_OperatingSystem | Select-Object TotalVisibleMemorySize,FreePhysicalMemory | Format-List"
echo ""
echo "TOP 3 PROCESSES BY CPU USAGE"

powershell.exe -Command "Get-Process | Sort-Object CPU -Descending | Select-Object -First 3 ProcessName,Id,CPU | Format-Table -AutoSize"
echo ""
echo "Report generated successfully."
echo "=================================="