#!/bin/bash
set -e

# 1. Установка зависимостей
brew install cmake pkg-config json-c

# 2. Загрузка патча для macOS (если отсутствует локально)
if [ ! -f "$HOME/frugen-macos.patch" ]; then
  curl -fsSL https://raw.githubusercontent.com/pp15ht/frugen-macos/main//frugen-macos/main/frugen-macos.patch -o "$HOME/frugen-macos.patch"
fi

# 3. Клонирование актуального репозитория (Codeberg)
rm -rf /tmp/frugen
git clone https://codeberg.org/IPMITool/frugen.git /tmp/frugen

# 4. Применение патча для macOS
git -C /tmp/frugen apply "$HOME/frugen-macos.patch"

# 5. Конфигурация
cmake -S /tmp/frugen -B /tmp/frugen/build \
  -DCMAKE_PREFIX_PATH="$(brew --prefix)" \
  -DCMAKE_INSTALL_PREFIX="$HOME/.local" \
  -DCMAKE_BUILD_TYPE=Release \
  -DLIBFRU_STATIC=ON

# 6. Сборка
cmake --build /tmp/frugen/build -j"$(sysctl -n hw.ncpu)"

# 7. Установка
cmake --install /tmp/frugen/build

# 8. Очистка
rm -rf /tmp/frugen

echo "Готово. frugen установлен в $HOME/.local/bin"
