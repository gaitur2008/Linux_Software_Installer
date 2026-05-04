#!/bin/bash
# ============================================================
#  new.sh — Установщик программ / Software Installer / Installateur
#  Запуск / Run / Lancement: sudo bash new.sh
#
# MIT License
# Copyright (c) 2026 gaitur2008
# GitHub: https://github.com/gaitur2008
# ============================================================

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
RED='\033[0;31m'
GRAY='\033[0;37m'
BOLD='\033[1m'
NC='\033[0m'

ok()   { echo -e "${GREEN}  [✔] $1${NC}"; }
warn() { echo -e "${YELLOW}  [!] $1${NC}"; }
err()  { echo -e "${RED}  [✘] $1${NC}"; }

LANG_CODE="ru"

# ════════════════════════════════════════════════════════════
#  ПЕРЕВОДЫ ИНТЕРФЕЙСА
# ════════════════════════════════════════════════════════════

t() {
  local key="$1"
  case "$LANG_CODE" in

    ru)
      case "$key" in
        title)       echo "Установщик программ — Debian/Ubuntu" ;;
        subtitle)    echo "Выбери категорию и нажми Enter" ;;
        hint_nums)   echo "Введи номера через пробел (пример: 1 3 5)" ;;
        hint_a)      echo "A = установить всё   |   0 = назад в меню" ;;
        install_all) echo "Установить всё в этой категории" ;;
        back)        echo "Назад в главное меню" ;;
        your_choice) echo "Твой выбор" ;;
        installed)   echo "установлен" ;;
        already)     echo "уже установлен" ;;
        installing)  echo "Устанавливаю" ;;
        done_enter)  echo "Готово. Нажми Enter чтобы вернуться..." ;;
        cont_enter)  echo "Нажми Enter чтобы продолжить..." ;;
        not_num)     echo "Пропускаю — не число" ;;
        no_num)      echo "Нет такого номера" ;;
        failed)      echo "Не удалось установить" ;;
        updating)    echo "Обновление списков пакетов..." ;;
        upd_done)    echo "Списки обновлены" ;;
        goodbye)     echo "До свидания!" ;;
        unknown)     echo "Неизвестный выбор, попробуй ещё раз" ;;
        need_root)   echo "Нужны права root. Запусти: sudo bash new.sh" ;;
        cat1)        echo "Системные утилиты" ;;
        cat2)        echo "Сетевые инструменты" ;;
        cat3)        echo "Мультимедиа" ;;
        cat4)        echo "Интернет" ;;
        cat5)        echo "Разработка" ;;
        cat6)        echo "Безопасность" ;;
        cat7)        echo "Офис и документы" ;;
        cat8)        echo "Архиваторы" ;;
        cat1h)       echo "htop, btop, tmux, git, rsync..." ;;
        cat2h)       echo "wireshark, nmap, mtr, fail2ban..." ;;
        cat3h)       echo "vlc, ffmpeg, obs-studio, gimp..." ;;
        cat4h)       echo "firefox, filezilla, remmina, signal..." ;;
        cat5h)       echo "python3, nodejs, docker, shellcheck..." ;;
        cat6h)       echo "nmap, john, hydra, lynis, aide..." ;;
        cat7h)       echo "libreoffice, pandoc, calibre..." ;;
        cat8h)       echo "zip, 7zip, rar, tar, zstd..." ;;
        exit)        echo "Выйти" ;;
        choose_cat)  echo "Выбери категорию (1-8)" ;;
        lang_title)  echo "Выбери язык / Choose language / Choisir la langue" ;;
        lang_ru)     echo "Русский" ;;
        lang_en)     echo "English" ;;
        lang_fr)     echo "Français" ;;
        lang_choose) echo "Твой выбор (1-3)" ;;
      esac ;;

    en)
      case "$key" in
        title)       echo "Software Installer — Debian/Ubuntu" ;;
        subtitle)    echo "Choose a category and press Enter" ;;
        hint_nums)   echo "Enter numbers separated by spaces (example: 1 3 5)" ;;
        hint_a)      echo "A = install all   |   0 = back to main menu" ;;
        install_all) echo "Install everything in this category" ;;
        back)        echo "Back to main menu" ;;
        your_choice) echo "Your choice" ;;
        installed)   echo "installed" ;;
        already)     echo "already installed" ;;
        installing)  echo "Installing" ;;
        done_enter)  echo "Done. Press Enter to go back..." ;;
        cont_enter)  echo "Press Enter to continue..." ;;
        not_num)     echo "Skipping — not a number" ;;
        no_num)      echo "No such number" ;;
        failed)      echo "Failed to install" ;;
        updating)    echo "Updating package lists..." ;;
        upd_done)    echo "Package lists updated" ;;
        goodbye)     echo "Goodbye!" ;;
        unknown)     echo "Unknown choice, please try again" ;;
        need_root)   echo "Root privileges required. Run: sudo bash new.sh" ;;
        cat1)        echo "System Utilities" ;;
        cat2)        echo "Network Tools" ;;
        cat3)        echo "Multimedia" ;;
        cat4)        echo "Internet" ;;
        cat5)        echo "Development" ;;
        cat6)        echo "Security" ;;
        cat7)        echo "Office & Documents" ;;
        cat8)        echo "Archivers" ;;
        cat1h)       echo "htop, btop, tmux, git, rsync..." ;;
        cat2h)       echo "wireshark, nmap, mtr, fail2ban..." ;;
        cat3h)       echo "vlc, ffmpeg, obs-studio, gimp..." ;;
        cat4h)       echo "firefox, filezilla, remmina, signal..." ;;
        cat5h)       echo "python3, nodejs, docker, shellcheck..." ;;
        cat6h)       echo "nmap, john, hydra, lynis, aide..." ;;
        cat7h)       echo "libreoffice, pandoc, calibre..." ;;
        cat8h)       echo "zip, 7zip, rar, tar, zstd..." ;;
        exit)        echo "Exit" ;;
        choose_cat)  echo "Choose a category (1-8)" ;;
        lang_title)  echo "Выбери язык / Choose language / Choisir la langue" ;;
        lang_ru)     echo "Русский" ;;
        lang_en)     echo "English" ;;
        lang_fr)     echo "Français" ;;
        lang_choose) echo "Your choice (1-3)" ;;
      esac ;;

    fr)
      case "$key" in
        title)       echo "Installateur de logiciels — Debian/Ubuntu" ;;
        subtitle)    echo "Choisissez une catégorie et appuyez sur Entrée" ;;
        hint_nums)   echo "Entrez les numéros séparés par des espaces (exemple: 1 3 5)" ;;
        hint_a)      echo "A = tout installer   |   0 = retour au menu" ;;
        install_all) echo "Tout installer dans cette catégorie" ;;
        back)        echo "Retour au menu principal" ;;
        your_choice) echo "Votre choix" ;;
        installed)   echo "installé" ;;
        already)     echo "déjà installé" ;;
        installing)  echo "Installation de" ;;
        done_enter)  echo "Terminé. Appuyez sur Entrée pour revenir..." ;;
        cont_enter)  echo "Appuyez sur Entrée pour continuer..." ;;
        not_num)     echo "Ignoré — pas un nombre" ;;
        no_num)      echo "Numéro inexistant" ;;
        failed)      echo "Échec de l'installation" ;;
        updating)    echo "Mise à jour des listes de paquets..." ;;
        upd_done)    echo "Listes de paquets mises à jour" ;;
        goodbye)     echo "Au revoir!" ;;
        unknown)     echo "Choix inconnu, veuillez réessayer" ;;
        need_root)   echo "Droits root requis. Lancez: sudo bash new.sh" ;;
        cat1)        echo "Utilitaires système" ;;
        cat2)        echo "Outils réseau" ;;
        cat3)        echo "Multimédia" ;;
        cat4)        echo "Internet" ;;
        cat5)        echo "Développement" ;;
        cat6)        echo "Sécurité" ;;
        cat7)        echo "Bureau et documents" ;;
        cat8)        echo "Archiveurs" ;;
        cat1h)       echo "htop, btop, tmux, git, rsync..." ;;
        cat2h)       echo "wireshark, nmap, mtr, fail2ban..." ;;
        cat3h)       echo "vlc, ffmpeg, obs-studio, gimp..." ;;
        cat4h)       echo "firefox, filezilla, remmina, signal..." ;;
        cat5h)       echo "python3, nodejs, docker, shellcheck..." ;;
        cat6h)       echo "nmap, john, hydra, lynis, aide..." ;;
        cat7h)       echo "libreoffice, pandoc, calibre..." ;;
        cat8h)       echo "zip, 7zip, rar, tar, zstd..." ;;
        exit)        echo "Quitter" ;;
        choose_cat)  echo "Choisissez une catégorie (1-8)" ;;
        lang_title)  echo "Выбери язык / Choose language / Choisir la langue" ;;
        lang_ru)     echo "Русский" ;;
        lang_en)     echo "English" ;;
        lang_fr)     echo "Français" ;;
        lang_choose) echo "Votre choix (1-3)" ;;
      esac ;;
  esac
}

