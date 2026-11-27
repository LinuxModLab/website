#!/usr/bin/env bash

# Linux Mod Lab — System Information Utility
# Version 0.2.1
# No root privileges required.

export LC_ALL=C

section() {
    printf '\n=== %s ===\n' "$1"
}

available() {
    command -v "$1" >/dev/null 2>&1
}

read_value() {
    if [[ -r "$2" ]]; then
        printf '%s: %s\n' "$1" "$(cat "$2")"
    else
        printf '%s: Not available\n' "$1"
    fi
}


probe() {
    if ! available timeout; then
        printf 'Diagnostic skipped: timeout unavailable\n' >&2
        return 127
    fi
    timeout -k 2s 10s "$@"
}


diagnostic() {
    local output status
    local executable="$1"

    if ! available "$executable"; then
        printf '%s not available\n' "$executable"
        return 1
    fi

    if ! available timeout; then
        printf '%s query skipped: timeout unavailable\n' "$executable"
        return 1
    fi

    if output=$(probe "$@" 2>/dev/null); then
        if [[ -n "$output" ]]; then
            printf '%s\n' "$output"
            return 0
        fi

        printf '%s returned no information\n' "$executable"
        return 1
    else
        status=$?

        case "$status" in
            124|137)
                printf '%s query timed out or was terminated\n' "$executable"
                ;;
            *)
                printf '%s query failed (exit status %s)\n' \
                    "$executable" "$status"
                ;;
        esac

        return 1
    fi
}

filtered_diagnostic() {
    local pattern="$1"
    local output
    shift

    if output=$(diagnostic "$@"); then
        printf '%s\n' "$output" | grep -E "$pattern" ||
            printf 'No matching diagnostic information returned\n'
    else
        printf '%s\n' "$output"
    fi
}

declare -A steam_roots
declare -A steam_libraries
declare -A reported_tools

add_library() {
    local resolved
    [[ -d "$1" ]] || return 0
    resolved=$(readlink -f -- "$1") || return 0
    [[ -n "$resolved" ]] || return 0
    steam_libraries["$resolved"]=1
}

add_steam_root() {
    local resolved library
    [[ -d "$1" ]] || return 0
    resolved=$(readlink -f -- "$1") || return 0
    [[ -n "$resolved" ]] || return 0

    if [[ ${steam_roots["$resolved"]+yes} ]]; then
        return 0
    fi

    steam_roots["$resolved"]=1
    add_library "$resolved"

    if [[ -r "$resolved/steamapps/libraryfolders.vdf" ]]; then
        while IFS= read -r library; do
            add_library "$library"
        done < <(
            awk -F '"' '$2 == "path" {print $4}' \
                "$resolved/steamapps/libraryfolders.vdf"
        )
    fi
}

report_tool() {
    local dir="$1" resolved version
    [[ -d "$dir" ]] || return 0

    resolved=$(readlink -f -- "$dir") || return 0
    [[ -n "$resolved" ]] || return 0

    if [[ ${reported_tools["$resolved"]+yes} ]]; then
        return 0
    fi

    reported_tools["$resolved"]=1

    printf 'Tool: %s\n' "${dir##*/}"

    if [[ -r "$dir/version" ]]; then
        IFS= read -r version < "$dir/version" || true
        printf 'Build: %s\n' "${version:-Not available}"
    else
        printf 'Build: Not available\n'
    fi
}

printf 'Linux Mod Lab — System Information Report\n'
printf 'Utility version: 0.2.1\n'
printf 'Report date: %s\n' "$(date +%F)"

section "Operating System"

if [[ -r /etc/os-release ]]; then
    grep -E '^(PRETTY_NAME|ID|VERSION_ID)=' /etc/os-release
fi

printf 'Kernel: %s\n' "$(uname -r)"
printf 'Architecture: %s\n' "$(uname -m)"

section "Processor"

if available lscpu; then
    lscpu | grep -E '^(Architecture|CPU\(s\)|Model name|Thread\(s\) per core|Core\(s\) per socket|Socket\(s\)|Vendor ID):'
else
    grep -m1 '^model name' /proc/cpuinfo
fi

section "Motherboard and Firmware"

read_value "Manufacturer" /sys/class/dmi/id/board_vendor
read_value "Model" /sys/class/dmi/id/board_name
read_value "BIOS vendor" /sys/class/dmi/id/bios_vendor
read_value "BIOS version" /sys/class/dmi/id/bios_version

section "Memory"

awk '/^MemTotal:/ {
    printf "Usable RAM: %.2f GiB\n", $2/1048576
}' /proc/meminfo

section "Graphics Hardware"

