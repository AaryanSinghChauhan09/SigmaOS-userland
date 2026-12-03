sigmaos_log_to_stdout() {
  [[ ${SIGMAOS_LOG_TO_STDOUT:-} == "1" || -z ${SIGMAOS_INSTALL_LOG_FILE:-} ]]
}

sigmaos_log_line() {
  if sigmaos_log_to_stdout; then
    echo "$1"
  else
    echo "$1" >>"$SIGMAOS_INSTALL_LOG_FILE"
  fi
}

sigmaos_log_timestamp() {
  printf -v "$1" '%(%Y-%m-%d %H:%M:%S)T' -1
}

start_install_log() {
  local start_time

  if ! sigmaos_log_to_stdout; then
    mkdir -p "$(dirname "$SIGMAOS_INSTALL_LOG_FILE")"
    touch "$SIGMAOS_INSTALL_LOG_FILE"
    chmod 666 "$SIGMAOS_INSTALL_LOG_FILE" 2>/dev/null || true
  fi

  sigmaos_log_timestamp start_time
  export SIGMAOS_START_TIME="${SIGMAOS_START_TIME:-$start_time}"
  export SIGMAOS_START_EPOCH="${SIGMAOS_START_EPOCH:-$EPOCHSECONDS}"

  sigmaos_log_line "=== SigmaOS Setup Started: $SIGMAOS_START_TIME ==="
}

stop_install_log() {
  local end_time end_epoch duration mins secs
  sigmaos_log_timestamp end_time
  end_epoch=$EPOCHSECONDS

  sigmaos_log_line "=== SigmaOS Setup Completed: $end_time ==="

  if [[ -n ${SIGMAOS_START_EPOCH:-} ]]; then
    duration=$((end_epoch - SIGMAOS_START_EPOCH))
    mins=$((duration / 60))
    secs=$((duration % 60))
    sigmaos_log_line "SigmaOS setup: ${mins}m ${secs}s"
  fi
}

run_logged() {
  local script="$1"
  local exit_code errexit_was_set=0 ts

  sigmaos_log_timestamp ts
  sigmaos_log_line "[$ts] Starting: $script"

  case $- in
    *e*)
      errexit_was_set=1
      set +e
      ;;
  esac

  local runner=(bash -eE)
  if [[ ${SIGMAOS_INSTALL_DEBUG:-} == "1" ]]; then
    runner=(bash -x -eE)
  fi

  if sigmaos_log_to_stdout; then
    PS4='+ ${BASH_SOURCE[0]##*/}:${LINENO}:${FUNCNAME[0]:-main}: ' \
      "${runner[@]}" -c 'source "$1"' bash "$script" </dev/null 2>&1
  else
    PS4='+ ${BASH_SOURCE[0]##*/}:${LINENO}:${FUNCNAME[0]:-main}: ' \
      "${runner[@]}" -c 'source "$1"' bash "$script" </dev/null >>"$SIGMAOS_INSTALL_LOG_FILE" 2>&1
  fi

  exit_code=$?
  (( errexit_was_set )) && set -e

  sigmaos_log_timestamp ts
  if (( exit_code == 0 )); then
    sigmaos_log_line "[$ts] Completed: $script"
  else
    sigmaos_log_line "[$ts] Failed: $script (exit code: $exit_code)"
  fi

  return $exit_code
}
