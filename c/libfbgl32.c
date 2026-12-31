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

#include <assert.h>
#include <errno.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>

#define FBGL_IMPLEMENTATION
#undef  FBGL_16BITPIXELS

#include "fbgl.inc"
#include "macros.inc"

#include "libfbgl.h"

void FBGL_initialize(const char *fbname, void **fb, int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (fbname == NULL)
  {
    *error = EINVAL;
    ERRORMSG("username argument is NULL", *error, __LINE__ - 3);
    return;
  }

  if (fb == NULL)
  {
    *error = EINVAL;
    ERRORMSG("fb argument is NULL", *error, __LINE__ - 3);
    return;
  }

  *fb = malloc(sizeof(fbgl_t));

  if (*fb == NULL)
  {
    *error = errno;
    ERRORMSG("malloc() failed", *error, __LINE__ - 5);
    return;
  }

  if (fbgl_init(fbname, *fb))
  {
    *error = errno;
    ERRORMSG("fbgl_init() failed", *error, __LINE__ - 3);
    return;
  }

  *error = 0;
}

void FBGL_destroy(void **fb, int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (fb == NULL)
  {
    *error = EINVAL;
    ERRORMSG("fb argument is NULL", *error, __LINE__ - 3);
    return;
  }

  if (*fb == NULL)
  {
    *error = EINVAL;
    ERRORMSG("*fb argument is NULL", *error, __LINE__ - 3);
    return;
  }

  fbgl_destroy(*fb);
  free(*fb);
  *fb = NULL;
  *error  = 0;
}

void FBGL_dimensions(void *fb, uint32_t *width, uint32_t *height,
  int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (fb == NULL)
  {
    *error = EINVAL;
    ERRORMSG("fb argument is NULL", *error, __LINE__ - 3);
    return;
  }

  *width  = fb_get_width(fb);
  *height = fb_get_height(fb);
  *error  = 0;
}

void FBGL_fill(void *fb, uint32_t color, int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (fb == NULL)
  {
    *error = EINVAL;
    ERRORMSG("fb argument is NULL", *error, __LINE__ - 3);
    return;
  }

  fbgl_set_bg(fb, color);
  *error = 0;
}

