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

   function Kind (Item : Variant) return Material is
     (Material'Val
        (Long_Long_Integer'Max (0, Long_Long_Integer'Min (Material'Pos (Material'Last), To_Integer (Item)))));

   --  reset (width: int, height: int, seed: int)
   procedure Reset_Method (Self : in out Sandbox; Arguments : Variant_Array) is
   begin
      Reset (Self, Positive (To_Integer (Arguments (1))), Positive (To_Integer (Arguments (2))),
             Interfaces.Unsigned_32 (To_Integer (Arguments (3))));
      Draw_World (Self);
   end Reset_Method;

   --  paint (x: int, y: int, radius: int, material: int)
   procedure Paint_Method (Self : in out Sandbox; Arguments : Variant_Array) is
   begin
      Paint (Self.World.all, Integer (To_Integer (Arguments (1))), Integer (To_Integer (Arguments (2))),
             Integer (To_Integer (Arguments (3))), Kind (Arguments (4)));
   end Paint_Method;

   --  step_world (): one step, for the self-test.
   procedure Step_World (Self : in out Sandbox) is
   begin
      Step (Self.World.all);
   end Step_World;

   package Step_Method is new Sandbox_Class.Procedure_0 (Step_World);

   --  count (material: int) -> int
   function Count_Of (Self : in out Sandbox; Kind : Long_Long_Integer) return Long_Long_Integer is
     (Long_Long_Integer (Count (Self.World.all, Material'Val (Kind))));

   package Count_Method is new Sandbox_Class.Function_1
     (Long_Long_Integer, TYPE_INT, Long_Long_Integer, TYPE_INT, Count_Of);

   --  get_cells () -> PackedByteArray and get_lives () -> PackedByteArray: the state reference.gd is compared with.
   function Bytes (Values : Byte_Array) return PackedByteArray is
      Result : PackedByteArray;
   begin
      if Resize (Result, Values'Length) /= 0 then
         raise Godot_Error with "cannot allocate the bytes";
      end if;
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

   package Cells_Method is new Sandbox_Class.Function_0 (PackedByteArray, TYPE_PACKED_BYTE_ARRAY, Cells);
   package Lives_Method is new Sandbox_Class.Function_0 (PackedByteArray, TYPE_PACKED_BYTE_ARRAY, Lives);

   function Paused (Self : Sandbox) return Boolean is (Self.Paused);

   procedure Set_Paused (Self : in out Sandbox; Value : Boolean) is
   begin
      Self.Paused := Value;
   end Set_Paused;

   package Paused_Property is new Sandbox_Class.Typed_Property (Boolean, TYPE_BOOL, Paused, Set_Paused);

   function Steps_Per_Tick (Self : Sandbox) return Long_Long_Integer is (Self.Steps_Per_Tick);

   procedure Set_Steps_Per_Tick (Self : in out Sandbox; Value : Long_Long_Integer) is
   begin
      Self.Steps_Per_Tick := Long_Long_Integer'Max (1, Long_Long_Integer'Min (8, Value));
   end Set_Steps_Per_Tick;

   package Steps_Property is new Sandbox_Class.Typed_Property
     (Long_Long_Integer, TYPE_INT, Steps_Per_Tick, Set_Steps_Per_Tick);

   function Step_Usec (Self : Sandbox) return Variant is (To_Variant (Self.Step_Usec));
   function World_Width (Self : Sandbox) return Variant is (To_Variant (Long_Long_Integer (Self.World.Width)));
   function World_Height (Self : Sandbox) return Variant is (To_Variant (Long_Long_Integer (Self.World.Height)));

   procedure Register is
   begin
      Sandbox_Class.Register;
      Sandbox_Class.Add_Method
        ("reset", Reset_Method'Access, [("width", TYPE_INT), ("height", TYPE_INT), ("seed", TYPE_INT)]);
      Sandbox_Class.Add_Method
        ("paint", Paint_Method'Access,
         [("x", TYPE_INT), ("y", TYPE_INT), ("radius", TYPE_INT), ("material", TYPE_INT)]);
      Step_Method.Add ("step_world");
      Count_Method.Add ("count", "material");
      Cells_Method.Add ("get_cells");
      Lives_Method.Add ("get_lives");
      Paused_Property.Add ("paused");
      Steps_Property.Add ("steps_per_tick", Global_Scope.PROPERTY_HINT_RANGE, "1,8,1");
      Sandbox_Class.Add_Property ("step_usec", TYPE_INT, Step_Usec'Access);
      Sandbox_Class.Add_Property ("world_width", TYPE_INT, World_Width'Access);
      Sandbox_Class.Add_Property ("world_height", TYPE_INT, World_Height'Access);
   end Register;

end Falling_Sand.Sandbox;
