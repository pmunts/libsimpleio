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

#include "fbgl.inc"
#include "macros.inc"

#include "libfbgl.h"

void FBGL_initialize(const char *fbname, void **handle, int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (fbname == NULL)
  {
    *error = EINVAL;
    ERRORMSG("username argument is NULL", *error, __LINE__ - 3);
    return;
  }

  if (handle == NULL)
  {
    *error = EINVAL;
    ERRORMSG("handle argument is NULL", *error, __LINE__ - 3);
    return;
  }

  *handle = malloc(sizeof(fbgl_t));

  if (*handle == NULL)
  {
    *error = errno;
    ERRORMSG("malloc() failed", *error, __LINE__ - 5);
    return;
  }

  if (fbgl_init(fbname, *handle))
  {
    *error = errno;
    ERRORMSG("fbgl_init() failed", *error, __LINE__ - 3);
    return;
  }

  *error = 0;
}

void FBGL_destroy(void **handle, int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (handle == NULL)
  {
    *error = EINVAL;
    ERRORMSG("handle argument is NULL", *error, __LINE__ - 3);
    return;
  }

  if (*handle == NULL)
  {
    *error = EINVAL;
    ERRORMSG("*handle argument is NULL", *error, __LINE__ - 3);
    return;
  }

  fbgl_destroy(*handle);
  free(*handle);
  *handle = NULL;
  *error  = 0;
}

void FBGL_dimensions(void *handle, uint32_t *width, uint32_t *height,
  int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (handle == NULL)
  {
    *error = EINVAL;
    ERRORMSG("handle argument is NULL", *error, __LINE__ - 3);
    return;
  }

  *width  = fb_get_width(handle);
  *height = fb_get_height(handle);
  *error  = 0;
}

void FBGL_fill(void *handle, uint32_t color, int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (handle == NULL)
  {
    *error = EINVAL;
    ERRORMSG("handle argument is NULL", *error, __LINE__ - 3);
    return;
  }

  fbgl_set_bg(handle, color);
  *error = 0;
}

void FBGL_pixel(void *handle, uint32_t x, uint32_t y, uint32_t color,
  int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (handle == NULL)
  {
    *error = EINVAL;
    ERRORMSG("handle argument is NULL", *error, __LINE__ - 3);
    return;
  }

  fbgl_t *fb = handle;

  if (x >= fb->width)
  {
    *error = EINVAL;
    ERRORMSG("x argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (y >= fb->height)
  {
    *error = EINVAL;
    ERRORMSG("y argument is out of range", *error, __LINE__ - 3);
    return;
  }

  fbgl_put_pixel(x, y, color, handle);
  *error = 0;
}

void FBGL_line(void *handle, uint32_t x1, uint32_t y1, uint32_t x2,
  uint32_t y2, uint32_t color, int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (handle == NULL)
  {
    *error = EINVAL;
    ERRORMSG("handle argument is NULL", *error, __LINE__ - 3);
    return;
  }

  fbgl_t *fb = handle;

  if (x1 >= fb->width)
  {
    *error = EINVAL;
    ERRORMSG("x1 argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (y1 >= fb->height)
  {
    *error = EINVAL;
    ERRORMSG("y1 argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (x2 >= fb->width)
  {
    *error = EINVAL;
    ERRORMSG("x2 argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (y2 >= fb->height)
  {
    *error = EINVAL;
    ERRORMSG("y2 argument is out of range", *error, __LINE__ - 3);
    return;
  }

  const fbgl_point_t start = { x1, y1 };
  const fbgl_point_t end   = { x2, y2 };

  fbgl_draw_line(start, end, color, handle);
  *error = 0;
}

void FBGL_rectangle(void *handle, uint32_t x1, uint32_t y1, uint32_t x2,
  uint32_t y2, uint32_t color, uint32_t filled, int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (handle == NULL)
  {
    *error = EINVAL;
    ERRORMSG("handle argument is NULL", *error, __LINE__ - 3);
    return;
  }

  fbgl_t *fb = handle;

  if (x1 >= fb->width)
  {
    *error = EINVAL;
    ERRORMSG("x1 argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (y1 >= fb->height)
  {
    *error = EINVAL;
    ERRORMSG("y1 argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (x2 >= fb->width)
  {
    *error = EINVAL;
    ERRORMSG("x2 argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (y2 >= fb->height)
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
    fbgl_draw_rectangle_filled(top_left, bottom_right, color, handle);
  else
    fbgl_draw_rectangle_outline(top_left, bottom_right, color, handle);

  *error = 0;
}

void FBGL_circle(void *handle, uint32_t x, uint32_t y, uint32_t r,
  uint32_t color, uint32_t filled, int32_t *error)
{
  assert(error != NULL);

  // Validate parameters

  if (handle == NULL)
  {
    *error = EINVAL;
    ERRORMSG("handle argument is NULL", *error, __LINE__ - 3);
    return;
  }

  fbgl_t *fb = handle;

  if (x >= fb->width)
  {
    *error = EINVAL;
    ERRORMSG("x argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (y >= fb->height)
  {
    *error = EINVAL;
    ERRORMSG("y argument is out of range", *error, __LINE__ - 3);
    return;
  }

  if (((int) x - (int) r < 0) || (x + r >= fb->width) ||
      ((int) y - (int) r < 0) || (y + r >= fb->height))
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
    fbgl_draw_circle_filled(x, y, r, color, handle);
  else
    fbgl_draw_circle_outline(x, y, r, color, handle);

  *error = 0;
}

