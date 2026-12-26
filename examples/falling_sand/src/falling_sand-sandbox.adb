with Ada.Real_Time;
with Interfaces;
with Godot.Global_Scope;
with Godot.Object;

package body Falling_Sand.Sandbox is

   use Godot;
   use Sand_Simulation;

   DEFAULT_WIDTH  : constant := 640;
   DEFAULT_HEIGHT : constant := 360;

   --  A new world of Width by Height, with pixel buffer, image and texture to match.
   procedure Reset (Self : in out Sandbox; Width, Height : Positive; Seed : Interfaces.Unsigned_32) is
   begin
      Free (Self.World);
      Self.World := New_World (Width, Height, Seed);
      if Resize (Self.Pixels, Long_Long_Integer (Width * Height * 4)) /= 0 then
         raise Godot_Error with "cannot allocate the pixels";
      end if;
      Self.Image := Image.Image (Image.Create_Empty (Width, Height, False, Image.FORMAT_RGBA8));
      Self.Texture := ImageTexture.ImageTexture (ImageTexture.Create_From_Image (Self.Image));
      Self.Set_Texture (Self.Texture);
   end Reset;

   procedure Draw_World (Self : in out Sandbox) is
      Pixels : Byte_Array (0 .. Self.World.Width * Self.World.Height * 4 - 1)
        with Import, Address => Data (Self.Pixels);
   begin
      Render (Self.World.all, Pixels);
      Self.Image.Set_Data (Self.World.Width, Self.World.Height, False, Image.FORMAT_RGBA8, Self.Pixels);
      Self.Texture.Update (Self.Image);
   end Draw_World;

   procedure Ready (Self : in out Sandbox) is
   begin
      if Self.World = null then
         Reset (Self, DEFAULT_WIDTH, DEFAULT_HEIGHT, 1);
      end if;
      Draw_World (Self);
   end Ready;

   procedure Physics_Process (Self : in out Sandbox; Delta_Value : Long_Float) is
      pragma Unreferenced (Delta_Value);
      use Ada.Real_Time;
      Start : constant Time := Clock;
   begin
      if not Self.Paused then
         for Unused in 1 .. Self.Steps_Per_Tick loop
            Step (Self.World.all);
         end loop;
         Self.Step_Usec := Long_Long_Integer (To_Duration (Clock - Start) * 1_000_000);
      end if;
      Draw_World (Self);
   end Physics_Process;

   procedure Notification (Self : in out Sandbox; What : Integer) is
   begin
      if What = Object.NOTIFICATION_PREDELETE then
         Free (Self.World);
      end if;
   end Notification;

   function Kind (Item : Long_Long_Integer) return Material is
     (Material'Val (Long_Long_Integer'Max (0, Long_Long_Integer'Min (Material'Pos (Material'Last), Item))));

   --  reset (width: int, height: int, seed: int)
   procedure Reset_Method (Self : in out Sandbox; Width, Height, Seed : Long_Long_Integer) is
   begin
      Reset (Self, Positive (Width), Positive (Height), Interfaces.Unsigned_32 (Seed));
      Draw_World (Self);
   end Reset_Method;

   package Reset_Binding is new Sandbox_Class.Procedure_3
     (Long_Long_Integer, Long_Long_Integer, Long_Long_Integer, Reset_Method, "reset", "width", "height", "seed")
     with Unreferenced;

   --  paint (x: int, y: int, radius: int, material: int)
   procedure Paint_Method (Self : in out Sandbox; X, Y, Radius, Which : Long_Long_Integer) is
   begin
      Paint (Self.World.all, Integer (X), Integer (Y), Integer (Radius), Kind (Which));
   end Paint_Method;

   package Paint_Binding is new Sandbox_Class.Procedure_4
     (Long_Long_Integer, Long_Long_Integer, Long_Long_Integer, Long_Long_Integer, Paint_Method,
      "paint", "x", "y", "radius", "material") with Unreferenced;

   --  step_world (): one step, for the self-test.
   procedure Step_World (Self : in out Sandbox) is
   begin
      Step (Self.World.all);
   end Step_World;

   package Step_Method is new Sandbox_Class.Procedure_0 (Step_World, "step_world") with Unreferenced;

   --  count (material: int) -> int
   function Count_Of (Self : in out Sandbox; Kind : Long_Long_Integer) return Long_Long_Integer is
     (Long_Long_Integer (Count (Self.World.all, Material'Val (Kind))));

   package Count_Method is new Sandbox_Class.Function_1
     (Long_Long_Integer, Long_Long_Integer, Count_Of, "count", "material") with Unreferenced;

   --  get_cells () -> PackedByteArray and get_lives () -> PackedByteArray: the state reference.gd is compared with.
   function Bytes (Values : Byte_Array) return PackedByteArray is
      Result : PackedByteArray;
   begin
      Resize (Result, Values'Length);
      declare
         View : Byte_Array (Values'Range) with Import, Address => Data (Result);
      begin
         View := Values;
      end;
      return Result;
   end Bytes;

   function Cells (Self : in out Sandbox) return PackedByteArray is
      Values : Byte_Array (Self.World.Cells'Range) with Import, Address => Self.World.Cells'Address;
   begin
      return Bytes (Values);
   end Cells;

   function Lives (Self : in out Sandbox) return PackedByteArray is (Bytes (Self.World.Life));

   package Cells_Method is new Sandbox_Class.Function_0 (PackedByteArray, Cells, "get_cells") with Unreferenced;
   package Lives_Method is new Sandbox_Class.Function_0 (PackedByteArray, Lives, "get_lives") with Unreferenced;

   function Paused (Self : Sandbox) return Boolean is (Self.Paused);

   procedure Set_Paused (Self : in out Sandbox; Value : Boolean) is
   begin
      Self.Paused := Value;
   end Set_Paused;

   package Paused_Property is new Sandbox_Class.Property (Boolean, Paused, Set_Paused, "paused") with Unreferenced;

   function Steps_Per_Tick (Self : Sandbox) return Long_Long_Integer is (Self.Steps_Per_Tick);

   procedure Set_Steps_Per_Tick (Self : in out Sandbox; Value : Long_Long_Integer) is
   begin
      Self.Steps_Per_Tick := Long_Long_Integer'Max (1, Long_Long_Integer'Min (8, Value));
   end Set_Steps_Per_Tick;

   package Steps_Property is new Sandbox_Class.Property
     (Long_Long_Integer, Steps_Per_Tick, Set_Steps_Per_Tick, "steps_per_tick", Global_Scope.PROPERTY_HINT_RANGE,
      "1,8,1") with Unreferenced;

   function Step_Usec (Self : Sandbox) return Long_Long_Integer is (Self.Step_Usec);
   function World_Width (Self : Sandbox) return Long_Long_Integer is
     (if Self.World = null then 0 else Long_Long_Integer (Self.World.Width));
   function World_Height (Self : Sandbox) return Long_Long_Integer is
     (if Self.World = null then 0 else Long_Long_Integer (Self.World.Height));

   package Usec_Property is new Sandbox_Class.Read_Only_Property (Long_Long_Integer, Step_Usec, "step_usec")
     with Unreferenced;
   package Width_Property is new Sandbox_Class.Read_Only_Property (Long_Long_Integer, World_Width, "world_width")
     with Unreferenced;
   package Height_Property is new Sandbox_Class.Read_Only_Property (Long_Long_Integer, World_Height, "world_height")
     with Unreferenced;

   procedure Register is
   begin
      Sandbox_Class.Register;
   end Register;

end Falling_Sand.Sandbox;
