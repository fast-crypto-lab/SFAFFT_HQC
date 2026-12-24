#!/bin/bash

declare -A OFFICIAL_RSP_SHA256=(
    [hqc-1]=f4135530c7c6bab0d2a49eca78118310c06721518d8df3774cc5201e66ae9cd2
    [hqc-3]=edbb4725ddc4e882fea460c9d04ca6499266be3d6cacd2909c05c744fc45901b
    [hqc-5]=68d45adf1528f09554c452a5cde29929f73369b1d5374835252118c55541af5a
)
FAILED=0
mkdir -p kat

for dir in hqc-1 hqc-3 hqc-5; do
    out=kat/$dir.rsp
    (cd $dir && make clean > /dev/null && make MODE=KAT PLATFORM=qemu > /dev/null &&
        qemu-system-arm -M mps2-an386 -nographic -semihosting -kernel bin/qemu.bin) |
        tr -d '\r' | sed -n '/^KAT-BEGIN$/,/^KAT-END$/p' | sed '1d;$d' > $out
    (cd $dir && make clean > /dev/null)
    if [ "$(sha256sum < $out | cut -d' ' -f1)" = "${OFFICIAL_RSP_SHA256[$dir]}" ]; then
        echo "$dir: KAT MATCH"
    else
        echo "$dir: KAT MISMATCH (see $out)"
        FAILED=1
    fi
done

exit $FAILED
