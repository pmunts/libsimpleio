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

-- Hardware description:
--
-- Robot vehicle chassis with 2 DC motors
-- MUNTS-0021 REV 3 River Tech Motor Driver board with Raspberry Pi Zero or
-- Zero 2 attached
--
-- Cabling:
--
-- Terminal Block A1/A2 to Motor A (Left)
-- Terminal Block B1/B2 to Motor B (Right)

WITH Ada.Text_IO; USE Ada.Text_IO;

WITH Motor;
WITH MUNTS_0021;
WITH SkidSteer2WD;
WITH Vehicle;

USE TYPE Motor.Velocity;
USE TYPE Vehicle.Steering;

PROCEDURE test_2wd_skidsteer IS

  left  : Motor.Output;
  right : Motor.Output;
  Tank  : Vehicle.Controller;

BEGIN
  New_Line;
  Put_Line("2WD Skid Steer Vehicle Test");
  New_Line;

  left  := MUNTS_0021.Create_Motor_Output(MUNTS_0021.OutputA, 10000);
  right := MUNTS_0021.Create_Motor_Output(MUNTS_0021.OutputB, 10000);
  Tank  := SkidSteer2WD.Create(left, right);

  Tank.Go(1.0, 1.0);
  Tank.Turn(1.0, 1.0);
  Tank.Go(1.0, 1.0);
  Tank.Stop;

  DELAY 1.0;

  Tank.Go(-1.0, 1.0);
  Tank.Turn(1.0, 1.0);
  Tank.Go(-1.0, 1.0);
  Tank.Stop;

  DELAY 1.0;

  Tank.Turn(1.0, 2.0);

  DELAY 1.0;

  Tank.Turn(-1.0, 2.0);
END test_2wd_skidsteer;
