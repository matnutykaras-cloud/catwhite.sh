#!/bin/bash

# =========================== НАСТРОЙКИ =========================== 1
CONFIG_FILE="config.txt"
OUTPUT_FILE="checked.txt"
LOG_FILE="catwhite.log"
SCRIPT_PATH="$0"
SCRIPT_NAME="catwhite.sh"
REPO_URL="https://raw.githubusercontent.com/matnutykaras-cloud/catwhite.sh/refs/heads/main/catwhite.sh"

# Значения по умолчанию
MAX_CONFIGS=1000
TARGET_WORKING=100  # Сколько рабочих конфигов нужно найти
CHECK_URL="https://t.me"
AUTO_INTERVAL=0  # 0 = отключено
GITHUB_REPO="matnutykaras-cloud/catwhite.sh"
GITHUB_BRANCH="main"
GITHUB_FILE="checked.txt"
THREADS=10  # Количество параллельных проверок
CHECK_MODE="mixed"  # mixed, tcp, http, happ

# Путь к Xray
XRAY_PATH="/usr/local/bin/xray"
XRAY_CONFIG="/tmp/xray_test_config.json"
TEMP_DIR="/tmp/catwhite"

# =========================== ИСТОЧНИКИ ===========================
SOURCES=(
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/sub1-white-lists.txt"
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/sub2-white-lists.txt"
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/BEST-sub3-white-lists.txt"
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/white-sub1.txt"
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/white-sub11.txt"
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/white-sub12.txt"
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/white-sub13.txt"
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/white-sub14.txt"
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/white-sub15.txt"
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/white-sub2.txt"
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/white-sub3.txt"
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/white-sub4.txt"
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/white-sub5.txt"
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/white-sub6.txt"
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/all-white-sub.txt"
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/all-white-lists-servers.txt"
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/best-white-lists-russia.txt"
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/russia-white-lists.txt"
  "https://raw.githubusercontent.com/igareck/vpn-configs-for-russia/refs/heads/main/WHITE-CIDR-RU-checked.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/1.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/2.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/3.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/4.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/5.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/6.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/7.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/8.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/9.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/10.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/11.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/12.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/13.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/14.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/15.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/16.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/17.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/18.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/19.txt"
  "https://raw.githubusercontent.com/AvenCores/goida-vpn-configs/refs/heads/main/githubmirror/20.txt"
  "https://raw.githubusercontent.com/dequar/deqwl/refs/heads/main/deray.txt"
  "https://sub.cisvpn.xyz/FFT4xcGGwo8k7e9s"
  "https://raw.githubusercontent.com/v0id9/vpn-configs/refs/heads/main/vpn.txt"
  "https://gist.github.com/lsncococososo-rgb/3bee1c3aa943e0019708292aaa5f5fde/raw/ef3bf5892faa2d01ef98892449b5813c8a5ac487/GRN_VPN"
  "https://vspsub.onrender.com/get/6fkgjw"
  "https://vspsub.onrender.com/get/6auai"
  "https://raw.githubusercontent.com/raponchik/EcstasyVPN/refs/heads/main/ne%20dlya%20prodazhi"
  "https://gitverse.ru/api/repos/vansfenix/vansFenix/raw/branch/master/WildVFmini"
  "https://raw.githubusercontent.com/dmitriistekolnikov/Free_vpns_for_Russ/refs/heads/main/Vip.txt"
  "https://raw.githubusercontent.com/dmitriistekolnikov/Free_vpns_for_Russ/refs/heads/main/YouTube.txt"
  "https://raw.githubusercontent.com/ChkavHalyavaVPN/Chkav-HalyavaVPNUS-vpn-duo/refs/heads/main/vpn.txt"
  "https://gist.githubusercontent.com/HalyavusVPNUS/a93def732d3c624029c09c393dd0772e/raw/afaa5733c4b9d573195cfb2af21030e2cb5c1ae3/%25D0%25BA%25D0%25BE%25D0%25BD%25D1%2584%25D0%25B8%25D0%25B3%25D0%25B8"
  "https://base44.app/api/apps/6a142ae2965f19733954fc09/files/mp/public/6a142ae2965f19733954fc09/bd1b875de_subscription.txt"
  "https://gist.githubusercontent.com/j80547013-max/6abf8d9a407a9338ec82fc0754beeb99/raw/01890ab4a2fe739c77f1d45495d30ed80a15ab15/gistfile1.txt"
  "https://yax.nenadoblokirowatgnidda.ru/exec?url=http%3A%2F%2F77.110.104.181%3A5002%2Fsub%2FdGd0ZnRnLDE3ODA1ODc4MTI4fdXFeLwfA"
  "https://vspsub.onrender.com/get/88tzen"
  "https://109.237.98.81:2096/kvn/7qpy5bx22ejc4d5i"
  "https://gist.githubusercontent.com/moksim76/19e5c747b19f9ab4610609bcde01fb3d/raw/5d9ac6883ceb0a9e2e94040defabb8b97c1f317d/XuexVpn%2520Free"
  "https://bostvpn.duckdns.org:2096/YVH2bhbw2324w/i3cau11f8qfx49su"
  "https://vspsub.onrender.com/get/5xxuhj"
  "https://vpn.zotus.ru/sub.php"
  "https://tinyurl.com/WIFISUBAERYX"
  "https://tinyurl.com/SUBLTEAERYX"
  "https://gist.githubusercontent.com/zorka-project/efc486572e465d9fb6698264e9895f59/raw/kuertov-project.txt?nocache=1"
  "https://vspsub.onrender.com/get/n6bhp"
  "https://script.google.com/macros/s/AKfycby6bSt2cNMil43ZIv0sHwXUnEHfMqN2hbjGETfPG1m_iwjkO_ih_yp6pXt-NVc48_6w/exec?url=https://mix-macros.alexanderoff.ru/mixed/@vlessrus/?url=http://65.109.221.193:44321/20260608_114432_vpn.txt"
)