void FBGL_pixel(void *fb, uint32_t x, uint32_t y, uint32_t color,
  int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (fb == NULL)
  {
    *error = EINVAL;
    ERRORMSG("fb argument is NULL", *error, __LINE__ - 3);
    return;
  }

  if (x >= ((fbgl_t* )fb)->width)
  {
    *error = EINVAL;
    ERRORMSG("x argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (y >= ((fbgl_t* )fb)->height)
  {
    *error = EINVAL;
    ERRORMSG("y argument is out of range", *error, __LINE__ - 3);
    return;
  }

  fbgl_put_pixel(x, y, color, fb);
  *error = 0;
}

void FBGL_line(void *fb, uint32_t x1, uint32_t y1, uint32_t x2,
  uint32_t y2, uint32_t color, int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (fb == NULL)
  {
    *error = EINVAL;
    ERRORMSG("fb argument is NULL", *error, __LINE__ - 3);
    return;
  }

  if (x1 >= ((fbgl_t* )fb)->width)
  {
    *error = EINVAL;
    ERRORMSG("x1 argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (y1 >= ((fbgl_t* )fb)->height)
  {
    *error = EINVAL;
    ERRORMSG("y1 argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (x2 >= ((fbgl_t* )fb)->width)
  {
    *error = EINVAL;
    ERRORMSG("x2 argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (y2 >= ((fbgl_t* )fb)->height)
  {
    *error = EINVAL;
    ERRORMSG("y2 argument is out of range", *error, __LINE__ - 3);
    return;
  }

  const fbgl_point_t start = { x1, y1 };
  const fbgl_point_t end   = { x2, y2 };

  fbgl_draw_line(start, end, color, fb);
  *error = 0;
}

void FBGL_rectangle(void *fb, uint32_t x1, uint32_t y1, uint32_t x2,
  uint32_t y2, uint32_t color, uint32_t filled, int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (fb == NULL)
  {
    *error = EINVAL;
    ERRORMSG("fb argument is NULL", *error, __LINE__ - 3);
    return;
  }

  if (x1 >= ((fbgl_t* )fb)->width)
  {
    *error = EINVAL;
    ERRORMSG("x1 argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (y1 >= ((fbgl_t* )fb)->height)
  {
    *error = EINVAL;
    ERRORMSG("y1 argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (x2 >= ((fbgl_t* )fb)->width)
  {
    *error = EINVAL;
    ERRORMSG("x2 argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (y2 >= ((fbgl_t* )fb)->height)
  {
    *error = EINVAL;
    ERRORMSG("y2 argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if ((x2 < x1) || (y2 < y1))
  {
    *error = EINVAL;
    ERRORMSG("corners are out of order", *error, __LINE__ - 3);
    return;
  }

  if (filled > 1)
  {
    *error = EINVAL;
    ERRORMSG("filled argument is out of range", *error, __LINE__ - 3);
    return;
  }

  const fbgl_point_t top_left     = { x1, y1 };
  const fbgl_point_t bottom_right = { x2, y2 };

  if (filled)
    fbgl_draw_rectangle_filled(top_left, bottom_right, color, fb);
  else
    fbgl_draw_rectangle_outline(top_left, bottom_right, color, fb);

  *error = 0;
}

void FBGL_circle(void *fb, uint32_t x, uint32_t y, uint32_t r,
  uint32_t color, uint32_t filled, int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (fb == NULL)
  {
    *error = EINVAL;
    ERRORMSG("fb argument is NULL", *error, __LINE__ - 3);
    return;
  }

  if (x >= ((fbgl_t* )fb)->width)
  {
    *error = EINVAL;
    ERRORMSG("x argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (y >= ((fbgl_t* )fb)->height)
  {
    *error = EINVAL;
    ERRORMSG("y argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (((int) x - (int) r < 0) || (x + r >= ((fbgl_t* )fb)->width) ||
      ((int) y - (int) r < 0) || (y + r >= ((fbgl_t* )fb)->height))
  {
    *error = EINVAL;
    ERRORMSG("radius argument is too large to fit screen", *error, __LINE__ - 3);
    return;
  }

  if (filled > 1)
  {
    *error = EINVAL;
    ERRORMSG("filled argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (filled)
    fbgl_draw_circle_filled(x, y, r, color, fb);
  else
    fbgl_draw_circle_outline(x, y, r, color, fb);

  *error = 0;
}

void FBGL_load_texture(const char *filename, void **texture,
  int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (filename == NULL)
  {
    *error = EINVAL;
    ERRORMSG("username argument is NULL", *error, __LINE__ - 3);
    return;
  }

  if (texture == NULL)
  {
    *error = EINVAL;
    ERRORMSG("texture argument is NULL", *error, __LINE__ - 3);
    return;
  }

  *texture = fbgl_load_tga_texture(filename);

  if (*texture == NULL)
  {
    *error = errno;
    ERRORMSG("fgbl_load_tga_texture() failed", *error, __LINE__ - 5);
    return;
  }

  *error = 0;
}

void FBGL_unload_texture(void **texture, int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (texture == NULL)
  {
    *error = EINVAL;
    ERRORMSG("texture argument is NULL", *error, __LINE__ - 3);
    return;
  }

  if (*texture == NULL)
  {
    *error = EINVAL;
    ERRORMSG("*texture argument is NULL", *error, __LINE__ - 3);
    return;
  }

  fbgl_destroy_texture(*texture);
  *texture = NULL;
  *error  = 0;
}

void FBGL_texture(void *fb, void *texture, uint32_t x, uint32_t y,
  int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (fb == NULL)
  {
    *error = EINVAL;
    ERRORMSG("fb argument is NULL", *error, __LINE__ - 3);
    return;
  }

  if (texture == NULL)
  {
    *error = EINVAL;
    ERRORMSG("texture argument is NULL", *error, __LINE__ - 3);
    return;
  }

  fbgl_draw_texture(fb, texture, x, y);
  *error = 0;
}

void FBGL_load_font(const char *filename, void **font, int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (filename == NULL)
  {
    *error = EINVAL;
    ERRORMSG("username argument is NULL", *error, __LINE__ - 3);
    return;
  }

  if (font == NULL)
  {
    *error = EINVAL;
    ERRORMSG("font argument is NULL", *error, __LINE__ - 3);
    return;
  }

  *font = fbgl_load_psf1_font(filename);

  if (*font == NULL)
  {
    *error = errno;
    ERRORMSG("fbgl_load_psf1_font() failed", *error, __LINE__ - 5);
    return;
  }

  *error = 0;
}

void FBGL_unload_font(void **font, int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (font == NULL)
  {
    *error = EINVAL;
    ERRORMSG("font argument is NULL", *error, __LINE__ - 3);
    return;
  }

  if (*font == NULL)
  {
    *error = EINVAL;
    ERRORMSG("*font argument is NULL", *error, __LINE__ - 3);
    return;
  }

  fbgl_destroy_psf1_font(*font);
  *font  = NULL;
  *error = 0;
}

void FBGL_text(void *fb, void *font, const char *text, int32_t x,
  int32_t y, uint32_t color, int32_t *error)
{
  // Validate parameters

  if (fb == NULL)
  {
    *error = EINVAL;
    ERRORMSG("fb argument is NULL", *error, __LINE__ - 3);
    return;
  }

  if (font == NULL)
  {
    *error = EINVAL;
    ERRORMSG("font argument is NULL", *error, __LINE__ - 3);
    return;
  }

  if (text == NULL)
  {
    *error = EINVAL;
    ERRORMSG("text argument is NULL", *error, __LINE__ - 3);
    return;
  }

  fbgl_render_psf1_text(fb, font, text, x, y, color);
  *error = 0;
}

#include "fbgldefaultfont.inc"