# ════════════════════════════════════════════════════════════
#  ОПИСАНИЯ ПАКЕТОВ ПО ЯЗЫКАМ
# ════════════════════════════════════════════════════════════

pkg_desc() {
  local pkg="$1"
  case "$LANG_CODE" in

    ru)
      case "$pkg" in
        htop)               echo "Мониторинг процессов, CPU и RAM — интерактивный диспетчер задач" ;;
        btop)               echo "Расширенный монитор ресурсов с красивым интерфейсом: CPU, RAM, диск, сеть" ;;
        curl)               echo "Отправка HTTP-запросов и загрузка файлов из командной строки" ;;
        wget)               echo "Загрузка файлов из интернета, поддержка рекурсии и докачки" ;;
        git)                echo "Система контроля версий — история изменений, ветки, совместная работа" ;;
        vim)                echo "Мощный текстовый редактор в терминале с режимами команд" ;;
        nano)               echo "Простой текстовый редактор в терминале — удобен для новичков" ;;
        tmux)               echo "Несколько терминалов в одном окне, сессии не теряются при обрыве SSH" ;;
        screen)             echo "Фоновые сессии в терминале, аналог tmux — старый и надёжный" ;;
        tree)               echo "Показывает структуру папок в виде дерева" ;;
        ncdu)               echo "Анализ места на диске — интерактивно показывает что занимает место" ;;
        lsof)               echo "Список открытых файлов и сетевых соединений по процессам" ;;
        strace)             echo "Трассировка системных вызовов — отладка зависших программ" ;;
        rsync)              echo "Синхронизация файлов локально и по сети, инкрементальный бэкап" ;;
        duf)                echo "Современный красивый аналог df — показывает использование дисков" ;;
        net-tools)          echo "Классические утилиты: ifconfig, netstat, route" ;;
        bash-completion)    echo "Автодополнение команд и путей по клавише Tab" ;;
        sysstat)            echo "Статистика нагрузки: iostat, mpstat, sar — CPU, диск, память" ;;
        wireshark)          echo "Анализ сетевого трафика с графическим интерфейсом — перехват пакетов" ;;
        tshark)             echo "Консольная версия Wireshark — анализ трафика без GUI, удобно на серверах" ;;
        nmap)               echo "Сканер сети — обнаружение хостов, открытых портов, сервисов и ОС" ;;
        netcat-openbsd)     echo "Швейцарский нож сети: тест портов, передача данных, отладка" ;;
        iperf3)             echo "Измерение реальной пропускной способности сети между двумя хостами" ;;
        traceroute)         echo "Маршрут пакетов до удалённого хоста — где теряется соединение" ;;
        dnsutils)           echo "Утилиты dig и nslookup — диагностика и проверка DNS-записей" ;;
        whois)              echo "Информация о домене или IP: владелец, регистратор, даты" ;;
        tcpdump)            echo "Перехват и анализ трафика в консоли — мощный сетевой отладчик" ;;
        nethogs)            echo "Показывает трафик в реальном времени по каждому процессу отдельно" ;;
        iftop)              echo "Мониторинг активных сетевых соединений и их пропускной способности" ;;
        mtr)                echo "Объединяет ping и traceroute — непрерывная трассировка маршрута" ;;
        openssh-server)     echo "SSH-сервер для удалённого управления машиной по защищённому каналу" ;;
        ufw)                echo "Простой firewall — управление правилами iptables через понятные команды" ;;
        fail2ban)           echo "Блокирует IP-адреса после нескольких неудачных попыток входа" ;;
        vnstat)             echo "Учёт трафика по интерфейсам — статистика за день, месяц, год" ;;
        vlc)                echo "Универсальный медиаплеер — воспроизводит любой формат видео и аудио" ;;
        mpv)                echo "Лёгкий и быстрый плеер с управлением из терминала и горячими клавишами" ;;
        ffmpeg)             echo "Конвертер аудио и видео — перекодирование, нарезка, стриминг" ;;
        audacity)           echo "Редактор звука — запись, монтаж, шумоподавление, экспорт" ;;
        obs-studio)         echo "Захват экрана и стриминг — запись и трансляция на Twitch/YouTube" ;;
        imagemagick)        echo "Обработка изображений из командной строки — конвертация, resize, эффекты" ;;
        gimp)               echo "Графический редактор растровых изображений — мощный аналог Photoshop" ;;
        inkscape)           echo "Редактор векторной графики — аналог Adobe Illustrator, формат SVG" ;;
        firefox)            echo "Браузер Mozilla с открытым кодом — быстрый, приватный, с расширениями" ;;
        chromium)           echo "Открытая основа Chrome — браузер на движке Blink без Google-сервисов" ;;
        transmission-gtk)   echo "Лёгкий BitTorrent-клиент с графическим интерфейсом" ;;
        filezilla)          echo "FTP/SFTP/FTPS клиент — удобная передача файлов на серверы" ;;
        remmina)            echo "Клиент удалённого рабочего стола — поддерживает RDP, VNC, SSH" ;;
        signal-desktop)     echo "Мессенджер Signal — сквозное шифрование, максимальная приватность" ;;
        element-desktop)    echo "Мессенджер Element на базе Matrix — децентрализованный и зашифрованный" ;;
        build-essential)    echo "Инструменты сборки: gcc, g++, make — нужны для компиляции из исходников" ;;
        python3)            echo "Интерпретатор Python 3 — один из самых популярных языков программирования" ;;
        python3-pip)        echo "Менеджер пакетов pip для Python — установка библиотек" ;;
        python3-venv)       echo "Создание изолированных виртуальных окружений Python" ;;
        nodejs)             echo "Среда выполнения JavaScript на сервере" ;;
        npm)                echo "Менеджер пакетов Node.js — установка JS-библиотек и инструментов" ;;
        docker.io)          echo "Контейнеризация — изолированный запуск приложений в контейнерах" ;;
        docker-compose)     echo "Управление несколькими контейнерами через docker-compose.yml" ;;
        sqlite3)            echo "Встраиваемая SQL-база данных — не требует отдельного сервера" ;;
        postgresql-client)  echo "Клиент для подключения и работы с базой данных PostgreSQL" ;;
        jq)                 echo "Парсинг и фильтрация JSON прямо в командной строке" ;;
        httpie)             echo "Удобная альтернатива curl для тестирования HTTP API" ;;
        shellcheck)         echo "Анализатор bash-скриптов — находит ошибки и даёт рекомендации" ;;
        aircrack-ng)        echo "Аудит безопасности Wi-Fi сетей — тестирование на устойчивость" ;;
        john)               echo "John the Ripper — проверка стойкости паролей, перебор хешей" ;;
        hydra)              echo "Тест на брутфорс сетевых сервисов: SSH, FTP, HTTP, RDP и другие" ;;
        sqlmap)             echo "Автоматический поиск и эксплуатация SQL-инъекций в веб-приложениях" ;;
        lynis)              echo "Аудит безопасности Linux — проверяет конфигурацию и даёт рекомендации" ;;
        rkhunter)           echo "Поиск руткитов, бэкдоров и подозрительных изменений в системе" ;;
        aide)               echo "Контроль целостности файлов — фиксирует и обнаруживает изменения" ;;
        openssl)            echo "Генерация сертификатов, проверка SSL/TLS, шифрование файлов" ;;
        gnupg)              echo "Шифрование и цифровая подпись файлов по стандарту OpenPGP" ;;
        libreoffice)        echo "Офисный пакет: Writer, Calc, Impress — полноценный аналог Microsoft Office" ;;
        evince)             echo "Лёгкий просмотрщик PDF, DjVu и PostScript документов" ;;
        okular)             echo "Просмотрщик документов с аннотациями, закладками и поддержкой форм" ;;
        gedit)              echo "Простой текстовый редактор с подсветкой синтаксиса для GNOME" ;;
        pandoc)             echo "Конвертер документов: Markdown, PDF, DOCX, HTML — в любую сторону" ;;
        calibre)            echo "Менеджер электронных книг — каталог, конвертация форматов, чтение" ;;
        zip)                echo "Создание ZIP-архивов — универсальный формат, совместим с Windows и macOS" ;;
        unzip)              echo "Распаковка ZIP-архивов" ;;
        p7zip-full)         echo "7-Zip — высокое сжатие, поддержка 7z, ZIP, RAR, TAR, ISO и других" ;;
        rar)                echo "Создание RAR-архивов — широко используемый формат с паролями и томами" ;;
        unrar)              echo "Распаковка RAR-архивов включая многотомные" ;;
        tar)                echo "Упаковка файлов в tar — стандарт Unix, используется вместе с gzip/bzip2" ;;
        gzip)               echo "Сжатие в .gz — быстро и повсеместно используется в Linux" ;;
        bzip2)              echo "Сжатие в .bz2 — лучше gzip по степени сжатия, немного медленнее" ;;
        xz-utils)           echo "Сжатие в .xz — максимальное сжатие среди стандартных утилит Linux" ;;
        zstd)               echo "Zstandard — современный алгоритм, быстрее gzip при том же сжатии" ;;
        *)                  echo "$pkg" ;;
      esac ;;

    en)
      case "$pkg" in
        htop)               echo "Process monitor for CPU and RAM — interactive task manager" ;;
        btop)               echo "Advanced resource monitor with a beautiful interface: CPU, RAM, disk, network" ;;
        curl)               echo "Send HTTP requests and download files from the command line" ;;
        wget)               echo "Download files from the internet with support for recursion and resuming" ;;
        git)                echo "Version control system — change history, branches, collaboration" ;;
        vim)                echo "Powerful terminal text editor with command modes" ;;
        nano)               echo "Simple terminal text editor — beginner-friendly" ;;
        tmux)               echo "Multiple terminals in one window, sessions persist after SSH disconnect" ;;
        screen)             echo "Background terminal sessions, similar to tmux — old and reliable" ;;
        tree)               echo "Displays folder structure as a tree" ;;
        ncdu)               echo "Disk usage analyzer — interactively shows what takes up space" ;;
        lsof)               echo "Lists open files and network connections by process" ;;
        strace)             echo "Traces system calls — debugging frozen or broken programs" ;;
        rsync)              echo "File synchronization locally and over the network, incremental backup" ;;
        duf)                echo "Modern and beautiful df replacement — shows disk usage clearly" ;;
        net-tools)          echo "Classic utilities: ifconfig, netstat, route" ;;
        bash-completion)    echo "Auto-complete commands and paths using the Tab key" ;;
        sysstat)            echo "System load statistics: iostat, mpstat, sar — CPU, disk, memory" ;;
        wireshark)          echo "Network traffic analyzer with GUI — capture and inspect packets" ;;
        tshark)             echo "Command-line version of Wireshark — traffic analysis without GUI" ;;
        nmap)               echo "Network scanner — discover hosts, open ports, services and OS" ;;
        netcat-openbsd)     echo "Swiss army knife of networking: port testing, data transfer, debugging" ;;
        iperf3)             echo "Measure real network bandwidth between two hosts" ;;
        traceroute)         echo "Trace packet route to a remote host — find where connection is lost" ;;
        dnsutils)           echo "dig and nslookup utilities — diagnose and verify DNS records" ;;
        whois)              echo "Information about a domain or IP: owner, registrar, dates" ;;
        tcpdump)            echo "Capture and analyze traffic in the console — powerful network debugger" ;;
        nethogs)            echo "Shows real-time traffic usage per process" ;;
        iftop)              echo "Monitor active network connections and their bandwidth" ;;
        mtr)                echo "Combines ping and traceroute — continuous route tracing" ;;
        openssh-server)     echo "SSH server for remote management over a secure channel" ;;
        ufw)                echo "Simple firewall — manage iptables rules with easy commands" ;;
        fail2ban)           echo "Blocks IP addresses after several failed login attempts" ;;
        vnstat)             echo "Traffic accounting per interface — daily, monthly, yearly stats" ;;
        vlc)                echo "Universal media player — plays any video and audio format" ;;
        mpv)                echo "Lightweight and fast player with terminal control and hotkeys" ;;
        ffmpeg)             echo "Audio and video converter — transcoding, cutting, streaming" ;;
        audacity)           echo "Audio editor — record, edit, noise reduction, export" ;;
        obs-studio)         echo "Screen capture and streaming — record and broadcast to Twitch/YouTube" ;;
        imagemagick)        echo "Command-line image processing — convert, resize, apply effects" ;;
        gimp)               echo "Raster graphics editor — powerful Photoshop alternative" ;;
        inkscape)           echo "Vector graphics editor — Adobe Illustrator alternative, SVG format" ;;
        firefox)            echo "Mozilla open-source browser — fast, private, with extensions" ;;
        chromium)           echo "Open-source Chrome base — Blink engine without Google services" ;;
        transmission-gtk)   echo "Lightweight BitTorrent client with a graphical interface" ;;
        filezilla)          echo "FTP/SFTP/FTPS client — convenient file transfer to servers" ;;
        remmina)            echo "Remote desktop client — supports RDP, VNC, SSH" ;;
        signal-desktop)     echo "Signal messenger — end-to-end encryption, maximum privacy" ;;
        element-desktop)    echo "Element messenger based on Matrix — decentralized and encrypted" ;;
        build-essential)    echo "Build tools: gcc, g++, make — required to compile from source" ;;
        python3)            echo "Python 3 interpreter — one of the most popular programming languages" ;;
        python3-pip)        echo "pip package manager for Python — install libraries" ;;
        python3-venv)       echo "Create isolated Python virtual environments" ;;
        nodejs)             echo "JavaScript runtime environment for server-side development" ;;
        npm)                echo "Node.js package manager — install JS libraries and tools" ;;
        docker.io)          echo "Containerization — run applications in isolated containers" ;;
        docker-compose)     echo "Manage multiple containers using docker-compose.yml" ;;
        sqlite3)            echo "Embedded SQL database — no separate server needed" ;;
        postgresql-client)  echo "Client to connect and work with PostgreSQL databases" ;;
        jq)                 echo "Parse and filter JSON directly on the command line" ;;
        httpie)             echo "Convenient curl alternative for testing HTTP APIs" ;;
        shellcheck)         echo "Bash script analyzer — finds bugs and gives recommendations" ;;
        aircrack-ng)        echo "Wi-Fi network security auditing — test network resilience" ;;
        john)               echo "John the Ripper — password strength testing, hash cracking" ;;
        hydra)              echo "Brute-force testing of network services: SSH, FTP, HTTP, RDP and more" ;;
        sqlmap)             echo "Automatic detection and exploitation of SQL injections" ;;
        lynis)              echo "Linux security audit — checks configuration and gives recommendations" ;;
        rkhunter)           echo "Scan for rootkits, backdoors and suspicious system changes" ;;
        aide)               echo "File integrity monitoring — detect unauthorized changes" ;;
        openssl)            echo "Generate certificates, verify SSL/TLS, encrypt files" ;;
        gnupg)              echo "Encrypt and digitally sign files using the OpenPGP standard" ;;
        libreoffice)        echo "Office suite: Writer, Calc, Impress — full Microsoft Office alternative" ;;
        evince)             echo "Lightweight viewer for PDF, DjVu and PostScript documents" ;;
        okular)             echo "Document viewer with annotations, bookmarks and form support" ;;
        gedit)              echo "Simple text editor with syntax highlighting for GNOME" ;;
        pandoc)             echo "Document converter: Markdown, PDF, DOCX, HTML — in any direction" ;;
        calibre)            echo "E-book manager — library, format conversion, reading" ;;
        zip)                echo "Create ZIP archives — universal format compatible with Windows and macOS" ;;
        unzip)              echo "Extract ZIP archives" ;;
        p7zip-full)         echo "7-Zip — high compression, supports 7z, ZIP, RAR, TAR, ISO and more" ;;
        rar)                echo "Create RAR archives — widely used format with passwords and volumes" ;;
        unrar)              echo "Extract RAR archives including multi-volume ones" ;;
        tar)                echo "Pack files into tar — Unix standard, used with gzip/bzip2" ;;
        gzip)               echo "Compress to .gz — fast and widely used in Linux" ;;
        bzip2)              echo "Compress to .bz2 — better compression than gzip, slightly slower" ;;
        xz-utils)           echo "Compress to .xz — maximum compression among standard Linux utilities" ;;
        zstd)               echo "Zstandard — modern algorithm, faster than gzip at similar compression" ;;
        *)                  echo "$pkg" ;;
      esac ;;

    fr)
      case "$pkg" in
        htop)               echo "Moniteur de processus pour CPU et RAM — gestionnaire de tâches interactif" ;;
        btop)               echo "Moniteur de ressources avancé avec belle interface : CPU, RAM, disque, réseau" ;;
        curl)               echo "Envoyer des requêtes HTTP et télécharger des fichiers en ligne de commande" ;;
        wget)               echo "Téléchargement de fichiers depuis internet avec reprise et récursivité" ;;
        git)                echo "Système de contrôle de version — historique, branches, collaboration" ;;
        vim)                echo "Éditeur de texte puissant en terminal avec modes de commandes" ;;
        nano)               echo "Éditeur de texte simple en terminal — idéal pour les débutants" ;;
        tmux)               echo "Plusieurs terminaux dans une fenêtre, sessions persistantes après déconnexion SSH" ;;
        screen)             echo "Sessions terminal en arrière-plan, similaire à tmux — fiable et éprouvé" ;;
        tree)               echo "Affiche la structure des dossiers sous forme d'arbre" ;;
        ncdu)               echo "Analyseur d'espace disque — affiche interactivement ce qui occupe de la place" ;;
        lsof)               echo "Liste les fichiers ouverts et connexions réseau par processus" ;;
        strace)             echo "Trace les appels système — débogage de programmes bloqués" ;;
        rsync)              echo "Synchronisation de fichiers locale et réseau, sauvegarde incrémentale" ;;
        duf)                echo "Remplacement moderne de df — affiche clairement l'utilisation des disques" ;;
        net-tools)          echo "Utilitaires classiques : ifconfig, netstat, route" ;;
        bash-completion)    echo "Autocomplétion des commandes et chemins avec la touche Tab" ;;
        sysstat)            echo "Statistiques de charge : iostat, mpstat, sar — CPU, disque, mémoire" ;;
        wireshark)          echo "Analyseur de trafic réseau avec GUI — capture et inspection de paquets" ;;
        tshark)             echo "Version console de Wireshark — analyse du trafic sans GUI" ;;
        nmap)               echo "Scanner réseau — découverte d'hôtes, ports ouverts, services et OS" ;;
        netcat-openbsd)     echo "Couteau suisse du réseau : test de ports, transfert de données, débogage" ;;
        iperf3)             echo "Mesure la bande passante réelle entre deux hôtes" ;;
        traceroute)         echo "Trace la route des paquets vers un hôte distant — localise les pertes" ;;
        dnsutils)           echo "Utilitaires dig et nslookup — diagnostic et vérification des enregistrements DNS" ;;
        whois)              echo "Informations sur un domaine ou IP : propriétaire, registraire, dates" ;;
        tcpdump)            echo "Capture et analyse du trafic en console — puissant débogueur réseau" ;;
        nethogs)            echo "Affiche le trafic en temps réel par processus" ;;
        iftop)              echo "Surveille les connexions réseau actives et leur bande passante" ;;
        mtr)                echo "Combine ping et traceroute — tracé de route en continu" ;;
        openssh-server)     echo "Serveur SSH pour gestion à distance via canal sécurisé" ;;
        ufw)                echo "Pare-feu simple — gestion des règles iptables avec des commandes claires" ;;
        fail2ban)           echo "Bloque les adresses IP après plusieurs tentatives de connexion échouées" ;;
        vnstat)             echo "Comptabilisation du trafic par interface — statistiques jour/mois/an" ;;
        vlc)                echo "Lecteur multimédia universel — lit tous les formats vidéo et audio" ;;
        mpv)                echo "Lecteur léger et rapide avec contrôle terminal et raccourcis clavier" ;;
        ffmpeg)             echo "Convertisseur audio et vidéo — transcodage, découpe, streaming" ;;
        audacity)           echo "Éditeur audio — enregistrement, montage, réduction de bruit, export" ;;
        obs-studio)         echo "Capture d'écran et streaming — enregistrement et diffusion sur Twitch/YouTube" ;;
        imagemagick)        echo "Traitement d'images en ligne de commande — conversion, redimensionnement, effets" ;;
        gimp)               echo "Éditeur graphique matriciel — alternative puissante à Photoshop" ;;
        inkscape)           echo "Éditeur de graphiques vectoriels — alternative à Adobe Illustrator, format SVG" ;;
        firefox)            echo "Navigateur open-source Mozilla — rapide, privé, avec extensions" ;;
        chromium)           echo "Base open-source de Chrome — moteur Blink sans services Google" ;;
        transmission-gtk)   echo "Client BitTorrent léger avec interface graphique" ;;
        filezilla)          echo "Client FTP/SFTP/FTPS — transfert de fichiers vers des serveurs" ;;
        remmina)            echo "Client bureau à distance — supporte RDP, VNC, SSH" ;;
        signal-desktop)     echo "Messagerie Signal — chiffrement de bout en bout, confidentialité maximale" ;;
        element-desktop)    echo "Messagerie Element basée sur Matrix — décentralisée et chiffrée" ;;
        build-essential)    echo "Outils de compilation : gcc, g++, make — nécessaires pour compiler les sources" ;;
        python3)            echo "Interpréteur Python 3 — l'un des langages de programmation les plus populaires" ;;
        python3-pip)        echo "Gestionnaire de paquets pip pour Python — installation de bibliothèques" ;;
        python3-venv)       echo "Création d'environnements virtuels Python isolés" ;;
        nodejs)             echo "Environnement d'exécution JavaScript côté serveur" ;;
        npm)                echo "Gestionnaire de paquets Node.js — installation de bibliothèques JS" ;;
        docker.io)          echo "Conteneurisation — exécution isolée d'applications dans des conteneurs" ;;
        docker-compose)     echo "Gestion de plusieurs conteneurs via docker-compose.yml" ;;
        sqlite3)            echo "Base de données SQL intégrée — aucun serveur séparé nécessaire" ;;
        postgresql-client)  echo "Client pour se connecter et travailler avec les bases PostgreSQL" ;;
        jq)                 echo "Analyse et filtrage de JSON directement en ligne de commande" ;;
        httpie)             echo "Alternative pratique à curl pour tester les API HTTP" ;;
        shellcheck)         echo "Analyseur de scripts bash — détecte les erreurs et donne des recommandations" ;;
        aircrack-ng)        echo "Audit de sécurité des réseaux Wi-Fi — test de résistance" ;;
        john)               echo "John the Ripper — test de robustesse des mots de passe, craquage de hachages" ;;
        hydra)              echo "Test de force brute sur les services réseau : SSH, FTP, HTTP, RDP et autres" ;;
        sqlmap)             echo "Détection et exploitation automatique des injections SQL" ;;
        lynis)              echo "Audit de sécurité Linux — vérifie la configuration et donne des recommandations" ;;
        rkhunter)           echo "Recherche de rootkits, backdoors et modifications suspectes du système" ;;
        aide)               echo "Surveillance de l'intégrité des fichiers — détecte les modifications non autorisées" ;;
        openssl)            echo "Génération de certificats, vérification SSL/TLS, chiffrement de fichiers" ;;
        gnupg)              echo "Chiffrement et signature numérique de fichiers selon le standard OpenPGP" ;;
        libreoffice)        echo "Suite bureautique : Writer, Calc, Impress — alternative complète à Microsoft Office" ;;
        evince)             echo "Visionneuse légère pour PDF, DjVu et documents PostScript" ;;
        okular)             echo "Visionneuse de documents avec annotations, signets et support de formulaires" ;;
        gedit)              echo "Éditeur de texte simple avec coloration syntaxique pour GNOME" ;;
        pandoc)             echo "Convertisseur de documents : Markdown, PDF, DOCX, HTML — dans tous les sens" ;;
        calibre)            echo "Gestionnaire de livres électroniques — bibliothèque, conversion, lecture" ;;
        zip)                echo "Créer des archives ZIP — format universel compatible Windows et macOS" ;;
        unzip)              echo "Extraire des archives ZIP" ;;
        p7zip-full)         echo "7-Zip — haute compression, supporte 7z, ZIP, RAR, TAR, ISO et autres" ;;
        rar)                echo "Créer des archives RAR — format répandu avec mots de passe et volumes" ;;
        unrar)              echo "Extraire des archives RAR y compris multi-volumes" ;;
        tar)                echo "Empaquetage en tar — standard Unix, utilisé avec gzip/bzip2" ;;
        gzip)               echo "Compression en .gz — rapide et très répandu sous Linux" ;;
        bzip2)              echo "Compression en .bz2 — meilleure que gzip, légèrement plus lente" ;;
        xz-utils)           echo "Compression en .xz — compression maximale parmi les utilitaires Linux standard" ;;
        zstd)               echo "Zstandard — algorithme moderne, plus rapide que gzip à compression égale" ;;
        *)                  echo "$pkg" ;;
      esac ;;
  esac
}

