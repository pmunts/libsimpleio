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

WITH Ada.Strings.Fixed;

PACKAGE BODY BuildHAT.SONAR IS

  FUNCTION Trim(s : String) RETURN String IS

  BEGIN
    RETURN Ada.Strings.Fixed.Trim(s, Ada.Strings.Both);
  END Trim;

  -- Distance sensor object constructor

  FUNCTION Create
   (HAT  : NOT NULL Device;
    port : Ports) RETURN Distance.Input IS

    self : SensorClass;

  BEGIN
    self.Initialize(HAT, port);
    RETURN NEW SensorClass'(self);
  END Create;

  -- Distance sensor object constructor

  FUNCTION Create
   (HAT  : DeviceClass;
    port : Ports) RETURN Distance.Input IS

    self : SensorClass;

  BEGIN
    self.Initialize(HAT, port);
    RETURN NEW SensorClass'(self);
  END Create;

  -- Distance sensor object initializer

  PROCEDURE Initialize
   (Self : OUT SensorClass;
    HAT  : NOT NULL Device;
    port : Ports) IS

  BEGIN
    Self.Initialize(HAT.ALL, port);
  END Initialize;

  -- Distance sensor object initializer

  PROCEDURE Initialize
   (Self : OUT SensorClass;
    HAT  : DeviceClass;
    port : Ports) IS

    patt : CONSTANT String := "P" & Trim(Ports'Pos(port)'Image) & "M0: [+-][0-9]+";

  BEGIN
    HAT.Send("port" & Ports'Pos(port)'Image &
      " ; port_plimit 1 ; set -1 ; select 0" & ASCII.CR);

    Self.myHAT   := HAT;
    Self.myport  := port;
    Self.myregex := GNAT.RegExp.Compile(patt & ASCII.CR);
    Self.enabled := True;
  END Initialize;

  -- Distance sensor measurement method

  FUNCTION Get(Self : IN OUT SensorClass) RETURN Distance.Meters IS

    mm : Natural;

  BEGIN
    Self.myHAT.Flush;

    DECLARE
      resp : String := Self.myHAT.Receive(Self.myregex);
    BEGIN
      IF resp(7) = '+' THEN
        mm := Natural'Value(resp(7 .. resp'Last -1));
      ELSE
        mm := 0;
      END IF;

      RETURN Distance.ToMeters(Distance.millimeters(mm));
    END;
  END Get;

  -- Distance sensor enable method

  PROCEDURE Enable(Self : IN OUT SensorClass) IS

  BEGIN
    Self.myHAT.Send("port" & Ports'Pos(Self.myport)'Image &
      " ; port_plimit 1 ; set -1 ; select 0" & ASCII.CR);

    Self.enabled := False;
  END Enable;

  -- Distance sensor disable method

  PROCEDURE Disable(Self : IN OUT SensorClass) IS

  BEGIN
    Self.myHAT.Send("port" & Ports'Pos(Self.myport)'Image &
      " ; port_plimit 1 ; set -1 ; select" & ASCII.CR);

    Self.enabled := False;
  END Disable;

END BuildHAT.SONAR;
