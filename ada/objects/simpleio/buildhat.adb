-- Copyright (C)2025, Philip Munts dba Munts Technologies.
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

WITH Ada.Real_Time;

WITH Debug;
WITH errno;
WITH libLinux;
WITH libSerial;

USE TYPE Ada.Real_Time.Time;

PACKAGE BODY BuildHAT IS

  -- Build HAT device object constructor

  FUNCTION Create
   (serialport : String   := DefaultSerialPort;
    baudrate   : Positive := DefaultBaudRate) RETURN Device IS

    dev : DeviceClass;

  BEGIN
    dev.Initialize(serialport, baudrate);
    RETURN NEW DeviceClass'(dev);
  END Create;

  -- Build HAT device object initializer

  PROCEDURE Initialize
   (Self       : OUT DeviceClass;
    serialport : String   := DefaultSerialPort;
    baudrate   : Positive := DefaultBaudRate) IS

    err : Integer;

  BEGIN
    libSerial.Open(serialport, baudrate, 0, 8, 1, Self.fd, err);

    IF err > 0 THEN
      RAISE Error WITH "libSerial.Open() failed, " & errno.strerror(err);
    END IF;

    Self.Send("echo 0" & ASCII.CR);
  END Initialize;

  -- Send a command string to the Build HAT firmware serial port monitor

  PROCEDURE Send
   (Self       : DeviceClass;
    s          : String) IS

    err : Integer;
    cnt : Integer;

  BEGIN
    Debug.Put(s);
    libSerial.Send(Self.fd, s'Address, s'Length, cnt, err);

    IF err > 0 THEN
      RAISE Error WITH "libSerial.Send() failed, " & errno.strerror(err);
    END IF;

    IF cnt /= s'Length THEN
      RAISE Error WITH "Unexpected number of bytes sent";
    END IF;
  END Send;

  -- Receive a character from the Build HAT firmware serial port monitor

  FUNCTION Receive
   (Self       : DeviceClass;
    timeout    : Duration := 1.0) RETURN Character IS

    c   : Character;
    err : Integer;
    cnt : Integer;

  BEGIN
    libLinux.PollInput(Self.fd, Natural(timeout*1000), err);

    IF err = errno.EAGAIN THEN
      RETURN ASCII.NUL;
    END IF;

    IF err > 0 THEN
      RAISE Error WITH "libLinux.PollInput() failed, " & errno.strerror(err);
    END IF;

    libSerial.Receive(Self.fd, c'Address, 1, cnt, err);

    IF err > 0 THEN
      RAISE Error WITH "libSerial.Receive() failed, " & errno.strerror(err);
    END IF;

    IF cnt /= 1 THEN
      RAISE Error WITH "Unexpected number of bytes received";
    END IF;

    RETURN c;
  END Receive;

  -- Receive a response string matching a regular expression pattern from
  -- the Build HAT firmware serial port monitor

  FUNCTION Receive
   (Self       : DeviceClass;
    pattern    : GNAT.RegExp.RegExp;
    maxlength  : Positive := 255;
    timeout    : Duration := 1.0) RETURN String IS

    Tstart  : CONSTANT Ada.Real_Time.Time := Ada.Real_Time.Clock;
    Tlate   : CONSTANT Ada.Real_Time.Time := Tstart + Ada.Real_Time.To_Time_Span(timeout);
    c       : Character;
    count   : Natural := 0;
    inbuf   : String(1 .. maxlength) := (OTHERS => ASCII.NUL);

  BEGIN
    WHILE NOT GNAT.RegExp.Match(inbuf(1 .. count), pattern) LOOP
      IF Ada.Real_Time.Clock > Tlate THEN
        RAISE Error WITH "Response timeout expired";
      END IF;

      c := Self.Receive;

      IF c = ASCII.NUL THEN
        NULL;
      ELSIF c = ASCII.LF OR COUNT = 255 THEN
        inbuf := (OTHERS => ASCII.NUL);
        count := 0;
      ELSE
        count := count + 1;
        inbuf(count) := c;
      END IF;
    END LOOP;

    Debug.Put(inbuf(1 .. count));
    RETURN inbuf(1 .. count);
  END Receive;

  -- Flush buffered serial port data from the Build HAT serial port monitor

  PROCEDURE Flush(Self : DeviceClass) IS

    err : Integer;

  BEGIN
    libSerial.Flush(Self.fd, libSerial.FLUSH_INPUT, err);

    IF err > 0 THEN
      RAISE Error WITH "libLinux.Flush() failed, " & errno.strerror(err);
    END IF;
  END Flush;

END BuildHAT;
