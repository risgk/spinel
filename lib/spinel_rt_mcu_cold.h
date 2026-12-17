#ifndef SPINEL_RT_MCU_COLD_H
#define SPINEL_RT_MCU_COLD_H
_Static_assert(!SPINEL_FLOAT32 || sizeof(sp_float) == sizeof(float), "sp_float");
#endif
