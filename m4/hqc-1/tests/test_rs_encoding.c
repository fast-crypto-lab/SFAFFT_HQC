
#include "stdio.h"
#include "string.h"
#include "rs_encoding.h"

static const uint32_t rs_gen_mat_r30[8*16] = {
0x74994559,0x4b6f75b0,0xe9f2e949,0x8b15d241, 0x7643ad67,0x6eaed269,0x52e4454a,0x0000b5ff, 
0x8d2244ad,0x2afd1144,0x6fe8d479,0x9a16631a, 0x202952c2,0x93254b67,0x4a42579e,0x000094c9, 
0x6470bd1b,0x6697968e,0xf00c6184,0xa228b515, 0x5a1d5ec8,0x3776c8f9,0x2c658e9c,0x000034b8, 
0x884c7e6f,0xf7e842d2,0xd53e5d6e,0xd6368445, 0x8d834061,0x3c1c689c,0xeb0ef963,0x0000ea2a, 
0xd1a112f7,0xd0f9a5b2,0xf3b6a306,0x26e7a227, 0xd77b3b6e,0x4d117b70,0xd9521eee,0x00007566, 
0x61f347f5,0xe57607cc,0x5e58ee26,0xef1dda8a, 0x51a8437a,0xb7c98d27,0xb7c55e24,0x0000c711, 
0x76299eca,0xc34c8e7b,0x88f0f6c3,0x0cca510e, 0xbe8006d2,0x45a5fcb2,0x2d044fc5,0x0000f723, 
0x995fcddc,0xa81a3c20,0x7a5849d4,0x33962b74, 0xc309a873,0xc6829722,0x3722c256,0x00007964, 
0xd5ce777e,0x5511d397,0x289ea415,0xa4683828, 0x7108d1f1,0xd6be6ee5,0x38ddfdf0,0x0000ea8f, 
0x53a803f7,0x2968e0ef,0x534fd8a4,0x785bcfda, 0x5ceaab1c,0xef17028c,0x0a568d04,0x0000d0b5, 
0x6fe07ea1,0xf505f8b1,0x0cb9e709,0x84f9a4bd, 0x90f80653,0x2275f263,0x54b78da2,0x0000e012, 
0x123244b7,0xc9c2a3c1,0xa03610e4,0xce453d4e, 0xd7994fed,0xafd3e3d0,0x6e80470e,0x0000fb91, 
0xc867ab57,0x75c9c057,0x2492f695,0x8606da77, 0x8873182f,0x4206449d,0x4cee12e3,0x0000e457, 
0x58b9bbce,0x345b8c9c,0x08c80f5d,0x276f987f, 0x9996bd6e,0x79e77271,0x62a80f5b,0x00005052, 
0xe6577a3a,0xa8f0938c,0x26c2b367,0x4afc60e1, 0x69f464e1,0xcb886e18,0xd856efda,0x00008b18, 
0xd47fda82,0x21e484f4,0x52d7f772,0xaaa535d0, 0x7c991a11,0x7415cc03,0x78ce3a91,0x0000970d, 
};

#define TEST_FUNC   rs_encode_46_16
#define GENMAT   rs_gen_mat_r30

#define N 46
#define K 16
#define P (N - K)
#define P_U32 ((P + 3) / 4)

int main(void) {
    uint8_t mesg[K];
    uint8_t codeword[N];
    int all_passed = 1;

    printf("Starting RS (%d/%d) Encode Test (Weight-1 Vectors)...\n\n", N, K);

    for (int i = 0; i < K; i++) {
        memset(mesg, 0, K);
        mesg[i] = 1;

        TEST_FUNC(codeword, mesg);

        const uint8_t *expected_parity = (const uint8_t *)&GENMAT[i * P_U32];
        
        int match = 1;
        for (int j = 0; j < P; j++) {
            if (codeword[j] != expected_parity[j]) {
                match = 0;
                break;
            }
        }
        
        for (int j = 0; j < K; j++) {
            if (codeword[P + j] != mesg[j]) {
                match = 0;
                break;
            }
        }

        if (match) {
            printf("[Test %02d] PASS (Input: 1 at index %d)\n", i, i);
        } else {
            printf("[Test %02d] FAIL!\n", i);
            printf("  Expected Parity: ");
            for(int k=0; k<P; k++) printf("%02x ", expected_parity[k]);
            printf("\n  Actual Parity:   ");
            for(int k=0; k<P; k++) printf("%02x ", codeword[k]);
            printf("\n");
            all_passed = 0;
        }
    }

    if (all_passed) {
        printf("\nALL TESTS PASSED SUCCESSFULLY!\n");
    } else {
        printf("\nSOME TESTS FAILED. PLEASE CHECK YOUR IMPLEMENTATION.\n");
    }

    return all_passed ? 0 : 1;
}