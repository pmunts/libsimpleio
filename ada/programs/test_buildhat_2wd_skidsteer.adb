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

WITH BuildHAT.PassiveMotor;
WITH Motor;
WITH SkidSteer2WD;
WITH Vehicle;

USE TYPE Motor.Velocity;
USE TYPE Vehicle.Steering;

PROCEDURE test_buildhat_2wd_skidsteer IS

  dev   : BuildHAT.Device;
  left  : Motor.Output;
  right : Motor.Output;
  car   : Vehicle.Controller;

BEGIN
  New_Line;
  Put_Line("2WD Skid Steer Vehicle Test");
  New_Line;

  dev   := BuildHAT.Create;
  left  := BuildHAT.PassiveMotor.Create(dev, BuildHAT.PortC,
    BuildHAT.PassiveMotor.Clockwise);
  right := BuildHAT.PassiveMotor.Create(dev, BuildHAT.PortD,
    BuildHAT.PassiveMotor.CounterClockwise);
  car  := SkidSteer2WD.Create(left, right);

  car.Go(1.0, 1.0);
  car.Turn(1.0, 1.0);
  car.Go(1.0, 1.0);
  car.Stop;

  DELAY 1.0;

  car.Go(-1.0, 1.0);
  car.Turn(1.0, 1.0);
  car.Go(-1.0, 1.0);
  car.Stop;

  DELAY 1.0;

  car.Turn(1.0, 2.0);

  DELAY 1.0;

  car.Turn(-1.0, 2.0);
END test_buildhat_2wd_skidsteer;
