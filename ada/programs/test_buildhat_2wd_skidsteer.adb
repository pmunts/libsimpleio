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

-- Chassis: Square built from 4 LEGO® 8x16 bases.  Two LEGO® Powered Up
--          Large Motors #88013 mounted under the rear edge of the chassis
--          and two free-wheeling idler wheels mounted under the front
--          edge of the chassis.
--
-- Control: Raspberry Pi 3+ with a Raspberry Pi Build HAT, snapped into the
--          bottom half of a Multicomp Pro Raspberry Pi 3 case for LEGO®
--          mounted on the top of the chassis.
--
-- Note:    Tracks assembled from the set available at
--          https://www.amazon.com/dp/B0GL7RTZ1J work better than any of
--          the wheels and tires I have tested, especially on smooth floors.

WITH Ada.Text_IO; USE Ada.Text_IO;

WITH BuildHAT.PassiveMotor;
WITH BuildHAT.SONAR;
WITH Distance;
WITH Motor;
WITH SkidSteer2WD;
WITH Vehicle;

USE TYPE Distance.meters;
USE TYPE Motor.Velocity;
USE TYPE Vehicle.Steering;

PROCEDURE test_buildhat_2wd_skidsteer IS

  dev   : BuildHAT.Device;
  left  : Motor.Output;
  right : Motor.Output;
  sonar : Distance.Input;
  car   : Vehicle.Controller;
  dist  : Distance.meters;

BEGIN
  New_Line;
  Put_Line("Raspberry Pi Build HAT 2WD Skid Steer Vehicle Test");
  New_Line;

  dev   := BuildHAT.Create;
  left  := BuildHAT.PassiveMotor.Create(dev, BuildHAT.PortA, scalefactor => -0.7);
  right := BuildHAT.PassiveMotor.Create(dev, BuildHAT.PortB, scalefactor => +0.7);
  sonar := BuildHAT.SONAR.Create(dev, BuildHAT.PortC);
  car   := SkidSteer2WD.Create(left, right, 0.1);

  car.Go(1.0, 0.0);

  LOOP
    dist := sonar.Get;

    IF dist > 0.0 AND dist < 0.2 THEN
      car.Stop;
      car.Go(-1.0, 0.5);
      car.Turn(-1.0, 1.0);
      car.Go(1.0, 0.0);
    END IF;
  END LOOP;
END test_buildhat_2wd_skidsteer;
