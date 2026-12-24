# enable_ccr -- user-mode access to the AArch64 cycle counter

On ARMv8-A the cycle counter `PMCCNTR_EL0` cannot be read from user mode by
default: the `mrs` that reads it traps to the kernel and the process takes
SIGILL. Benchmarking HQC on the Raspberry Pi 4 (Cortex-A72) with cycle-accurate
numbers therefore needs a small kernel module that flips the bit allowing EL0 to
read it. This is the standard approach used by pqm4 and pqax for Cortex-A cycle
counts.

This directory vendors that module. Once it is loaded, build the Cortex-A72
target with `PLATFORM=neon` (see `hqc-fft/Makefile`) and the tester reads
`PMCCNTR_EL0` directly through `benchmark/benchmark.h`, the same measurement
harness the x86 build uses. Loading the module is therefore a prerequisite for
benchmarking on the Pi 4: without it, that `mrs` takes SIGILL.

## Prerequisites

Kernel headers for the running kernel, so the module can be compiled against it:

```bash
sudo apt-get install raspberrypi-kernel-headers   # Raspberry Pi OS
# or, on a generic Debian/Ubuntu AArch64 host:
sudo apt-get install linux-headers-$(uname -r)
```

The module must be compiled on the machine it will run on, against that
machine's kernel. Do not copy a prebuilt `.ko` between machines: a module built
for one kernel version will refuse to load on another. For this reason only the
source is kept here, never the build products.

### When the build fails with "Kernel configuration is invalid"

```
ERROR: Kernel configuration is invalid.
       include/generated/autoconf.h or include/config/auto.conf are missing.
```

The headers package is installed but its tree is incomplete -- on Raspberry Pi OS
`scripts/basic/Makefile` and `include/generated/autoconf.h` are sometimes absent,
and `make modules_prepare` then fails in turn because the tools that generate
them are missing. Install those and reinstall the headers for the *running*
kernel:

```bash
sudo apt-get install bison flex
sudo apt-get install --reinstall linux-headers-$(uname -r)
```

Check the tree before building again; all of these must exist:

```bash
H=/lib/modules/$(uname -r)/build
ls $H/scripts/basic/Makefile $H/include/generated/autoconf.h $H/include/config/auto.conf
```

If the machine cannot be fixed, benchmark with `CYCLES=systime` instead, which
needs no module at all.

## Build and load

```bash
cd benchmarktool/enable_ccr
make                 # builds enable_ccr.ko against /usr/src/linux-headers-$(uname -r)
sudo insmod enable_ccr.ko
```

`make install` does both (it runs `sudo insmod` for you). Confirm it took:

```bash
dmesg | tail -1          # -> "Userspace access to CCR enabled"
lsmod | grep enable_ccr
```

Unload with `sudo rmmod enable_ccr`.

The module enables the counter on every CPU at load time (`on_each_cpu`), sets
`PMCR_EL0.E` with the /64 divider off, so `PMCCNTR_EL0` advances once per cycle.

### Loading at boot

`insmod` does not survive a reboot. To load it automatically, install the module
into the kernel tree and register it:

```bash
sudo make                                   # build enable_ccr.ko
sudo cp enable_ccr.ko /lib/modules/$(uname -r)/extra/
sudo depmod
echo enable_ccr | sudo tee /etc/modules-load.d/enable_ccr.conf
```

After a kernel upgrade the module has to be rebuilt against the new headers.

## Provenance and license

Taken verbatim from mupq/pqax, <https://github.com/mupq/pqax>, directory
`enable_ccr/` (`enable_ccr.c` and `Makefile`). `enable_ccr.c` here is
byte-identical to upstream; verify with

```bash
diff <(curl -sL https://raw.githubusercontent.com/mupq/pqax/main/enable_ccr/enable_ccr.c) enable_ccr.c
```

pqax is licensed CC0-1.0, and the module declares `MODULE_LICENSE("CC0")`, so it
is in the public domain and carries no additional obligations.
