// FBGL (https://github.com/lvntky/fbgl) Frame Buffer Graphics Library wrappers

// Copyright (C)2026, Philip Munts dba Munts Technologies.
//
// Redistribution and use in source and binary forms, with or without
// modification, are permitted provided that the following conditions are met:
//
// * Redistributions of source code must retain the above copyright notice,
//   this list of conditions and the following disclaimer.
//
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
// AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
// IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
// ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE
// LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
// CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
// SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
// INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
// CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
// ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
// POSSIBILITY OF SUCH DAMAGE.

#ifndef LIBFBGL_H
#define LIBFBGL_H

#include <libsimpleio/cplusplus.h>

_BEGIN_STD_C

extern void FBGL_initialize(const char *fbname, void **fb, int32_t *error);

extern void FBGL_destroy(void **fb, int32_t *error);

extern void FBGL_dimensions(void *fb, uint32_t *width, uint32_t *height,
  int32_t *error);

extern void FBGL_fill(void *fb, uint32_t color, int32_t *error);

extern void FBGL_pixel(void *fb, uint32_t x, uint32_t y, uint32_t color,
  int32_t *errro);

extern void FBGL_line(void *fb, uint32_t x1, uint32_t y1, uint32_t x2,
  uint32_t y2, uint32_t color, int32_t *error);

extern void FBGL_rectangle(void *fb, uint32_t x1, uint32_t y1, uint32_t x2,
  uint32_t y2, uint32_t color, uint32_t filled, int32_t *error);

extern void FBGL_circle(void *fb, uint32_t x, uint32_t y, uint32_t r,
  uint32_t color, uint32_t filled, int32_t *error);

extern void FBGL_load_texture(const char *filename, void **texture,
  int32_t *error);

extern void FBGL_unload_texture(void **texture, int32_t *error);

extern void FBGA_texture(void *fb, void *texture, uint32_t x, uint32_t y,
  int32_t *error);

extern void FBGL_load_font(const char *filename, void **font, int32_t *error);

extern void FBGL_unload_font(void **font, int32_t *error);

extern void FBGL_text(void *fb, void *font, const char *text, int32_t x,
  int32_t y, uint32_t color, int32_t *error);

extern const void * const FBGL_default_font;

_END_STD_C

#endif
