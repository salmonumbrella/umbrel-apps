# Forge answers only requests whose Host header it knows. Umbrel can be opened
# by hostname or IP, so allow this device's names on the app's port.
export APP_FORGE_ALLOWED_HOSTS="$(
  local_ips=$(hostname --all-ip-addresses 2>/dev/null) || local_ips=""
  for host in "${DEVICE_DOMAIN_NAME}" "${DEVICE_HOSTNAME}" $local_ips; do
    case "$host" in
      ""|*[!a-zA-Z0-9.:-]*) continue ;;
      *:*) host="[$host]" ;;
    esac
    printf '%s:8491,' "$host"
  done | sed 's/,$//'
)"