# =========================== ФУНКЦИИ ===========================
log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

load_config() {
  if [[ -f "$CONFIG_FILE" ]]; then
    source "$CONFIG_FILE"
  else
    save_config
  fi
}

save_config() {
  cat > "$CONFIG_FILE" <<EOF
MAX_CONFIGS=$MAX_CONFIGS
TARGET_WORKING=$TARGET_WORKING
CHECK_URL="$CHECK_URL"
AUTO_INTERVAL=$AUTO_INTERVAL
GITHUB_REPO="$GITHUB_REPO"
GITHUB_BRANCH="$GITHUB_BRANCH"
GITHUB_FILE="$GITHUB_FILE"
THREADS=$THREADS
CHECK_MODE="$CHECK_MODE"
EOF
}

show_menu() {
  clear
  echo "================================"
  echo "🐱 CatWhiteVPN - Менеджер v4.0"
  echo "================================"
  echo "1. Парсить и проверять конфиги"
  echo "2. Настроить URL для проверки"
  echo "3. Настроить режим проверки"
  echo "4. Настроить количество потоков"
  echo "5. Настроить кол-во рабочих конфигов"
  echo "6. Настроить автозапуск (интервал)"
  echo "7. Показать статистику"
  echo "8. Выключить ноутбук"
  echo "9. Перезагрузить ноутбук"
  echo "10. Залить на GitHub"
  echo "11. Обновить скрипт"
  echo "12. Выйти"
  echo "================================"
  echo "📊 Текущие настройки:"
  echo "  URL проверки: $CHECK_URL"
  echo "  Макс. конфигов: $MAX_CONFIGS"
  echo "  Нужно рабочих: $TARGET_WORKING"
  echo "  Потоков: $THREADS"
  echo "  Режим: $CHECK_MODE"
  echo "  Автоинтервал: ${AUTO_INTERVAL}h"
  echo "================================"
  read -p "Выберите пункт: " choice
}

setup_check_url() {
  read -p "Введите URL для проверки (например, https://t.me): " new_url
  if [[ -n "$new_url" ]]; then
    CHECK_URL="$new_url"
    save_config
    log "✅ URL проверки обновлён: $CHECK_URL"
  fi
}

setup_check_mode() {
  echo "Выберите режим проверки:"
  echo "  mixed - Сначала TCP, если ОК - HTTP"
  echo "  tcp   - Только TCP-соединение"
  echo "  http  - Только HTTP-запрос"
  echo "  happ  - Проверка через Happ-метод (получение данных)"
  read -p "Режим [mixed/tcp/http/happ]: " new_mode
  case $new_mode in
    mixed|tcp|http|happ) CHECK_MODE="$new_mode"; save_config; log "✅ Режим: $CHECK_MODE" ;;
    *) echo "❌ Неверный режим" ;;
  esac
}

