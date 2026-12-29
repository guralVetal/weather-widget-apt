# Weather Widget

A weather widget for the desktop of Windows 10/11 and Ubuntu 24.04 or later (GNOME, X11 and Wayland). The interface is in English and Ukrainian. You need your own [OpenWeather API key](#openweather-key).

[Українською](#українською)

## Windows

1. Download `weather-widget_<version>_x64-setup.exe` from the [latest release](https://github.com/guralVetal/weather-widget-apt/releases/latest).
2. Run it. It installs for your account only and needs no administrator rights.
3. The installer has no digital signature, so SmartScreen may warn about an unknown publisher: choose *More info* → *Run anyway*. The release has a `SHA256SUMS` file to compare with `Get-FileHash <file>` in PowerShell.

There are no automatic updates on Windows: run the newer installer over the old version. To remove the widget, open *Settings* → *Apps*.

## Ubuntu

For amd64 and arm64. Read the script before you run it as an administrator:

```bash
curl -fsSLO https://guralvetal.github.io/weather-widget-apt/install.sh
less install.sh
sudo sh install.sh
```

It checks the key, adds the APT repository and installs the widget. Then look for "Weather Widget" («Погода») among your applications.

<details>
<summary>The same by hand</summary>

```bash
url=https://guralvetal.github.io/weather-widget-apt
curl -fsSL $url/weather-widget-archive-keyring.asc -o /tmp/weather-widget.asc
gpg --show-keys /tmp/weather-widget.asc    # compare with the fingerprint below
sudo install -m 644 /tmp/weather-widget.asc /usr/share/keyrings/weather-widget-archive-keyring.asc
curl -fsSL $url/weather-widget.sources | sudo tee /etc/apt/sources.list.d/weather-widget.sources
sudo apt update
sudo apt install weather-widget weather-widget-archive-keyring
```

</details>

Fingerprint of the signing key: `D62B 9308 473C CDBA 5B28 2FEF F692 B3C2 880F 9779`

Updates arrive with the system ones: `sudo apt update && sudo apt upgrade`.

To remove the widget (your settings stay):

```bash
sudo apt remove weather-widget
```

To remove the repository as well:

```bash
sudo rm /etc/apt/sources.list.d/weather-widget.sources
sudo apt purge weather-widget-archive-keyring
sudo rm -f /usr/share/keyrings/weather-widget-archive-keyring.asc
sudo apt update
```

## OpenWeather key

1. Sign up at [openweathermap.org](https://openweathermap.org/) and subscribe to **One Call API**, which is separate from the free plan.
2. Copy the key from the API keys page. A new key may take a while to start working.
3. In the widget: *Settings* → OpenWeather → paste the key → *Save*.

The key is stored encrypted on your computer. OpenWeather asks for a payment card for One Call API. It gives 1000 free requests a day, but its default daily limit is 2000, so set the limit to 1000 in your account to avoid charges. Check the current terms on the [price page](https://openweathermap.org/full-price).

## Українською

Погодний віджет для Windows 10/11 і Ubuntu 24.04 або новішої. Потрібен власний ключ OpenWeather з підпискою **One Call API**; у кабінеті OpenWeather поставте денний ліміт 1000, щоб випадково не заплатити.

**Windows.** Завантажте `weather-widget_<версія>_x64-setup.exe` з [останнього релізу](https://github.com/guralVetal/weather-widget-apt/releases/latest) і запустіть; права адміністратора не потрібні. Якщо SmartScreen попередить про невідомого видавця, натисніть «Докладніше» → «Виконати в будь-якому випадку»: інсталятор не має цифрового підпису. Для оновлення запустіть новий інсталятор поверх старої версії.

**Ubuntu.** Виконайте три команди з розділу [Ubuntu](#ubuntu). Нові версії надходитимуть разом з оновленнями системи.

---

The files of the APT repository (`dists`, `pool`, `install.sh` and others) are generated and signed by the release workflow. Do not edit them by hand.
