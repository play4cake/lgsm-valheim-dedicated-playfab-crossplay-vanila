<p align="center"><img src="docs/banner.png" alt="Valheim dedicated server" width="100%"></p>

<p align="center"><b>English</b> · <a href="README.ru.md">Русский</a></p>

<p align="center">
  <img src="https://img.shields.io/badge/game-Valheim-c8963e" alt="Valheim">
  <img src="https://img.shields.io/badge/LinuxGSM-vhserver-2f6f8f" alt="LinuxGSM">
  <img src="https://img.shields.io/badge/Docker-ready-2496ed?logo=docker&logoColor=white" alt="Docker">
  <img src="https://img.shields.io/badge/Podman-Quadlet-892ca0?logo=podman&logoColor=white" alt="Podman">
  <img src="https://img.shields.io/badge/crossplay-PlayFab-3fd6a6" alt="Crossplay">
  <img src="https://img.shields.io/badge/license-MIT-lightgrey" alt="MIT">
</p>

# ⚔️ Valheim dedicated server

A ready-to-run Valheim server for your friends. It runs in a container with [LinuxGSM](https://linuxgsm.com),
works with Docker or Podman, and has crossplay on: Steam and Xbox / Game Pass players can play together.

No mods, pure vanilla game. These are the same settings we use on our own server.

## ✨ What you get

- 🎮 **Crossplay.** Steam, Xbox, Game Pass and Microsoft Store players join the same world with a 6-digit join code.
- 🔄 **Always up to date.** LinuxGSM updates the game on every start and checks for updates every hour.
- 💾 **Saves you can trust.** Autosave every hour, 4 game backups, and the world is saved properly when the container stops.
- 🩺 **Health check that works.** The stock check can hang with crossplay on, so we check that the server process is alive.
- 🐳 **Docker or 🦭 Podman.** `compose.yaml` for Docker, a Quadlet unit for Podman with auto-update and rollback.
- ⚙️ **One settings file.** Everything is in `.env`. `setup.sh` turns it into the LinuxGSM config.

<p align="center"><img src="docs/lgsm-details.png" alt="vhserver details" width="100%"></p>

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

Don't like it? Change `WORLD_MODIFIERS` in `.env` or remove it to play the normal game.

## 📦 What you need

- 🐧 A Linux server with 2 CPU cores, 4 GB RAM and about 5 GB of free disk
- 🐳 Docker with the compose plugin, **or** 🦭 Podman 4.4+ (for Quadlet)
- 🔓 UDP ports **2456–2458** open in your firewall and forwarded on your router

## 🚀 Start with Docker

```bash
git clone https://github.com/play4cake/lgsm-valheim-dedicated-playfab-crossplay-vanila.git valheim
cd valheim
cp .env.example .env
nano .env                 # set your server name and password
sudo ./setup.sh           # creates ./data and the LinuxGSM config
docker compose up -d
```

The first start downloads the game (about 2 GB). Give it 5–10 minutes.

Watch it:

```bash
docker compose logs -f
docker exec -it -u linuxgsm lgsm-valheim ./vhserver details
```

## 🦭 Start with Podman

```bash
cp .env.example .env
nano .env                 # set DATA_DIR to an absolute path, for example /opt/valheim
sudo ./setup.sh --podman  # also installs /etc/containers/systemd/lgsm-valheim.container
sudo systemctl start lgsm-valheim
```

The server starts again after a reboot on its own. Logs: `journalctl -u lgsm-valheim -f`.

Image updates: `sudo podman auto-update`. If the new image doesn't become healthy, Podman rolls back.

## 🔗 How to join

- **Steam, by IP:** in the game choose *Join game → Join IP* and enter `your.server.ip:2456`.
- **Crossplay, by code:** find the join code in the log and share it with your friends:

  ```bash
  grep -h "join code" data/log/console/vhserver-console.log | tail -1
  ```

> The code changes after every restart. With crossplay on, the server doesn't answer Steam queries,
> so some server-list websites show it as offline. That's normal.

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

## 💾 Backups and your own world

Worlds live in `data/.config/unity3d/IronGate/Valheim/worlds_local/`.

- 📤 **Back up:** stop the server and copy `<WORLD_NAME>.db` and `<WORLD_NAME>.fwl`.
- 📥 **Bring your own world:** stop the server, put your `.db` and `.fwl` there, set `WORLD_NAME` to the
  file name without the extension, run `sudo ./setup.sh` and start again.
- 🗂️ The game also keeps its own backups in the same folder (`BACKUPS`, every 2 and 12 hours).

## 🛠️ Useful commands

| Command | What it does |
| --- | --- |
| `./vhserver details` | Server info, ports, password, status |
| `./vhserver update` | Update the game now |
| `./vhserver restart` | Restart (players get kicked) |
| `./vhserver console` | Server console, leave with Ctrl+B then D |

Run them inside the container: `docker exec -it -u linuxgsm lgsm-valheim <command>`
(Podman: `podman exec -it -u linuxgsm lgsm-valheim <command>`).

## ❓ Problems

- **Container is "unhealthy" right after start.** The game is still downloading. Wait, it gets healthy by itself.
- **Nobody can connect.** Check UDP 2456–2458 in the firewall and on the router.
- **Server stops right away.** Usually the password: it must be 5+ characters and not part of the name.

## 🙏 Thanks

- [LinuxGSM](https://linuxgsm.com) and its [Docker images](https://github.com/GameServerManagers/docker-gameserver)
- [Iron Gate](https://www.valheimgame.com) for Valheim

Not affiliated with Iron Gate or Coffee Stain. Our own files are under the [MIT license](LICENSE).