setup_threads() {
  read -p "Введите количество потоков (1-50): " new_threads
  if [[ "$new_threads" =~ ^[0-9]+$ ]] && [[ $new_threads -ge 1 ]] && [[ $new_threads -le 50 ]]; then
    THREADS=$new_threads
    save_config
    log "✅ Потоков: $THREADS"
  else
    echo "❌ Введите число от 1 до 50"
  fi
}

setup_target_working() {
  read -p "Сколько рабочих конфигов нужно найти (10-5000): " new_target
  if [[ "$new_target" =~ ^[0-9]+$ ]] && [[ $new_target -ge 10 ]] && [[ $new_target -le 5000 ]]; then
    TARGET_WORKING=$new_target
    save_config
    log "✅ Цель: $TARGET_WORKING рабочих конфигов"
  else
    echo "❌ Введите число от 10 до 5000"
  fi
}

setup_auto_interval() {
  echo "Введите интервал автозапуска в часах (0 - отключить):"
  read -p "> " new_interval
  if [[ "$new_interval" =~ ^[0-9]+$ ]] && [[ $new_interval -ge 0 ]] && [[ $new_interval -le 168 ]]; then
    AUTO_INTERVAL=$new_interval
    save_config
    if [[ $AUTO_INTERVAL -gt 0 ]]; then
      SCRIPT_PATH=$(realpath "$0")
      (crontab -l 2>/dev/null | grep -v "$SCRIPT_NAME"; echo "0 */$AUTO_INTERVAL * * * /bin/bash $SCRIPT_PATH --auto") | crontab -
      log "✅ Автозапуск: каждые $AUTO_INTERVAL часов"
    else
      crontab -l 2>/dev/null | grep -v "$SCRIPT_NAME" | crontab -
      log "✅ Автозапуск отключён"
    fi
  else
    echo "❌ Введите число от 0 до 168"
  fi
}

shutdown_system() {
  echo "⚠️  Вы уверены, что хотите выключить ноутбук? (yes/no)"
  read -p "> " confirm
  if [[ "$confirm" == "yes" ]]; then
    log "🔄 Выключение..."
    sudo shutdown -h now
  else
    echo "✅ Отменено"
  fi
}

reboot_system() {
  echo "⚠️  Вы уверены, что хотите перезагрузить ноутбук? (yes/no)"
  read -p "> " confirm
  if [[ "$confirm" == "yes" ]]; then
    log "🔄 Перезагрузка..."
    sudo reboot
  else
    echo "✅ Отменено"
  fi
}

# Парсинг конфига
parse_config_line() {
  local line="$1"
  local address=$(echo "$line" | grep -oP '@\K[^:]+')
  local port=$(echo "$line" | grep -oP ':\K[0-9]+(?=\?)')
  local uuid=$(echo "$line" | grep -oP '(?<=vless://)[^@]+')
  local sni=$(echo "$line" | grep -oP 'sni=\K[^&]+')
  local public_key=$(echo "$line" | grep -oP 'pbk=\K[^&]+')
  local short_id=$(echo "$line" | grep -oP 'sid=\K[^&]+')
  
  if [[ -z "$address" || -z "$port" || -z "$uuid" || -z "$sni" || -z "$public_key" ]]; then
    return 1
  fi
  
  echo "$address|$port|$uuid|$sni|$public_key|$short_id"
}

