#!/usr/bin/env bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
PKG_LIST="${PROJECT_DIR}/package_list.json"
REPOS_DIR="${PROJECT_DIR}/repos"
NIXPKGS_REPO="${REPOS_DIR}/nixpkgs"
GENTOO_REPO="${REPOS_DIR}/gentoo"
OUTPUT_DIR="${2:-${PROJECT_DIR}/dataset}"
GLOBAL_COUNTER=0
RED="\033[0;31m"
GREEN="\033[0;32m"
RESET="\033[0m"

is_valid_file() {
    local f="$1"
    [[ ! -s "$f" ]] && return 1
    head -c 200 "$f" | grep -qi '<!DOCTYPE\|<html' && return 1
    return 0
}

guard_nonempty() {
    local dir="$1"
    local format_label="$2"
    if [[ -d "$dir" ]] && [[ -n "$(ls -A "$dir")" ]]; then
        echo "ERROR: ${format_label} output directory already exists and is non-empty:"
        echo "  ${dir}"
        echo "Remove it or choose a different output directory."
        exit 1
    fi
}

acquire_nix() {
    if [[ ! -d "${NIXPKGS_REPO}/pkgs" ]]; then
        echo "ERROR: nixpkgs repo not found at ${NIXPKGS_REPO}"
        echo "Clone it: git clone https://github.com/NixOS/nixpkgs.git ${NIXPKGS_REPO}"
        exit 1
    fi

    local out_dir="${OUTPUT_DIR}/nixpkgs"
    guard_nonempty "$out_dir" "nixpkgs"
    mkdir -p "$out_dir"

    local found=0 missing=0

    while IFS=$'\t' read -r name _ _ _ nixos_name _; do
        local dest="${out_dir}/${name}"
        local nix_file="${dest}/default.nix"

        local prefix="${nixos_name:0:2}"
        local src="${NIXPKGS_REPO}/pkgs/by-name/${prefix}/${nixos_name}/package.nix"

        local method=""
        if [[ -f "$src" ]] && is_valid_file "$src"; then
            mkdir -p "$dest"
            cp "$src" "$nix_file"
            method="by-name/package.nix"
        else
            src="${NIXPKGS_REPO}/pkgs/by-name/${prefix}/${nixos_name}/default.nix"
            if [[ -f "$src" ]] && is_valid_file "$src"; then
                mkdir -p "$dest"
                cp "$src" "$nix_file"
                method="by-name/default.nix"
            else
                local found_src
                found_src=$(find "${NIXPKGS_REPO}/pkgs" \( -path "*/${nixos_name}/package.nix" -o -path "*/${nixos_name}/default.nix" -o -path "*/${nixos_name}/wrapper.nix" \) 2>/dev/null | head -1 || true)
                if [[ -n "$found_src" && -f "$found_src" ]] && is_valid_file "$found_src"; then
                    mkdir -p "$dest"
                    cp "$found_src" "$nix_file"
                    method="find/$(basename "$found_src")"
                fi
            fi
        fi

        if [[ -n "$method" ]] && is_valid_file "$nix_file"; then
            echo -e "  [nix] ✓ ${GREEN}${name}${RESET} (${method})"
            ((found++))
        else
            rm -rf "$dest"
            echo -e "  [nix] ✗ ${RED}${name}${RESET}"
            ((missing++))
        fi
    done < <(jq -r '.packages[] | [.name, .deb, .rpm, .pkgbuild, .nix, .ebuild] | @tsv' "$PKG_LIST")

    GLOBAL_COUNTER=$((GLOBAL_COUNTER + missing))
    if [[ "${missing}" == 0 ]]; then
        echo -e "  nix: ${GREEN}${found}${RESET} found, ${missing} missing"
    else
        echo -e "  nix: ${found} found, ${RED}${missing}${RESET} missing"
    fi
}

