#include "bc_16.h"

#include "bc_hqc1.h"

/// for HQC ////

// s11 = 1024, 256, 4, 1
void bc_16_1024_plus_128(uint16_t *poly)
{
  uint16_t *poly_1024 = poly + 1024;
  // div by s10
  for(int i=0;i<128;i++) { poly[i+256] ^= poly_1024[i]; }
  for(int i=0;i<128;i++) { poly[i+4] ^= poly_1024[i]; }
  for(int i=0;i<128;i++) { poly[i+1] ^= poly_1024[i]; }

  bc_16(poly_1024, 128);
  bc_16(poly, 1024);
}
