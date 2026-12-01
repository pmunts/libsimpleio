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
-- Robot vehicle chassis with 4 DC motors and Mecanum wheels
-- 4 Cytron MD13s DC motor drivers (A to D) with Grove inputs
-- Raspberry Pi Model 3 A+ with MikroElektronika Pi 3 Click Shield
--
-- Cabling:
--
-- PWM Click CH0 to Motor B PWM (Front Right)
-- PWM Click CH1 to Motor D PWM (Rear Right)
-- PWM Click CH2 to Motor B DIR (Front Right)
-- PWM Click CH3 to Motor D DIR (Rear Right)
-- PWM Click CH4 to Motor A PWM (Front Left)
-- PWM Click CH5 to Motor C PWM (Rear Left)
-- PWM Click CH6 to Motor A DIR (Front Left)
-- PWM Click CH7 to Motor C DIR (Rear Left)

WITH Ada.Text_IO; USE Ada.Text_IO;

WITH ClickBoard.PWM_Click.SimpleIO;
WITH Motor.PWM;
WITH PCA9685.GPIO;
WITH PCA9685.PWM;

USE TYPE Motor.Velocity;

PROCEDURE test_mecanum_car IS

  device : PCA9685.device;

  FrontLeft  : Motor.Output;
  FrontRight : Motor.Output;
  RearLeft   : Motor.Output;
  RearRight  : Motor.Output;

BEGIN
  Put_Line("4WD Mecanum Robot Car Test");
  New_Line;

  -- Create PCA9685 device object

  device := ClickBoard.PWM_Click.SimpleIO.Create(socknum => 1, frequency => 1000);

  -- Create Motor output objects

  FrontLeft  := Motor.PWM.Create(PCA9685.PWM.Create(device, 4), PCA9685.GPIO.Create(device, 6));
  FrontRight := Motor.PWM.Create(PCA9685.PWM.Create(device, 0), PCA9685.GPIO.Create(device, 2));
  RearLeft   := Motor.PWM.Create(PCA9685.PWM.Create(device, 5), PCA9685.GPIO.Create(device, 7));
  RearRight  := Motor.PWM.Create(PCA9685.PWM.Create(device, 1), PCA9685.GPIO.Create(device, 3));


  -- Forward

  FrontLeft.Put(1.0);
  FrontRight.Put(1.0);
  RearLeft.Put(1.0);
  RearRight.Put(1.0);
  DELAY 2.0;
  FrontLeft.Put(0.0);
  FrontRight.Put(0.0);
  RearLeft.Put(0.0);
  RearRight.Put(0.0);

  -- Reverse

  FrontLeft.Put(-1.0);
  FrontRight.Put(-1.0);
  RearLeft.Put(-1.0);
  RearRight.Put(-1.0);
  DELAY 2.0;
  FrontLeft.Put(0.0);
  FrontRight.Put(0.0);
  RearLeft.Put(0.0);
  RearRight.Put(0.0);

  -- Left

  FrontLeft.Put(-1.0);
  FrontRight.Put(1.0);
  RearLeft.Put(1.0);
  RearRight.Put(-1.0);
  DELAY 2.0;
  FrontLeft.Put(0.0);
  FrontRight.Put(0.0);
  RearLeft.Put(0.0);
  RearRight.Put(0.0);

  -- Right

  FrontLeft.Put(1.0);
  FrontRight.Put(-1.0);
  RearLeft.Put(-1.0);
  RearRight.Put(1.0);
  DELAY 2.0;
  FrontLeft.Put(0.0);
  FrontRight.Put(0.0);
  RearLeft.Put(0.0);
  RearRight.Put(0.0);
END test_mecanum_car;
