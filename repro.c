#include <boost/preprocessor/repetition/repeat.hpp>

#define COMMA_ARG(z, n, x) , x

#define REP256(x) BOOST_PP_REPEAT(256, COMMA_ARG, x)
#define REP6(x) BOOST_PP_REPEAT(6, COMMA_ARG, x)
#define REP2566(x) REP256(x) REP256(x) REP256(x) REP256(x) REP256(x) \
                   REP256(x) REP256(x) REP256(x) REP256(x) REP256(x) REP6(x)

extern void g(int * /* , long, long, ... */ REP2566(long));

__attribute__((noinline)) void f(long n) {
  volatile int s = 7;
  int v[n];
  v[0] = s;
  g(v /* , 0L, 0L, ... */ REP2566(0L));
}
