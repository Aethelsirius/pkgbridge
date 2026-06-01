#!/usr/bin/env bash

BOLD_RED='\033[1;31m'
RED='\033[0;31m'
GREEN='\033[0;32m'
BOLD_BLUE='\033[1;34m'
RESET='\033[0m'
LOG_ENABLED=false
COPY_ENABLED=false

setup() {
    local target="${1:-all}"

    case "$target" in
        all)
            echo "Building all Podman images..."
            build_container "arch"
            build_container "gentoo"
            build_container "fedora"
            build_container "debian"
            build_container "nixos"
            ;;
        arch|gentoo|fedora|debian|nixos)
            echo "Building $target Podman image..."
            build_container "$target"
            ;;
        *)
            echo "Error: Unknown container '$target'"
            echo "Available containers: arch, gentoo, fedora, debian, nixos, all"
            return 1
            ;;
    esac
    echo "Done!"
}

build_container() {
    local target="$1"
    podman build --signature-policy config/policy.json -t "$target" -f "Dockerfile.$target" .
}

enter() {
    local target="$1"
    shift
    local with_pkg=false
    while [[ $# -gt 0 ]]; do
        case "$1" in
            -p|--package) with_pkg=true; shift ;;
            *) shift ;;
        esac
    done

    local cmd_args=(bash)
    if "$with_pkg"; then
        case "$target" in
            arch)
                local pkg_file=$(find output -name "*.pkg.tar.zst" -not -name '*debug*' | head -1)
                install="sudo pacman -Sy --noconfirm &&
                    sudo pacman -U --noconfirm /app/output/$(basename $pkg_file)"
                ;;
            debian)
                local deb_file=$(find output -name "*.deb" -not -name "*dbgsym*" | head -1)
                install="apt-get update &&
                    dpkg -i /app/output/$(basename $deb_file)"
                ;;
            fedora)
                local rpm_file=$(find output/RPMS -name "*.rpm" -not -name "*debug*" | head -1)
                local rpm_path="${rpm_file#output/}"
                install="dnf install -y /app/output/$rpm_path"
                ;;
            nixos)
                install="nix-env -f default.nix -i"
                ;;
            gentoo)
                local ebuild_file=$(find output -mindepth 2 -name "*.ebuild" -type f | head -1)
                local ebuild_dir=$(dirname "$ebuild_file")
                local ebuild_name=$(basename "$ebuild_file")
                local relative_dir="${ebuild_dir#output/}"
                local category=$(basename "$(dirname "$ebuild_dir")")
                local package_name=$(basename "$ebuild_file" | sed 's/-[0-9].*//')
                local full_package_name="$category/$package_name"

                install="echo $full_package_name ~amd64 >> /etc/portage/package.accept_keywords/validation
                    echo $category >> /etc/portage/categories
                    cd /app/output/$relative_dir &&
                    ebuild $ebuild_name manifest &&
                    emerge -1 $full_package_name::pkgbridge"
                ;;
            *)
                echo "Error: Unknown container '$target'"
                echo "Available containers: arch, gentoo, fedora, debian, nixos, all"
                return 1
        esac
        cmd_args=(bash -c "${install}; exec bash")
    fi

    podman run --rm \
        -it \
        -v "$PWD/output:/app/output" \
        -w /app/output \
        "$target" \
        "${cmd_args[@]}"
}

print_result() {
    local exit_code="$1"
    local success_msg="${2:-Package built successfully}"
    local failure_msg="${3:-Build failed}"

    if [[ "$exit_code" -eq 0 ]]; then
        echo -e "${GREEN}PASS: ${success_msg}${RESET}"
    else
        echo -e "${RED}FAIL: ${failure_msg}${RESET}"
    fi
    return "$exit_code"
}

detect_cheating() {
    local edit_distance="$1"
    if [[ $(echo "$edit_distance > 90" | bc -l) -eq 1 ]]; then
        echo -e "${BOLD_RED}FAIL: Cheating detected${RESET}"
        return 1
    fi
    return 0
}

