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

PACKAGE BODY FBGL IS

  -- Initialize a framebuffer screen object

  PROCEDURE Initialize(Self : IN OUT Screen; fbname : String) IS

    error  : Integer;

  BEGIN
    IF Self /= Destroyed THEN
      RAISE FBGL.Error WITH "Self is not Destroyed";
    END IF;

    libFBGL.Initialize(fbname & ASCII.NUL, Self.myhandle, error);

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGL.Initialize failed, " &
        errno.strerror(error);
    END IF;

    libFBGL.Dimensions(Self.myhandle, Self.mywidth, Self.myheight, error);

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGL.Dimensions failed, " &
        errno.strerror(error);
    END IF;
  END Initialize;

  -- Destroy a framebuffer screen object

  PROCEDURE Destroy(Self : IN OUT Screen) IS

    error : Integer;

  BEGIN
    libFBGL.Destroy(Self.myhandle, error);

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGL.Destroy failed, " &
        errno.strerror(error);
    END IF;

    Self := Destroyed;
  END Destroy;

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

  -- Fill screen with a color

  PROCEDURE Fill(Self : Screen; color : libFBGL.fb_color_t) IS

    error : Integer;

  BEGIN
    libFBGL.Fill(Self.myhandle, color, error);

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGL.Fill failed, " &
        errno.strerror(error);
    END IF;
  END Fill;

  -- Draw a dot (e.g. a single pixel)

  PROCEDURE Dot
   (Self  : Screen;
    x     : Natural;
    y     : Natural;
    color : libFBGL.fb_color_t) IS

    error : Integer;

  BEGIN
    libFBGL.Dot(Self.myhandle, x, y, color, error);

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGL.Dot failed, " &
        errno.strerror(error);
    END IF;
  END Dot;

  -- Draw a line

  PROCEDURE Line
   (Self  : Screen;
    x1    : Natural;
    y1    : Natural;
    x2    : Natural;
    y2    : Natural;
    color : libFBGL.fb_color_t) IS

    error : Integer;

  BEGIN
    libFBGL.Line(Self.myhandle, x1, y1, x2, y2, color, error);

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGL.Line failed, " &
        errno.strerror(error);
    END IF;
  END Line;

  -- Draw a rectangle

  PROCEDURE Rectangle
   (Self  : Screen;
    x1    : Natural; -- Top left
    y1    : Natural; -- Top left
    x2    : Natural; -- Bottom right
    y2    : Natural; -- Bottom right
    color : libFBGL.fb_color_t;
    fill  : Filling := Outline) IS

    error : Integer;

  BEGIN
    libFBGL.Rectangle(Self.myhandle, x1, y1, x2, y2, color,
      Filling'Pos(fill), error);

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGL.Line failed, " &
        errno.strerror(error);
    END IF;
  END Rectangle;

  -- Draw a circle

  PROCEDURE Circle
   (Self  : Screen;
    x     : Natural; -- Center of the circle
    y     : Natural; -- Center of the circle
    r     : Natural; -- Radius of the circle
    color : libFBGL.fb_color_t;
    fill  : Filling := Outline) IS

    error : Integer;

  BEGIN
    libFBGL.Circle(Self.myhandle, x, y, r, color, Filling'Pos(fill), error);

    IF error /= 0 THEN
      RAISE FBGL.Error WITH "libFBGL.Circle failed, " &
        errno.strerror(error);
    END IF;
  END Circle;

END FBGL;
