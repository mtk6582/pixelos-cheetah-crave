# PixelOS for Google Pixel 7 Pro (cheetah)

Конфигурация удалённой сборки PixelOS 16 QPR2 для Pixel 7 Pro на Crave.io.

## Состав

- официальный manifest PixelOS, ветка `sixteen-qpr2`;
- device trees `cheetah`, `pantah`, `gs201`, `gs-common`;
- prebuilt kernels `pantah-kernels`;
- proprietary blobs для `cheetah`;
- автоматическое подключение конфигурации PixelOS к product `aosp_cheetah` и запуск `m pixelos`.

## Настройка проекта Crave

В разделе **Projects → Create Project** укажите:

| Поле | Значение |
|---|---|
| Project Name | `PixelOS-cheetah` |
| Source Provider | `Git` |
| Source URL | `https://github.com/mtk6582/pixelos-cheetah-crave.git` |
| Branch | `main` |
| Pull Submodules | выключено |
| Platform | `Linux` |
| Command Shell | `/bin/bash` |
| Build Command | `./build-crave.sh` |

В качестве Build Image выберите доступный в вашей команде образ для сборки
Android/AOSP. Он должен содержать JDK 21, `repo`, Git LFS и стандартные
зависимости AOSP.

Рекомендуемые Build Artifacts:

```text
pixelos/out/target/product/cheetah/*.zip
pixelos/out/target/product/cheetah/*.img
pixelos/out/target/product/cheetah/*.json
```

## Ручной запуск на Crave

Клонируйте этот репозиторий в рабочем задании Crave и выполните:

```bash
chmod +x build-crave.sh scripts/configure-cheetah.sh
./build-crave.sh
```

Можно задать число потоков явно:

```bash
JOBS=32 ./build-crave.sh
```

Готовые файлы появятся в:

```text
pixelos/out/target/product/cheetah
```

## Примечания

- Требуется Linux-окружение Crave с установленными `repo`, Git LFS и зависимостями AOSP.
- Первая синхронизация занимает сотни гигабайт. Рабочий диск желательно иметь не меньше 400 ГБ.
- Конфигурация создаёт неофициальную сборку с тестовыми ключами. Для публикации OTA нужны собственные release keys и отдельная настройка подписи.