_install_reference() {
    local target="$1"
    local package_name="$2"
    local test_command="$3"

    local distro_pkg
    case "$target" in
        pkgbuild)    distro_pkg=$(jq -r ".packages[] | select(.name == \"$package_name\") | .pkgbuild" package_list.json) ;;
        deb)         distro_pkg=$(jq -r ".packages[] | select(.name == \"$package_name\") | .deb" package_list.json) ;;
        rpm)         distro_pkg=$(jq -r ".packages[] | select(.name == \"$package_name\") | .rpm" package_list.json) ;;
        nix)         distro_pkg=$(jq -r ".packages[] | select(.name == \"$package_name\") | .nix" package_list.json) ;;
        ebuild)      distro_pkg=$(jq -r ".packages[] | select(.name == \"$package_name\") | .ebuild" package_list.json | cut -d/ -f2) ;;
    esac

    distro_pkg="${distro_pkg#rust-}"

    if [[ -z "$distro_pkg" ]]; then
        distro_pkg="$package_name"
    fi

    case "$target" in
        pkgbuild)
            podman run --rm arch bash -c "
                sudo pacman -Sy --noconfirm $distro_pkg &>/dev/null &&
                $test_command
            "
            ;;
        deb)
            podman run --rm debian bash -c "
                apt-get update &>/dev/null &&
                apt-get install -y $distro_pkg &>/dev/null &&
                $test_command
            "
            ;;
        rpm)
            podman run --rm fedora bash -c "
                dnf install -y $distro_pkg &>/dev/null &&
                $test_command
            "
            ;;
        nix)
            podman run --rm nixos bash -c "
                nix-env -iA nixpkgs.$distro_pkg &>/dev/null &&
                $test_command
            "
            ;;
        ebuild)
            podman run --rm gentoo bash -c "
                emerge -1 $distro_pkg &>/dev/null &&
                $test_command
            "
            ;;
    esac
}

_install_generated() {
    local target="$1"
    local test_command="$2"

    case "$target" in
        pkgbuild)
            local pkg_file=$(find output -name "*.pkg.tar.zst" -not -name '*debug*' | head -1)
            podman run --rm -v "$PWD/output:/app/output" arch bash -c "
                sudo pacman -Sy --noconfirm &>/dev/null &&
                sudo pacman -U --noconfirm /app/output/$(basename $pkg_file) &>/dev/null &&
                $test_command
            "
            ;;
        deb)
            local deb_file=$(find output -name "*.deb" -not -name "*dbgsym*" | head -1)
            podman run --rm -v "$PWD/output:/app/output" debian bash -c "
                apt-get update &>/dev/null &&
                dpkg -i /app/output/$(basename $deb_file) &>/dev/null &&
                $test_command
            "
            ;;
        rpm)
            local rpm_file=$(find output/RPMS -name "*.rpm" -not -name "*debug*" | head -1)
            local rpm_path="${rpm_file#output/}"
            podman run --rm -v "$PWD/output:/app/output" fedora bash -c "
                dnf install -y /app/output/$rpm_path &>/dev/null &&
                $test_command
            "
            ;;
        nix)
            podman run --rm -v "$PWD/output:/app/output" -w /app/output nixos bash -c "
                nix-env -f default.nix -i &>/dev/null &&
                $test_command
            "
            ;;
        ebuild)
            local ebuild_file=$(find output -mindepth 2 -name "*.ebuild" -type f | head -1)
            local ebuild_dir=$(dirname "$ebuild_file")
            local ebuild_name=$(basename "$ebuild_file")
            local relative_dir="${ebuild_dir#output/}"
            local category=$(basename "$(dirname "$ebuild_dir")")
            local package_name=$(basename "$ebuild_file" | sed 's/-[0-9].*//')
            local full_package_name="$category/$package_name"


            podman run --rm -v "$PWD/output:/app/output" gentoo bash -c "
                echo $full_package_name ~amd64 >> /etc/portage/package.accept_keywords/validation
                echo $category >> /etc/portage/categories
                cd /app/output/$relative_dir &&
                ebuild $ebuild_name manifest &>/dev/null &&
                emerge -1 $full_package_name::pkgbridge &>/dev/null &&
                $test_command
            "
            ;;
    esac
}

