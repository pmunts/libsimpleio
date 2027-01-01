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

-- With a Raspberry Pi board running MuntsOS Embedded Linux, you must append
-- the following to /etc/pinmux.conf to enable pull-up resistors on the four
-- button inputs:
--
-- 17	ip pu
-- 22	ip pu
-- 23	ip pu
-- 27	ip pu
--
-- And you must append the following to /boot/config.txt to enable configure
-- the display as /dev/fb0:
--
-- dtoverlay=pitft22,rotate=270,speed=64000000,fps=30

WITH Ada.Text_IO; USE Ada.Text_IO;

WITH Adafruit_TFT_HAT_2_2_Buttons; USE Adafruit_TFT_HAT_2_2_Buttons;
WITH FBGL;

PROCEDURE test_adafruit_tft_hat_2_2 IS

  screen : FBGL.Screen;

BEGIN
  New_Line;
  Put_Line("Adafruit PiTFT aka TFT HAT 2.2"" Test");
  New_Line;

  screen.Initialize("/dev/fb1", 16);

  Put_Line("Screen width: " & screen.Width'Image);
  Put_Line("Screen height:" & screen.Height'Image);

  screen.Clear;
  screen.Fill(16#FF00FF00#);
  screen.Rectangle(10, 10, screen.Width-11, screen.Height-31, 16#FFFF0000#);
  screen.Rectangle(20, 20, screen.Width-21, screen.Height-41, 16#FF000000#);
  screen.Rectangle(30, 30, screen.Width-31, screen.Height-51, 16#FF0000FF#, FBGL.Filled);
  screen.Circle(screen.Width/2, screen.Height/2 - 10, 70, 16#FFFFFFFF#);
  screen.Put(screen.Width/2 - 48, screen.Height/2 - 20, 16#FFFFFFFF#, "Hello, World!");
  screen.Put(8, screen.Height - 18, 16#FF000000#, "RED       GREEN       BLUE       EXIT");

  LOOP
    CASE Adafruit_TFT_HAT_2_2_Buttons.Get IS
      WHEN Button17Press =>
        screen.Fill(16#FFFF0000#);
        screen.Put(8, screen.Height - 18, 16#FF000000#, "RED       GREEN       BLUE       EXIT");

      WHEN Button22Press =>
        screen.Fill(16#FF00FF00#);
        screen.Put(8, screen.Height - 18, 16#FF000000#, "RED       GREEN       BLUE       EXIT");

      WHEN Button23Press =>
        screen.Fill(16#FF0000FF#);
        screen.Put(8, screen.Height - 18, 16#FF000000#, "RED       GREEN       BLUE       EXIT");

      WHEN Button27Press =>
        Shutdown;
        screen.Clear;
        EXIT;      

      WHEN OTHERS =>
        NULL;
    END CASE;
  END LOOP;
END test_adafruit_tft_hat_2_2;
