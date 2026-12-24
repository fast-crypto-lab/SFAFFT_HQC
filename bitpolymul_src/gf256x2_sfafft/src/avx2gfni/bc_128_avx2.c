
#include "bc_128.h"


#include <emmintrin.h>
#include <immintrin.h>




static inline
int choose_si( int loglen )
{
  int si = 1<<0;
  for( int i=1; (1<<i) < loglen ; i++ ) {
    si = 1<<i;
  }
  return si;
}




////////////////////////
// bc_256

static inline
void div_blk_256( __m256i *poly, int si_h, int si_l, int polylen )
{
  int deg_diff = si_h-si_l;
  for(int i=polylen-1;i>=si_h;i--) {
      __m256i d = _mm256_loadu_si256(poly+i-deg_diff);
      __m256i p = _mm256_loadu_si256(poly+i);
      d ^= p;
      _mm256_storeu_si256( poly+(i-deg_diff) , d );
      //poly[i-deg_diff] ^= poly[i];
  }
}

static
void rep_in_si_256( __m256i *data, int datalen, int logsize_blk, int polyloglen_blk,  int si  )
{
  for(int i=polyloglen_blk-1;i>=si;i--) {
    int polylen = (1<<(i+logsize_blk+1));
    int si_h = (1<<(i+logsize_blk));
    int si_l = (1<<(i+logsize_blk-si));
    for(int j=0;j<datalen;j+=polylen) div_blk_256( data+j , si_h, si_l, polylen );
  }
}

static
void cvt_256( __m256i *data, int datalen, int logsize_blk, int polyloglen_blk )
{
  if( 1 >= polyloglen_blk ) return;
  int si = choose_si(polyloglen_blk);
  rep_in_si_256( data, datalen , logsize_blk , polyloglen_blk , si );

  cvt_256( data , datalen , logsize_blk , si );
  cvt_256( data , datalen , logsize_blk+si , polyloglen_blk-si );
}

///

static inline
void idiv_blk_256( __m256i *poly, int si_h, int si_l, int polylen )
{
  int deg_diff = si_h-si_l;
  for(int i=si_h;i<polylen;i++) {
      __m256i d = _mm256_loadu_si256(poly+i-deg_diff);
      __m256i p = _mm256_loadu_si256(poly+i);
      d ^= p;
      _mm256_storeu_si256( poly+(i-deg_diff) , d );
      //poly[i-deg_diff] ^= poly[i];
  }
}

static
void irep_in_si_256( __m256i *data, int datalen, int logsize_blk, int polyloglen_blk,  int si  )
{
  for(int i=si;i<polyloglen_blk;i++) {
    int polylen = (1<<(i+logsize_blk+1));
    int si_h = (1<<(i+logsize_blk));
    int si_l = (1<<(i+logsize_blk-si));
    for(int j=0;j<datalen;j+=polylen) idiv_blk_256( data+j , si_h, si_l, polylen );
  }
}

static
void icvt_256( __m256i *data, int datalen, int logsize_blk, int polyloglen_blk )
{
  if( 1 >= polyloglen_blk ) return;
  int si = choose_si(polyloglen_blk);

  icvt_256( data , datalen , logsize_blk+si , polyloglen_blk-si );
  icvt_256( data , datalen , logsize_blk , si );

  irep_in_si_256( data, datalen , logsize_blk , polyloglen_blk , si );
}


/////////////////

static inline
void div_blk_128( __m128i *poly, int si_h, int si_l, int polylen )
{
  int deg_diff = si_h-si_l;
  int i=polylen-1;
  if(deg_diff>1) {
    for(;i>si_h;i-=2) {
      __m256i d = _mm256_loadu_si256((__m256i*)(poly+i-1-deg_diff));
      __m256i p = _mm256_loadu_si256((__m256i*)(poly+i-1));
      d ^= p;
      _mm256_storeu_si256( (__m256i*)(poly+i-1-deg_diff) , d );
    }
  }
  for(;i>=si_h;i--) {
      __m128i d = _mm_loadu_si128(poly+i-deg_diff);
      __m128i p = _mm_loadu_si128(poly+i);
      d ^= p;
      _mm_storeu_si128( poly+(i-deg_diff) , d );
      //poly[i-deg_diff] ^= poly[i];
  }
}

static inline
void idiv_blk_128( __m128i *poly, int si_h, int si_l, int polylen )
{
  int deg_diff = si_h-si_l;
  int i=si_h;
  if(deg_diff>1){
    for(;i+1<polylen;i+=2) {
      __m256i d = _mm256_loadu_si256((__m256i*)(poly+i-deg_diff));
      __m256i p = _mm256_loadu_si256((__m256i*)(poly+i));
      d ^= p;
      _mm256_storeu_si256((__m256i*)(poly+i-deg_diff) , d );
    }
  }
  for(;i<polylen;i++) {
      __m128i d = _mm_loadu_si128(poly+i-deg_diff);
      __m128i p = _mm_loadu_si128(poly+i);
      d ^= p;
      _mm_storeu_si128( poly+(i-deg_diff) , d );
      //poly[i-deg_diff] ^= poly[i];
  }
}

//////////////////

static
void rep_in_si_128( __m128i *data, int datalen, int logsize_blk, int polyloglen_blk,  int si  )
{
  for(int i=polyloglen_blk-1;i>=si;i--) {
    int polylen = (1<<(i+logsize_blk+1));
    int si_h = (1<<(i+logsize_blk));
    int si_l = (1<<(i+logsize_blk-si));
    for(int j=0;j<datalen;j+=polylen) div_blk_128( data+j , si_h, si_l, polylen );
  }
}

static
void cvt( __m128i *data, int datalen, int logsize_blk, int polyloglen_blk )
{
  if( 1 >= polyloglen_blk ) return;
  int si = choose_si(polyloglen_blk);
  rep_in_si_128( data, datalen , logsize_blk , polyloglen_blk , si );

  cvt( data , datalen , logsize_blk , si );
  //cvt( data , datalen , logsize_blk+si , polyloglen_blk-si );
  cvt_256( (__m256i*)data , datalen/2 , logsize_blk+si-1 , polyloglen_blk-si );
}

void bc_128( void * poly, unsigned n_128 ) {  cvt( (__m128i*) poly , n_128 , 0 , __builtin_ctz(n_128)  ); }

////////

static
void irep_in_si_128( __m128i *data, int datalen, int logsize_blk, int polyloglen_blk,  int si  )
{
  for(int i=si;i<polyloglen_blk;i++) {
    int polylen = (1<<(i+logsize_blk+1));
    int si_h = (1<<(i+logsize_blk));
    int si_l = (1<<(i+logsize_blk-si));
    for(int j=0;j<datalen;j+=polylen) idiv_blk_128( data+j , si_h, si_l, polylen );
  }
}

static
void icvt( __m128i *data, int datalen, int logsize_blk, int polyloglen_blk )
{
  if( 1 >= polyloglen_blk ) return;
  int si = choose_si(polyloglen_blk);

  //icvt( data , datalen , logsize_blk+si , polyloglen_blk-si );
  icvt_256( (__m256i*)data , datalen/2 , logsize_blk+si-1 , polyloglen_blk-si );
  icvt( data , datalen , logsize_blk , si );

  irep_in_si_128( data, datalen , logsize_blk , polyloglen_blk , si );
}



void ibc_128( void * poly, unsigned n_128 ) { icvt( (__m128i*) poly , n_128 , 0 , __builtin_ctz(n_128)  ); }



