#ifndef _PROFILE_H_
#define _PROFILE_H_

#include <stdint.h>
#include <stdio.h>
#include <string.h>


// this macro should be define in building tools, e.g., by adding -D_PROFILE_ in CFLAGS in Makefile
//
// #define _PROFILE_
//

#define TEST_NUM (1000)

extern uint64_t prof_0[];
extern uint64_t prof_1[];
extern uint64_t prof_2[];
extern uint64_t prof_3[];
extern uint64_t prof_4[];
extern uint64_t prof_5[];
extern uint64_t prof_6[];
extern uint64_t prof_7[];

extern int prof_len_0[];
extern int prof_len_1[];
extern int prof_len_2[];
extern int prof_len_3[];
extern int prof_len_4[];
extern int prof_len_5[];
extern int prof_len_6[];
extern int prof_len_7[];

#if defined(_PROFILE_)

#include "benchmark.h"

#else

static inline void bm_init(struct benchmark *bm) { (void)bm;}

static inline void report(char *buf, size_t bufsize, uint64_t *recs, unsigned len) { snprintf(buf, bufsize, "no profiling info." ); }

#define REC_TIMING(recs,len,call) do { \
        call; \
    } while (0)

#endif

#define DECLARE_PROFILER2(id,name) \
    uint64_t prof_##id[TEST_NUM*2]; \
    int prof_len_##id[1]; \
    static const char * prof_name_##id = name; \


#define DECLARE_PROFILER(id,name) \
    uint64_t prof_##id[TEST_NUM]; \
    int prof_len_##id[1]; \
    static const char * prof_name_##id = name; \

#define INIT_PROFILER(id) do { \
    bm_init(NULL); \
    prof_len_##id[0] = 0; \
    } while(0)

#define REC_PROFILER(id,call) REC_TIMING(prof_##id, prof_len_##id, call)


#define DUMP_PROFILER(id) \
    do { \
        char mesg[256]; \
        report(mesg, sizeof(mesg), prof_##id, prof_len_##id[0]); \
        printf("PROF %s(%s): %s\n", #id , prof_name_##id , mesg ); \
    } while(0)


#endif

