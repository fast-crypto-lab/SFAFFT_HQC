
#ifndef _POLYRING_MUL_H_
#define _POLYRING_MUL_H_


#include <stdint.h>

#ifdef  __cplusplus
extern  "C" {
#endif

void polyring_d32_mul_x32_fast_bccc(uint32_t *polyring_c_x32, const uint32_t *polyring_a_x32, const uint32_t *polyring_b_x32);
void polyring_d32_mul_x32_fast_bcec(uint32_t *polyring_c_x32, const uint32_t *polyring_a_x32, const uint32_t *polyring_b_x32);
void polyring_d32_mul_x32_fast_bc80(uint32_t *polyring_c_x32, const uint32_t *polyring_a_x32, const uint32_t *polyring_b_x32);
void polyring_d32_mul_x32_fast_bca0(uint32_t *polyring_c_x32, const uint32_t *polyring_a_x32, const uint32_t *polyring_b_x32);
void polyring_d32_mul_x32(uint32_t *polyring_c_x32, const uint32_t *polyring_a_x32, const uint32_t *polyring_b_x32);

#ifdef  __cplusplus
}
#endif


#endif
