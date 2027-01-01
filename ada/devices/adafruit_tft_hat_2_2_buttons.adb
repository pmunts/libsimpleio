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

-- You must append the following to /etc/pinmux.conf to enable pull-up
-- resistors on the four button inputs:

-- 17	ip pu
-- 22	ip pu
-- 23	ip pu
-- 27	ip pu

WITH Ada.Containers.Bounded_Synchronized_Queues;
WITH Ada.Containers.Synchronized_Queue_Interfaces;

WITH Device;
WITH errno;
WITH GPIO.libsimpleio;
WITH libEvent;
WITH Logging.libsimpleio;
WITH RaspberryPi;

PACKAGE BODY Adafruit_TFT_HAT_2_2_Buttons IS

  -- Define a message queue protected object for button input state transitions

  PACKAGE State_Queue_Interface IS NEW Ada.Containers.Synchronized_Queue_Interfaces(ButtonEvents);
  PACKAGE State_Queue_Package   IS NEW Ada.Containers.Bounded_Synchronized_Queues(State_Queue_Interface, 10);

  ButtonEventQueue : State_Queue_Package.Queue;

  SUBTYPE ButtonRange IS Positive RANGE 1 .. 4;

  pindesgs : CONSTANT ARRAY (ButtonRange) OF Device.Designator :=
   (RaspberryPi.GPIO17,
    RaspberryPi.GPIO22,
    RaspberryPi.GPIO23,
    RaspberryPi.GPIO27);

  results  : CONSTANT ARRAY (ButtonRange, Boolean) OF ButtonEvents :=
   ((Button17Release, Button17Press),
    (Button22Release, Button22Press),
    (Button23Release, Button23Press),
    (Button27Release, Button27Press));

  buttons  : ARRAY (ButtonRange) OF GPIO.libsimpleio.PinSubclass;

  -- Button handler task

  TASK ButtonHandler;

  TASK BODY ButtonHandler IS

    epfd     : Integer;
    fd       : Integer;
    event    : Integer;
    handle   : Integer;
    err      : Integer;
    btnevent : ButtonEvents;
    btnhist  : ARRAY (ButtonEvents) OF Boolean := (OTHERS => False);

  BEGIN
    libEvent.Open(epfd, err);

    FOR i IN ButtonRange LOOP
      -- Initialize edge triggered active low button input

      buttons(i).Initialize(pindesgs(i), GPIO.Input,
        edge => GPIO.libsimpleio.Both, polarity => GPIO.libsimpleio.ActiveLow);

      -- Register file descriptor for input events

      libEvent.Register(epfd, buttons(i).fd, libEvent.EPOLLIN, i, err);
    END LOOP;

    LOOP
      -- Wait for a button state transition

      libEvent.Wait(epfd, fd, event, handle, 1000, err);

      -- Handle results

      IF err = errno.EAGAIN THEN
        NULL;
      ELSIF err /= 0 THEN
        Logging.libsimpleio.Error("ERROR: libEvent.Wait failed, " & errno.strerror(err));
      ELSIF event /= libEvent.EPOLLIN THEN
        Logging.libsimpleio.Error("ERROR: Unexpected event code");
      ELSIF handle NOT IN ButtonRange THEN
        Logging.libsimpleio.Error("ERROR: Unexpected handle value");
      ELSE
        btnevent := results(handle, buttons(handle).Get);

        -- Special hack: Ignore each release events that happens before its
        -- corresponding press event

        CASE btnevent IS
          WHEN Button17Press|Button22Press|Button23Press|Button27Press =>
            btnhist(btnevent) := True;
            ButtonEventQueue.Enqueue(btnevent);

          WHEN Button17Release|Button22Release|Button23Release|Button27Release =>
            IF btnhist(ButtonEvents'Pred(btnevent)) THEN
              ButtonEventQueue.Enqueue(btnevent);
            END IF;

          WHEN NothingHappened =>
            NULL;
        END CASE;
      END IF;
    END LOOP;
  END ButtonHandler;

  -- Return button event

  FUNCTION Get RETURN ButtonEvents IS

    event : ButtonEvents;

  BEGIN
    SELECT
      ButtonEventQueue.Dequeue(event);
    ELSE
      event := NothingHappened;
    END SELECT;

    RETURN event;
  END Get;

  -- Shut down the background task

  PROCEDURE Shutdown IS

  BEGIN
    ABORT ButtonHandler;
  END Shutdown;

END Adafruit_TFT_HAT_2_2_Buttons;
