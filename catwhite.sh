#!/bin/bash

# =========================== НАСТРОЙКИ ===========================
CONFIG_FILE="config.txt"
OUTPUT_FILE="checked.txt"
LOG_FILE="catwhite.log"
SCRIPT_PATH="$0"
SCRIPT_NAME="catwhite.sh"
REPO_URL="https://raw.githubusercontent.com/matnutykaras-cloud/catwhite.sh/refs/heads/main/catwhite.sh"

# Значения по умолчанию
MAX_CONFIGS=1000
CHECK_URL="https://t.me"
AUTO_INTERVAL=0  # 0 = отключено
GITHUB_REPO="matnutykaras-cloud/catwhite.sh"
GITHUB_BRANCH="main"
GITHUB_FILE="checked.txt"

# Путь к Xray
XRAY_PATH="/usr/local/bin/xray"
XRAY_CONFIG="/tmp/xray_test_config.json"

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
CHECK_URL="$CHECK_URL"
AUTO_INTERVAL=$AUTO_INTERVAL
GITHUB_REPO="$GITHUB_REPO"
GITHUB_BRANCH="$GITHUB_BRANCH"
GITHUB_FILE="$GITHUB_FILE"
EOF
}

show_menu() {
  clear
  echo "================================"
  echo "🐱 CatWhiteVPN - Менеджер v3.0"
  echo "================================"
  echo "1. Парсить и проверять конфиги"
  echo "2. Настроить URL для GET-проверки"
  echo "3. Показать статистику"
  echo "4. Настроить автозапуск (интервал)"
  echo "5. Настроить количество конфигов"
  echo "6. Перезагрузить ноутбук"
  echo "7. Залить на GitHub"
  echo "8. Обновить скрипт"
  echo "9. Выйти"
  echo "================================"
  echo "📊 Текущие настройки:"
  echo "  URL проверки: $CHECK_URL"
  echo "  Макс. конфигов: $MAX_CONFIGS"
  echo "  Автоинтервал: ${AUTO_INTERVAL}h"
  echo "  GitHub: $GITHUB_REPO"
  echo "================================"
  read -p "Выберите пункт: " choice
}

setup_check_url() {
  read -p "Введите URL для GET-проверки (например, https://t.me): " new_url
  if [[ -n "$new_url" ]]; then
    CHECK_URL="$new_url"
    save_config
    log "✅ URL проверки обновлён: $CHECK_URL"
  fi
}

