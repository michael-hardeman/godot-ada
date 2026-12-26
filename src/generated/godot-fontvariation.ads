--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Font;
limited with Godot.TextServer;

package Godot.FontVariation is

   type FontVariation is new Godot.Font.Font with null record;

   --  A new FontVariation, like FontVariation.new () in GDScript.
   function Create return FontVariation'Class;

   procedure Set_Base_Font (Self : Godot.FontVariation.FontVariation; Font_Value : Godot.Font.Font'Class);

   function Get_Base_Font (Self : Godot.FontVariation.FontVariation) return Godot.Font.Font'Class;

   procedure Set_Variation_Opentype (Self : Godot.FontVariation.FontVariation; Coords : Godot.Dictionary);

   function Get_Variation_Opentype (Self : Godot.FontVariation.FontVariation) return Godot.Dictionary;

   procedure Set_Variation_Embolden (Self : Godot.FontVariation.FontVariation; Strength : Float);

   function Get_Variation_Embolden (Self : Godot.FontVariation.FontVariation) return Float;

   procedure Set_Variation_Face_Index (Self : Godot.FontVariation.FontVariation; Face_Index : Integer);

   function Get_Variation_Face_Index (Self : Godot.FontVariation.FontVariation) return Integer;

   procedure Set_Variation_Transform (Self : Godot.FontVariation.FontVariation; Transform : Godot.Transform2D);

   function Get_Variation_Transform (Self : Godot.FontVariation.FontVariation) return Godot.Transform2D;

   procedure Set_Opentype_Features (Self : Godot.FontVariation.FontVariation; Features : Godot.Dictionary);

   procedure Set_Spacing
     (Self    : Godot.FontVariation.FontVariation;
      Spacing : Godot.TextServer.SpacingType;
      Value   : Integer);

   procedure Set_Baseline_Offset (Self : Godot.FontVariation.FontVariation; Baseline_Offset : Float);

   function Get_Baseline_Offset (Self : Godot.FontVariation.FontVariation) return Float;

   function Get_Palette_Index (Self : Godot.FontVariation.FontVariation) return Long_Long_Integer;

   procedure Set_Palette_Index (Self : Godot.FontVariation.FontVariation; Palette_Index : Long_Long_Integer);

   function Get_Palette_Custom_Colors (Self : Godot.FontVariation.FontVariation) return Godot.PackedColorArray;

   procedure Set_Palette_Custom_Colors (Self : Godot.FontVariation.FontVariation; Colors : Godot.PackedColorArray);

   --  Make Extended, an Ada type derived from FontVariation, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.FontVariation.FontVariation with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.FontVariation;
