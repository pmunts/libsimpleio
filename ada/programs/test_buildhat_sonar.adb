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

WITH BuildHAT.SONAR;
WITH Distance;

USE TYPE Distance.millimeters;

PROCEDURE test_buildhat_sonar IS

  sensor : Distance.Input;
  mm     : Natural;

BEGIN
  New_Line;
  Put_Line("Raspberry Pi Build HAT SONAR Test");
  Put_Line("using the LEGO(R) Technic(TM) Powered Up Ultrasonic Sensor");
  New_Line;

  sensor := BuildHAT.SONAR.Create(BuildHAT.Create, BuildHAT.PortD);

  LOOP
    mm := Natural(Distance.ToMillimeters(sensor.Get));

    IF mm > 0 THEN
      Put_Line("Object Detected at" & mm'Image & " millimeters");
    END IF;
  END LOOP;
END test_buildhat_sonar;
