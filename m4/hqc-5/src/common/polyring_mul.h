
#ifndef _POLYRING_MUL_H_
#define _POLYRING_MUL_H_


#include <stdint.h>

#ifdef  __cplusplus
extern  "C" {
#endif

void polyring_d64_mul_x32_bccc( uint32_t * polyring_c0_x32 , uint32_t * polyring_c1_x32 ,
    const uint32_t * polyring_a0_x32 , const uint32_t * polyring_a1_x32 , const uint32_t * polyring_b0_x32 , const uint32_t * polyring_b1_x32 );
void polyring_d64_mul_x32_bcec( uint32_t * polyring_c0_x32 , uint32_t * polyring_c1_x32 ,
    const uint32_t * polyring_a0_x32 , const uint32_t * polyring_a1_x32 , const uint32_t * polyring_b0_x32 , const uint32_t * polyring_b1_x32 );
void polyring_d64_mul_x32_bc80( uint32_t * polyring_c0_x32 , uint32_t * polyring_c1_x32 ,
    const uint32_t * polyring_a0_x32 , const uint32_t * polyring_a1_x32 , const uint32_t * polyring_b0_x32 , const uint32_t * polyring_b1_x32 );
void polyring_d64_mul_x32_bca0( uint32_t * polyring_c0_x32 , uint32_t * polyring_c1_x32 ,
    const uint32_t * polyring_a0_x32 , const uint32_t * polyring_a1_x32 , const uint32_t * polyring_b0_x32 , const uint32_t * polyring_b1_x32 );




#ifdef  __cplusplus
}
#endif


#endif
