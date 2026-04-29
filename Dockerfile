from fedora:42
run dnf install -y wget wine
run dnf install -y xorg-x11-server-Xvfb awk

# need to fake a gui in order for setup.exe to proceed
run wget https://cygwin.com/setup-x86_64.exe

run xvfb-run wine setup-x86_64.exe \
    --quiet-mode --no-shortcuts \
    --site https://cygwin.mirror.uk.sargasso.net/ \
    --packages libgfortran4

copy datcom.exe /

run mkdir /workdir
workdir /workdir
env WINEPATH="C:\\cygwin64\\bin"
entrypoint ["xvfb-run", "wine", "/datcom.exe"]