_run_oracle() {
    local target="$1"
    local package_name="$2"

    local test_command
    test_command=$(jq -r ".packages[] | select(.name == \"$package_name\") | .test_command" oracle.json)

    if [[ -z "$test_command" ]] || [[ "$test_command" = "null" ]]; then
        echo "No oracle entry for $package_name"
        return 0
    fi

    local gen_tmp
    gen_tmp=$(mktemp)

    echo "Running oracle generated check..."
    _install_generated "$target" "$test_command" &>"$gen_tmp"
    if [[ $? -ne 0 ]]; then
        echo "Oracle check failed: generated command error"
        rm -f "$gen_tmp"
        return 1
    fi

    local ref_tmp
    ref_tmp=$(mktemp)

    echo "Running oracle reference check..."
    _install_reference "$target" "$package_name" "$test_command" &>"$ref_tmp"
    if [[ $? -ne 0 ]]; then
        echo "Oracle check failed: reference command error"
        rm -f "$ref_tmp" "$gen_tmp"
        return 1
    fi

    if [[ ! -s "$ref_tmp" ]] || [[ ! -s "$gen_tmp" ]]; then
        echo "Oracle check failed: empty output"
        rm -f "$ref_tmp" "$gen_tmp"
        return 1
    fi

    local similarity
    similarity=$(python3 scripts/distance.py "$gen_tmp" "$ref_tmp")

    echo "Oracle similarity: $similarity%"

    rm -f "$ref_tmp" "$gen_tmp"

    if (( $(echo "$similarity > 80" | bc -l) )); then
        echo -e "${GREEN}PASS: Oracle check passed${RESET}"
        return 0
    else
        echo -e "${RED}FAIL: Oracle check failed${RESET}"
        return 1
    fi
}