# Реальная проверка конфига через Xray с поддержкой режимов
check_config() {
  local config_line="$1"
  local test_url="$2"
  
  local parsed=$(parse_config_line "$config_line")
  if [[ $? -ne 0 ]]; then return 1; fi
  
  IFS='|' read -r address port uuid sni public_key short_id <<< "$parsed"
  
  # Создаём временный конфиг для Xray
  mkdir -p "$TEMP_DIR"
  local xray_config="$TEMP_DIR/config_$$.json"
  
  cat > "$xray_config" <<EOF
{
  "log": {"loglevel": "error"},
  "inbounds": [{
    "listen": "127.0.0.1",
    "port": 10808,
    "protocol": "socks"
  }],
  "outbounds": [{
    "protocol": "vless",
    "settings": {
      "vnext": [{
        "address": "$address",
        "port": $port,
        "users": [{
          "id": "$uuid",
          "flow": "xtls-rprx-vision"
        }]
      }]
    },
    "streamSettings": {
      "network": "tcp",
      "security": "reality",
      "realitySettings": {
        "dest": "$sni:443",
        "serverNames": ["$sni"],
        "publicKey": "$public_key",
        "shortId": "$short_id"
      }
    }
  }]
}
EOF

  # Запускаем Xray
  $XRAY_PATH -config "$xray_config" > /dev/null 2>&1 &
  local xray_pid=$!
  sleep 1.5
  
  local result=1
  
  case "$CHECK_MODE" in
    tcp)
      # Только TCP-соединение
      if timeout 3 nc -z 127.0.0.1 10808 2>/dev/null; then
        result=0
      fi
      ;;
    http)
      # Только HTTP-запрос
      if curl -s -x socks5h://127.0.0.1:10808 -m 5 "$test_url" > /dev/null 2>&1; then
        result=0
      fi
      ;;
    happ)
      # Happ-метод: проверяем, что приходит ответ с данными
      local response=$(curl -s -x socks5h://127.0.0.1:10808 -m 5 "$test_url" 2>/dev/null)
      if [[ -n "$response" ]] && [[ $(echo "$response" | wc -c) -gt 100 ]]; then
        result=0
      fi
      ;;
    mixed|*)
      # Сначала TCP, если ОК - HTTP
      if timeout 3 nc -z 127.0.0.1 10808 2>/dev/null; then
        if curl -s -x socks5h://127.0.0.1:10808 -m 3 "$test_url" > /dev/null 2>&1; then
          result=0
        fi
      fi
      ;;
  esac
  
  # Убиваем Xray
  kill $xray_pid 2>/dev/null
  rm -f "$xray_config"
  
  return $result
}

# Многопоточная проверка с целью набрать N рабочих
parse_and_check() {
  log "🚀 Запуск парсинга и многопоточной проверки..."
  log "📊 Нужно найти: $TARGET_WORKING рабочих конфигов"
  log "🔧 Потоков: $THREADS, Режим: $CHECK_MODE"
  
  local temp_file="$TEMP_DIR/raw.txt"
  local checked_file="$TEMP_DIR/checked.txt"
  local filtered_file="$TEMP_DIR/filtered.txt"
  local queue_file="$TEMP_DIR/queue.txt"
  
  mkdir -p "$TEMP_DIR"
  > "$temp_file"
  > "$checked_file"
  
  # Скачиваем все источники
  log "📥 Скачивание источников..."
  for url in "${SOURCES[@]}"; do
    curl -sL --connect-timeout 10 "$url" >> "$temp_file" 2>/dev/null
    echo -n "."
  done
  echo " ✓"
  
  # Фильтруем
  grep -E '^vless://' "$temp_file" | head -n $MAX_CONFIGS > "$filtered_file"
  local total_configs=$(wc -l < "$filtered_file")
  log "📊 Найдено конфигов: $total_configs"
  
  if [[ $total_configs -eq 0 ]]; then
    log "❌ Конфиги не найдены!"
    return
  fi
  
  # Создаём очередь
  cat "$filtered_file" > "$queue_file"
  
  # Многопоточная проверка
  local working_count=0
  local checked_count=0
  local failed_count=0
  local stop_flag=0
  
  check_one() {
    local id=$1
    local my_queue="$TEMP_DIR/queue_$id.txt"
    local my_results="$TEMP_DIR/results_$id.txt"
    
    while [[ $stop_flag -eq 0 ]]; do
      # Блокировка для чтения из очереди
      (
        flock -x 200
        if [[ ! -s "$queue_file" ]]; then
          echo "" > "$my_queue"
          return
        fi
        head -n 1 "$queue_file" > "$my_queue"
        sed -i '1d' "$queue_file"
        flock -u 200
      ) 200>"$TEMP_DIR/queue.lock"
      
      local line=$(cat "$my_queue" 2>/dev/null)
      if [[ -z "$line" ]]; then
        break
      fi
      
      echo -ne "\r🔄 Проверено: $((++checked_count)) | Найдено: $working_count | Ошибок: $failed_count"
      
      if check_config "$line" "$CHECK_URL"; then
        echo "$line" >> "$my_results"
        echo $((++working_count)) > "$TEMP_DIR/working_count.txt"
      else
        echo $((++failed_count)) > "$TEMP_DIR/failed_count.txt"
      fi
      
      # Проверяем, достигли ли цели
      local current_working=$(cat "$TEMP_DIR/working_count.txt" 2>/dev/null || echo 0)
      if [[ $current_working -ge $TARGET_WORKING ]]; then
        stop_flag=1
        break
      fi
      
      # Если очередь пуста
      if [[ ! -s "$queue_file" ]]; then
        break
      fi
    done
  }
  
  export -f check_config parse_config_line check_one
  export CHECK_URL CHECK_MODE XRAY_PATH TEMP_DIR TARGET_WORKING
  
  # Запускаем потоки
  for ((i=1; i<=THREADS; i++)); do
    check_one $i &
  done
  
  wait
  
  # Собираем результаты
  cat "$TEMP_DIR"/results_*.txt 2>/dev/null > "$checked_file"
  working_count=$(cat "$TEMP_DIR/working_count.txt" 2>/dev/null || echo 0)
  
  # Сохраняем
  cp "$checked_file" "$OUTPUT_FILE"
  local final_count=$(wc -l < "$OUTPUT_FILE")
  
  log "✅ Готово! Рабочих конфигов: $final_count"
  log "📁 Сохранено в: $OUTPUT_FILE"
  
  if [[ $final_count -gt 0 ]]; then
    echo -e "\n📋 Примеры рабочих конфигов:"
    head -n 5 "$OUTPUT_FILE" | while read -r line; do
      echo "  ✓ ${line:0:80}..."
    done
  fi
}