# ════════════════════════════════════════════════════════════
#  УСТАНОВКА ПАКЕТА
# ════════════════════════════════════════════════════════════

install_pkg() {
  local pkg="$1"
  if dpkg -s "$pkg" &>/dev/null 2>&1; then
    echo -e "${GRAY}      $pkg — $(t already)${NC}"
  else
    echo -e "${CYAN}      $(t installing) $pkg...${NC}"
    if apt install -y -qq "$pkg" 2>/dev/null; then
      ok "$pkg $(t installed)"
    else
      warn "$(t failed): $pkg"
    fi
  fi
}

# ════════════════════════════════════════════════════════════
#  МЕНЮ КАТЕГОРИИ
# ════════════════════════════════════════════════════════════

category_menu() {
  local title="$1"
  shift
  local packages=("$@")

  while true; do
    clear
    echo -e "${BOLD}${CYAN}"
    echo "  ╔══════════════════════════════════════════════════╗"
    printf "  ║  %-49s║\n" "  $title"
    echo "  ╚══════════════════════════════════════════════════╝"
    echo -e "${NC}"
    echo -e "  ${GRAY}$(t hint_nums)${NC}"
    echo -e "  ${GRAY}$(t hint_a)${NC}"
    echo ""

    local i=1
    for pkg in "${packages[@]}"; do
      local dsc
      dsc=$(pkg_desc "$pkg")
      if dpkg -s "$pkg" &>/dev/null 2>&1; then
        echo -e "  ${GREEN}${BOLD}$i)${NC} ${BOLD}$pkg${NC} ${GREEN}[$(t installed)]${NC}"
      else
        echo -e "  ${CYAN}${BOLD}$i)${NC} ${BOLD}$pkg${NC}"
      fi
      echo -e "     ${GRAY}$dsc${NC}"
      echo ""
      i=$((i + 1))
    done

    echo -e "  ${CYAN}${BOLD}A)${NC} $(t install_all)"
    echo -e "  ${CYAN}${BOLD}0)${NC} $(t back)"
    echo ""
    printf "  ${BOLD}$(t your_choice): ${NC}"
    read -r input
    echo ""

    if [ "$input" = "0" ]; then
      break
    fi

    if [ "$input" = "a" ] || [ "$input" = "A" ]; then
      for pkg in "${packages[@]}"; do
        install_pkg "$pkg"
      done
      echo ""
      printf "  ${BOLD}$(t done_enter)${NC}"
      read -r
      break
    fi

    local found=0
    for num in $input; do
      case "$num" in
        ''|*[!0-9]*) warn "$(t not_num): $num" ;;
        *)
          local total=${#packages[@]}
          if [ "$num" -ge 1 ] && [ "$num" -le "$total" ]; then
            install_pkg "${packages[$((num - 1))]}"
            found=1
          else
            warn "$(t no_num): $num"
          fi
          ;;
      esac
    done

    if [ "$found" = "1" ]; then
      echo ""
      printf "  ${BOLD}$(t cont_enter)${NC}"
      read -r
    else
      sleep 1
    fi
  done
}

