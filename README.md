# frugen-macos

Скрипт автоматической сборки и патч совместимости для компиляции [IPMITool/frugen](https://codeberg.org) на macOS (Apple Silicon и Intel).

## Что исправляет патч
* Подключает `<machine/endian.h>` вместо `<endian.h>` на macOS.
* Подавляет предупреждения `-Wunused-macros` для `_GNU_SOURCE` и `_DEFAULT_SOURCE`.
* Исправляет спецификатор формата `fprintf` (`%02hX`) для строгого режима `-Werror` в Apple Clang.

## Установка

```bash
cp install_frugen.sh frugen-macos.patch ~/
chmod +x ~/install_frugen.sh
~/install_frugen.sh
```