push_to_github() {
  if ! command -v git &> /dev/null; then
    echo "❌ Git не установлен. Установи: sudo apt install git"
    return
  fi
  if [[ ! -f "$OUTPUT_FILE" ]]; then
    echo "❌ Файл $OUTPUT_FILE не найден."
    return
  fi
  echo "📤 Заливаем на GitHub..."
  git add "$OUTPUT_FILE" "$CONFIG_FILE" "$LOG_FILE"
  git commit -m "Auto-update: $(date '+%Y-%m-%d %H:%M:%S')"
  git push origin "$GITHUB_BRANCH"
  log "✅ Залито на GitHub!"
}

update_script() {
  echo "🔄 Проверяю обновления..."
  local temp_file="/tmp/${SCRIPT_NAME}.new"
  curl -sL "$REPO_URL" -o "$temp_file"
  if [[ $? -ne 0 || ! -s "$temp_file" ]]; then
    echo "❌ Не удалось скачать новую версию"
    return
  fi
  if grep -q "CatWhiteVPN - Менеджер v4.0" "$temp_file"; then
    echo "✅ Новая версия найдена!"
    cp "$temp_file" "$SCRIPT_PATH"
    chmod +x "$SCRIPT_PATH"
    echo "✅ Скрипт обновлён. Перезапускаю..."
    exec "$SCRIPT_PATH"
  else
    echo "✅ Уже последняя версия"
    rm -f "$temp_file"
  fi
}

show_stats() {
  if [[ ! -f "$OUTPUT_FILE" ]]; then
    echo "❌ Файл с конфигами не найден."
    return
  fi
  local count=$(wc -l < "$OUTPUT_FILE")
  echo "📊 Статистика:"
  echo "  Всего конфигов: $count"
  echo "  Дата: $(date -r "$OUTPUT_FILE")"
  echo "  URL проверки: $CHECK_URL"
  echo "  Режим: $CHECK_MODE"
  echo "  Потоков: $THREADS"
  echo "  Цель: $TARGET_WORKING"
}

# =========================== MAIN ===========================
load_config

if [[ "$1" == "--auto" ]]; then
  parse_and_check
  if [[ -f "$OUTPUT_FILE" ]]; then
    push_to_github
  fi
  exit 0
fi

while true; do
  show_menu
  case $choice in
    1) parse_and_check ;;
    2) setup_check_url ;;
    3) setup_check_mode ;;
    4) setup_threads ;;
    5) setup_target_working ;;
    6) setup_auto_interval ;;
    7) show_stats ;;
    8) shutdown_system ;;
    9) reboot_system ;;
    10) push_to_github ;;
    11) update_script ;;
    12) echo "👋 Выход..."; exit 0 ;;
    *) echo "❌ Неверный выбор" ;;
  esac
  read -p "Нажмите Enter для продолжения..."
done
