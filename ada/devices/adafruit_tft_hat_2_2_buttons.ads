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

-- 17	ip pu
-- 22	ip pu
-- 23	ip pu
-- 27	ip pu

PACKAGE Adafruit_TFT_HAT_2_2_Buttons IS

  Error : EXCEPTION;

  TYPE ButtonEvents IS
   (Button17Press,
    Button17Release,
    Button22Press,
    Button22Release,
    Button23Press,
    Button23Release,
    Button27Press,
    Button27Release,
    NothingHappened);

  -- Return button event

  FUNCTION Get RETURN ButtonEvents;

  -- Shut down the background task

  PROCEDURE Shutdown;

END Adafruit_TFT_HAT_2_2_Buttons;
