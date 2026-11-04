rebuild:
    if [ "$(hostname)" == "liara" ]; then \
        nh os switch --impure; \
    else \
        nh os switch; \
    fi

update:
    nix flake update

list-generations:
    nh os info

collect-garbage:
    nh clean --keep-since 30d

setup:
    sed -i "s/127.0.0.1/$(pass zr1-ip-addr)/g" ./hosts/common/zrepl.nix
    cp -r .leetcode ~/

theme-dark:
    sed -i "s/gruvbox_light/gruvbox_dark/g" ./home/common/alacritty.nix
    sed -i "s/gruvbox-light/gruvbox-dark/g" ./aerc/aerc.conf
    sed -i "s/light = true/dark = true/g" ./home/common/git.nix

theme-light:
    sed -i "s/gruvbox_dark/gruvbox_light/g" ./home/common/alacritty.nix
    sed -i "s/gruvbox-dark/gruvbox-light/g" ./aerc/aerc.conf
    sed -i "s/dark = true/light = true/g" ./home/common/git.nix
