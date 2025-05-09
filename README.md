# 💪 MaxPerformance-Analyzer

A simple Shell Script based system performance analyzer and process manager with a graphical interface using `yad` and `zenity`. It lets you list top CPU-consuming processes, change their priority, kill them, and view system statistics (`vmstat` and `iostat`) in a GUI.

## 🎯 Key Features

* Display top 20 processes by CPU usage in a `yad` list.
* Kill a selected process.
* Change process priority (High, Mid, Low) via `renice`.
* Refresh process list.
* View real-time `vmstat` and `iostat` output in GUI tables.

## 📸 Screenshots

<p align="center">
  <img src="Screenshots/1.png" alt="Output">
  <br>
  <i>Output</i>
</p>

<p align="center">
  <img src="Screenshots/2.png" alt="Output">
  <br>
  <i>Output</i>
</p>


<p align="center">
  <img src="Screenshots/3.png" alt="Output">
  <br>
  <i>Output</i>
</p>

<p align="center">
  <img src="Screenshots/4.png" alt="Output">
  <br>
  <i>Output</i>
</p>


## 📝 Prerequisites

* Bash shell
* `yad` 
* `zenity`
* `procps` package (for `ps`, `vmstat`)
* `sysstat` package (for `iostat`)

On Ubuntu, install with:

```sh
sudo apt update
sudo apt install yad zenity procps sysstat
```

## 🛬 Deployment

1. Clone or download this repository.
2. Make the script executable:

   ```sh
   chmod +x MaxPerformance.bash
   ```
3. Run the script in a terminal:

```sh
sudo ./MaxPerformance.bash
```

## 📜 Options

- **Kill**: Kill the selected process.
- **Change Prio**: Set priority to High (nice -20), Mid (nice 0), or Low (nice 19).
- **Refresh**: Reload the process list.
- **vmstat**: Show virtual memory statistics in a table.
- **iostat**: Show CPU and I/O statistics in a table.
- **Exit**: Quit the application.

## 📜 Script Functions

| Function       | Description                                             |
| -------------- | ------------------------------------------------------- |
| `convert_prio` | Map numeric nice value to High/Mid/Low label            |
| `get_procs`    | Fetch top 20 processes sorted by CPU usage              |
| `build_args`   | Prepare arguments for `yad` list from process data      |
| `show_vmstat`  | Display `vmstat` output in a GUI table|
| `show_iostat`  | Display `iostat` output in a GUI table|

## 🤝Team

- [Arshit Kataria (2310991793)](https://github.com/arshitkataria2)
- [Arjun Singla (2310991787)](https://github.com/arsingla) 
- [Apurva Juneja (2310991785)](https://github.com/Apurvajuneja123) 
- [Radhika Goyal (2310992602)](https://github.com/Radhikagoyal0012) 
