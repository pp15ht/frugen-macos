# frugen-macos

Скрипт автоматической сборки и патч совместимости для компиляции [IPMITool/frugen](https://codeberg.org/IPMITool/frugen) на macOS (Apple Silicon и Intel).

## Быстрая установка в одну команду

```bash
curl -fsSL https://raw.githubusercontent.com/pp15ht/frugen-macos/main//frugen-macos/main/install_frugen.sh | bash
```

*(Если `~/.local/bin` ещё не добавлен в `PATH`, выполните: `echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc && source ~/.zshrc`)*

## Что исправляет патч
* Подключает `<machine/endian.h>` вместо `<endian.h>` на macOS.
* Подавляет предупреждения `-Wunused-macros` для `_GNU_SOURCE` и `_DEFAULT_SOURCE`.
* Исправляет спецификатор формата `fprintf` (`%02hX`) для строгого режима `-Werror` в Apple Clang.