# ════════════════════════════════════════════════════════════
#  КАТЕГОРИИ
# ════════════════════════════════════════════════════════════

menu_system() {
  category_menu "1. $(t cat1)" \
    htop btop curl wget git vim nano tmux screen \
    tree ncdu lsof strace rsync duf net-tools bash-completion sysstat
}

menu_network() {
  category_menu "2. $(t cat2)" \
    wireshark tshark nmap netcat-openbsd iperf3 traceroute \
    dnsutils whois tcpdump nethogs iftop mtr \
    openssh-server ufw fail2ban vnstat
}

menu_media() {
  category_menu "3. $(t cat3)" \
    vlc mpv ffmpeg audacity obs-studio imagemagick gimp inkscape
}

menu_internet() {
  category_menu "4. $(t cat4)" \
    firefox chromium transmission-gtk filezilla remmina signal-desktop element-desktop
}

menu_dev() {
  category_menu "5. $(t cat5)" \
    build-essential python3 python3-pip python3-venv nodejs npm \
    docker.io docker-compose sqlite3 postgresql-client jq httpie shellcheck
}

menu_security() {
  category_menu "6. $(t cat6)" \
    wireshark nmap tshark aircrack-ng john hydra sqlmap \
    lynis rkhunter aide ufw fail2ban openssl gnupg
}

