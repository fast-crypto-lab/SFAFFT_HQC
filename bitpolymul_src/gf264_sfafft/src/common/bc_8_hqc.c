
#include "bc_8.h"

#include "bc_8_hqc.h"

/// for HQC ////


// s11 = x^2048 + x^1024 + x^512 + x^256 + x^8 + x^4 + x^2 + x
void bc_8_2048_plus_256(uint8_t *poly)
{
  uint8_t *poly_2048 = poly + 2048;
  // div by s11
  for(int i=0;i<256;i++) { poly[i+1024] ^= poly_2048[i]; }
  for(int i=0;i<256;i++) { poly[i+512] ^= poly_2048[i]; }
  for(int i=0;i<256;i++) { poly[i+256] ^= poly_2048[i]; }
  for(int i=0;i<256;i++) { poly[i+8] ^= poly_2048[i]; }
  for(int i=0;i<256;i++) { poly[i+4] ^= poly_2048[i]; }
  for(int i=0;i<256;i++) { poly[i+2] ^= poly_2048[i]; }
  for(int i=0;i<256;i++) { poly[i+1] ^= poly_2048[i]; }

  bc_8(poly_2048, 256);
  bc_8(poly, 2048);
}

// s12 = x^4096 + x^256 + x^16 + x
void bc_8_4096_plus_512(uint8_t *poly)
{
  uint8_t *poly_4096 = poly + 4096;
  // div by s12
  for(int i=0;i<512;i++) { poly[i+256] ^= poly_4096[i]; }
  for(int i=0;i<512;i++) { poly[i+16] ^= poly_4096[i]; }
  for(int i=0;i<512;i++) { poly[i+1] ^= poly_4096[i]; }

  bc_8(poly_4096, 512);
  bc_8(poly, 4096);
}


