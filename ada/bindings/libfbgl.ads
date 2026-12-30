-- Thin binding to FBGL (https://github.com/lvntky/fbgl) Frame Buffer Graphics
-- Library wrapper subprograms

-- Copyright (C)2026, Philip Munts dba Munts Technologies.
--
-- Redistribution and use in source and binary forms, with or without
-- modification, are permitted provided that the following conditions are met:
--
-- * Redistributions of source code must retain the above copyright notice,
--   this list of conditions and the following disclaimer.
--
-- THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
-- AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
-- IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
-- ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE
-- LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
-- CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
-- SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
-- INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
-- CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
-- ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
-- POSSIBILITY OF SUCH DAMAGE.

-- Note: String arguments MUST be terminated by ASCII.NUL.

PRIVATE WITH System;

PACKAGE libFBGL IS
  PRAGMA Link_With("-lsimpleio");

  TYPE fb_handle_t   IS PRIVATE;
  TYPE font_handle_t IS PRIVATE;
  TYPE tga_handle_t  IS PRIVATE;
  TYPE fb_color_t    IS MOD 2**32;

  PROCEDURE Initialize
   (fbname   : String;
    fb       : OUT fb_handle_t;
    error    : OUT Integer);

  PRAGMA Import(C, Initialize, "FBGL_initialize");

  PROCEDURE Destroy
   (fb       : IN OUT fb_handle_t;
    error    : OUT Integer);

  PRAGMA Import(C, Destroy, "FBGL_destroy");

  PROCEDURE Dimensions
   (fb       : fb_handle_t;
    width    : OUT Natural;
    height   : OUT Natural;
    error    : OUT Integer);

  PRAGMA Import(C, Dimensions, "FBGL_dimensions");

  PROCEDURE Fill
   (fb       : fb_handle_t;
    color    : fb_color_t;
    error    : OUT Integer);

  PRAGMA Import(C, Fill, "FBGL_fill");

  PROCEDURE Dot
   (fb       : fb_handle_t;
    x        : Natural;
    y        : Natural;
    color    : fb_color_t;
    error    : OUT Integer);

  PRAGMA Import(C, Dot, "FBGL_pixel");

  PROCEDURE Line
   (fb       : fb_handle_t;
    x1       : Natural;
    y1       : Natural;
    x2       : Natural;
    y2       : Natural;
    color    : fb_color_t;
    error    : OUT Integer);

  PRAGMA Import(C, Line, "FBGL_line");

  PROCEDURE Rectangle
   (fb       : fb_handle_t;
    x1       : Natural; -- Top left
    y1       : Natural; -- Top left
    x2       : Natural; -- Bottom right
    y2       : Natural; -- Bottom right
    color    : fb_color_t;
    filled   : Natural;
    error    : OUT Integer);

  PRAGMA Import(C, Rectangle, "FBGL_rectangle");

  PROCEDURE Circle
   (fb       : fb_handle_t;
    x        : Natural; -- Center of the circle
    y        : Natural; -- Center of the circle
    r        : Natural; -- Radius of the circle
    color    : fb_color_t;
    filled   : Natural;
    error    : OUT Integer);

  PRAGMA Import(C, Circle, "FBGL_circle");

  PROCEDURE Texture_Load
   (filename : String;
    texture  : OUT tga_handle_t;
    error    : OUT Integer);

  PRAGMA Import(C, Texture_Load, "FBGL_load_texture");

  PROCEDURE Texture_Unload
   (texture  : IN OUT tga_handle_t;
    error    : OUT Integer);

  PRAGMA Import(C, Texture_Unload, "FBGL_unload_texture");

  PROCEDURE Texture
   (fb       : fb_handle_t;
    texture  : tga_handle_t;
    x        : Natural; -- Top left corner
    y        : Natural; -- Top left corner
    error    : OUT Integer);

  PRAGMA Import(C, Texture, "FBGL_texture");

  PROCEDURE Font_Load
   (filename : String;
    font     : OUT font_handle_t;
    error    : OUT Integer);

  PRAGMA Import(C, Font_Load, "FBGL_load_font");

  PROCEDURE Font_Unload
   (font     : IN OUT font_handle_t;
    error    : OUT Integer);

  PRAGMA Import(C, Font_Unload, "FBGL_unload_font");

  PROCEDURE Text
   (fb       : fb_handle_t;
    font     : font_handle_t;
    text     : String;
    x        : Natural;
    y        : Natural;
    color    : fb_color_t;
    error    : OUT Integer);

  PRAGMA Import(C, Text, "FBGL_text");

  DefaultFont : CONSTANT font_handle_t;

  PRAGMA Import(C, DefaultFont, "FBGL_default_font");

PRIVATE

  TYPE fb_handle_t   IS NEW System.Address;
  TYPE font_handle_t IS NEW System.Address;
  TYPE tga_handle_t  IS NEW System.Address;

END libFBGL;
