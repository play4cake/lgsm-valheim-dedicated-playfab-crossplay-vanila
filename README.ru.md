<p align="center"><img src="docs/banner.png" alt="Выделенный сервер Valheim" width="100%"></p>

<p align="center"><a href="README.md">English</a> · <b>Русский</b></p>

<p align="center">
  <img src="https://img.shields.io/badge/game-Valheim-c8963e" alt="Valheim">
  <img src="https://img.shields.io/badge/LinuxGSM-vhserver-2f6f8f" alt="LinuxGSM">
  <img src="https://img.shields.io/badge/Docker-ready-2496ed?logo=docker&logoColor=white" alt="Docker">
  <img src="https://img.shields.io/badge/Podman-Quadlet-892ca0?logo=podman&logoColor=white" alt="Podman">
  <img src="https://img.shields.io/badge/crossplay-PlayFab-3fd6a6" alt="Crossplay">
  <img src="https://img.shields.io/badge/license-MIT-lightgrey" alt="MIT">
</p>

# ⚔️ Выделенный сервер Valheim

Готовый сервер Valheim для игры с друзьями. Работает в контейнере через [LinuxGSM](https://linuxgsm.com),
запускается в Docker или Podman, кроссплей включён: игроки из Steam и Xbox / Game Pass играют вместе.

Без модов, чистая ванильная игра. Это те же настройки, что стоят на нашем сервере.

## ✨ Что внутри

- 🎮 **Кроссплей.** Игроки Steam, Xbox, Game Pass и Microsoft Store заходят в один мир по 6-значному коду.
- 🔄 **Всегда свежая версия.** LinuxGSM обновляет игру при каждом старте и проверяет обновления раз в час.
- 💾 **Надёжные сохранения.** Автосейв раз в час, 4 резервные копии игры, мир сохраняется при остановке контейнера.
- 🩺 **Рабочая проверка здоровья.** Стандартная проверка зависает при кроссплее, поэтому мы смотрим, жив ли процесс сервера.
- 🐳 **Docker или 🦭 Podman.** `compose.yaml` для Docker и юнит Quadlet для Podman с автообновлением и откатом.
- ⚙️ **Один файл настроек.** Всё в `.env`. `setup.sh` сам делает из него конфиг LinuxGSM.

<p align="center"><img src="docs/lgsm-details.png" alt="vhserver details" width="100%"></p>

## 🌍 Настройки мира

При первом старте создаётся новый чистый мир. По умолчанию:

| | |
| --- | --- |
| 🏷️ Название сервера | `Default World` |
| 🔑 Пароль | `00000` (обязательно поменяйте) |
| 🗺️ Мир | `DefaultWorld` |
| ⚔️ Бои | сложные |
| 💀 Штраф за смерть | лёгкий |
| 🪵 Ресурсы | больше |
| 🐺 Набеги | реже, по игрокам |
| 🌀 Порталы | лёгкие (проходит всё) |
| 🔨 Строительство | без затрат |

Не нравится? Поменяйте `WORLD_MODIFIERS` в `.env` или удалите строку, чтобы играть в обычную игру.

## 📦 Что нужно

- 🐧 Сервер на Linux: 2 ядра, 4 ГБ памяти и около 5 ГБ на диске
- 🐳 Docker с плагином compose **или** 🦭 Podman 4.4+ (для Quadlet)
- 🔓 Открытые UDP-порты **2456–2458** на файрволе и проброс на роутере

## 🚀 Запуск в Docker

```bash
git clone https://github.com/play4cake/lgsm-valheim-dedicated-playfab-crossplay-vanila.git valheim
cd valheim
cp .env.example .env
nano .env                 # своё название и пароль
sudo ./setup.sh           # создаст ./data и конфиг LinuxGSM
docker compose up -d
```

При первом старте игра скачивается (около 2 ГБ). Подождите 5–10 минут.

Посмотреть, что происходит:

```bash
docker compose logs -f
docker exec -it -u linuxgsm lgsm-valheim ./vhserver details
```

## 🦭 Запуск в Podman

```bash
cp .env.example .env
nano .env                 # DATA_DIR лучше абсолютный, например /opt/valheim
sudo ./setup.sh --podman  # ещё и поставит /etc/containers/systemd/lgsm-valheim.container
sudo systemctl start lgsm-valheim
```

После перезагрузки сервер поднимется сам. Логи: `journalctl -u lgsm-valheim -f`.

Обновить образ: `sudo podman auto-update`. Если новый образ не станет здоровым, Podman откатит его обратно.

## 🔗 Как подключиться

- **Steam, по IP:** в игре *Присоединиться → Подключиться по IP*, адрес `ip.вашего.сервера:2456`.
- **Кроссплей, по коду:** найдите код в логе и отправьте друзьям:

  ```bash
  grep -h "join code" data/log/console/vhserver-console.log | tail -1
  ```

> Код меняется после каждого перезапуска. С кроссплеем сервер не отвечает на запросы Steam,
> поэтому некоторые сайты со списками серверов показывают его выключенным. Это нормально.

## ⚙️ Настройки (.env)

| Настройка | По умолчанию | Что значит |
| --- | --- | --- |
| `SERVER_NAME` | `Default World` | Название в списке серверов |
| `SERVER_PASSWORD` | `00000` | От 5 символов, не должен быть частью названия |
| `WORLD_NAME` | `DefaultWorld` | Имя файла мира, без пробелов |
| `PUBLIC` | `1` | `1` = виден в общем списке, `0` = скрыт |
| `CROSSPLAY` | `1` | `1` = кроссплей по коду, `0` = только Steam |
| `WORLD_MODIFIERS` | наш пресет | То же, что *Свои настройки* в меню мира |
| `SAVE_INTERVAL` | `3600` | Автосейв, секунды |
| `BACKUPS` | `4` | Сколько резервных копий хранит игра |
| `PORT` / `PORT_LAST` | `2456` / `2458` | Три UDP-порта подряд |
| `DATA_DIR` | `./data` | Файлы игры, миры и логи |
| `IMAGE` | `gameserver:vh` | Официальный образ LinuxGSM |

После изменений: `sudo ./setup.sh`, затем перезапустите контейнер.

## 💾 Резервные копии и свой мир

Миры лежат в `data/.config/unity3d/IronGate/Valheim/worlds_local/`.

- 📤 **Сделать копию:** остановите сервер и скопируйте `<WORLD_NAME>.db` и `<WORLD_NAME>.fwl`.
- 📥 **Принести свой мир:** остановите сервер, положите туда свои `.db` и `.fwl`, впишите в `WORLD_NAME`
  имя файла без расширения, запустите `sudo ./setup.sh` и стартуйте снова.
- 🗂️ Игра сама хранит копии в той же папке (`BACKUPS`, каждые 2 и 12 часов).

## 🛠️ Полезные команды

| Команда | Что делает |
| --- | --- |
| `./vhserver details` | Сведения о сервере, порты, пароль, статус |
| `./vhserver update` | Обновить игру прямо сейчас |
| `./vhserver restart` | Перезапуск (игроков выкинет) |
| `./vhserver console` | Консоль сервера, выход Ctrl+B, затем D |

Команды запускаются внутри контейнера: `docker exec -it -u linuxgsm lgsm-valheim <команда>`
(Podman: `podman exec -it -u linuxgsm lgsm-valheim <команда>`).

## ❓ Если что-то не так

- **Сразу после старта контейнер «unhealthy».** Игра ещё качается. Подождите, статус исправится сам.
- **Никто не может подключиться.** Проверьте UDP 2456–2458 на файрволе и на роутере.
- **Сервер сразу останавливается.** Чаще всего дело в пароле: от 5 символов и не часть названия.

## 🙏 Спасибо

- [LinuxGSM](https://linuxgsm.com) и его [образы Docker](https://github.com/GameServerManagers/docker-gameserver)
- [Iron Gate](https://www.valheimgame.com) за Valheim

Проект не связан с Iron Gate и Coffee Stain. Наши файлы под [лицензией MIT](LICENSE).
