#!/bin/bash
export GDK_BACKEND=x11

convert_prio() {
  if   [ "$1" -le -10 ]; then echo High
  elif [ "$1" -ge  10 ]; then echo Low
  else                         echo Mid
  fi
}

get_procs() {
  ps -eo pid,comm,%cpu,%mem,nice --sort=-%cpu |
    sed 1d | head -n20 |
    awk '{print $1 "|" $2 "|" $3 "|" $4 "|" $5}'
}

build_args() {
  local data=$1; local -n out=$2; out=()
  while IFS='|' read -r pid cmd cpu mem nice; do
    out+=("$pid" "$cmd" "$cpu" "$mem" "$(convert_prio "$nice")")
  done <<< "$data"
}

show_vmstat() {
  local hdr row cols vals args=()
  hdr=$(vmstat | sed -n '2p')
  row=$(vmstat | sed -n '3p')
  cols=($hdr); vals=($row)
  for c in "${cols[@]}"; do args+=(--column="$c"); done
  yad --list --title="vmstat" --width=600 --height=300 "${args[@]}" "${vals[@]}" --button=OK:0
}

show_iostat() {
  local dev hdr data cols args=() vals=()
  dev=$(iostat | sed -n '/^Device/,$p')
  hdr=$(echo "$dev" | sed -n '1p')
  data=$(echo "$dev" | sed -n '2,$p')
  cols=($hdr)
  for c in "${cols[@]}"; do args+=(--column="$c"); done
  while read -r line; do
    for f in $line; do vals+=("$f"); done
  done <<< "$data"
  yad --list --title="iostat" --width=800 --height=400 "${args[@]}" "${vals[@]}" --button=OK:0
}

while true; do
  build_args "$(get_procs)" args
  sel=$(yad --list \
    --title="MaxPerformance-Analyzer" --width=700 --height=500 --separator="|" \
    --column=PID --column=Name --column=CPU% --column=MEM% --column=Prio \
    --button="Kill":4 --button="Change Prio":2 --button="Refresh":3 \
    --button="vmstat":5 --button="iostat":6 --button="Exit":0 \
    "${args[@]}" 2>/dev/null)
  code=$?

  [ "$code" -eq 0 ] && exit
  [ "$code" -eq 3 ] && continue
  [ "$code" -eq 5 ] && show_vmstat && continue
  [ "$code" -eq 6 ] && show_iostat && continue

  if [[ -z "$sel" || "$sel" != *"|"* ]]; then
    yad --error --text="Select a process first."
    continue
  fi

  pid=${sel%%|*}
  case $code in
    4)
      kill "$pid" && yad --info --text="Killed $pid" || yad --error --text="Fail kill"
      ;;
    2)
      choice=$(zenity --list --title="Set Priority" --column=Priority High Mid Low)
      case $choice in High) v=-20;; Mid) v=0;; Low) v=19;; *) continue;; esac
      if renice "$v" -p "$pid" 2>/dev/null; then
        yad --info --text="Priority changed for PID $pid"
      else
        yad --error --text="Failed to change priority for PID $pid"
      fi
      ;;
  esac
  done
