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

WITH errno;
WITH libFBGL.Pixel16;
WITH libFBGL.Pixel32;

PACKAGE BODY FBGL IS

  -- Initialize a framebuffer screen object using compiled in default font

  PROCEDURE Initialize
   (Self     : OUT Screen;
    fbname   : String;
    depth    : Natural := 32) IS

    error  : Integer;

  BEGIN
    CASE depth IS
      WHEN 16 =>
        libFBGL.Pixel16.Initialize(fbname & ASCII.NUL, Self.myfb, error);

      WHEN 32 =>
        libFBGL.Pixel32.Initialize(fbname & ASCII.NUL, Self.myfb, error);

      WHEN OTHERS =>
        RAISE FBGL.Error WITH "Unimplemented pixel depth";
    END CASE;

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGLxx.Initialize failed, " &
        errno.strerror(error);
    END IF;

    CASE depth IS
      WHEN 16 =>
        libFBGL.Pixel16.Dimensions(Self.myfb, Self.mywidth, Self.myheight, error);

      WHEN 32 =>
        libFBGL.Pixel32.Dimensions(Self.myfb, Self.mywidth, Self.myheight, error);

      WHEN OTHERS =>
        RAISE FBGL.Error WITH "Unimplemented pixel depth";
    END CASE;

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGLxx.Dimensions failed, " &
        errno.strerror(error);
    END IF;

    CASE depth IS
      WHEN 16 =>
        Self.myfont := libFBGL.Pixel16.DefaultFont;

      WHEN 32 =>
        Self.myfont := libFBGL.Pixel32.DefaultFont;

      WHEN OTHERS =>
        RAISE FBGL.Error WITH "Unimplemented pixel depth";
    END CASE;

    Self.mydepth := depth;
  END Initialize;

  -- Initialize a framebuffer screen object loading default font from file

  PROCEDURE Initialize
   (Self     : OUT Screen;
    fbname   : String;
    fontfile : String;
    depth    : Natural := 32) IS

    error  : Integer;

  BEGIN
    Self.Initialize(fbname, depth);

    CASE Self.mydepth IS
      WHEN 16 =>
        libFBGL.Pixel16.Font_Load(fontfile & ASCII.NUL, Self.myfont, error);

      WHEN 32 =>
        libFBGL.Pixel32.Font_Load(fontfile & ASCII.NUL, Self.myfont, error);

      WHEN OTHERS =>
        RAISE FBGL.Error WITH "Unimplemented pixel depth";
    END CASE;

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGLxx.Font_Load failed, " &
        errno.strerror(error);
    END IF;
  END Initialize;

  -- Get physical screen width

  FUNCTION Width(Self : Screen) RETURN Natural  IS

  BEGIN
    RETURN Self.mywidth;
  END;

  -- Get physical screen height

  FUNCTION Height(Self : Screen) RETURN Natural IS

  BEGIN
    RETURN Self.myheight;
  END Height;

  -- Clear screen

  PROCEDURE Clear(Self : Screen) IS

  BEGIN
    Self.Fill(16#00000000#);
  END Clear;

  -- Fill screen with a color

  PROCEDURE Fill
   (Self     : Screen;
    color    : libFBGL.color_t) IS

    error : Integer;

  BEGIN
    CASE Self.mydepth IS
      WHEN 16 =>
        libFBGL.Pixel16.Fill(Self.myfb, color, error);

      WHEN 32 =>
        libFBGL.Pixel32.Fill(Self.myfb, color, error);

      WHEN OTHERS =>
        RAISE FBGL.Error WITH "Unimplemented pixel depth";
    END CASE;
    
    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGLxx.Fill failed, " &
        errno.strerror(error);
    END IF;
  END Fill;

  -- Draw a dot (e.g. a single pixel)

  PROCEDURE Dot
   (Self     : Screen;
    x        : Natural;
    y        : Natural;
    color    : libFBGL.color_t) IS

    error : Integer;

  BEGIN
    CASE Self.mydepth IS
      WHEN 16 =>
        libFBGL.Pixel16.Dot(Self.myfb, x, y, color, error);

      WHEN 32 =>
        libFBGL.Pixel32.Dot(Self.myfb, x, y, color, error);

      WHEN OTHERS =>
        RAISE FBGL.Error WITH "Unimplemented pixel depth";
    END CASE;

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGLxx.Dot failed, " &
        errno.strerror(error);
    END IF;
  END Dot;

  -- Draw a line

  PROCEDURE Line
   (Self     : Screen;
    x1       : Natural;
    y1       : Natural;
    x2       : Natural;
    y2       : Natural;
    color    : libFBGL.color_t) IS

    error : Integer;

  BEGIN
    CASE Self.mydepth IS
      WHEN 16 =>
        libFBGL.Pixel16.Line(Self.myfb, x1, y1, x2, y2, color, error);

      WHEN 32 =>
        libFBGL.Pixel32.Line(Self.myfb, x1, y1, x2, y2, color, error);

      WHEN OTHERS =>
        RAISE FBGL.Error WITH "Unimplemented pixel depth";
    END CASE;

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGLxx.Line failed, " &
        errno.strerror(error);
    END IF;
  END Line;

  -- Draw a rectangle

  PROCEDURE Rectangle
   (Self     : Screen;
    x1       : Natural; -- Top left corner
    y1       : Natural; -- Top left corner
    x2       : Natural; -- Bottom right corner
    y2       : Natural; -- Bottom right corner
    color    : libFBGL.color_t;
    fill     : Filling := Outline) IS

    error : Integer;

  BEGIN
    CASE Self.mydepth IS
      WHEN 16 =>
        libFBGL.Pixel16.Rectangle(Self.myfb, x1, y1, x2, y2, color,
          Filling'Pos(fill), error);

      WHEN 32 =>
        libFBGL.Pixel32.Rectangle(Self.myfb, x1, y1, x2, y2, color,
          Filling'Pos(fill), error);

      WHEN OTHERS =>
        RAISE FBGL.Error WITH "Unimplemented pixel depth";
    END CASE;

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGLxx.Line failed, " &
        errno.strerror(error);
    END IF;
  END Rectangle;

  -- Draw a circle

  PROCEDURE Circle
   (Self     : Screen;
    x        : Natural; -- Center of the circle
    y        : Natural; -- Center of the circle
    r        : Natural; -- Radius of the circle
    color    : libFBGL.color_t;
    fill     : Filling := Outline) IS

    error : Integer;

  BEGIN
    CASE Self.mydepth IS
      WHEN 16 =>
        libFBGL.Pixel16.Circle(Self.myfb, x, y, r, color, Filling'Pos(fill), error);

      WHEN 32 =>
        libFBGL.Pixel32.Circle(Self.myfb, x, y, r, color, Filling'Pos(fill), error);

      WHEN OTHERS =>
        RAISE FBGL.Error WITH "Unimplemented pixel depth";
    END CASE;

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGLxx.Circle failed, " &
        errno.strerror(error);
    END IF;
  END Circle;

  -- Load texture image file (.tga) into memory

  PROCEDURE LoadTexture
   (Self     : Screen;
    filename : String;
    texture  : OUT libFBGL.tga_handle_t) IS

    error : Integer;

  BEGIN
    CASE Self.mydepth IS
      WHEN 16 =>
        libFBGL.Pixel16.Texture_Load(filename & ASCII.NUL, texture, error);

      WHEN 32 =>
        libFBGL.Pixel32.Texture_Load(filename & ASCII.NUL, texture, error);

      WHEN OTHERS =>
        RAISE FBGL.Error WITH "Unimplemented pixel depth";
    END CASE;

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGLxx.Texture_Load failed, " &
        errno.strerror(error);
    END IF;
  END LoadTexture;

  -- Unload texture image from memory

  PROCEDURE UnloadTexture
   (Self     : Screen;
    texture  : IN OUT LibFBGL.tga_handle_t) IS

    error : Integer;

  BEGIN
    CASE Self.mydepth IS
      WHEN 16 =>
        libFBGL.Pixel16.Texture_Unload(texture, error);

      WHEN 32 =>
        libFBGL.Pixel32.Texture_Unload(texture, error);

      WHEN OTHERS =>
        RAISE FBGL.Error WITH "Unimplemented pixel depth";
    END CASE;

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGLxx.Texture_Unload failed, " &
        errno.strerror(error);
    END IF;
  END UnloadTexture;

  -- Draw texture image from memory

  PROCEDURE Texture
   (Self     : Screen;
    texture  : libFBGL.tga_handle_t;
    x        : Natural;    -- Top left corner
    y        : Natural) IS -- Top left corner

    error : Integer;

  BEGIN
    CASE Self.mydepth IS
      WHEN 16 =>
        libFBGL.Pixel16.Texture(Self.myfb, texture, x, y, error);

      WHEN 32 =>
        libFBGL.Pixel32.Texture(Self.myfb, texture, x, y, error);

      WHEN OTHERS =>
        RAISE FBGL.Error WITH "Unimplemented pixel depth";
    END CASE;

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGLxx.Texture failed, " &
        errno.strerror(error);
    END IF;
  END Texture;

  -- Draw texture image from a .tga file

  PROCEDURE Texture
   (Self     : Screen;
    filename : String;
    x        : Natural;    -- Top left corner
    y        : Natural) IS -- Top left corner

    texture : libFBGL.tga_handle_t;
    error   : Integer;

  BEGIN
    CASE Self.mydepth IS
      WHEN 16 =>
        libFBGL.Pixel16.Texture_Load(filename & ASCII.NUL, texture, error);

      WHEN 32 =>
        libFBGL.Pixel32.Texture_Load(filename & ASCII.NUL, texture, error);

      WHEN OTHERS =>
        RAISE FBGL.Error WITH "Unimplemented pixel depth";
    END CASE;

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGLxx.Texture_Load failed, " &
        errno.strerror(error);
    END IF;

    CASE Self.mydepth IS
      WHEN 16 =>
        libFBGL.Pixel16.Texture(Self.myfb, texture, x, y, error);

      WHEN 32 =>
        libFBGL.Pixel32.Texture(Self.myfb, texture, x, y, error);

      WHEN OTHERS =>
        RAISE FBGL.Error WITH "Unimplemented pixel depth";
    END CASE;

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGLxx.Texture failed, " &
        errno.strerror(error);
    END IF;

    CASE Self.mydepth IS
      WHEN 16 =>
        libFBGL.Pixel16.Texture_Unload(texture, error);

      WHEN 32 =>
        libFBGL.Pixel32.Texture_Unload(texture, error);

      WHEN OTHERS =>
        RAISE FBGL.Error WITH "Unimplemented pixel depth";
    END CASE;

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGLxx.Texture_Unload failed, " &
        errno.strerror(error);
    END IF;
  END Texture;

  -- Write text to screen using default font

  PROCEDURE Put
   (Self     : Screen;
    x        : Natural;
    y        : Natural;
    color    : libFBGL.color_t;
    text     : String) IS

  BEGIN
    Self.Put(x, y, color, Self.myfont, text);
  END Put;

  -- Write text to screen using explicit font

  PROCEDURE Put
   (Self     : Screen;
    x        : Natural;
    y        : Natural;
    color    : libFBGL.color_t;
    font     : libFBGL.font_handle_t;
    text     : String) IS

    error : Integer;

  BEGIN
    CASE Self.mydepth IS
      WHEN 16 =>
        libFBGL.Pixel16.Text(Self.myfb, font, text & ASCII.NUL, x, y, color, error);

      WHEN 32 =>
        libFBGL.Pixel32.Text(Self.myfb, font, text & ASCII.NUL, x, y, color, error);

      WHEN OTHERS =>
        RAISE FBGL.Error WITH "Unimplemented pixel depth";
    END CASE;

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGLxx.Text failed, " &
        errno.strerror(error);
    END IF;
  END Put;

END FBGL;
