#include<stdlib.h>
#include<stdio.h>
#include<stdbool.h>
#include<stdint.h>
#include<string.h>
#include <inttypes.h>
#include<assert.h>


#include "polymul.h"
#include "polymul_hqclen.h"

#include "hal.h"

#define TEST_RUN (1000)
static int cmp_uint64_t(const void *a, const void *b)
{
  return (int)((*((const uint64_t *)a)) - (*((const uint64_t *)b)));
}

static void print_median(const char *txt, uint64_t cyc[TEST_RUN])
{
  printf("%10s cycles = %" PRIu64 "\n", txt, cyc[TEST_RUN >> 1]);
}

int main() {

	enable_cyclecounter();
    uint64_t poly_256[TEST_RUN];
	uint64_t poly_512[TEST_RUN];
	uint64_t poly_1024[TEST_RUN];
    uint64_t poly_280[TEST_RUN];
    uint64_t poly_576[TEST_RUN];
    uint64_t t0, t1;

    int passed = 1;
    for(int i=0;i<TEST_RUN;i++) {
        uint64_t a[256], b[256];
        for(unsigned i = 0; i < 256; i++) {
            a[i] = ((uint64_t)rand())^(((uint64_t)rand())<<32);
            b[i] = ((uint64_t)rand())^(((uint64_t)rand())<<32);
        }

        uint64_t a1[512], b1[512];
        for(unsigned i = 0; i < 512; i++) {
            a1[i] = ((uint64_t)rand())^(((uint64_t)rand())<<32);
            b1[i] = ((uint64_t)rand())^(((uint64_t)rand())<<32);
        }
        uint64_t a2[1024], b2[1024];
        for(unsigned i = 0; i < 1024; i++) {
            a2[i] = ((uint64_t)rand())^(((uint64_t)rand())<<32);
            b2[i] = ((uint64_t)rand())^(((uint64_t)rand())<<32);
        }
        uint64_t a3[280], b3[280];
        for(unsigned i = 0; i < 280; i++) {
            a3[i] = ((uint64_t)rand())^(((uint64_t)rand())<<32);
            b3[i] = ((uint64_t)rand())^(((uint64_t)rand())<<32);
        }
        uint64_t a4[576], b4[576];
        for(unsigned i = 0; i < 576; i++) {
            a4[i] = ((uint64_t)rand())^(((uint64_t)rand())<<32);
            b4[i] = ((uint64_t)rand())^(((uint64_t)rand())<<32);
        }
        uint64_t c[512], c1[1024], c2[2048];
        uint64_t c3[560], c4[1152];
		t0 = get_cyclecounter();
    	polymul_addfft(c,a,b,256*8);
		t1 = get_cyclecounter();
		poly_256[i] = t1 - t0;

		t0 = get_cyclecounter();
        polymul_addfft(c1,a1,b1,512*8);
		t1 = get_cyclecounter();
		poly_512[i] = t1 - t0;

		t0 = get_cyclecounter();
		polymul_addfft(c2,a2,b2,1024*8);
	    t1 = get_cyclecounter();
		poly_1024[i] = t1 - t0;

        uint64_t a_fft[POLYMUL_MAX_INPUT_U64*POLYMUL_EXP_RATIO];
        uint64_t b_fft[POLYMUL_MAX_INPUT_U64*POLYMUL_EXP_RATIO];

        t0 = get_cyclecounter();
		polymul_2240U8_input(a_fft,a3);
        polymul_2240U8_input(b_fft,b3);
        polymul_2240U8_mul(c3, a, b, a_fft, b_fft);
	    t1 = get_cyclecounter();
		poly_280[i] = t1 - t0;

        t0 = get_cyclecounter();
		polymul_4608U8_input(a_fft,a4);
        polymul_4608U8_input(b_fft,b4);
        polymul_4608U8_mul(c4, a, b, a_fft, b_fft);
	    t1 = get_cyclecounter();
		poly_576[i] = t1 - t0;
    }

       

	qsort(poly_256, TEST_RUN, sizeof(uint64_t), cmp_uint64_t);
	print_median("16364", poly_256);
	qsort(poly_512, TEST_RUN, sizeof(uint64_t), cmp_uint64_t);
	print_median("32768", poly_512);
	qsort(poly_1024, TEST_RUN, sizeof(uint64_t), cmp_uint64_t);
	print_median("65536", poly_1024);
    qsort(poly_280, TEST_RUN, sizeof(uint64_t), cmp_uint64_t);
	print_median("17920", poly_280);
    qsort(poly_576, TEST_RUN, sizeof(uint64_t), cmp_uint64_t);
	print_median("36864", poly_576);
    
	disable_cyclecounter();

	return 0;
}