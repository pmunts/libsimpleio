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

-- https://www.lego.com/themes/power-functions
-- http://storage.technicbricks.com/Media/2010/TBs_20100304_1/LEGO%20Power%20Functions%20RC%20v120.pdf

WITH LEGORC;
WITH lpc11xx;

PACKAGE LPC1114IOP.LEGORC IS

  -- LEGO® Power Functions Remote Control IRED output type

  TYPE OutputClass IS NEW Standard.LEGORC.OutputInterface WITH PRIVATE;

  -- LEGO® Power Functions Remote Control IRED output object constructor

  FUNCTION Create(pin : lpc11xx.pin_id_t) RETURN Standard.LEGORC.Output;

  -- LEGO® Power Functions Remote Control IRED output object initializer

  PROCEDURE Initialize(self : OUT OutputClass; pin : lpc11xx.pin_id_t);

  -- LEGO® Power Functions Remote Control IRED output method

  PROCEDURE Put
   (self : OutputClass;
    chan : Standard.LEGORC.Channel;
    cmd  : Standard.LEGORC.Command;
    dat  : Standard.LEGORC.Data;
    dir  : Standard.LEGORC.Direction);

PRIVATE

  TYPE OutputClass IS NEW Standard.LEGORC.OutputInterface WITH RECORD
    mypin : lpc11xx.pin_id_t;
  END RECORD;

END LPC1114IOP.LEGORC;