setup_max_configs() {
  read -p "Введите максимальное количество конфигов (100-5000): " new_max
  if [[ "$new_max" =~ ^[0-9]+$ ]] && [[ $new_max -ge 100 ]] && [[ $new_max -le 5000 ]]; then
    MAX_CONFIGS=$new_max
    save_config
    log "✅ Максимум конфигов обновлён: $MAX_CONFIGS"
  else
    echo "❌ Введите число от 100 до 5000"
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
      log "✅ Автозапуск установлен: каждые $AUTO_INTERVAL часов"
    else
      crontab -l 2>/dev/null | grep -v "$SCRIPT_NAME" | crontab -
      log "✅ Автозапуск отключён"
    fi
  else
    echo "❌ Введите число от 0 до 168"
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

# Функция проверки конфига через реальный Xray
check_config() {
  local config_line="$1"
  local test_url="$2"
  
  # Проверяем, что Xray установлен
  if [[ ! -x "$XRAY_PATH" ]]; then
    log "❌ Xray не найден! Установи: sudo bash -c \"\$(curl -L https://github.com/XTLS/Xray-install/raw/main/install-release.sh)\" @ install"
    return 1
  fi
  
  # Парсим параметры из конфига
  local address=$(echo "$config_line" | grep -oP '@\K[^:]+')
  local port=$(echo "$config_line" | grep -oP ':\K[0-9]+(?=\?)')
  local uuid=$(echo "$config_line" | grep -oP '(?<=vless://)[^@]+')
  local sni=$(echo "$config_line" | grep -oP 'sni=\K[^&]+')
  local public_key=$(echo "$config_line" | grep -oP 'pbk=\K[^&]+')
  local short_id=$(echo "$config_line" | grep -oP 'sid=\K[^&]+')
  
  # Проверяем, что все параметры есть
  if [[ -z "$address" || -z "$port" || -z "$uuid" || -z "$sni" || -z "$public_key" ]]; then
    return 1
  fi
  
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
  $XRAY_PATH -config "$XRAY_CONFIG" > /dev/null 2>&1 &
  local xray_pid=$!
  sleep 2
  
  # Проверяем через curl с SOCKS5 прокси
  local response=$(curl -s -x socks5h://127.0.0.1:10808 -m 5 "$test_url" 2>/dev/null | head -c 1000)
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
  for url in "${SOURCES[@]}"; do
    log "📥 Загрузка: $url"
    curl -sL --connect-timeout 10 "$url" >> "$temp_file" 2>/dev/null
    sleep 0.3
  done

  # Фильтруем только vless-конфиги
  grep -E '^vless://' "$temp_file" | head -n $MAX_CONFIGS > /tmp/configs_filtered.txt
  local total_configs=$(wc -l < /tmp/configs_filtered.txt)
  log "📊 Найдено конфигов: $total_configs"

  if [[ $total_configs -eq 0 ]]; then
    log "❌ Конфиги не найдены! Проверь источники."
    return
  fi

  # Проверяем каждый
  local checked=0
  local passed=0
  
  while IFS= read -r line; do
    ((checked++))
    echo -ne "\r🔄 Проверка $checked/$total_configs (найдено: $passed)..."
    
    if check_config "$line" "$CHECK_URL"; then
      echo "$line" >> "$checked_file"
      ((passed++))
    fi
  done < /tmp/configs_filtered.txt

  echo ""

  # Сохраняем результат
  cp "$checked_file" "$OUTPUT_FILE"
  local final_count=$(wc -l < "$OUTPUT_FILE")
  
  log "✅ Готово! Рабочих конфигов: $final_count из $total_configs"
  log "📁 Сохранено в: $OUTPUT_FILE"
  
  # Показываем первые 5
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
    echo "❌ Файл $OUTPUT_FILE не найден. Сначала запусти парсинг."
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
  
  if [[ $? -ne 0 ]]; then
    echo "❌ Не удалось скачать новую версию"
    return
  fi
  
  # Проверяем, что скачался скрипт
  if [[ ! -s "$temp_file" ]]; then
    echo "❌ Пустой файл"
    return
  fi
  
  # Проверяем версию (есть ли строка v3.0)
  if grep -q "CatWhiteVPN - Менеджер v3.0" "$temp_file"; then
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
    echo "❌ Файл с конфигами не найден. Сначала запусти парсинг."
    return
  fi
  local count=$(wc -l < "$OUTPUT_FILE")
  echo "📊 Статистика:"
  echo "  Всего конфигов: $count"
  echo "  Дата: $(date -r "$OUTPUT_FILE")"
  echo "  URL проверки: $CHECK_URL"
  echo "  Максимум: $MAX_CONFIGS"
}

# =========================== MAIN ===========================
load_config

# Автоматический режим
if [[ "$1" == "--auto" ]]; then
  parse_and_check
  if [[ -f "$OUTPUT_FILE" ]]; then
    push_to_github
  fi
  exit 0
fi

# Интерактивный режим
while true; do
  show_menu
  case $choice in
    1) parse_and_check ;;
    2) setup_check_url ;;
    3) show_stats ;;
    4) setup_auto_interval ;;
    5) setup_max_configs ;;
    6) reboot_system ;;
    7) push_to_github ;;
    8) update_script ;;
    9) echo "👋 Выход..."; exit 0 ;;
    *) echo "❌ Неверный выбор" ;;
  esac
  read -p "Нажмите Enter для продолжения..."
done
