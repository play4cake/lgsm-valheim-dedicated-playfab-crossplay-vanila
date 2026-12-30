<p align="center"><img src="docs/banner.png" alt="Valheim dedicated server" width="100%"></p>

<p align="center"><a href="#english">🇬🇧 English</a> · <a href="#russian">🇷🇺 Русский</a></p>

<p align="center">
  <a href="https://github.com/play4cake/lgsm-valheim-dedicated-playfab-crossplay-vanila/releases"><img src="https://img.shields.io/github/v/release/play4cake/lgsm-valheim-dedicated-playfab-crossplay-vanila?style=flat-square&amp;color=7cc4ff&amp;labelColor=231b4a" alt="Release"></a>
  <a href="https://github.com/play4cake/lgsm-valheim-dedicated-playfab-crossplay-vanila/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/play4cake/lgsm-valheim-dedicated-playfab-crossplay-vanila/ci.yml?branch=main&amp;label=CI&amp;style=flat-square&amp;labelColor=231b4a" alt="CI"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/play4cake/lgsm-valheim-dedicated-playfab-crossplay-vanila?style=flat-square&amp;color=a99be0&amp;labelColor=231b4a" alt="License: MIT"></a>
  <img src="https://img.shields.io/badge/game-Valheim-c8963e?style=flat-square&amp;labelColor=231b4a" alt="Valheim">
  <img src="https://img.shields.io/badge/LinuxGSM-vhserver-2f6f8f?style=flat-square&amp;labelColor=231b4a" alt="LinuxGSM">
  <img src="https://img.shields.io/badge/Docker-ready-2496ed?logo=docker&amp;logoColor=white&amp;style=flat-square&amp;labelColor=231b4a" alt="Docker">
  <img src="https://img.shields.io/badge/Podman-Quadlet-892ca0?logo=podman&amp;logoColor=white&amp;style=flat-square&amp;labelColor=231b4a" alt="Podman">
  <img src="https://img.shields.io/badge/crossplay-PlayFab-3fd6a6?style=flat-square&amp;labelColor=231b4a" alt="Crossplay">
  <img src="https://img.shields.io/badge/Steam_achievements-work-2ea44f?logo=steam&amp;logoColor=white&amp;style=flat-square&amp;labelColor=231b4a" alt="Steam achievements work">
</p>

<p align="center">
  <img src="docs/badges/join-code.svg" alt="Join by a 6-digit code or by IP">
  <img src="docs/badges/saves.svg" alt="The world is saved every hour, 4 backups">
  <img src="docs/badges/auto-update.svg" alt="LinuxGSM updates the game on every start">
  <img src="docs/badges/health-check.svg" alt="Health check of the game process">
  <img src="docs/badges/languages.svg" alt="Documentation in English and Russian">
</p>

<a id="contents"></a>

## 📖 Contents · Содержание

