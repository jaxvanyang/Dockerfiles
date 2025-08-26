FROM archlinux:base-devel

COPY <<EOF /etc/pacman.d/mirrorlist
Server = https://mirrors.ustc.edu.cn/archlinux/\$repo/os/\$arch
Server = https://mirrors.tuna.tsinghua.edu.cn/archlinux/\$repo/os/\$arch
Server = https://mirror.sjtu.edu.cn/archlinux/\$repo/os/\$arch
EOF

RUN <<EOF
set -e
pacman -Syu --noconfirm \
	fish \
	neovim \
	bash-language-server \
	shellcheck \
	python \
	git \
	less
EOF

RUN <<EOF
set -e
chsh -s /bin/fish
useradd -m -G wheel -s /bin/fish jax
mkdir /aur
chown jax: /aur
EOF

ENTRYPOINT fish -l