menu_office() {
  category_menu "7. $(t cat7)" \
    libreoffice evince okular gedit pandoc calibre
}

menu_archive() {
  category_menu "8. $(t cat8)" \
    zip unzip p7zip-full rar unrar tar gzip bzip2 xz-utils zstd
}

# ════════════════════════════════════════════════════════════
#  ВЫБОР ЯЗЫКА
# ════════════════════════════════════════════════════════════

choose_language() {
  clear
  echo -e "${BOLD}${CYAN}"
  echo "  ╔══════════════════════════════════════════════════╗"
  echo "  ║                                                  ║"
  echo "  ║   Выбери язык / Choose language / Choisir la    ║"
  echo "  ║                   langue                        ║"
  echo "  ║                                                  ║"
  echo "  ╚══════════════════════════════════════════════════╝"
  echo -e "${NC}"
  echo -e "  ${CYAN}${BOLD}1)${NC} 🇷🇺  Русский"
  echo -e "  ${CYAN}${BOLD}2)${NC} 🇬🇧  English"
  echo -e "  ${CYAN}${BOLD}3)${NC} 🇫🇷  Français"
  echo ""
  printf "  ${BOLD}Выбор / Choice / Choix (1-3): ${NC}"
  read -r lang_input

  case "$lang_input" in
    1) LANG_CODE="ru" ;;
    2) LANG_CODE="en" ;;
    3) LANG_CODE="fr" ;;
    *) LANG_CODE="ru" ;;
  esac
}

