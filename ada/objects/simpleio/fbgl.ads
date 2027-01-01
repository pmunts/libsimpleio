-- Framebuffer services using FBGL (https://github.com/lvntky/fbgl) Frame
-- Buffer Graphics Library.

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

WITH libFBGL;

PACKAGE FBGL IS

  Error : EXCEPTION;

  TYPE Screen  IS TAGGED PRIVATE;

  TYPE Filling IS (Outline, Filled);

  -- Initialize a framebuffer screen object using compiled in default font

  PROCEDURE Initialize
   (Self     : OUT Screen;
    fbname   : String;
    depth    : Natural := 32);

  -- Initialize a framebuffer screen object loading default font from file

  PROCEDURE Initialize
   (Self     : OUT Screen;
    fbname   : String;
    fontfile : String;
    depth    : Natural := 32);

  -- Get physical screen width

  FUNCTION Width(Self : Screen) RETURN Natural;

  -- Get physical screen height

  FUNCTION Height(Self : Screen) RETURN Natural;

  -- Clear screen

  PROCEDURE Clear(Self : Screen);

  -- Fill screen with a color

  PROCEDURE Fill
   (Self     : Screen;
    color    : libFBGL.color_t);

  -- Draw a dot (e.g. a single pixel)

  PROCEDURE Dot
   (Self     : Screen;
    x        : Natural;
    y        : Natural;
    color    : libFBGL.color_t);

  -- Draw a line

  PROCEDURE Line
   (Self     : Screen;
    x1       : Natural;
    y1       : Natural;
    x2       : Natural;
    y2       : Natural;
    color    : libFBGL.color_t);

  -- Draw a rectangle

  PROCEDURE Rectangle
   (Self     : Screen;
    x1       : Natural; -- Top left corner
    y1       : Natural; -- Top left corner
    x2       : Natural; -- Bottom right corner
    y2       : Natural; -- Bottom right corner
    color    : libFBGL.color_t;
    fill     : Filling := Outline);

  -- Draw a circle

  PROCEDURE Circle
   (Self     : Screen;
    x        : Natural; -- Center of the circle
    y        : Natural; -- Center of the circle
    r        : Natural; -- Radius of the circle
    color    : libFBGL.color_t;
    fill     : Filling := Outline);

  -- Load a texture image file (.tga) into memory

  PROCEDURE LoadTexture
   (Self     : Screen;
    filename : String;
    texture  : OUT libFBGL.tga_handle_t);

  -- Unload texture image from memory

  PROCEDURE UnloadTexture
   (Self     : Screen;
    texture  : IN OUT LibFBGL.tga_handle_t);

  -- Draw texture image from memory

  PROCEDURE Texture
   (Self     : Screen;
    texture  : libFBGL.tga_handle_t;
    x        : Natural;  -- Top left corner
    y        : Natural); -- Top left corner

  -- Draw texture image from a .tga file

  PROCEDURE Texture
   (Self     : Screen;
    filename : String;
    x        : Natural;  -- Top left corner
    y        : Natural); -- Top left corner

  -- Write text to screen using default font

  PROCEDURE Put
   (Self     : Screen;
    x        : Natural;
    y        : Natural;
    color    : libFBGL.color_t;
    text     : String);

  -- Write text to screen using explicit font

  PROCEDURE Put
   (Self     : Screen;
    x        : Natural;
    y        : Natural;
    color    : libFBGL.color_t;
    font     : libFBGL.font_handle_t;
    text     : String);

PRIVATE

  TYPE Screen IS TAGGED RECORD
    myfb     : libFBGL.fb_handle_t;
    myfont   : libFBGL.font_handle_t;
    mydepth  : Natural;
    mywidth  : Natural;
    myheight : Natural;
  END RECORD;

END FBGL;
