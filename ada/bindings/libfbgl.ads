-- FBGL (https://github.com/lvntky/fbgl) Frame Buffer Graphics Library wrappers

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

-- Note: String arguments MUST be terminated by ASCII.NUL.

PRIVATE WITH System;

PACKAGE libFBGL IS
  PRAGMA Link_With("-lsimpleio");

  TYPE handle_t IS PRIVATE;
  TYPE color_t  IS MOD 2**32;

  NullHandle : CONSTANT handle_t;

  PROCEDURE Initialize
   (fbname : String;
    handle : OUT handle_t;
    error  : OUT Integer);

  PRAGMA Import(C, Initialize, "FBGL_initialize");

  PROCEDURE Destroy
   (handle : IN OUT handle_t;
    error  : OUT Integer);

  PRAGMA Import(C, Destroy, "FBGL_destroy");

  PROCEDURE Dimensions
   (handle : handle_t;
    width  : OUT Natural;
    height : OUT Natural;
    error  : OUT Integer);

  PRAGMA Import(C, Dimensions, "FBGL_dimensions");

  PROCEDURE Fill
   (handle : handle_t;
    color  : color_t;
    error  : OUT Integer);

  PRAGMA Import(C, Fill, "FBGL_fill");

  PROCEDURE Dot
   (handle : handle_t;
    x      : Natural;
    y      : Natural;
    color  : color_t;
    error  : OUT Integer);

  PRAGMA Import(C, Dot, "FBGL_pixel");

  PROCEDURE Line
   (handle : handle_t;
    x1     : Natural;
    y1     : Natural;
    x2     : Natural;
    y2     : Natural;
    color  : color_t;
    error  : OUT Integer);

  PRAGMA Import(C, Line, "FBGL_line");

  PROCEDURE Rectangle
   (handle : handle_t;
    x1     : Natural; -- Top left
    y1     : Natural; -- Top left
    x2     : Natural; -- Bottom right
    y2     : Natural; -- Bottom right
    color  : color_t;
    filled : Natural;
    error  : OUT Integer);

  PRAGMA Import(C, Rectangle, "FBGL_rectangle");

  PROCEDURE Circle
   (handle : handle_t;
    x      : Natural; -- Center of the circle
    y      : Natural; -- Center of the circle
    r      : Natural; -- Radius of the circle
    color  : color_t;
    filled : Natural;
    error  : OUT Integer);

  PRAGMA Import(C, Circle, "FBGL_circle");

PRIVATE

  TYPE handle_t IS NEW System.Address;

  NullHandle : CONSTANT handle_t := handle_t(System.Null_Address);

END libFBGL;
