-- Device driver for the LEGO(R) Technic(TM) Powered Up Ultrasonic Sensor
-- https://education.lego.com/en-us/products/lego-technic-distance-sensor/45604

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

WITH Distance;

PRIVATE WITH GNAT.RegExp;

PACKAGE BuildHAT.SONAR IS

  TYPE SensorClass IS NEW Distance.InputInterface WITH PRIVATE;

  -- Distance sensor object constructor

  FUNCTION Create
   (HAT  : NOT NULL Device;
    port : Ports) RETURN Distance.Input;

  -- Distance sensor object constructor

  FUNCTION Create
   (HAT  : DeviceClass;
    port : Ports) RETURN Distance.Input;

  -- Distance sensor object initializer

  PROCEDURE Initialize
   (Self : OUT SensorClass;
    HAT  : NOT NULL Device;
    port : Ports);

  -- Distance sensor object initializer

  PROCEDURE Initialize
   (Self : OUT SensorClass;
    HAT  : DeviceClass; port : Ports);

  -- Distance sensor measurement method

  FUNCTION Get(Self : IN OUT SensorClass) RETURN Distance.Meters;

  -- Distance sensor enable method

  PROCEDURE Enable(Self : IN OUT SensorClass);

  -- Distance sensor disable method

  PROCEDURE Disable(Self : IN OUT SensorClass);

PRIVATE

  TYPE SensorClass IS NEW Distance.InputInterface WITH RECORD
    myHAT   : DeviceClass;
    myport  : Ports;
    myregex : GNAT.RegExp.RegExp;
    enabled : Boolean;
  END RECORD;

END BuildHAT.SONAR;
