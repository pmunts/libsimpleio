-- Raspberry Pi LPC1114 I/O Processor Expansion Board
-- LEGO® Power Functions Remote Control services

-- Copyright (C)2013-2026, Philip Munts, President, Munts AM Corp.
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

WITH Interfaces.C;

WITH GPIO;
WITH Discrete_To_Unsigned;
WITH libspiagent;
WITH LPC1114IOP.GPIO;

USE TYPE Interfaces.C.int;
USE TYPE Interfaces.C.unsigned;

PACKAGE BODY LPC1114IOP.LEGORC IS

  -- Type transfer functions

  FUNCTION To_Unsigned IS NEW Discrete_To_Unsigned(Boolean);
  FUNCTION To_Unsigned IS NEW Discrete_To_Unsigned(lpc11xx.pin_id_t);
  FUNCTION To_Unsigned IS NEW Discrete_To_Unsigned(Standard.GPIO.Direction);
  FUNCTION To_Unsigned IS NEW Discrete_To_Unsigned(Standard.LEGORC.Channel);
  FUNCTION To_Unsigned IS NEW Discrete_To_Unsigned(Standard.LEGORC.Command);
  FUNCTION To_Unsigned IS NEW Discrete_To_Unsigned(Standard.LEGORC.Direction);
  FUNCTION To_Unsigned IS NEW Discrete_To_Unsigned(Standard.LEGORC.Data);

  -- LEGO® Power Functions Remote Control IRED output object constructor

  FUNCTION Create(pin : lpc11xx.pin_id_t) RETURN Standard.LEGORC.Output IS

    self : OutputClass;

  BEGIN
    self.Initialize(pin);
    RETURN NEW OutputClass'(mypin => pin);
  END Create;

  -- LEGO® Power Functions Remote Control IRED output object initializer

  PROCEDURE Initialize(self : OUT OutputClass; pin : lpc11xx.pin_id_t) IS

    error : Interfaces.C.int;

  BEGIN
    IF NOT LPC1114IOP.GPIO.IsGPIO(pin) THEN
      RAISE LPC1114IOP.Error WITH "Invalid pin for IRED driver output";
    END IF;

    libspiagent.spiagent_gpio_configure(To_Unsigned(pin),
      To_Unsigned(Standard.GPIO.Output), To_Unsigned(False), error);

    IF error /= 0 THEN
      RAISE LPC1114IOP.Error WITH "spiagent_gpio_configure() failed, error" &
        error'Image;
    END IF;

    self.mypin := pin;
  END Initialize;

  -- LEGO® Power Functions Remote Control IRED output method

  PROCEDURE Put
   (self : OutputClass;
    chan : Standard.LEGORC.Channel;
    cmd  : Standard.LEGORC.Command;
    dat  : Standard.LEGORC.Data;
    dir  : Standard.LEGORC.Direction) IS

    error : Interfaces.C.int;

  BEGIN
    libspiagent.spiagent_legorc_put(To_Unsigned(self.mypin),
      To_Unsigned(chan), To_Unsigned(cmd), To_Unsigned(dir),
      To_Unsigned(dat), error);

    IF error /= 0 THEN
      RAISE LPC1114IOP.Error WITH "spiagent_legorc_put() failed, error" &
        error'Image;
    END IF;
  END Put;

END LPC1114IOP.LEGORC;
