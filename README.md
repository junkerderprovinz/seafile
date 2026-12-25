<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/banner-dark.png">
    <img src="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/banner.png" alt="Seafile" width="100%">
  </picture>
</p>

<p align="center">
  <a href="https://github.com/junkerderprovinz/seafile/actions/workflows/build.yml"><img src="https://img.shields.io/github/actions/workflow/status/junkerderprovinz/seafile/build.yml?label=Build&style=for-the-badge&logo=githubactions&logoColor=white" alt="Build" height="36"></a>&nbsp;
  <a href="https://github.com/junkerderprovinz/seafile/actions/workflows/lint.yml"><img src="https://img.shields.io/github/actions/workflow/status/junkerderprovinz/seafile/lint.yml?label=Lint&style=for-the-badge&logo=githubactions&logoColor=white" alt="Lint" height="36"></a>&nbsp;
  <a href="https://hub.docker.com/r/junkerderprovinz/seafile"><img src="https://img.shields.io/docker/pulls/junkerderprovinz/seafile?style=for-the-badge&logo=docker&logoColor=white&label=Pulls&color=f7a21b" alt="Docker Pulls" height="36"></a>&nbsp;
  <a href="https://github.com/junkerderprovinz/seafile/pkgs/container/seafile"><img src="https://img.shields.io/badge/Arch-amd64-success?style=for-the-badge&logo=linux&logoColor=white" alt="Arch" height="36"></a>&nbsp;
  <a href="https://www.seafile.com"><img src="https://img.shields.io/badge/Upstream-Seafile%2014-f7a21b?style=for-the-badge&logoColor=white" alt="Seafile 14" height="36"></a>&nbsp;
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-AGPL--3.0-blue?style=for-the-badge&logo=gnu&logoColor=white" alt="License: AGPL-3.0" height="36"></a>
</p>

<br>

<p align="center">
The official <b>Seafile</b> server, installable on Unraid from a single template. It creates its own
secrets on the first start, and it can run MariaDB, Redis and the notification server inside the
same container when you have none of your own.
</p>

<br>

<p><a id="table-of-contents" href="#table-of-contents"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/table-of-contents-dark.svg"><img src=".github/assets/sections/table-of-contents.svg" alt="Table of Contents" width="100%"></picture></a></p>