if graphics_info=$(diagnostic lspci -nnk); then
    graphics_result=$(printf '%s\n' "$graphics_info" | awk '
        /VGA compatible controller|3D controller|Display controller/ {
            show=1
            print
            next
        }
        /^[^[:space:]]/ {show=0}
        show && /Kernel driver in use|Kernel modules/ {print}
    ')

    printf '%s\n' "${graphics_result:-No matching graphics controllers detected}"
else
    printf '%s\n' "$graphics_info"
fi

section "OpenGL"

filtered_diagnostic \
    'direct rendering:|OpenGL vendor string:|OpenGL renderer string:|OpenGL version string:|OpenGL core profile version string:' \
    glxinfo -B

section "Vulkan"

filtered_diagnostic \
    'Vulkan Instance Version:|^[[:space:]]*(deviceName|driverName|driverInfo|driverVersion|apiVersion)[[:space:]]*=' \
    vulkaninfo --summary

section "Desktop Environment"

printf 'Desktop: %s\n' "${XDG_CURRENT_DESKTOP:-Unknown}"
printf 'Session type: %s\n' "${XDG_SESSION_TYPE:-Unknown}"


section "Display Configuration"

if [[ "${XDG_SESSION_TYPE:-}" == "x11" ]]; then
    if available xrandr; then
        if display_info=$(probe xrandr --current 2>/dev/null); then
            printf '%s\n' "$display_info" | awk '
                / connected/ {
                    output=$1
                }
                /^[[:space:]]+[0-9]+x[0-9]+/ && /\*/ {
                    for (i=2; i<=NF; i++) {
                        if ($i ~ /\*/) {
                            rate=$i
                            gsub(/[*+]/, "", rate)
                            printf "%s: %s @ %s Hz\n",
                                output, $1, rate
                        }
                    }
                }
            '
        else
            printf 'Display query failed or timed out\n'
        fi
    else
        printf 'xrandr not available\n'
    fi

    if available xrdb; then
        if dpi_info=$(probe xrdb -query 2>/dev/null); then
            printf '%s\n' "$dpi_info" |
                grep -i '^Xft.dpi:' ||
                printf 'Xft DPI not explicitly configured\n'
        else
            printf 'Xft DPI query failed or timed out\n'
        fi
    fi
else
    printf 'Automatic display detection unavailable for this session\n'
fi

section "Audio Environment"

diagnostic pipewire --version || true
diagnostic wireplumber --version || true

filtered_diagnostic \
    '^(Server Name|Server Version|Default Sample Specification):' \
    pactl info

section "Steam Installation"

if available steam; then
    printf 'Native Steam launcher: Detected\n'
else
    printf 'Native Steam launcher: Not detected\n'
fi

if available flatpak; then
    if probe flatpak info com.valvesoftware.Steam >/dev/null 2>&1; then
        printf 'Flatpak Steam: Detected\n'
    else
        printf 'Flatpak Steam: Not detected\n'
    fi
else
    printf 'Flatpak: Not available\n'
fi


section "Steam Library Discovery"

add_steam_root "$HOME/.local/share/Steam"
add_steam_root "$HOME/.steam/steam"
add_steam_root "$HOME/.steam/root"
add_steam_root "${XDG_DATA_HOME:-$HOME/.local/share}/Steam"
add_steam_root "$HOME/.var/app/com.valvesoftware.Steam/data/Steam"

printf 'Unique Steam installations: %s\n' "${#steam_roots[@]}"
printf 'Unique Steam libraries: %s\n' "${#steam_libraries[@]}"

section "Steam Client Package Builds"

package_count=0

for root in "${!steam_roots[@]}"; do
    for manifest in "$root"/package/steam_client_*.manifest; do
        [[ -r "$manifest" ]] || continue

        build=$(awk -F '"' '
            $2 == "version" && $4 ~ /^[0-9]+$/ {
                print $4
                exit
            }
        ' "$manifest")

        if [[ -n "$build" ]]; then
            printf '%s: %s\n' "${manifest##*/}" "$build"
            ((package_count+=1))
        fi
    done
done

if ((package_count == 0)); then
    printf 'Steam package build information not available\n'
fi

section "Installed Compatibility Tools"

for library in "${!steam_libraries[@]}"; do
    for tool in "$library"/steamapps/common/Proton*; do
        report_tool "$tool"
    done
done

for root in "${!steam_roots[@]}"; do
    for tool in "$root"/compatibilitytools.d/*; do
        report_tool "$tool"
    done
done

if ((${#reported_tools[@]} == 0)); then
    printf 'No compatibility tools detected\n'
fi

printf '\nInstalled tools do not establish the active game-specific Proton version.\n'

section "Report Complete"

printf 'Review this report before sharing it.\n'
printf 'Remove any information you consider private.\n'
printf 'No report has been uploaded automatically.\n'