| 🇬🇧 English | 🇷🇺 Русский |
| --- | --- |
| [⚔️ Valheim dedicated server](#english) | [⚔️ Выделенный сервер Valheim](#russian) |
| [✨ What you get](#en-what-you-get) | [✨ Что внутри](#ru-what-you-get) |
| [🌍 World settings](#en-world-settings) | [🌍 Настройки мира](#ru-world-settings) |
| [📦 What you need](#en-what-you-need) | [📦 Что нужно](#ru-what-you-need) |
| [🚀 Start with Docker](#en-start-with-docker) | [🚀 Запуск в Docker](#ru-start-with-docker) |
| [🦭 Start with Podman](#en-start-with-podman) | [🦭 Запуск в Podman](#ru-start-with-podman) |
| [🧰 Without compose: docker run, podman run](#en-without-compose) | [🧰 Без compose: docker run, podman run](#ru-without-compose) |
| [🔗 How to join](#en-how-to-join) | [🔗 Как подключиться](#ru-how-to-join) |
| [⚙️ Settings (.env)](#en-settings-env) | [⚙️ Настройки (.env)](#ru-settings-env) |
| [💾 Backups and your own world](#en-backups-and-your-own-world) | [💾 Резервные копии и свой мир](#ru-backups-and-your-own-world) |
| [🛠️ Useful commands](#en-useful-commands) | [🛠️ Полезные команды](#ru-useful-commands) |
| [❓ Problems](#en-problems) | [❓ Если что-то не так](#ru-problems) |
| [🙏 Thanks](#en-thanks) | [🙏 Спасибо](#ru-thanks) |

<a id="english"></a>

# ⚔️ Valheim dedicated server

A ready-to-run Valheim server for your friends. It runs in a container with [LinuxGSM](https://linuxgsm.com),
works with Docker or Podman, and has crossplay on: Steam and Xbox / Game Pass players can play together.

No mods, pure vanilla game. These are the same settings we use on our own server.

| | At a glance |
| --- | --- |
| 🎮 Who can join | Steam players by IP, Steam, Xbox, Game Pass and Microsoft Store players by a 6-digit code |
| 🌍 World | a new one on the first start, or your own; difficulty and world modifiers are set in `.env` |
| 💾 Saves | every hour and when the container stops, plus 4 backups made by the game |
| 🐳 Runs on | LinuxGSM image `gameserver:vh` with Docker compose, `docker run`, `podman run` or Podman Quadlet |
| 📦 Needs | 2 CPU cores, 4 GB of RAM, about 5 GB of disk, UDP 2456–2458 |

<a id="en-what-you-get"></a>
## ✨ What you get

- 🎮 **Crossplay.** Steam, Xbox, Game Pass and Microsoft Store players join the same world with a 6-digit join code.
- 🏆 **Achievements work.** The world preset is tested on our own server: Steam achievements keep counting with it.
- 🔄 **Always up to date.** LinuxGSM updates the game on every start and checks for updates every hour.
- 💾 **Saves you can trust.** Autosave every hour, 4 game backups, and the world is saved properly when the container stops.
- 🩺 **Health check that works.** The stock check can hang with crossplay on, so we check that the server process is alive.
- 🐳 **Docker or 🦭 Podman.** `compose.yaml` for Docker, a Quadlet unit for Podman with auto-update and rollback.
- ⚙️ **One settings file.** Everything is in `.env`. `setup.sh` turns it into the LinuxGSM config.

<p align="center"><img src="docs/lgsm-details.png" alt="vhserver details" width="100%"></p>

<p align="center"><img src="docs/how-it-works.png" alt="How it works: setup.sh turns .env and the templates into the LinuxGSM config, the container runs the vanilla Valheim server from the data folder, Steam players join by IP and crossplay players by a code through PlayFab" width="100%"></p>

<a id="en-world-settings"></a>
## 🌍 World settings

A clean new world is created on the first start. Defaults:

| | |
| --- | --- |
| 🏷️ Server name | `Default World` |
| 🔑 Password | `00000` (please change it) |
| 🗺️ World | `DefaultWorld` |
| ⚔️ Combat | hard |
| 💀 Death penalty | casual |
| 🪵 Resources | more |
| 🐺 Raids | less, based on players |
| 🌀 Portals | casual (everything can go through) |
| 🔨 Building | no build cost |

<p align="center"><img src="docs/world-preset.png" alt="The world preset: combat hard, death penalty casual, resources more, raids less, portals casual, raids by player, free building, with the server flag of each setting" width="100%"></p>

🏆 **This preset is tested and does not turn off Steam achievements.** We play with it on our own server
(Valheim 1.0, December 2026): achievement progress keeps counting, *no build cost* included.
Console cheats (`devcommands`) are a different story: they do turn achievements off for that character and world.

Don't like it? Change `WORLD_MODIFIERS` in `.env` or remove it to play the normal game.

<a id="en-what-you-need"></a>
## 📦 What you need

- 🐧 A Linux server with 2 CPU cores, 4 GB RAM and about 5 GB of free disk
- 🐳 Docker with the compose plugin, **or** 🦭 Podman 4.4+ (for Quadlet)
- 🔓 UDP ports **2456–2458** open in your firewall and forwarded on your router

<a id="en-start-with-docker"></a>
## 🚀 Start with Docker

```bash
git clone https://github.com/play4cake/lgsm-valheim-dedicated-playfab-crossplay-vanila.git valheim
cd valheim
cp .env.example .env
nano .env
sudo ./setup.sh
docker compose up -d
```

- In `.env` set your server name and password.
- `setup.sh` creates `./data` and the LinuxGSM config.

The first start downloads the game (about 2 GB). Give it 5–10 minutes.

Watch it:

```bash
docker compose logs -f
docker exec -it -u linuxgsm lgsm-valheim ./vhserver details
```

<p align="center"><img src="docs/terminal-setup.svg" alt="Animated terminal: setup.sh writes the config and prints the ports, docker compose starts the server, the join code is found in the log" width="100%"></p>

<a id="en-start-with-podman"></a>
## 🦭 Start with Podman

```bash
cp .env.example .env
nano .env
sudo ./setup.sh --podman
sudo systemctl start lgsm-valheim
```

- In `.env` set the name and password. For `DATA_DIR` an absolute path is best, for example `/opt/valheim`.
- `setup.sh --podman` also installs `/etc/containers/systemd/lgsm-valheim.container`.

The server starts again after a reboot on its own. Logs: `journalctl -u lgsm-valheim -f`.

Image updates: `sudo podman auto-update`. If the new image doesn't become healthy, Podman rolls back.

<a id="en-without-compose"></a>
## 🧰 Without compose: docker run, podman run

`podman compose up -d` works with the same `compose.yaml` (Podman needs `podman-compose` or the Docker compose plugin for that).

No compose at all? This is the same container in one command. `.env` and `setup.sh` stay as they are:

```bash
sudo ./setup.sh
set -a; . ./.env; set +a
docker run -d --name "${CONTAINER_NAME:-lgsm-valheim}" --restart unless-stopped \
  -p "${PORT:-2456}-${PORT_LAST:-2458}:${PORT:-2456}-${PORT_LAST:-2458}/udp" \
  -v "$(readlink -m "${DATA_DIR:-./data}"):/data" \
  --health-cmd "pgrep -f '[v]alheim_server' | xargs -r ps -o stat= -p | grep -qv Z" \
  --health-interval 90s --health-timeout 10s --health-start-period 15m --health-retries 4 \
  --stop-timeout 120 --log-opt max-size=2m --log-opt max-file=5 \
  "${IMAGE:-docker.io/gameservermanagers/gameserver:vh}"
```

- `setup.sh` creates `./data` and the LinuxGSM config, as above.
- `set -a; . ./.env; set +a` loads the same `.env` that compose uses into your shell.

Podman, logs and updates:

- 🦭 **Podman:** the same command with `sudo podman run`. On SELinux systems (Fedora, RHEL, Rocky) write `/data:Z` instead of `/data`. After a reboot a `podman run` container starts again only with `podman-restart.service` turned on, so for a server the Quadlet unit above is better.
- 📜 Logs: `docker logs -f lgsm-valheim`. Stop and remove: `docker rm -f lgsm-valheim` (the game stays in `DATA_DIR`). Update the image: `docker pull` the same image, `docker rm -f lgsm-valheim` and run the command again.

<a id="en-how-to-join"></a>
## 🔗 How to join

<p align="center"><img src="docs/how-to-join.png" alt="Two ways to join: by IP 203.0.113.10:2456 from Steam, or by a 6-digit crossplay code from the log of the server" width="100%"></p>

- **Steam, by IP:** in the game choose *Join game → Join IP* and enter `your.server.ip:2456`.
- **Crossplay, by code:** find the join code in the log and share it with your friends:

  ```bash
  grep -h "join code" data/log/console/vhserver-console.log | tail -1
  ```

> The code changes after every restart. With crossplay on, the server doesn't answer Steam queries,
> so some server-list websites show it as offline. That's normal.

<a id="en-settings-env"></a>
## ⚙️ Settings (.env)

| Setting | Default | What it means |
| --- | --- | --- |
| `SERVER_NAME` | `Default World` | Name in the server list |
| `SERVER_PASSWORD` | `00000` | 5+ characters, must not be part of the name |
| `WORLD_NAME` | `DefaultWorld` | World file name, no spaces |
| `PUBLIC` | `1` | `1` = show in the public list, `0` = hidden |
| `CROSSPLAY` | `1` | `1` = crossplay with join code, `0` = Steam only |
| `WORLD_MODIFIERS` | our preset | Same as *Custom* in the world menu |
| `SAVE_INTERVAL` | `3600` | Autosave, seconds |
| `BACKUPS` | `4` | How many game backups to keep |
| `PORT` / `PORT_LAST` | `2456` / `2458` | Three UDP ports in a row |
| `DATA_DIR` | `./data` | Game files, worlds and logs |
| `IMAGE` | `gameserver:vh` | Official LinuxGSM image |

After a change: `sudo ./setup.sh`, then restart the container.

<a id="en-backups-and-your-own-world"></a>
## 💾 Backups and your own world

<p align="center"><img src="docs/saves.png" alt="The world is saved every hour; the game keeps 4 backups, the newest after 2 hours and older ones 12 hours apart; when the container stops, LinuxGSM stops the server and the world is saved" width="100%"></p>

Worlds live in `data/.config/unity3d/IronGate/Valheim/worlds_local/`.

- 📤 **Back up:** stop the server and copy the whole `<WORLD_NAME>/` folder: since Valheim 1.0 a world is a folder
  with many files. A world from an older version is two files, `<WORLD_NAME>.db` and `<WORLD_NAME>.fwl`.
- 📥 **Bring your own world:** stop the server, put your world folder there (or `.db` and `.fwl` of an older world), set
  `WORLD_NAME` to the folder name (or the file name without the extension), run `sudo ./setup.sh` and start again.
- 🗂️ The game also keeps its own backups in the same folder (`BACKUPS`, every 2 and 12 hours).

<a id="en-useful-commands"></a>
## 🛠️ Useful commands

| Command | What it does |
| --- | --- |
| `./vhserver details` | Server info, ports, password, status |
| `./vhserver update` | Update the game now |
| `./vhserver restart` | Restart (players get kicked) |
| `./vhserver console` | Server console, leave with Ctrl+B then D |

Run them inside the container: `docker exec -it -u linuxgsm lgsm-valheim <command>`
(Podman: `sudo podman exec -it -u linuxgsm lgsm-valheim <command>`).

<a id="en-problems"></a>
## ❓ Problems

- **Container is "unhealthy" right after start.** The game is still downloading. Wait, it gets healthy by itself.
- **Nobody can connect.** Check UDP 2456–2458 in the firewall and on the router.
- **Server stops right away.** Usually the password: it must be 5+ characters and not part of the name.

<a id="en-thanks"></a>
## 🙏 Thanks

- [LinuxGSM](https://linuxgsm.com) and its [Docker images](https://github.com/GameServerManagers/docker-gameserver)
- [Iron Gate](https://www.valheimgame.com) for Valheim

Not affiliated with Iron Gate or Coffee Stain. Our own files are under the [MIT license](LICENSE).

<p align="right"><a href="#contents">⬆️ Contents</a></p>

---

<a id="russian"></a>

# ⚔️ Выделенный сервер Valheim

Готовый сервер Valheim для игры с друзьями. Работает в контейнере через [LinuxGSM](https://linuxgsm.com),
запускается в Docker или Podman, кроссплей включён: игроки из Steam и Xbox / Game Pass играют вместе.

Без модов, чистая ванильная игра. Это те же настройки, что стоят на нашем сервере.

| | Коротко |
| --- | --- |
| 🎮 Кто может зайти | игроки Steam по IP; игроки Steam, Xbox, Game Pass и Microsoft Store по 6-значному коду |
| 🌍 Мир | новый при первом старте или свой; сложность и модификаторы мира задаются в `.env` |
| 💾 Сохранения | раз в час и при остановке контейнера, плюс 4 резервные копии от самой игры |
| 🐳 Где работает | образ LinuxGSM `gameserver:vh`: Docker compose, `docker run`, `podman run` или Podman Quadlet |
| 📦 Что нужно | 2 ядра, 4 ГБ памяти, около 5 ГБ на диске, UDP 2456–2458 |

<a id="ru-what-you-get"></a>
## ✨ Что внутри

- 🎮 **Кроссплей.** Игроки Steam, Xbox, Game Pass и Microsoft Store заходят в один мир по 6-значному коду.
- 🏆 **Ачивки работают.** Пресет мира проверен на нашем сервере: с ним ачивки Steam засчитываются.
- 🔄 **Всегда свежая версия.** LinuxGSM обновляет игру при каждом старте и проверяет обновления раз в час.
- 💾 **Надёжные сохранения.** Автосейв раз в час, 4 резервные копии игры, мир сохраняется при остановке контейнера.
- 🩺 **Рабочая проверка здоровья.** Стандартная проверка зависает при кроссплее, поэтому мы смотрим, жив ли процесс сервера.
- 🐳 **Docker или 🦭 Podman.** `compose.yaml` для Docker и юнит Quadlet для Podman с автообновлением и откатом.
- ⚙️ **Один файл настроек.** Всё в `.env`. `setup.sh` сам делает из него конфиг LinuxGSM.

<p align="center"><img src="docs/lgsm-details.png" alt="vhserver details" width="100%"></p>

<p align="center"><img src="docs/how-it-works.png" alt="Как устроено: setup.sh делает из .env и шаблонов конфиг LinuxGSM, контейнер запускает ванильный сервер Valheim из папки данных, игроки Steam заходят по IP, кроссплей — по коду через PlayFab" width="100%"></p>

<a id="ru-world-settings"></a>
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

<p align="center"><img src="docs/world-preset.png" alt="Пресет мира: сложные бои, лёгкий штраф за смерть, больше ресурсов, реже набеги, лёгкие порталы, набеги по игрокам, бесплатное строительство; под каждой настройкой её флаг" width="100%"></p>

🏆 **Пресет проверен и не отключает ачивки Steam.** Мы играем с ним на своём сервере
(Valheim 1.0, декабрь 2026): прогресс ачивок засчитывается, в том числе со *строительством без затрат*.
А вот консольные читы (`devcommands`) отключают ачивки для этого персонажа и мира.

Не нравится? Поменяйте `WORLD_MODIFIERS` в `.env` или удалите строку, чтобы играть в обычную игру.

<a id="ru-what-you-need"></a>
## 📦 Что нужно

- 🐧 Сервер на Linux: 2 ядра, 4 ГБ памяти и около 5 ГБ на диске
- 🐳 Docker с плагином compose **или** 🦭 Podman 4.4+ (для Quadlet)
- 🔓 Открытые UDP-порты **2456–2458** на файрволе и проброс на роутере

<a id="ru-start-with-docker"></a>
## 🚀 Запуск в Docker

```bash
git clone https://github.com/play4cake/lgsm-valheim-dedicated-playfab-crossplay-vanila.git valheim
cd valheim
cp .env.example .env
nano .env
sudo ./setup.sh
docker compose up -d
```

- В `.env` впишите своё название и пароль.
- `setup.sh` создаёт `./data` и конфиг LinuxGSM.

При первом старте игра скачивается (около 2 ГБ). Подождите 5–10 минут.

Посмотреть, что происходит:

```bash
docker compose logs -f
docker exec -it -u linuxgsm lgsm-valheim ./vhserver details
```

<p align="center"><img src="docs/terminal-setup.svg" alt="Анимированный терминал: setup.sh пишет конфиг и показывает порты, docker compose запускает сервер, код для входа находится в логе" width="100%"></p>

<a id="ru-start-with-podman"></a>
## 🦭 Запуск в Podman

```bash
cp .env.example .env
nano .env
sudo ./setup.sh --podman
sudo systemctl start lgsm-valheim
```

- В `.env` впишите название и пароль. Для `DATA_DIR` лучше абсолютный путь, например `/opt/valheim`.
- `setup.sh --podman` ещё и ставит `/etc/containers/systemd/lgsm-valheim.container`.

После перезагрузки сервер поднимется сам. Логи: `journalctl -u lgsm-valheim -f`.

Обновить образ: `sudo podman auto-update`. Если новый образ не станет здоровым, Podman откатит его обратно.

<a id="ru-without-compose"></a>
## 🧰 Без compose: docker run, podman run

`podman compose up -d` работает с тем же `compose.yaml` (Podman'у для этого нужен `podman-compose` или плагин Docker compose).

Совсем без compose? Это тот же контейнер одной командой. `.env` и `setup.sh` остаются как есть:

```bash
sudo ./setup.sh
set -a; . ./.env; set +a
docker run -d --name "${CONTAINER_NAME:-lgsm-valheim}" --restart unless-stopped \
  -p "${PORT:-2456}-${PORT_LAST:-2458}:${PORT:-2456}-${PORT_LAST:-2458}/udp" \
  -v "$(readlink -m "${DATA_DIR:-./data}"):/data" \
  --health-cmd "pgrep -f '[v]alheim_server' | xargs -r ps -o stat= -p | grep -qv Z" \
  --health-interval 90s --health-timeout 10s --health-start-period 15m --health-retries 4 \
  --stop-timeout 120 --log-opt max-size=2m --log-opt max-file=5 \
  "${IMAGE:-docker.io/gameservermanagers/gameserver:vh}"
```

- `setup.sh` создаёт `./data` и конфиг LinuxGSM, как выше.
- `set -a; . ./.env; set +a` загружает в вашу оболочку тот же `.env`, что и для compose.

Podman, логи и обновление:

- 🦭 **Podman:** та же команда с `sudo podman run`. На системах с SELinux (Fedora, RHEL, Rocky) пишите `/data:Z` вместо `/data`. Контейнер из `podman run` после перезагрузки поднимется сам, только если включён `podman-restart.service`, поэтому для сервера лучше юнит Quadlet выше.
- 📜 Логи: `docker logs -f lgsm-valheim`. Остановить и удалить: `docker rm -f lgsm-valheim` (игра останется в `DATA_DIR`). Обновить образ: `docker pull` того же образа, `docker rm -f lgsm-valheim` и снова команда выше.

<a id="ru-how-to-join"></a>
## 🔗 Как подключиться

<p align="center"><img src="docs/how-to-join.png" alt="Два способа войти: из Steam по IP 203.0.113.10:2456 или по 6-значному коду кроссплея из лога сервера" width="100%"></p>

- **Steam, по IP:** в игре *Присоединиться → Подключиться по IP*, адрес `ip.вашего.сервера:2456`.
- **Кроссплей, по коду:** найдите код в логе и отправьте друзьям:

  ```bash
  grep -h "join code" data/log/console/vhserver-console.log | tail -1
  ```

> Код меняется после каждого перезапуска. С кроссплеем сервер не отвечает на запросы Steam,
> поэтому некоторые сайты со списками серверов показывают его выключенным. Это нормально.

<a id="ru-settings-env"></a>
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

<a id="ru-backups-and-your-own-world"></a>
## 💾 Резервные копии и свой мир

<p align="center"><img src="docs/saves.png" alt="Мир сохраняется раз в час; игра держит 4 резервные копии: самая новая через 2 часа, старые с шагом 12 часов; при остановке контейнера LinuxGSM останавливает сервер и мир сохраняется" width="100%"></p>

Миры лежат в `data/.config/unity3d/IronGate/Valheim/worlds_local/`.

- 📤 **Сделать копию:** остановите сервер и скопируйте всю папку `<WORLD_NAME>/`: с Valheim 1.0 мир хранится
  в папке со множеством файлов. Мир старой версии состоит из двух файлов, `<WORLD_NAME>.db` и `<WORLD_NAME>.fwl`.
- 📥 **Принести свой мир:** остановите сервер, положите туда папку своего мира (или `.db` и `.fwl` старого мира), впишите
  в `WORLD_NAME` имя папки (или имя файла без расширения), запустите `sudo ./setup.sh` и стартуйте снова.
- 🗂️ Игра сама хранит копии в той же папке (`BACKUPS`, каждые 2 и 12 часов).

<a id="ru-useful-commands"></a>
## 🛠️ Полезные команды

| Команда | Что делает |
| --- | --- |
| `./vhserver details` | Сведения о сервере, порты, пароль, статус |
| `./vhserver update` | Обновить игру прямо сейчас |
| `./vhserver restart` | Перезапуск (игроков выкинет) |
| `./vhserver console` | Консоль сервера, выход Ctrl+B, затем D |

Команды запускаются внутри контейнера: `docker exec -it -u linuxgsm lgsm-valheim <команда>`
(Podman: `sudo podman exec -it -u linuxgsm lgsm-valheim <команда>`).

<a id="ru-problems"></a>
## ❓ Если что-то не так

- **Сразу после старта контейнер «unhealthy».** Игра ещё качается. Подождите, статус исправится сам.
- **Никто не может подключиться.** Проверьте UDP 2456–2458 на файрволе и на роутере.
- **Сервер сразу останавливается.** Чаще всего дело в пароле: от 5 символов и не часть названия.

<a id="ru-thanks"></a>
## 🙏 Спасибо

- [LinuxGSM](https://linuxgsm.com) и его [образы Docker](https://github.com/GameServerManagers/docker-gameserver)
- [Iron Gate](https://www.valheimgame.com) за Valheim

Проект не связан с Iron Gate и Coffee Stain. Наши файлы под [лицензией MIT](LICENSE).

<p align="right"><a href="#contents">⬆️ К содержанию</a></p>