# ════════════════════════════════════════════════════════════
#  ГЛАВНОЕ МЕНЮ
# ════════════════════════════════════════════════════════════

if [ "$(id -u)" -ne 0 ]; then
  echo -e "${RED}  [✘] Root required / Нужен root / Droits root requis${NC}"
  echo -e "${GRAY}      sudo bash new.sh${NC}"
  exit 1
fi

choose_language

echo ""
echo -e "${CYAN}  $(t updating)${NC}"
apt update -qq 2>/dev/null
ok "$(t upd_done)"
sleep 1

while true; do
  clear
  echo -e "${BOLD}${CYAN}"
  echo "  ╔══════════════════════════════════════════════════╗"
  printf "  ║  %-49s║\n" "  $(t title)"
  printf "  ║  %-49s║\n" "  $(t subtitle)"
  echo "  ╚══════════════════════════════════════════════════╝"
  echo -e "${NC}"
  echo -e "  ${CYAN}${BOLD}1)${NC} $(t cat1)     ${GRAY}$(t cat1h)${NC}"
  echo -e "  ${CYAN}${BOLD}2)${NC} $(t cat2)   ${GRAY}$(t cat2h)${NC}"
  echo -e "  ${CYAN}${BOLD}3)${NC} $(t cat3)           ${GRAY}$(t cat3h)${NC}"
  echo -e "  ${CYAN}${BOLD}4)${NC} $(t cat4)              ${GRAY}$(t cat4h)${NC}"
  echo -e "  ${CYAN}${BOLD}5)${NC} $(t cat5)            ${GRAY}$(t cat5h)${NC}"
  echo -e "  ${CYAN}${BOLD}6)${NC} $(t cat6)          ${GRAY}$(t cat6h)${NC}"
  echo -e "  ${CYAN}${BOLD}7)${NC} $(t cat7)      ${GRAY}$(t cat7h)${NC}"
  echo -e "  ${CYAN}${BOLD}8)${NC} $(t cat8)            ${GRAY}$(t cat8h)${NC}"
  echo ""
  echo -e "  ${YELLOW}${BOLD}9)${NC} 🌐 $(t lang_ru) / $(t lang_en) / $(t lang_fr)"
  echo -e "  ${CYAN}${BOLD}0)${NC} $(t exit)"
  echo ""
  printf "  ${BOLD}$(t choose_cat): ${NC}"
  read -r choice

  case "$choice" in
    1) menu_system   ;;
    2) menu_network  ;;
    3) menu_media    ;;
    4) menu_internet ;;
    5) menu_dev      ;;
    6) menu_security ;;
    7) menu_office   ;;
    8) menu_archive  ;;
    9) choose_language ;;
    0)
      echo ""
      echo -e "${GREEN}${BOLD}  $(t goodbye)${NC}"
      echo ""
      exit 0
      ;;
    *)
      echo -e "${YELLOW}  $(t unknown)${NC}"
      sleep 1
      ;;
  esac
done
