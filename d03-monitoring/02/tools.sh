#!/bin/bash

log_info() {
  local info="$1"
  read -p "Записать данные в файл (Y/N)? " reply
    
  if [[ $reply == "Y" ]] || [[ $reply == "y" ]]; then
    local logFile=$(date +'%d_%m_%y_%H_%M_%S.status')
    echo "$info" > "$logFile"
    echo "Файл $logFile сохранен"
  fi
}

get_info() {
cat << EOF
HOSTNAME=$(hostname)
TIMEZONE=$(timedatectl | awk 'NR==4{print $3 " UTC " $5$6}' | sed 's/)//')
USER=$(whoami)
OS=$(cat /etc/issue | awk 'NR==1{print $1,$2,$3}')
DATE=$(date "+%d %B %Y %T")
UPTIME=$(uptime -p | sed 's/up //')
UPTIME_SEC=$(cat /proc/uptime | awk '{printf "%.0f", $1}')
IP=$(hostname -I | awk '{print $1}')
MASK=$(ifconfig | grep "netmask" | awk 'NR==1{print $4}')
GATEWAY=$(ip route | grep default | awk '{print $3}')
RAM_TOTAL=$(free -b | grep "Mem" | awk '{printf "%.3f GB", $2/2^30}')
RAM_USED=$(free -b | grep "Mem" | awk '{printf "%.3f GB", $3/2^30}')
RAM_FREE=$(free -b | grep "Mem" | awk '{printf "%.3f GB", $4/2^30}')
SPACE_ROOT=$(df -B1 / | awk 'NR==2{printf("%.2f MB", $2/2^20)}')
SPACE_ROOT_USED=$(df -B1 / | awk 'NR==2{printf "%.2f MB", $3/2^20}')
SPACE_ROOT_FREE=$(df -B1 / | awk 'NR==2{printf "%.2f MB", $4/2^20}')
EOF
}
