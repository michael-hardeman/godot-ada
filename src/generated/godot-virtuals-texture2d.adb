--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.Texture2D is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Get_Image (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.Image.Image'Class := Callback (Self);
      begin
         Stored := Godot.Handle (Value);
         if Stored /= System.Null_Address then
            Runtime.Reference (Stored);  --  The engine takes this reference.
         end if;
      end;
   end Get_Image;

   procedure Get_Format (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Image.Format := Callback (Self);
      begin
         Stored := Godot.Image.Format'Enum_Rep (Value);
      end;
   end Get_Format;

   procedure Get_Mipmap_Count (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Mipmap_Count;

   procedure Get_Width (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Width;

   procedure Get_Height (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Height;

   procedure Is_Pixel_Opaque (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      X_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Y_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Integer (X_Value), Integer (Y_Value));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Is_Pixel_Opaque;

   procedure Has_Alpha (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Has_Alpha;

   procedure Has_Mipmaps (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Has_Mipmaps;

   procedure Draw (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      To_Canvas_Item_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Pos_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 2);
      Modulate_Value : Godot.Color with Import, Address => Registry.Argument (Arguments, 3);
      Transpose_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, To_Canvas_Item_Value, Pos_Value, Modulate_Value, Transpose_Value /= 0);
   end Draw;

   procedure Draw_Rect (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      To_Canvas_Item_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Rect_Value : Godot.Rect2 with Import, Address => Registry.Argument (Arguments, 2);
      Tile_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
      Modulate_Value : Godot.Color with Import, Address => Registry.Argument (Arguments, 4);
      Transpose_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, To_Canvas_Item_Value, Rect_Value, Tile_Value /= 0, Modulate_Value, Transpose_Value /= 0);
   end Draw_Rect;

   procedure Draw_Rect_Region (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      To_Canvas_Item_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Rect_Value : Godot.Rect2 with Import, Address => Registry.Argument (Arguments, 2);
      Src_Rect_Value : Godot.Rect2 with Import, Address => Registry.Argument (Arguments, 3);
      Modulate_Value : Godot.Color with Import, Address => Registry.Argument (Arguments, 4);
      Transpose_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 5);
      Clip_Uv_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 6);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, To_Canvas_Item_Value, Rect_Value, Src_Rect_Value, Modulate_Value, Transpose_Value /= 0,
        Clip_Uv_Value /= 0);
   end Draw_Rect_Region;

end Godot.Virtuals.Texture2D;