acquire_gentoo() {
    if [[ ! -d "${GENTOO_REPO}/sys-apps" ]]; then
        echo "ERROR: gentoo repo not found at ${GENTOO_REPO}"
        echo "Clone it: git clone https://github.com/gentoo/gentoo.git ${GENTOO_REPO}"
        exit 1
    fi

    local out_dir="${OUTPUT_DIR}/ebuild"
    guard_nonempty "$out_dir" "ebuild"
    mkdir -p "$out_dir"

    local found=0 missing=0

    while IFS=$'\t' read -r name _ _ _ _ ebuild_path; do
        if [[ -z "$ebuild_path" ]]; then
            echo -e "  [ebuild] ✗ ${RED}${name}${RESET} (no gentoo path)"
            ((missing++))
            continue
        fi

        local src_dir="${GENTOO_REPO}/${ebuild_path}"
        if [[ ! -d "$src_dir" ]]; then
            echo -e "  [ebuild] ✗ ${RED}${name}${RESET} (dir not found: ${ebuild_path})"
            ((missing++))
            continue
        fi

        local ebuild
        ebuild=$(ls -v "${src_dir}"/*.ebuild 2>/dev/null | tail -1 || true)

        if [[ -n "$ebuild" && -f "$ebuild" ]] && is_valid_file "$ebuild"; then
            local dest="${out_dir}/${name}"
            mkdir -p "$dest"
            cp "$ebuild" "$dest/"
            echo -e "  [ebuild] ✓ ${GREEN}${name}${RESET} ($(basename "$ebuild"))"
            ((found++))
        else
            echo -e "  [ebuild] ✗ ${RED}${name}${RESET} (no ebuild in ${ebuild_path})"
            ((missing++))
        fi
    done < <(jq -r '.packages[] | [.name, .deb, .rpm, .pkgbuild, .nix, .ebuild] | @tsv' "$PKG_LIST")

    GLOBAL_COUNTER=$((GLOBAL_COUNTER + missing))
    if [[ "${missing}" == 0 ]]; then
        echo -e "  ebuild: ${GREEN}${found}${RESET} found, ${missing} missing"
    else
        echo -e "  ebuild: ${found} found, ${RED}${missing}${RESET} missing"
    fi
}

acquire_rpm() {
    local out_dir="${OUTPUT_DIR}/rpm"
    guard_nonempty "$out_dir" "rpm"
    mkdir -p "$out_dir"

    local found=0 missing=0

    while IFS=$'\t' read -r name _ rpm_name _ _ _; do
        local dest="${out_dir}/${name}"
        local spec_file="${dest}/${name}.spec"
        mkdir -p "$dest"

        local git_url="https://src.fedoraproject.org/rpms/${rpm_name}.git"
        local temp_dir
        temp_dir=$(mktemp -d)

        local ok=false

        if git clone --depth 1 --single-branch "$git_url" "$temp_dir" 2>/dev/null; then
            local spec
            spec=$(find "$temp_dir" -maxdepth 1 -name "*.spec" -type f | head -1 || true)
            if [[ -n "$spec" && -f "$spec" ]]; then
                cp "$spec" "$spec_file"
                if is_valid_file "$spec_file"; then
                    ok=true
                fi
            fi
        fi

        if [[ "$ok" != true ]]; then
            rm -rf "$temp_dir"
            temp_dir=$(mktemp -d)
            if git clone --depth 1 --branch rawhide "$git_url" "$temp_dir" 2>/dev/null; then
                local spec
                spec=$(find "$temp_dir" -maxdepth 1 -name "*.spec" -type f | head -1 || true)
                if [[ -n "$spec" && -f "$spec" ]]; then
                    cp "$spec" "$spec_file"
                    if is_valid_file "$spec_file"; then
                        ok=true
                    fi
                fi
            fi
        fi

        rm -rf "$temp_dir"

        if [[ "$ok" == true ]]; then
            echo -e "  [rpm] ✓ ${GREEN}${name}${RESET} (${rpm_name})"
            ((found++))
        else
            rm -f "$spec_file"
            echo -e "  [rpm] ✗ ${RED}${name}${RESET} (${rpm_name})"
            ((missing++))
        fi
    done < <(jq -r '.packages[] | [.name, .deb, .rpm, .pkgbuild, .nix, .ebuild] | @tsv' "$PKG_LIST")

    GLOBAL_COUNTER=$((GLOBAL_COUNTER + missing))
    if [[ "${missing}" == 0 ]]; then
        echo -e "  rpm: ${GREEN}${found}${RESET} found, ${missing} missing"
    else
        echo -e "  rpm: ${found} found, ${RED}${missing}${RESET} missing"
    fi
}

acquire_deb() {
    local out_dir="${OUTPUT_DIR}/deb"
    guard_nonempty "$out_dir" "deb"
    mkdir -p "$out_dir"

    local found=0 missing=0

    while IFS=$'\t' read -r name deb_name _ _ _ _; do
        local dest="${out_dir}/${name}"
        mkdir -p "$dest"

        local first_letter="${deb_name:0:1}"
        local pool_url="http://deb.debian.org/debian/pool/main/${first_letter}/${deb_name}/"

        local listing
        listing=$(curl -sf "${pool_url}" 2>/dev/null || echo "")

        if [[ -z "$listing" ]]; then
            echo -e "  [deb] ✗ ${RED}${name}${RESET} (${deb_name} - pool not found)"
            ((missing++))
            continue
        fi

        local dsc_file
        dsc_file=$(echo "$listing" | grep -oP "href=\"(${deb_name}_[0-9][^\"]*\.dsc)\"" | head -1 | sed 's/href="//;s/"//' || true)

        if [[ -z "$dsc_file" ]]; then
            echo -e "  [deb] ✗ ${RED}${name}${RESET} (${deb_name} - no .dsc found)"
            ((missing++))
            continue
        fi

        if curl -sf "${pool_url}${dsc_file}" -o "${dest}/${name}.dsc" 2>/dev/null && is_valid_file "${dest}/${name}.dsc"; then
            local debian_tar="${dsc_file%.dsc}.debian.tar.xz"
            if curl -sf "${pool_url}${debian_tar}" -o "${dest}/${debian_tar}" 2>/dev/null && is_valid_file "${dest}/${debian_tar}"; then
                local extract_tmp="${dest}/extract_tmp"
                mkdir -p "$extract_tmp"
                if tar -xJf "${dest}/${debian_tar}" -C "$extract_tmp" 2>/dev/null; then
                    local extracted_debian="${extract_tmp}/debian"
                    if [[ -d "$extracted_debian" ]]; then
                        for fname in rules control; do
                            if [[ -f "${extracted_debian}/${fname}" ]]; then
                                cp "${extracted_debian}/${fname}" "$dest/"
                            fi
                        done
                    fi
                fi
                rm -rf "$extract_tmp"
                rm -f "${dest}/${debian_tar}"
            fi
            echo -e "  [deb] ✓ ${GREEN}${name}${RESET} (${deb_name})"
            ((found++))
        else
            rm -f "${dest}/${name}.dsc"
            echo -e "  [deb] ✗ ${RED}${name}${RESET} (${deb_name} - download failed)"
            ((missing++))
        fi
    done < <(jq -r '.packages[] | [.name, .deb, .rpm, .pkgbuild, .nix, .ebuild] | @tsv' "$PKG_LIST")

    GLOBAL_COUNTER=$((GLOBAL_COUNTER + missing))
    if [[ "${missing}" == 0 ]]; then
        echo -e "  deb: ${GREEN}${found}${RESET} found, ${missing} missing"
    else
        echo -e "  deb: ${found} found, ${RED}${missing}${RESET} missing"
    fi
}

acquire_pkgbuild() {
    local out_dir="${OUTPUT_DIR}/pkgbuild"
    guard_nonempty "$out_dir" "pkgbuild"
    mkdir -p "$out_dir"

    local found=0 missing=0

    while IFS=$'\t' read -r name _ _ pkgbuild_name _ _; do
        local dest="${out_dir}/${name}"
        local pkgbuild_file="${dest}/PKGBUILD"
        mkdir -p "$dest"

        local ok=false

        # Try official Arch GitLab
        local gitlab_url="https://gitlab.archlinux.org/archlinux/packaging/packages/${pkgbuild_name}/-/raw/main/PKGBUILD"
        if curl -sf "$gitlab_url" -o "$pkgbuild_file" 2>/dev/null && is_valid_file "$pkgbuild_file"; then
            ok=true
        fi

        # Fallback: AUR
        if [[ "$ok" != true ]]; then
            local aur_url="https://aur.archlinux.org/${pkgbuild_name}.git"
            local aur_temp
            aur_temp=$(mktemp -d)
            if git clone --depth 1 "$aur_url" "$aur_temp" 2>/dev/null; then
                if [[ -f "${aur_temp}/PKGBUILD" ]] && is_valid_file "${aur_temp}/PKGBUILD"; then
                    cp "${aur_temp}/PKGBUILD" "$pkgbuild_file"
                    ok=true
                fi
            fi
            rm -rf "$aur_temp"
        fi

        if [[ "$ok" == true ]]; then
            echo -e "  [pkgbuild] ✓ ${GREEN}${name}${RESET} (${pkgbuild_name})"
            ((found++))
        else
            rm -f "$pkgbuild_file"
            echo -e "  [pkgbuild] ✗ ${RED}${name}${RESET} (${pkgbuild_name})"
            ((missing++))
        fi
    done < <(jq -r '.packages[] | [.name, .deb, .rpm, .pkgbuild, .nix, .ebuild] | @tsv' "$PKG_LIST")

    GLOBAL_COUNTER=$((GLOBAL_COUNTER + missing))
    if [[ "${missing}" == 0 ]]; then
        echo -e "  pkgbuild: ${GREEN}${found}${RESET} found, ${missing} missing"
    else
        echo -e "  pkgbuild: ${found} found, ${RED}${missing}${RESET} missing"
    fi
}

usage() {
    echo "Usage: $0 [format] [output_dir]"
    echo ""
    echo "Formats:"
    echo "  nix       - Nixpkgs (from local repo)"
    echo "  rpm       - Fedora RPM spec files (via git)"
    echo "  deb       - Debian package files (via curl)"
    echo "  pkgbuild  - Arch PKGBUILD files (via curl/git)"
    echo "  ebuild    - Gentoo ebuilds (from local repo)"
    echo "  all       - All of the above (default)"
    exit 1
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
    usage
fi

FORMAT="${1:-all}"

if [[ ! -f "$PKG_LIST" ]]; then
    echo "ERROR: Package list not found at ${PKG_LIST}"
    exit 1
fi

echo "========================================"
echo " Package Acquisition"
echo " Target: ${FORMAT}"
echo " Output: ${OUTPUT_DIR}"
echo "========================================"
echo ""

case "$FORMAT" in
    nix)
        acquire_nix
        ;;
    rpm)
        acquire_rpm
        ;;
    deb)
        acquire_deb
        ;;
    pkgbuild)
        acquire_pkgbuild
        ;;
    ebuild)
        acquire_gentoo
        ;;
    all)
        acquire_nix
        echo ""
        acquire_gentoo
        echo ""
        acquire_rpm
        echo ""
        acquire_deb
        echo ""
        acquire_pkgbuild
        ;;
    *)
        echo "ERROR: Unknown format '${FORMAT}'"
        usage
        ;;
esac

echo ""
echo "========================================"
echo " Done"
if [[ "$FORMAT" == "all" ]]; then
    echo " Total missing packages: ${GLOBAL_COUNTER}"
fi
echo "========================================"