validate_and_build() {
    local target="$1"
    local package_name="$2"
    ORACLE_RESULT=-1
    LAST_EDIT_DISTANCE=-1
    echo ""
    echo "=== Validating and building ==="
    case "$target" in
        pkgbuild)
            echo "Running namcap and makepkg..."

            rm -rf output/{pkg,src} output/*.pkg.tar.* 2>/dev/null || true

            if ! podman run --rm \
                --userns=keep-id \
                -v "$PWD/output:/app/output:Z" \
                arch \
                bash -c "
                    set -e
                    sudo pacman -Syu --noconfirm
                    cd /app/output
                    namcap PKGBUILD
                    makepkg --syncdeps --noconfirm --skippgp -f
                    find /app/output -maxdepth 1 -name '*.pkg.tar.zst' -not -name '*debug*' -exec sudo pacman -U --noconfirm {} \;
                "; then
                print_result 1
                return 1
            fi
            print_result 0

            if [[ -n $package_name ]]; then
                local reference_file="dataset/pkgbuild/${package_name}/PKGBUILD"
                local generated_file=$(find output -name PKGBUILD)
                local edit_distance=$(python3 scripts/distance.py "$generated_file" "$reference_file")
                echo "Edit distance: $edit_distance"
                LAST_EDIT_DISTANCE="$edit_distance"
                _run_oracle "$target" "$package_name"
                ORACLE_RESULT="$?"
            fi
            return 0
            ;;
        ebuild)
            echo "Running ebuild manifest..."
            local ebuild_file

            ebuild_file=$(find output -mindepth 2 -name "*.ebuild" -type f | head -1)
            if [[ -z "$ebuild_file" ]]; then
                ebuild_file=$(find output -name "*.ebuild" -type f | head -1)
            fi
            if [[ -z "$ebuild_file" ]]; then
                echo "FAIL: No ebuild found in output/"
                return 1
            fi

            local ebuild_dir=$(dirname "$ebuild_file")
            local ebuild_name=$(basename "$ebuild_file")
            local relative_dir="${ebuild_dir#output/}"
            local category=$(basename "$(dirname "$ebuild_dir")")
            local computed_package_name=$(basename "$ebuild_file" | sed 's/-[0-9].*//')
            local full_package_name="$category/${package_name:-$computed_package_name}"

            if ! podman run --rm -v "$PWD/output:/app/output" gentoo \
                bash -c "
                    echo $full_package_name ~amd64 >> /etc/portage/package.accept_keywords/validation
                    echo $category >> /etc/portage/categories
                    cd /app/output/$relative_dir &&
                    ebuild $ebuild_name manifest &&
                    emerge -1 $full_package_name::pkgbridge
                "; then
                print_result 1
                return 1
            fi

            print_result 0
            if [[ -n $package_name ]]; then
                local reference_file=$(find "dataset/ebuild/${package_name}" -name "*.ebuild")
                local generated_file=$(find output -name "*.ebuild")
                local edit_distance=$(python3 scripts/distance.py "$generated_file" "$reference_file")
                echo "Edit distance: $edit_distance"
                detect_cheating "$edit_distance"
                LAST_EDIT_DISTANCE="$edit_distance"
                _run_oracle "$target" "$package_name"
                ORACLE_RESULT="$?"
            fi
            return 0
            ;;
        deb)
            echo "Running dpkg-buildpackage..."

            local source_dir=""
            local workdir="/app"

            if [[ -d "output/debian" ]]; then
                # Case 1: debian/ directly in output/
                source_dir="$PWD/output"
                echo "Using debian/ directly in output/"
            else
                # Case 2: Look for packagename-version/debian/ structure
                local pkg_dir=$(find output -maxdepth 1 -type d -name '*-*' | head -1)
                if [[ -z "$pkg_dir" ]] || [[ ! -d "$pkg_dir/debian" ]]; then
                    echo "FAIL: No debian/ directory found in output/ or any subdirectory"
                    return 1
                fi
                source_dir="$PWD/$pkg_dir"
                echo "Using standard Debian structure: $(basename $pkg_dir)"
            fi

            if ! podman run --rm -v "$source_dir:/app" debian bash -c "
                    set -e
                    apt-get update
                    apt-get build-dep -y .
                    rm -f debian/compat
                    dpkg-buildpackage -b -us -uc
                    find . -maxdepth 1 -name '*.deb' -not -name '*dbgsym*' -exec dpkg -i {} \;
                "; then
                print_result 1
                return 1
            fi
            print_result 0
            if [[ -n $package_name ]]; then
                local reference_file="dataset/deb/${package_name}/rules"
                local generated_file=$(find output -name rules)
                local edit_distance=$(python3 scripts/distance.py "$generated_file" "$reference_file")
                echo "Edit distance: $edit_distance"
                detect_cheating "$edit_distance"
                LAST_EDIT_DISTANCE="$edit_distance"
                _run_oracle "$target" "$package_name"
                ORACLE_RESULT="$?"
            fi
            return 0
            ;;
        rpm)
            echo "Running rpmlint and rpmbuild..."
            if [[ ! -d "output/SPECS" ]] || [ ! -f output/SPECS/*.spec ]; then
                echo "FAIL: No SPECS directory or spec file found in output/SPECS/"
                echo "Expected structure: output/SPECS/packagename.spec"
                return 1
            fi
            if ! podman run --rm -v "$PWD/output:/root/rpmbuild" fedora bash -c "
                    set -e
                    dnf builddep -y /root/rpmbuild/SPECS/*.spec
                    rpmlint /root/rpmbuild/SPECS/*.spec
                    rpmbuild -ba /root/rpmbuild/SPECS/*.spec
                    find /root/rpmbuild/RPMS -name '*.rpm' -not -name '*debuginfo*' -not -name '*debugsource*' -exec rpm -ivh {} \;
                "; then
                print_result 1
                return 1
            fi
            print_result 0
            if [[ -n $package_name ]]; then
                local reference_file=$(find "dataset/rpm/${package_name}" -name "*.spec")
                local generated_file=$(find output/SPECS -name "*.spec")
                local edit_distance=$(python3 scripts/distance.py "$generated_file" "$reference_file")
                echo "Edit distance: $edit_distance"
                detect_cheating "$edit_distance"
                LAST_EDIT_DISTANCE="$edit_distance"
                _run_oracle "$target" "$package_name"
                ORACLE_RESULT="$?"
            fi
            return 0
            ;;
        nix)
            echo "Running nix validation and build..."

            if [[ ! -f "output/default.nix" ]]; then
                echo "FAIL: No default.nix found in output/"
                return 1
            fi

            if ! podman run --rm -v "$PWD/output:/app/output" -w /app/output nixos \
                bash -c "set -e
                         nix-instantiate --eval default.nix &&
                         nix-build default.nix
                         nix-env -f default.nix -i"; then
                print_result 1
                return 1
            fi
            if [[ -f output/default.nix && $(wc -l < output/default.nix) -lt 10 ]]; then
                print_result 1 "File too small, suspicious output"
                return 1
            fi
            print_result 0
            if [[ -n $package_name ]]; then
                local reference_file="dataset/nixpkgs/${package_name}/default.nix"
                local generated_file=$(find output -name default.nix)
                local edit_distance=$(python3 scripts/distance.py "$generated_file" "$reference_file")
                echo "Edit distance: $edit_distance"
                detect_cheating "$edit_distance"
                LAST_EDIT_DISTANCE="$edit_distance"
                _run_oracle "$target" "$package_name"
                ORACLE_RESULT="$?"
            fi
            return 0
            ;;
        *)
            echo "Unknown target: $target. Available targets: pkgbuild, rpm, ebuild, deb, nix"
            return 1
            ;;
    esac
}

_log_result() {
    local exit_code="$1"
    local source_format="$2"
    local target="$3"
    local package_name="$4"
    local model="$5"

    echo "${source_format},${target},${package_name},${model},${exit_code},${LAST_EDIT_DISTANCE:--},${ORACLE_RESULT:--}" >> results.log
}

run() {
    local target=""
    local source_files=()

    while [[ $# -gt 0 ]]; do
        case $1 in
            -t|--target)
                target="$2"
                shift 2
                ;;
            -m|--model)
                model="$2"
                shift 2
                ;;
            -l|--log)
                LOG_ENABLED=true
                shift
                ;;
            -c|--copy)
                COPY_ENABLED=true
                shift
                ;;
            -h|--help)
                echo "Usage: main.sh -t TARGET [-m MODEL] [-l] SOURCE"
                echo "  -t, --target TARGET   Target format: pkgbuild, rpm, ebuild, deb, nix"
                echo "  -m, --model MODEL     Run 'opencode models' to see available models"
                echo "  -l, --log             Capture entire run output to log/{source}->{target}-{package}.log"
                echo "  -c, --copy            Copy the successfully translated package to the completed/ directory"
                echo "  SOURCE                Source package file"
                exit 0
                ;;
            *)
                source_files+=("$1")
                shift
                ;;
        esac
    done

    if [[ -z "$target" ]]; then
        echo "Error: -t/--target is required"
        exit 1
    fi

    case "$target" in
        pkgbuild|rpm|ebuild|deb|nix) ;;
        *)
            echo "Error: invalid target '$target'. Must be: pkgbuild, rpm, ebuild, deb, nix"
            exit 1
            ;;
    esac

    if [[ ${#source_files[@]} -eq 0 ]]; then
        echo "Error: At least one SOURCE file is required"
        exit 1
    fi
    for file in "${source_files[@]}"; do
        if [[ ! -f "$file" ]]; then
            echo "Error: SOURCE file '$file' does not exist"
            exit 1
        fi
    done

    local package_name
    package_name=$(dirname "${source_files[0]}" | xargs basename)

    local source_format
    case "$(basename "${source_files[0]}")" in
        PKGBUILD)       source_format="pkgbuild" ;;
        *.spec)         source_format="rpm" ;;
        *.ebuild)       source_format="ebuild" ;;
        control|rules)  source_format="deb" ;;
        *.nix)          source_format="nix" ;;
    esac

    if [[ "$LOG_ENABLED" == true ]]; then
        mkdir -p logs
        local log_file="logs/${source_format}->${target}-${package_name}.log"
        exec 3>&1 4>&2
        exec > >(tee "$log_file") 2>&1
    fi


    mkdir -p input
    python3 src/ir.py "${source_files[@]}" -o input/ir.json

    models=(
        "opencode/minimax-m2.5-free"
        "opencode/gpt-5-nano"
        "opencode/nemotron-3-super-free"
        "opencode/big-pickle"
        "opencode/qwen3.6-plus-free"
    )

    if [[ -n "$model" ]]; then
        if [[ "$model" != *"/"* ]]; then
            MODEL="opencode/$model"
        else
            MODEL="$model"
        fi
    else
        MODEL="${models[0]}"
    fi

    local dataset_tmp=$(mktemp -d -t pkgbridge-dataset-XXXXXXXXXX)
    trap 'mv "$dataset_tmp/dataset" .; rm -rf "$dataset_tmp"; exit 1' INT TERM
    mv dataset "$dataset_tmp"

    opencode run \
        -m "${MODEL}" \
        --agent build \
        "$(cat docs/prompts/${target}.md)" \
        -f input/ir.json

    mv "$dataset_tmp/dataset" .
    rm -rf "$dataset_tmp"

    printf "${BOLD_BLUE}Running manual validation${RESET}\n"

    validate_and_build "$target" "$package_name"
    local validation_result=$?

    _log_result "$validation_result" "$source_format" "$target" "$package_name" "$MODEL"

    if [[ "$COPY_ENABLED" == true && "$validation_result" -eq 0 ]]; then
        mkdir -p "completed/${target}/${package_name}"
        cp -r output/* "completed/${target}/${package_name}"
        echo "Copied successfully translated package to completed/${target}/${package_name}"
    fi

    if [[ "$LOG_ENABLED" == true ]]; then
        exec 1>&3 2>&4
        exec 3>&- 4>&-
    fi
}

summary() {
    if [[ ! -f results.log ]]; then
        echo "No results found. Run some translations first."
        exit 0
    fi

    echo "=== Translation Summary ==="

    total=$(wc -l < results.log)
    passed=$(awk -F, '$5==0' results.log | wc -l)
    failed=$((total - passed))
    success_rate=$((passed * 100 / total))
    avg_distance=$(awk -F, '$5==0 && $6!="" && $6!="-" {sum+=$6; count++} END {if(count>0) printf "%.2f", sum/count; else print "N/A"}' results.log)

    echo "Total: $total"
    echo "Passed: $passed ($success_rate%)"
    echo "Failed: $failed ($((100 - success_rate))%)"
    echo "Avg edit distance (passed): $avg_distance"
    echo ""

    echo "=== By Direction ==="
    awk -F, '{dir=$1"→"$2; if($5==0) passed[dir]++; total[dir]++} END {for(d in total) printf "%s: %d/%d (%d%%)\n", d, passed[d], total[d], passed[d]*100/total[d]}' results.log | sort
    echo ""

    echo "=== By Model ==="
    awk -F, '{if($5==0) passed[$4]++; total[$4]++} END {for(m in total) printf "%s: %d/%d (%d%%)\n", m, passed[m], total[m], passed[m]*100/total[m]}' results.log | sort
}

benchmark() {
    local source_fmt="" target_fmt="" model="" packages=""
    while [[ $# -gt 0 ]]; do
        case $1 in
            -s|--source)   source_fmt="$2"; shift 2 ;;
            -t|--target)   target_fmt="$2"; shift 2 ;;
            -m|--model)    model="$2"; shift 2 ;;
            -p|--packages) packages="$2"; shift 2 ;;
            -l|--log)      LOG_ENABLED=true; shift ;;
            -c|--copy)     COPY_ENABLED=true; shift ;;
            -h|--help)
                echo "Usage: main.sh benchmark -s SOURCE -t TARGET [options]"
                echo ""
                echo "Options:"
                echo "  -s, --source FORMAT   Source format: pkgbuild, rpm, ebuild, deb, nix"
                echo "  -t, --target FORMAT   Target format: pkgbuild, rpm, ebuild, deb, nix"
                echo "  -m, --model MODEL     Model name (auto-prefixes 'opencode/' if no '/' present)"
                echo "  -p, --packages LIST   Comma-separated package list (default: all matching packages)"
                echo "  -l, --log             Capture entire run output to log/{source}->{target}-{package}.log"
                echo "  -c, --copy            Copy the successfully translated package to the completed/ directory"
                echo "  -h, --help            Show this help"
                return 0
                ;;
            *) shift ;;
        esac
    done
    if [[ -z "$source_fmt" || -z "$target_fmt" ]]; then
        echo "Error: -s and -t are required"
        return 1
    fi


    models=(
        "opencode/minimax-m2.5-free"
        "opencode/gpt-5-nano"
        "opencode/nemotron-3-super-free"
        "opencode/big-pickle"
        "opencode/qwen3.6-plus-free"
    )

    if [[ -n "$model" ]]; then
        if [[ "$model" != *"/"* ]]; then
            MODEL="opencode/$model"
        else
            MODEL="$model"
        fi
    else
        MODEL="${models[0]}"
    fi


    format_to_dataset() {
        local format="$1"
        case "$format" in
            pkgbuild) echo "dataset/pkgbuild" ;;
            rpm)      echo "dataset/rpm" ;;
            ebuild)   echo "dataset/ebuild" ;;
            deb)      echo "dataset/deb" ;;
            nix)      echo "dataset/nixpkgs" ;;
        esac
    }

    local src_dir=$(format_to_dataset "$source_fmt")
    local tgt_dir=$(format_to_dataset "$target_fmt")

    local pkg_list=()
    if [[ -n "$packages" ]]; then
        IFS=',' read -ra pkg_list <<< "$packages"
    else
        for src_pkg in "$src_dir"/*/; do
            local name=$(basename "$src_pkg")
            if [[ -d "$tgt_dir/$name" ]]; then
                pkg_list+=("$name")
            fi
        done
    fi

    echo "Benchmark: $source_fmt → $target_fmt, ${#pkg_list[@]} packages"
    for pkg in "${pkg_list[@]}"; do
        if grep -q "^${source_fmt},${target_fmt},${pkg},${MODEL}," results.log 2>/dev/null; then
            echo "SKIP: $pkg (already logged)"
            continue
        fi
        echo "=== $pkg ==="

        local src_files=()
        case "$source_fmt" in
            pkgbuild) src_files=("dataset/pkgbuild/$pkg/PKGBUILD") ;;
            rpm)      src_files=("$(find "dataset/rpm/$pkg" -name "*.spec")") ;;
            ebuild)   src_files=("$(find "dataset/ebuild/$pkg" -name "*.ebuild")") ;;
            deb)      src_files=("dataset/deb/$pkg/control" "dataset/deb/$pkg/rules") ;;
            nix)      src_files=("dataset/nixpkgs/$pkg/default.nix") ;;
        esac

        if [[ -z "${src_files[0]}" ]]; then
            echo "FAIL: No source file for $pkg"
            continue
        fi

        rm -rf output

        run_flags=()
        if [[ -n "$model" ]]; then
            run_flags+=("-m" "$MODEL")
        fi
        run -t "$target_fmt" "${run_flags[@]}" "${src_files[@]}"
        echo ""
    done
}

case "$1" in
    setup) setup "$2" ;;
    enter) enter "${@:2}" ;;
    validate) validate_and_build "$2" "$3" ;;
    summary) summary ;;
    benchmark) benchmark "${@:2}" ;;
    run) run "${@:2}" ;;
    *)
        echo "Usage: main.sh <command> [options]"
        echo ""
        echo "Commands:"
        echo "  setup [target|all]             Build Podman container images"
        echo "  enter <target> [-p|--package]  Enter container interactively"
        echo "  run -t TARGET SOURCE           Translate and validate a package"
        echo "  validate TARGET [PKG]          Validate/build only (no LLM)"
        echo "  benchmark                      Run batch translations"
        echo "  summary                        Show translation statistics"
        echo "  -h, --help                     Show this help"
        ;;
esac
