/* In-KEM SysTick profile used for the 1,000-run multiplication shares. */
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include "api.h"
#include "hal.h"
uint64_t profile_mul_cycles;
unsigned profile_mul_calls;
#define SAMPLES 1000
static unsigned char pk[CRYPTO_PUBLICKEYBYTES], sk[CRYPTO_SECRETKEYBYTES];
static unsigned char ct[CRYPTO_CIPHERTEXTBYTES], key_a[CRYPTO_BYTES], key_b[CRYPTO_BYTES];
int main(void) {
    char line[160];
    hal_setup(CLOCK_BENCHMARK);
    hal_send_str("PROFILE BEGIN");
    for (unsigned trial=0; trial<SAMPLES; ++trial) {
        uint64_t start, total[3], mul[3];
        unsigned calls[3];
        int result=0;
        profile_mul_cycles=0; profile_mul_calls=0;
        start=hal_get_time(); result |= crypto_kem_keypair(pk,sk);
        total[0]=hal_get_time()-start; mul[0]=profile_mul_cycles; calls[0]=profile_mul_calls;
        profile_mul_cycles=0; profile_mul_calls=0;
        start=hal_get_time(); result |= crypto_kem_enc(ct,key_a,pk);
        total[1]=hal_get_time()-start; mul[1]=profile_mul_cycles; calls[1]=profile_mul_calls;
        profile_mul_cycles=0; profile_mul_calls=0;
        start=hal_get_time(); result |= crypto_kem_dec(key_b,ct,sk);
        total[2]=hal_get_time()-start; mul[2]=profile_mul_cycles; calls[2]=profile_mul_calls;
        if (result || memcmp(key_a,key_b,CRYPTO_BYTES) || calls[0]!=1 || calls[1]!=1 || calls[2]!=2) {
            hal_send_str("ERROR KEYS OR CALL COUNTS"); hal_send_str("#"); for (;;) {}
        }
        for (unsigned op=0; op<3; ++op) {
            snprintf(line,sizeof line,"sample %u op %u total %lu mul %lu calls %u",trial,op,(unsigned long)total[op],(unsigned long)mul[op],calls[op]);
            hal_send_str(line);
        }
        hal_send_str("OK KEYS");
    }
    hal_send_str("#"); for (;;) {}
}
