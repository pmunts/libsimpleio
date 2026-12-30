-- FBGL (https://github.com/lvntky/fbgl) Frame Buffer Graphics Library test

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

WITH Ada.Text_IO; USE Ada.Text_IO;

WITH libFBGL;
WITH FBGL;

PROCEDURE test_fbgl IS

  screen  : FBGL.Screen;
  texture : libFBGL.tga_handle_t;

BEGIN
  New_Line;
  Put_Line("Frame Buffer Graphics Library Test");
  New_Line;

  screen.Initialize("/dev/fb0", "/usr/share/consolefonts/defaultfont.psf");

  Put_Line("Screen width: " & screen.Width'Image);
  Put_Line("Screen height:" & screen.Height'Image);
  DELAY 1.0;

  screen.Clear;
  screen.Fill(16#FFFF0000#);
  DELAY 1.0;
  screen.Fill(16#FF00FF00#);
  DELAY 1.0;
  screen.Fill(16#FF0000FF#);
  DELAY 1.0;
  screen.Clear;

  screen.Dot(10, 10, 16#FFFF0000#);
  screen.Dot(20, 20, 16#FF00FF00#);
  screen.Dot(30, 30, 16#FF0000FF#);
  DELAY 2.0;
  screen.Clear;

  screen.Line(0, 0, screen.Width-1, screen.Height-1, 16#FF0000FF#);
  screen.Line(screen.Width-1, 0, 0, screen.Height-1, 16#FF00FF00#);
  DELAY 2.0;
  screen.Clear;
  
  screen.Rectangle(10, 10, screen.Width-11, screen.Height-11, 16#FFFF0000#);
  screen.Rectangle(20, 20, screen.Width-21, screen.Height-21, 16#FF00FF00#);
  screen.Rectangle(30, 30, screen.Width-31, screen.Height-31, 16#FF0000FF#, FBGL.Filled);
  screen.Circle(screen.Width/2, screen.Height/2, 200, 16#FFFFFFFF#);
  screen.Put(screen.Width/2, screen.Height/2, 16#FFFFFFFF#, "Hello, World!");
  DELAY 2.0;
  screen.Clear;

  screen.Texture("wallpaper.tga", 0, 0);
  DELAY 2.0;
  screen.Clear;
  DELAY 1.0;
  screen.LoadTexture("wallpaper.tga", texture);
  screen.Texture(texture, 100, 100);
  screen.UnloadTexture(texture);
  DELAY 2.0;
  screen.Clear;
END test_fbgl;
