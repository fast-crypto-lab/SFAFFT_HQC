/// @file polymul-benchmark-test.c
/// @brief Benchmark only: the multiplication and its input transform, swept by length.
///

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>

#include "polymul.h"
#include "benchmark.h"

#define TEST_NUM (1000)

void benchmark_polymul( unsigned len_u64 )
{
    uint64_t a[POLYMUL_MAX_INPUT_U64];
    uint64_t b[POLYMUL_MAX_INPUT_U64];
    uint64_t a1[POLYMUL_MAX_INPUT_U64*POLYMUL_EXP_RATIO];
    uint64_t b1[POLYMUL_MAX_INPUT_U64*POLYMUL_EXP_RATIO];
    uint64_t c0[POLYMUL_MAX_INPUT_U64*2];

    if (len_u64 > POLYMUL_MAX_INPUT_U64) {
        printf("polynomial size > MAX_INPUT_U64(%d)\n", POLYMUL_MAX_INPUT_U64 );
        return;
    }

    char mesg[256];

    bm_init(NULL);
    uint64_t bm_mul[TEST_NUM]; int len_m[1] = {0};
    uint64_t bm_inp[TEST_NUM]; int len_i[1] = {0};

    for(int j = 0; j < TEST_NUM; j++)
    {
        for(unsigned i = 0; i < len_u64; i++) {
            a[i] = ((uint64_t)rand())^(((uint64_t)rand())<<32);
            b[i] = ((uint64_t)rand())^(((uint64_t)rand())<<32);
        }
REC_TIMING( bm_mul , len_m , {
    polymul_input_transform(b1,b,len_u64*8);
    REC_TIMING( bm_inp , len_i , {
        polymul_input_transform(a1,a,len_u64*8);
    });
    polymul_output(c0,a1,b1,len_u64*8);
} );
    }

    printf("benchmark bitpolymul %d x u64 = %d bits\n", len_u64 , len_u64*64 );
    report( mesg , sizeof(mesg) , bm_mul , len_m[0] );
    printf( "bitmul: %s\n" , mesg );
    report( mesg , sizeof(mesg) , bm_inp , len_i[0] );
    printf( "inp tr: %s\n" , mesg );
}




void benchmark_polymul_17920(void)
{
    uint64_t a[POLYMUL_MAX_INPUT_U64] = {0};
    uint64_t b[POLYMUL_MAX_INPUT_U64] = {0};
    uint64_t a1[POLYMUL_MAX_INPUT_U64*POLYMUL_EXP_RATIO] = {0};
    uint64_t b1[POLYMUL_MAX_INPUT_U64*POLYMUL_EXP_RATIO] = {0};
    uint64_t c1[POLYMUL_MAX_INPUT_U64*2] = {0};

    unsigned len_u64 = 17920/64;

    char mesg[256];
    uint64_t bm_mul[TEST_NUM]; int len_m[1] = {0};
    uint64_t bm_inp[TEST_NUM]; int len_i[1] = {0};

    for(int j = 0; j < TEST_NUM; j++)
    {
        for(unsigned i = 0; i < len_u64; i++) {
            a[i] = ((uint64_t)rand())^(((uint64_t)rand())<<32);
            b[i] = ((uint64_t)rand())^(((uint64_t)rand())<<32);
        }
REC_TIMING( bm_mul , len_m , {
    polymul_2240U8_input(b1,b);
    REC_TIMING( bm_inp , len_i , {
        polymul_2240U8_input(a1, a);
    });
    polymul_2240U8_mul(c1, a, b, a1, b1);
} );
    }

    printf("benchmark bitpolymul %d x u64 = %d bits\n", len_u64 , len_u64*64 );
    report( mesg , sizeof(mesg) , bm_mul , len_m[0] );
    printf( "bitmul: %s\n" , mesg );
    report( mesg , sizeof(mesg) , bm_inp , len_i[0] );
    printf( "inp tr: %s\n" , mesg );
}


void benchmark_polymul_36864(void)
{
    uint64_t a[POLYMUL_MAX_INPUT_U64] = {0};
    uint64_t b[POLYMUL_MAX_INPUT_U64] = {0};
    uint64_t a1[POLYMUL_MAX_INPUT_U64*POLYMUL_EXP_RATIO] = {0};
    uint64_t b1[POLYMUL_MAX_INPUT_U64*POLYMUL_EXP_RATIO] = {0};
    uint64_t c1[POLYMUL_MAX_INPUT_U64*2] = {0};

    unsigned len_u64 = 36864/64;

    char mesg[256];
    uint64_t bm_mul[TEST_NUM]; int len_m[1] = {0};
    uint64_t bm_inp[TEST_NUM]; int len_i[1] = {0};

    for(int j = 0; j < TEST_NUM; j++)
    {
        a[len_u64-1] = 0;
        b[len_u64-1] = 0;
        for(unsigned i = 0; i < len_u64-1; i++) {
            a[i] = ((uint64_t)rand())^(((uint64_t)rand())<<32);
            b[i] = ((uint64_t)rand())^(((uint64_t)rand())<<32);
        }
REC_TIMING( bm_mul , len_m , {
    polymul_4608U8_input(b1,b);
    REC_TIMING( bm_inp , len_i , {
        polymul_4608U8_input(a1,a);
    });
    polymul_4608U8_mul(c1, a, b, a1, b1);
} );
    }

    printf("benchmark bitpolymul %d x u64 = %d bits\n", len_u64 , len_u64*64 );
    report( mesg , sizeof(mesg) , bm_mul , len_m[0] );
    printf( "bitmul: %s\n" , mesg );
    report( mesg , sizeof(mesg) , bm_inp , len_i[0] );
    printf( "inp tr: %s\n" , mesg );
}

#define WARMUP_BUDGET (3000000ull)

static void warmup(void)
{
    uint64_t a[POLYMUL_MAX_INPUT_U64];
    uint64_t b[POLYMUL_MAX_INPUT_U64];
    uint64_t a1[POLYMUL_MAX_INPUT_U64*POLYMUL_EXP_RATIO];
    uint64_t b1[POLYMUL_MAX_INPUT_U64*POLYMUL_EXP_RATIO];
    uint64_t c0[POLYMUL_MAX_INPUT_U64*2];

    unsigned len_u64 = POLYMUL_MAX_INPUT_U64;
    for(unsigned i = 0; i < len_u64; i++) {
        a[i] = ((uint64_t)rand())^(((uint64_t)rand())<<32);
        b[i] = ((uint64_t)rand())^(((uint64_t)rand())<<32);
    }

    uint64_t t0 = rdtsc();
    do {
        polymul_input_transform(a1,a,len_u64*8);
        polymul_input_transform(b1,b,len_u64*8);
        polymul_output(c0,a1,b1,len_u64*8);
    } while ( (rdtsc() - t0) < WARMUP_BUDGET );
}

int main(void)
{
    bm_init(NULL);
    warmup();
    benchmark_polymul( 256 );
    benchmark_polymul_17920();
    benchmark_polymul( 512 );
    benchmark_polymul_36864();
    benchmark_polymul( 1024 );
    return 0;
}
