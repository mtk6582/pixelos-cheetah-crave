# PixelOS for Google Pixel 7 Pro (cheetah)

Конфигурация удалённой сборки PixelOS 16 для Pixel 7 Pro на Crave.io.

## Состав

- официальный manifest PixelOS, ветка `sixteen`;
- device trees `cheetah`, `pantah`, `gs201`, `gs-common`;
- prebuilt kernels `pantah-kernels`;
- proprietary blobs для `cheetah`;
- автоматическое подключение конфигурации PixelOS к product `aosp_cheetah` и запуск `mka bacon`.

## Запуск на Crave

Клонируйте этот репозиторий в рабочем задании Crave и выполните:

```bash
chmod +x build-crave.sh scripts/configure-cheetah.sh
./build-crave.sh "$HOME/pixelos"
```

Можно задать число потоков явно:

```bash
JOBS=32 ./build-crave.sh "$HOME/pixelos"
```

Готовые файлы появятся в:

```text
$HOME/pixelos/out/target/product/cheetah
```

## Примечания

- Требуется Linux-окружение Crave с установленными `repo`, Git LFS и зависимостями AOSP.
- Первая синхронизация занимает сотни гигабайт. Рабочий диск желательно иметь не меньше 400 ГБ.
- Конфигурация создаёт неофициальную сборку с тестовыми ключами. Для публикации OTA нужны собственные release keys и отдельная настройка подписи.
