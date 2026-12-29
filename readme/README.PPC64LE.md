![test image](./images/image_header_herculeshyperionSDL.png)
[Return to master README.md](../README.md)

# Building Hercules on POWER (ppc64le)

Tested on an IBM POWER8 S824 with Debian 13 (gcc 14.2, libtool 2.5.4, cmake 3.31).

## The problem

A plain `./configure && make` fails at the link step:

```
CCLD     libhercs.la
./libtool: line 7475: cd: ./crypto/lib/ppc: No such file or directory
libtool:   error: cannot determine absolute directory name of './crypto/lib/ppc'
```

Hercules links with four static "[external packages](README.EXTPKG.md)": crypto, decNumber, SoftFloat and telnet. The
libraries in this repository are prebuilt for x86 only. On ppc64le, `configure` looks for them in a `ppc` subdirectory,
which does not exist. They have to be built once.

## 1. Build the external packages (once)

```bash
mkdir -p ~/extpkgs && cd ~/extpkgs
curl -LO https://raw.githubusercontent.com/SDL-Hercules-390/gists/master/extpkgs.sh
curl -LO https://raw.githubusercontent.com/SDL-Hercules-390/gists/master/extpkgs.sh.ini
chmod +x extpkgs.sh
sed -i 's/^cpu .*/cpu             =  ppc/' extpkgs.sh.ini   # must match uname, or the script refuses
PATH="$PATH:$PWD" ./extpkgs.sh CLONE c d s t
```

This creates `lib/ppc/lib{crypto,decNumber,SoftFloat,telnet}64.a` (plus `*64d.a` debug builds) and the headers in
`include`. To refresh them later, run the last command with `UPDATE` instead of `CLONE`.

## 2. Build Hercules

In the Hercules source directory:

```bash
make clean      # only if it was configured before
./configure --enable-extpkgs=$HOME/extpkgs
make -j$(nproc)
```

## Notes

- **Use `--enable-extpkgs`, not `LIBRARY_PATH`.** The closing message of `extpkgs.sh` suggests `LIBRARY_PATH` and
  `CPATH`. `configure` appends `/ppc` to whatever it finds there, so that points at the wrong directory.
- **32-bit builds:** `extpkgs.sh` also tries to build 32-bit libraries. ppc64le has no 32-bit userland, so this either
  produces extra `*32.a` files or reports a failure. Hercules only needs the 64-bit libraries, which are built first.
- **Missing `-lltdl` or `-lbz2` at link time:** install the matching development packages of your distribution.
