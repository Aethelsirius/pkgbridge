#!/usr/bin/env bash

declare -A pkgs

pkgs=(
    ["deb-pkgbuild"]="lynx,isync,glances,podman,btop,iotop-c,lsd"
    ["deb-rpm"]="htop,pgcli,cabextract,fzf,ncdu,fdupes,plocate"
    ["ebuild-deb"]="fastfetch,duf,stow,ranger,sccache,lnav,sysstat"
    ["ebuild-pkgbuild"]="alacritty,gnuplot,httpie,syncthing,cloc,just,cscope"
    ["ebuild-rpm"]="hugo,hyperfine,ncmpc,i2c-tools,colordiff,autojump,neovim"
    ["nix-deb"]="micro,vifm,inkscape,ffmpeg,keychain,pinfo,jq"
    ["nix-pkgbuild"]="rclone,hunspell,gimp,w3m,git-lfs,nmap,lm-sensors"
    ["nix-rpm"]="atuin,obs-studio,beets,helm,strace,thunderbird,pre-commit"
    ["pkgbuild-deb"]="jdupes,bmon,fswatch,valgrind,dust,pass,elinks"
    ["pkgbuild-nix"]="parallel,calcurse,kitty,ripgrep,sshpass,powertop,tmux"
    ["pkgbuild-rpm"]="ncmpcpp,geary,ccache,lzop,trash-cli,gh,irssi"
    ["rpm-deb"]="chafa,fd,yq,mutt,pigz,screenfetch,fish"
    ["rpm-nix"]="calibre,evince,restic,tig,most,zathura,yamllint"
    ["rpm-pkgbuild"]="pv,lzip,mosh,socat,procs,diffstat,mpc"

    ["deb-ebuild"]="aria2,progress,sox,ipmitool"
    ["nix-ebuild"]="zoxide,iftop,rlwrap,ccze"
    ["pkgbuild-ebuild"]="zsh,nnn,age,bat"
    ["rpm-ebuild"]="lftp,eza,asciinema,vlc"

    ["deb-nix"]="lsof,entr,borg,nethogs,git-delta,mtr,iperf3,mediainfo"
    ["ebuild-nix"]="hwinfo,grc,tcpdump,pandoc,shellcheck,khard,clamav,qbittorrent"
)

order=(
    "deb-pkgbuild"
    "deb-rpm"
    "ebuild-deb"
    "ebuild-pkgbuild"
    "ebuild-rpm"
    "nix-deb"
    "nix-pkgbuild"
    "nix-rpm"
    "pkgbuild-deb"
    "pkgbuild-nix"
    "pkgbuild-rpm"
    "rpm-deb"
    "rpm-nix"
    "rpm-pkgbuild"

    "deb-ebuild"
    "nix-ebuild"
    "pkgbuild-ebuild"
    "rpm-ebuild"

    "deb-nix"
    "ebuild-nix"
)

MODEL=""
DRY_RUN=false

while [[ $# -gt 0 ]]; do
    case $1 in
        --dry-run) DRY_RUN=true; shift ;;
        -h|--help)
            echo "Usage: $0 <model> [--dry-run]"
            exit 0
            ;;
        *) MODEL="$1"; shift ;;
    esac
done

if [[ -z "$MODEL" ]]; then
    echo "Error: model is required"
    echo "Usage: $0 <model> [--dry-run]"
    exit 1
fi

echo "Benchmarking $MODEL"
for key in "${order[@]}"; do
    src="${key%-*}"
    tgt="${key#*-}"
    list="${pkgs[$key]}"
    count=$(tr ',' '\n' <<< "$list" | wc -l)
    printf "%-9s -> %-9s (%s packages)\n" "$src" "$tgt" "$count"
done
echo

$DRY_RUN && exit 0

for key in "${order[@]}"; do
    src="${key%-*}"
    tgt="${key#*-}"
    list="${pkgs[$key]}"
    ./main.sh benchmark -s "$src" -t "$tgt" -m "$MODEL" -p "$list" -l -c
done
