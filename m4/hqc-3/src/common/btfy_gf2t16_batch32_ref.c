#include "btfy_gf2t16.h"
#include "btfy_gf2t16_batch32_impl.h"

void btfy_gf2t16_batch32(uint32_t *vec)
{
    BTFY32_S6(vec);
    BTFY32_S5(vec);
    BTFY32_S4(vec);
    BTFY32_S3(vec);
    BTFY32_S2(vec);
    BTFY32_S1(vec);
    BTFY32_S0(vec);
}

void ibtfy_gf2t16_batch32(uint32_t *vec)
{
    IBTFY32_S0(vec);
    IBTFY32_S1(vec);
    IBTFY32_S2(vec);
    IBTFY32_S3(vec);
    IBTFY32_S4(vec);
    IBTFY32_S5(vec);
    IBTFY32_S6(vec);
}
