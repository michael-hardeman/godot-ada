--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;

package Godot.CharFXTransform is

   type CharFXTransform is new Godot.RefCounted.RefCounted with null record;

   --  A new CharFXTransform, like CharFXTransform.new () in GDScript.
   function Create return CharFXTransform'Class;

   function Get_Transform (Self : Godot.CharFXTransform.CharFXTransform) return Godot.Transform2D;

   procedure Set_Transform (Self : Godot.CharFXTransform.CharFXTransform; Transform : Godot.Transform2D);

   function Get_Range (Self : Godot.CharFXTransform.CharFXTransform) return Godot.Vector2i;

   procedure Set_Range (Self : Godot.CharFXTransform.CharFXTransform; Range_Value : Godot.Vector2i);

   function Get_Elapsed_Time (Self : Godot.CharFXTransform.CharFXTransform) return Long_Float;

   procedure Set_Elapsed_Time (Self : Godot.CharFXTransform.CharFXTransform; Time : Long_Float);

   function Is_Visible (Self : Godot.CharFXTransform.CharFXTransform) return Boolean;

   procedure Set_Visibility (Self : Godot.CharFXTransform.CharFXTransform; Visibility : Boolean);

   function Is_Outline (Self : Godot.CharFXTransform.CharFXTransform) return Boolean;

   procedure Set_Outline (Self : Godot.CharFXTransform.CharFXTransform; Outline : Boolean);

   function Get_Offset (Self : Godot.CharFXTransform.CharFXTransform) return Godot.Vector2;

   procedure Set_Offset (Self : Godot.CharFXTransform.CharFXTransform; Offset : Godot.Vector2);

   function Get_Color (Self : Godot.CharFXTransform.CharFXTransform) return Godot.Color;

   procedure Set_Color (Self : Godot.CharFXTransform.CharFXTransform; Color_Value : Godot.Color);

   function Get_Environment (Self : Godot.CharFXTransform.CharFXTransform) return Godot.Dictionary;

   procedure Set_Environment (Self : Godot.CharFXTransform.CharFXTransform; Environment : Godot.Dictionary);

   function Get_Glyph_Index (Self : Godot.CharFXTransform.CharFXTransform) return Interfaces.Unsigned_32;

   procedure Set_Glyph_Index (Self : Godot.CharFXTransform.CharFXTransform; Glyph_Index : Interfaces.Unsigned_32);

   function Get_Relative_Index (Self : Godot.CharFXTransform.CharFXTransform) return Integer;

   procedure Set_Relative_Index (Self : Godot.CharFXTransform.CharFXTransform; Relative_Index : Integer);

   function Get_Glyph_Count (Self : Godot.CharFXTransform.CharFXTransform) return Interfaces.Unsigned_8;

   procedure Set_Glyph_Count (Self : Godot.CharFXTransform.CharFXTransform; Glyph_Count : Interfaces.Unsigned_8);

   function Get_Glyph_Flags (Self : Godot.CharFXTransform.CharFXTransform) return Interfaces.Unsigned_16;

   procedure Set_Glyph_Flags (Self : Godot.CharFXTransform.CharFXTransform; Glyph_Flags : Interfaces.Unsigned_16);

   function Get_Font (Self : Godot.CharFXTransform.CharFXTransform) return Godot.RID;

   procedure Set_Font (Self : Godot.CharFXTransform.CharFXTransform; Font : Godot.RID);

   --  Make Extended, an Ada type derived from CharFXTransform, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CharFXTransform.CharFXTransform with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.CharFXTransform;
