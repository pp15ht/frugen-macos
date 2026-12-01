#!/bin/bash
set -e

# 1. Установка зависимостей
brew install cmake pkg-config json-c

# 2. Клонирование актуального репозитория (Codeberg)
rm -rf /tmp/frugen
git clone https://codeberg.org/IPMITool/frugen.git /tmp/frugen

# 2.5 Применение патча для macOS (если файл существует)
if [ -f "$HOME/frugen-macos.patch" ]; then
  git -C /tmp/frugen apply "$HOME/frugen-macos.patch"
fi

# 3. Конфигурация
cmake -S /tmp/frugen -B /tmp/frugen/build \
  -DCMAKE_PREFIX_PATH="$(brew --prefix)" \
  -DCMAKE_INSTALL_PREFIX="$HOME/.local" \
  -DCMAKE_BUILD_TYPE=Release \
  -DLIBFRU_STATIC=ON

# 4. Сборка
cmake --build /tmp/frugen/build -j"$(sysctl -n hw.ncpu)"

# 5. Установка
cmake --install /tmp/frugen/build

# 6. Очистка
rm -rf /tmp/frugen

echo "Готово. frugen установлен в $HOME/.local/bin"
