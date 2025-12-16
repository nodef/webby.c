#pragma once
#include "webby/webby.h"
#ifdef _WIN32
#include "webby/webby_win32.h"
#else
#include "webby/webby_unix.h"
#endif

#ifdef WEBBY_IMPLEMENTATION
#include "webby/webby.c"
#endif
