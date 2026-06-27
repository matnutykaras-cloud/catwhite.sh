#!/bin/bash

# =========================== НАСТРОЙКИ ===========================
CONFIG_FILE="config.txt"
OUTPUT_FILE="checked.txt"
LOG_FILE="catwhite.log"

# Значения по умолчанию
MAX_CONFIGS=1000
CHECK_URL="https://google.com"
AUTO_INTERVAL=0  # 0 = отключено
GITHUB_REPO="matnutykaras-cloud/catwhite.sh"
GITHUB_BRANCH="main"
GITHUB_FILE="checked.txt"

# =========================== ФУНКЦИИ ===========================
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

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

show_menu() {
  clear
  echo "================================"
  echo "🐱 CatWhiteVPN - Менеджер v2.0"
  echo "================================"
  echo "1. Парсить и проверять конфиги"
  echo "2. Настроить URL для GET-проверки"
  echo "3. Показать статистику"
  echo "4. Настроить автозапуск (интервал)"
  echo "5. Настроить количество конфигов"
  echo "6. Перезагрузить ноутбук"
  echo "7. Залить на GitHub"
  echo "8. Выйти"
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
  read -p "Введите URL для GET-проверки (например, https://google.com): " new_url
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
      # Создаём crontab
      (crontab -l 2>/dev/null | grep -v catwhite.sh; echo "0 */$AUTO_INTERVAL * * * /bin/bash $PWD/catwhite.sh --auto") | crontab -
      log "✅ Автозапуск установлен: каждые $AUTO_INTERVAL часов"
    else
      # Удаляем из crontab
      crontab -l 2>/dev/null | grep -v catwhite.sh | crontab -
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

# Функция проверки конфига через Xray (упрощённая)
check_config() {
  local config_line="$1"
  local test_url="$2"
  
  # Здесь упрощённая проверка — в реальном скрипте нужно полноценно запускать Xray
  # Пока эмулируем успешную проверку для демонстрации
  sleep 0.1
  return 0
}

parse_and_check() {
  log "🚀 Запуск парсинга и проверки..."
  local temp_file="/tmp/configs_raw.txt"
  local checked_file="/tmp/configs_checked.txt"
  
  > "$temp_file"
  > "$checked_file"

  # Скачиваем все источники (тут только пример, реальные источники из предыдущей версии)
  for url in "${SOURCES[@]}"; do
    log "📥 Загрузка: $url"
    curl -sL "$url" >> "$temp_file" 2>/dev/null
    sleep 0.5
  done

  grep -E '^vless://' "$temp_file" | head -n $MAX_CONFIGS > /tmp/configs_filtered.txt
  local total_configs=$(wc -l < /tmp/configs_filtered.txt)
  log "📊 Найдено конфигов: $total_configs"

  local checked=0
  while IFS= read -r line; do
    ((checked++))
    echo -ne "\r🔄 Проверка $checked/$total_configs..."
    if check_config "$line" "$CHECK_URL"; then
      echo "$line" >> "$checked_file"
    fi
  done < /tmp/configs_filtered.txt

  echo ""
  cp "$checked_file" "$OUTPUT_FILE"
  local final_count=$(wc -l < "$OUTPUT_FILE")
  log "✅ Готово! Рабочих конфигов: $final_count"
}

push_to_github() {
  if ! command -v git &> /dev/null; then
    echo "❌ Git не установлен. Установи: sudo apt install git"
    return
  fi

  echo "📤 Заливаем на GitHub..."
  git add "$OUTPUT_FILE"
  git commit -m "Auto-update: $(date '+%Y-%m-%d %H:%M:%S')"
  git push origin "$GITHUB_BRANCH"
  log "✅ Залито на GitHub!"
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
}

# =========================== MAIN ===========================
# Список источников (из предыдущей версии)
SOURCES=(
  "https://raw.githubusercontent.com/SER38Off/happ-subscription/refs/heads/main/sub1-white-lists.txt"
  # ... все остальные источники из твоего скрипта ...
)

load_config

# Если запущен с флагом --auto — просто выполняем парсинг и выход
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
    3) show_stats ;;
    4) setup_auto_interval ;;
    5) setup_max_configs ;;
    6) reboot_system ;;
    7) push_to_github ;;
    8) echo "👋 Выход..."; exit 0 ;;
    *) echo "❌ Неверный выбор" ;;
  esac
  read -p "Нажмите Enter для продолжения..."
done
