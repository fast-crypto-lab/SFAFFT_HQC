#include "btfy_gf2t16.h"
#include "parameters.h"

#include "btfy_gf2t16_batch16_impl.h"

static void transpose_s0_layout(uint32_t *vec)
{
    for (int j = 0; j < 32; j++) {
        for (int i = 0; i < 16; i++) {
            uint32_t s0 = vec[32 * j + i];
            uint32_t s1 = vec[32 * j + i + 16];
            vec[32 * j + i] = (s0 & 0xffff) | ((s1 & 0xffff) << 16);
            vec[32 * j + i + 16] =
                ((s0 >> 16) & 0xffff) | (((s1 >> 16) & 0xffff) << 16);
        }
    }
}

void btfy_gf2t16_batch16(uint32_t *vec)
{
    BTFY_S6(vec);
    BTFY_S5(vec);
    BTFY_S4(vec);
    BTFY_S3(vec);
    BTFY_S2(vec);
    BTFY_S1(vec);
    transpose_s0_layout(vec);
    BTFY_S0(vec);
}

void ibtfy_gf2t16_batch16(uint32_t *vec)
{
    IBTFY_S0(vec);
    transpose_s0_layout(vec);
    IBTFY_S1(vec);
    IBTFY_S2(vec);
    IBTFY_S3(vec);
    IBTFY_S4(vec);
    IBTFY_S5(vec);
    IBTFY_S6(vec);
}
