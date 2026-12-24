#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include "hal.h"
#include "api.h"
#include "parameters.h"
#include "symmetric.h"

#define KAT_COUNT 100

static char line[2 * CRYPTO_CIPHERTEXTBYTES + 8];

static void send_hex(const char *label, const uint8_t *a, size_t n) {
    static const char hex[] = "0123456789ABCDEF";
    size_t k = strlen(label);
    memcpy(line, label, k);
    for (size_t i = 0; i < n; i++) {
        line[k++] = hex[a[i] >> 4];
        line[k++] = hex[a[i] & 15];
    }
    line[k] = 0;
    hal_send_str(line);
}

int main(void) {
    static uint8_t seeds[KAT_COUNT][48];
    uint8_t entropy[48];
    uint8_t pk[CRYPTO_PUBLICKEYBYTES], sk[CRYPTO_SECRETKEYBYTES], ct[CRYPTO_CIPHERTEXTBYTES];
    uint8_t ss[CRYPTO_BYTES], ss1[CRYPTO_BYTES];
    char buf[32];

    hal_setup(CLOCK_BENCHMARK);
    for (int i = 0; i < 48; i++) entropy[i] = (uint8_t)i;
    prng_init(entropy, NULL, 48, 0);
    for (int i = 0; i < KAT_COUNT; i++) prng_get_bytes(seeds[i], 48);

    hal_send_str("KAT-BEGIN");
    sprintf(buf, "# HQC-%d\n", SECURITYLEVEL);
    hal_send_str(buf);
    for (int i = 0; i < KAT_COUNT; i++) {
        sprintf(buf, "count = %d", i);
        hal_send_str(buf);
        send_hex("seed = ", seeds[i], 48);
        prng_init(seeds[i], NULL, 48, 0);
        crypto_kem_keypair(pk, sk);
        send_hex("pk = ", pk, sizeof pk);
        send_hex("sk = ", sk, sizeof sk);
        crypto_kem_enc(ct, ss, pk);
        send_hex("ct = ", ct, sizeof ct);
        send_hex("ss = ", ss, sizeof ss);
        hal_send_str("");
        crypto_kem_dec(ss1, ct, sk);
        if (memcmp(ss, ss1, sizeof ss)) {
            hal_send_str("crypto_kem_dec returned bad 'ss' value");
            return -1;
        }
    }
    hal_send_str("KAT-END");
    return 0;
}
