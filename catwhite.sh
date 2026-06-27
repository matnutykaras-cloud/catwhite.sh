#!/bin/bash

# =========================== НАСТРОЙКИ ===========================
MAX_CONFIGS=1000
OUTPUT_FILE="checked.txt"
LOG_FILE="catwhite.log"
TIMEOUT=5
RETRIES=2

# Путь к Xray (для проверки)
XRAY_PATH="/usr/local/bin/xray"
XRAY_CONFIG="/tmp/xray_test_config.json"

# Список источников (из твоего скрипта)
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

show_menu() {
  clear
  echo "================================"
  echo "🐱 CatWhiteVPN - Менеджер"
  echo "================================"
  echo "1. Парсить и проверять конфиги"
  echo "2. Настроить URL для GET-проверки"
  echo "3. Показать статистику"
  echo "4. Выйти"
  echo "================================"
  echo "Текущий URL проверки: $CHECK_URL"
  echo "================================"
  read -p "Выберите пункт: " choice
}

setup_check_url() {
  read -p "Введите URL для GET-проверки (например, https://google.com): " new_url
  if [[ -n "$new_url" ]]; then
    sed -i "s|CHECK_URL=.*|CHECK_URL=\"$new_url\"|" "$0"
    CHECK_URL="$new_url"
    log "✅ URL проверки обновлён: $CHECK_URL"
  fi
}

# Функция проверки конфига через Xray
check_config() {
  local config_line="$1"
  local test_url="$2"
  
  # Создаём временный конфиг для Xray
  cat > "$XRAY_CONFIG" <<EOF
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
        "address": "$(echo "$config_line" | grep -oP '@\K[^:]+')",
        "port": $(echo "$config_line" | grep -oP ':\K[0-9]+(?=\?)'),
        "users": [{
          "id": "$(echo "$config_line" | grep -oP '(?<=vless://)[^@]+')"
        }]
      }]
    },
    "streamSettings": {
      "network": "tcp",
      "security": "reality",
      "realitySettings": {
        "dest": "$(echo "$config_line" | grep -oP 'sni=\K[^&]+')",
        "serverNames": ["$(echo "$config_line" | grep -oP 'sni=\K[^&]+')"],
        "publicKey": "$(echo "$config_line" | grep -oP 'pbk=\K[^&]+')",
        "shortId": "$(echo "$config_line" | grep -oP 'sid=\K[^&]+')"
      }
    }
  }]
}
EOF

  # Запускаем Xray в фоне
  $XRAY_PATH -config "$XRAY_CONFIG" > /dev/null 2>&1 &
  local xray_pid=$!
  sleep 2

  # Проверяем через curl с socks5 прокси
  local response=$(curl -s -x socks5h://127.0.0.1:10808 -m 5 "$test_url" 2>/dev/null)
  local curl_exit=$?

  # Убиваем Xray
  kill $xray_pid 2>/dev/null
  rm -f "$XRAY_CONFIG"

  if [[ $curl_exit -eq 0 && -n "$response" ]]; then
    return 0
  else
    return 1
  fi
}

parse_and_check() {
  log "🚀 Запуск парсинга и проверки..."
  local temp_file="/tmp/configs_raw.txt"
  local checked_file="/tmp/configs_checked.txt"
  
  > "$temp_file"
  > "$checked_file"

  # Скачиваем все источники
  local total=0
  for url in "${SOURCES[@]}"; do
    log "📥 Загрузка: $url"
    curl -sL "$url" >> "$temp_file" 2>/dev/null
    sleep 0.5
  done

  # Фильтруем только vless-конфиги
  grep -E '^vless://' "$temp_file" | head -n $MAX_CONFIGS > /tmp/configs_filtered.txt
  local total_configs=$(wc -l < /tmp/configs_filtered.txt)
  log "📊 Найдено конфигов: $total_configs"

  # Проверяем каждый
  local checked=0
  local url_for_check="${CHECK_URL:-https://google.com}"
  
  while IFS= read -r line; do
    ((checked++))
    echo -ne "\r🔄 Проверка $checked/$total_configs..."

    if check_config "$line" "$url_for_check"; then
      echo "$line" >> "$checked_file"
    fi
  done < /tmp/configs_filtered.txt

  echo ""

  # Сохраняем результат
  cp "$checked_file" "$OUTPUT_FILE"
  local final_count=$(wc -l < "$OUTPUT_FILE")
  
  log "✅ Готово! Рабочих конфигов: $final_count"
  log "📁 Сохранено в: $OUTPUT_FILE"
  
  # Показываем первые 5
  echo -e "\n📋 Примеры рабочих конфигов:"
  head -n 5 "$OUTPUT_FILE" | while read -r line; do
    echo "  ✓ ${line:0:80}..."
  done
}

show_stats() {
  if [[ ! -f "$OUTPUT_FILE" ]]; then
    echo "❌ Файл с конфигами не найден. Сначала запусти парсинг."
    return
  fi
  local count=$(wc -l < "$OUTPUT_FILE")
  echo "📊 Статистика:"
  echo "  Всего конфигов: $count"
  echo "  Дата: $(date -r "$OUTPUT_FILE")"
}

# =========================== MAIN ===========================
# Настройки по умолчанию
CHECK_URL="${CHECK_URL:-https://google.com}"

while true; do
  show_menu
  case $choice in
    1) parse_and_check ;;
    2) setup_check_url ;;
    3) show_stats ;;
    4) echo "👋 Выход..."; exit 0 ;;
    *) echo "❌ Неверный выбор" ;;
  esac
  read -p "Нажмите Enter для продолжения..."
done
