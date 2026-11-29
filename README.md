# scrun

Run an Android app on a `scrcpy` virtual display, picked from a list of the apps installed on your phone.

## Requirements

- `adb`
- `scrcpy` 3.0 or newer (needed for `--new-display` and `--start-app`)
- `fzf` (optional, gives a live search menu)

## Install

### From the `.deb` (Debian / Ubuntu / Linux Mint)

```bash
git clone [https://github.com/Qazi-Ayan/scrun.git](https://github.com/Qazi-Ayan/scrun.git)
cd scrun
./build-deb.sh
sudo apt install ./scrun_1.0.0_all.deb

### Manual
```bash
git clone https://github.com/Qazi-Ayan/scrun.git
cd scrun
sudo cp scrun /usr/local/bin/
```

## Usage
```bash
scrun                      # pick an app from the list
scrun youtube              # search for an app
scrun -r 1280x720 settings # custom resolution
scrun -s SERIAL            # choose a device
```

## License
For the GitHub **About** sidebar (click the gear icon next to "About" on the repo page):
* **Description:** Launch Android apps on a scrcpy virtual display from a searchable CLI menu.
* **Topics:** `scrcpy`, `android`, `adb`, `bash`, `cli`, `fzf`