1. [Download](#1-download)
2. [Support](#2-support)
3. [What it looks like](#3-what-it-looks-like)
4. [What it does](#4-what-it-does)
5. [Getting started](#5-getting-started)
6. [Web office](#6-web-office)
7. [Help test it](#7-help-test-it)
8. [How AI is used here](#8-how-ai-is-used-here)

<br>

<p><a id="1-download" href="#1-download"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/1-download-dark.svg"><img src=".github/assets/sections/1-download.svg" alt="1. Download" width="100%"></picture></a></p>

<!-- download-buttons: written by scripts/gen_download_buttons.py -->
<p align="center">
  <picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/group-server-dark.svg"><img src=".github/assets/sections/group-server.svg" alt="Server" width="100%"></picture>
</p>
<p align="center">
  <img src="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/download-buttons/buttons.svg?v=22af67582cea#svgView(viewBox(-23.082,-20.153,888.064,285.606))" alt="In Unraid&#x27;s Community Applications soon" width="168.773" height="54.278">
  <a href="https://mos-official.net/apps.html?search=Seafile"><img src="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/download-buttons/buttons.svg?v=22af67582cea#svgView(viewBox(890.918,-20.153,888.064,285.606))" alt="Install from the MOS Hub" width="168.773" height="54.278"></a>
  <a href="https://github.com/junkerderprovinz/zimaos-apps#install"><img src="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/download-buttons/buttons.svg?v=22af67582cea#svgView(viewBox(1804.918,-20.153,888.064,285.606))" alt="Install from the ZimaOS and CasaOS store" width="168.773" height="54.278"></a>
  <a href="https://github.com/junkerderprovinz/umbrel-apps#install"><img src="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/download-buttons/buttons.svg?v=22af67582cea#svgView(viewBox(2718.918,-20.153,888.064,285.606))" alt="Install from the umbrelOS community app store" width="168.773" height="54.278"></a>
  <br>
  <a href="https://github.com/junkerderprovinz/truenas-apps#seafile"><img src="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/download-buttons/buttons.svg?v=22af67582cea#svgView(viewBox(3632.918,-20.153,888.064,285.606))" alt="Install on TrueNAS with a ready-made YAML file" width="168.773" height="54.278"></a>
  <a href="#proxmox-ve"><img src="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/download-buttons/buttons.svg?v=22af67582cea#svgView(viewBox(4546.918,-20.153,888.064,285.606))" alt="Run it on Proxmox VE" width="168.773" height="54.278"></a>
  <a href="#synology"><img src="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/download-buttons/buttons.svg?v=22af67582cea#svgView(viewBox(5460.918,-20.153,888.064,285.606))" alt="Run it on a Synology NAS" width="168.773" height="54.278"></a>
  <a href="#qnap"><img src="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/download-buttons/buttons.svg?v=22af67582cea#svgView(viewBox(6374.918,-20.153,888.064,285.606))" alt="Run it on a QNAP NAS" width="168.773" height="54.278"></a>
  <br>
  <a href="#ugreen"><img src="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/download-buttons/buttons.svg?v=22af67582cea#svgView(viewBox(7288.918,-20.153,888.064,285.606))" alt="Run it on a UGREEN NAS" width="168.773" height="54.278"></a>
  <a href="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/compose.yaml"><img src="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/download-buttons/buttons.svg?v=22af67582cea#svgView(viewBox(8202.918,-20.153,888.064,285.606))" alt="Download the docker-compose file" width="168.773" height="54.278"></a>
  <a href="https://github.com/junkerderprovinz/seafile/releases/latest"><img src="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/download-buttons/buttons.svg?v=22af67582cea#svgView(viewBox(9116.918,-20.153,888.064,285.606))" alt="Download the source archive" width="168.773" height="54.278"></a>
</p>
<!-- /download-buttons -->

<br>

<p><a id="2-support" href="#2-support"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/2-support-dark.svg"><img src=".github/assets/sections/2-support.svg" alt="2. Support" width="100%"></picture></a></p>

<p align="center">
A one-knight job: I build it, keep it running, work through the issues and add what people ask for, until nothing is missing. It is free, with no accounts, no telemetry, no ads and no paid tier. No asterisk anywhere. Nothing readable ever leaves your own walls. Forged on evenings and weekends, with heart and stubbornness.
</p>

<p align="center">
If it has earned a place on your server or computer, toss a coin to your knight: it helps cover the costs and keeps the project alive. It also makes this knight's heart beat a little faster. Three ways below, whichever suits you.
</p>

<!-- give-buttons: written by scripts/gen_download_buttons.py -->
<p align="center">
  <a href="https://buymeacoffee.com/junkerderprovinz"><img src="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/download-buttons/buttons.svg?v=22af67582cea#svgView(viewBox(10030.918,-20.153,888.064,285.606))" alt="Buy me a coffee" width="168.773" height="54.278"></a>
  <a href="https://www.paypal.com/donate/?hosted_button_id=76FVV52TKXTUS"><img src="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/download-buttons/buttons.svg?v=22af67582cea#svgView(viewBox(10944.918,-20.153,888.064,285.606))" alt="PayPal" width="168.773" height="54.278"></a>
  <a href="https://junkerderprovinz.github.io/junkerderprovinz/"><img src="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/download-buttons/buttons.svg?v=22af67582cea#svgView(viewBox(11858.918,-20.153,888.064,285.606))" alt="Donate with crypto" width="168.773" height="54.278"></a>
</p>
<!-- /give-buttons -->

<br>

<p><a id="3-what-it-looks-like" href="#3-what-it-looks-like"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/3-what-it-looks-like-dark.svg"><img src=".github/assets/sections/3-what-it-looks-like.svg" alt="3. What it looks like" width="100%"></picture></a></p>

The libraries and files in these pictures are made up.

<p align="center"><picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/screenshots/seafile-1.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/screenshots/seafile-1-light.png" alt="The library list of Seafile in dark mode with five own libraries, two shared by other users and one shared with everyone" width="100%"></picture></p>

### Your files, your server

Seafile comes with its database and cache in one container. Your own libraries and the ones others share with you are on one page.

<br>

<p align="center"><picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/screenshots/seafile-2.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/seafile/main/.github/assets/screenshots/seafile-2-light.png" alt="Folders and documents inside the Documents library of Seafile, with the folder tree on the left" width="100%"></picture></p>

### Every library syncs on its own

Pick the libraries you want on each computer or phone. Share links and the history of every file are included.

<br>

<p><a id="4-what-it-does" href="#4-what-it-does"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/4-what-it-does-dark.svg"><img src=".github/assets/sections/4-what-it-does.svg" alt="4. What it does" width="100%"></picture></a></p>

[Seafile](https://www.seafile.com) syncs and shares files, with desktop and mobile clients, libraries you can encrypt on the client and built-in wikis. Its official image [`seafileltd/seafile-mc`](https://hub.docker.com/r/seafileltd/seafile-mc) expects MariaDB, Redis and a notification server as containers of their own, plus a JWT key made by hand. This image is the official one with a small layer in front:

- **Secrets on the first start.** It generates the JWT key, the database password and, if you leave it empty, the admin password, and keeps them in `secrets.env` in your appdata folder.
- **MariaDB and Redis built in, if you want them.** Both are off by default, because most Unraid servers already have a MariaDB. Switched on, they run next to Seafile and listen only on `127.0.0.1`.
- **Live updates in the clients.** The notification server is included, so the desktop and mobile clients hear about a change when it happens instead of asking on a timer.
- **Office files in the browser.** Pick Euro-Office, Collabora or OnlyOffice in the template, and Word, Excel and PowerPoint files open and save inside Seafile.
- **A clear stop instead of "Page unavailable".** If the database or Redis host is missing, the container stops with one line saying what to set.
- **The official layout.** The official scripts still run the setup and the upgrades, and `/shared` looks the same, so a setup made with the official image or another Seafile template keeps working.

<br>

<p><a id="5-getting-started" href="#5-getting-started"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/5-getting-started-dark.svg"><img src=".github/assets/sections/5-getting-started.svg" alt="5. Getting started" width="100%"></picture></a></p>

1. Install **Seafile** from Community Applications.
2. Set **Server hostname** to the address your clients will use, for example `192.168.1.10:8000` or `seafile.example.com`. Leave out `http://`.
3. Pick your services:
   - **No MariaDB or Redis yet?** Set **Built-in MariaDB** and **Built-in Redis** to `true` and leave their host fields empty.
   - **MariaDB already running?** Enter its host and its root password. The root password is only used once, to create the three Seafile databases and the `seafile` user, and you can remove it afterwards.
4. Enter an **Admin email**. Leave the admin password empty to get a generated one.
5. Start the container and open the log. The first start takes about a minute. It is ready when the log says `Seahub is started`. If the password was generated, the log names it, and it is also in `secrets.env`.
6. Open `http://[IP]:8000` and sign in.

With `docker run`:

```bash
docker run -d --name seafile \
  -p 8000:80 \
  -v /mnt/user/appdata/seafile:/shared \
  -e SEAFILE_SERVER_HOSTNAME=192.168.1.10:8000 \
  -e INIT_SEAFILE_ADMIN_EMAIL=you@example.com \
  -e BUILTIN_MARIADB=true \
  -e BUILTIN_REDIS=true \
  junkerderprovinz/seafile:latest
```

Coming from another Seafile template: point **Data** at the same folder, copy over the hostname, the database and Redis settings and the `JWT_PRIVATE_KEY`, and keep **Built-in MariaDB** off. Back up first: a Seafile 13 database is upgraded on the first start, and there is no way back. Every other variable of the official image works as the [Seafile manual](https://manual.seafile.com/latest/setup/setup_ce_by_docker/) describes it.

### Other Docker hosts

[compose.yaml](compose.yaml) runs Seafile on any Linux server with Docker. Put it in a folder of its own, fill in every value marked `required` and start it with `docker compose up -d`. The folders are created next to the file.

- **Synology:** see [Synology](#synology) below.
- **QNAP:** see [QNAP](#qnap) below.
- **UGREEN:** see [UGREEN](#ugreen) below.
- **Proxmox:** see [Proxmox VE](#proxmox-ve) below.
- **MOS:** install Seafile from the [MOS Hub](https://mos-official.net/apps.html?search=Seafile).
- **ZimaOS and CasaOS:** add the [community store](https://github.com/junkerderprovinz/zimaos-apps#install) and install Seafile from it.
- **umbrelOS:** add the [community app store](https://github.com/junkerderprovinz/umbrel-apps#install) and install Seafile from it.

### Proxmox VE

Seafile runs on Proxmox VE 9.2 from its image, tested there. Proxmox 9.1 and newer turn the container image into a container of its own. Without the Docker layer, Seafile needs less memory and disk, and Proxmox backs it up together with its container. Its data stays in folders under `/srv/seafile` on the host. Proxmox still calls this a technology preview.

```bash
SEAFILE_SERVER_HOSTNAME='192.168.1.52' INIT_SEAFILE_ADMIN_EMAIL='you@example.com' NET='ip=192.168.1.52/24,gw=192.168.1.1' bash <(curl -fsSL https://raw.githubusercontent.com/junkerderprovinz/proxmox-apps/main/image.sh) install seafile
```

To update, run the same line with `update` in place of `install`. It replaces the container and keeps the folders and the address. The values in front of the command are only needed the first time.

Docker works just as well, nothing is wrong with it. Create a container with Docker using the Community Scripts and start the compose file in it, as under [Other Docker hosts](#other-docker-hosts):

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/community-scripts/ProxmoxVE/main/ct/docker.sh)"
```

For a virtual machine instead, take `vm/docker-vm.sh` from the same place.

### Synology

In Container Manager (DSM 7.2 or newer), open **Project** and click **Create**. Pick a folder for Seafile and upload [compose.yaml](compose.yaml). Container Manager does not create missing folders, so create the ones the file names under `volumes` in File Station first.

### QNAP

In Container Station, open **Applications** and click **Create**. Paste [compose.yaml](compose.yaml) and point the folders under `volumes` at a share, for example `/share/Container/seafile`.

### UGREEN

In the Docker app of UGOS Pro, open **Project** and click **Create**. Pick a folder for Seafile and paste [compose.yaml](compose.yaml).

Seafile is built for x86 (amd64) only for now, so it does not run on NAS models with an ARM processor.

<sub>The Synology logo is a trademark of Synology Inc. and the QNAP logo a trademark of QNAP Systems, Inc., both registered in Taiwan and other regions.</sub>

<br>

<p><a id="6-web-office" href="#6-web-office"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/6-web-office-dark.svg"><img src=".github/assets/sections/6-web-office.svg" alt="6. Web office" width="100%"></picture></a></p>

Seafile can open Word, Excel and PowerPoint files in the browser and saves your changes as a new version of the file. The editor runs as a container of its own. Three work with Seafile: [Euro-Office](https://github.com/junkerderprovinz/euro-office), [Collabora Online](https://hub.docker.com/r/collabora/code) and [OnlyOffice](https://hub.docker.com/r/onlyoffice/documentserver). Pick one under **Web office suite** and fill in the two fields below it.

| Web office suite | Office document server URL | Office JWT secret | In the editor's container |
|---|---|---|---|
| `euro-office` | The address the Euro-Office WebUI button opens, such as `http://192.168.1.10:9900` | The **JWT secret** of the Euro-Office container | Nothing else |
| `onlyoffice` | The document server's address, such as `http://192.168.1.10:8080` | Its `JWT_SECRET` | Keep `JWT_ENABLED=true` |
| `collabora` | Its address on port 9980, such as `http://192.168.1.10:9980` | Leave empty | Set `aliasgroup1` to Seafile's address, such as `http://192.168.1.10:8000`. Without https in front of it, also set `extra_params=--o:ssl.enable=false --o:ssl.termination=false` |

- The browser loads the editor straight from the document server's address. If you open Seafile over https, that address has to be https as well, or the browser blocks the editor.
- The editor fetches and saves the file through Seafile's **Server hostname**, so the editor's container must be able to reach that address.
- The container log says `Office files open in euro-office at ...` when the setting has taken effect. A missing address or JWT secret stops the start with one line that names it.
- Euro-Office needs about 5 GB of memory while it starts. With a 3 GB limit it never finished starting in my tests.
- An office set up by hand in `seahub_settings.py` still wins over the template. Leave **Web office suite** at `off` in that case.

<br>

<p><a id="7-help-test-it" href="#7-help-test-it"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/7-help-test-it-dark.svg"><img src=".github/assets/sections/7-help-test-it.svg" alt="7. Help test it" width="100%"></picture></a></p>

Seafile is still in development, so bugs can happen. Anyone is welcome to try it, and I'd be glad to hear what you find.

The image to test is `junkerderprovinz/seafile:latest`, the newest release. If you want a fix before it is released, `edge` follows the tip of `main`.

Seafile is not in Community Applications yet. On Unraid, put the template on the flash drive from the terminal:

```bash
wget -O /boot/config/plugins/dockerMan/templates-user/my-Seafile.xml https://raw.githubusercontent.com/junkerderprovinz/unraid-apps/main/seafile/seafile.xml
```

Then open the Docker tab, click **Add Container**, pick Seafile from the user templates under **Template** and go on with step 2 of [Getting started](#5-getting-started). On other systems, use the buttons under [Download](#1-download). Start on a fresh appdata folder, or back up first.

When something goes wrong, please [open a bug report](https://github.com/junkerderprovinz/seafile/issues/new?template=bug_report.yml) and add the container log of that start, with any password taken out. Ideas and missing features are welcome as a [feature request](https://github.com/junkerderprovinz/seafile/issues/new?template=feature_request.yml).

<br>

<p><a id="8-how-ai-is-used-here" href="#8-how-ai-is-used-here"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/8-how-ai-is-used-here-dark.svg"><img src=".github/assets/sections/8-how-ai-is-used-here.svg" alt="8. How AI is used here" width="100%"></picture></a></p>

One knight builds this, and AI is one of the tools I work with, the same way I work with an editor or a compiler. It helps me write code and documentation and it checks my work, and that saves me a good many evenings. It does not make the decisions, though. I read and understand everything before it ships, and if something here breaks, that is on me and not on the tool.

You do not have to take my word for it. The code is open and every release note is written by hand. The issue tracker shows how problems actually get handled, including the ones I got wrong the first time. If you find something that is not right, open an issue and I will look at it.

<br>

Questions, bugs, ideas or feature requests? Please [open a GitHub issue](https://github.com/junkerderprovinz/seafile/issues).

<br>

<sub>Seafile is released by Seafile Ltd., the Community Edition server under AGPL-3.0. This is an independent packaging for Unraid and is not affiliated with Seafile Ltd.</sub>
