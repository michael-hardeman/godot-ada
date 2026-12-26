--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Resource;
limited with Godot.TextServer;

package Godot.Font is

   type Font is new Godot.Resource.Resource with null record;

   procedure Set_Fallbacks (Self : Godot.Font.Font; Fallbacks : Godot.GArray);

   function Get_Fallbacks (Self : Godot.Font.Font) return Godot.GArray;

   function Find_Variation
     (Self                  : Godot.Font.Font;
      Variation_Coordinates : Godot.Dictionary;
      Face_Index            : Integer := 0;
      Strength              : Float := 0.0;
      Transform             : Godot.Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
      Spacing_Top           : Integer := 0;
      Spacing_Bottom        : Integer := 0;
      Spacing_Space         : Integer := 0;
      Spacing_Glyph         : Integer := 0;
      Baseline_Offset       : Float := 0.0;
      Palette_Index         : Long_Long_Integer := 0;
      Custom_Colors         : Godot.PackedColorArray := Godot.Empty) return Godot.RID;

   function Get_Rids (Self : Godot.Font.Font) return Godot.GArray;

   function Get_Height (Self : Godot.Font.Font; Font_Size : Integer := 16) return Float;

   function Get_Ascent (Self : Godot.Font.Font; Font_Size : Integer := 16) return Float;

   function Get_Descent (Self : Godot.Font.Font; Font_Size : Integer := 16) return Float;

   function Get_Underline_Position (Self : Godot.Font.Font; Font_Size : Integer := 16) return Float;

   function Get_Underline_Thickness (Self : Godot.Font.Font; Font_Size : Integer := 16) return Float;

   function Get_Font_Name (Self : Godot.Font.Font) return Godot.GString;

   function Get_Font_Style_Name (Self : Godot.Font.Font) return Godot.GString;

   function Get_Ot_Name_Strings (Self : Godot.Font.Font) return Godot.Dictionary;

   function Get_Font_Style (Self : Godot.Font.Font) return Godot.TextServer.FontStyle;

   function Get_Font_Weight (Self : Godot.Font.Font) return Integer;

   function Get_Font_Stretch (Self : Godot.Font.Font) return Integer;

   function Get_Palette_Count (Self : Godot.Font.Font) return Long_Long_Integer;

   function Get_Palette_Name (Self : Godot.Font.Font; Index : Long_Long_Integer) return Godot.GString;

   function Get_Palette_Colors (Self : Godot.Font.Font; Index : Long_Long_Integer) return Godot.PackedColorArray;

   function Get_Spacing (Self : Godot.Font.Font; Spacing : Godot.TextServer.SpacingType) return Integer;

   function Get_Opentype_Features (Self : Godot.Font.Font) return Godot.Dictionary;

   procedure Set_Cache_Capacity
     (Self        : Godot.Font.Font;
      Single_Line : Integer;
      Multi_Line  : Integer);

   function Get_String_Size
     (Self                : Godot.Font.Font;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation) return Godot.Vector2;

   function Get_Multiline_String_Size
     (Self                : Godot.Font.Font;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Max_Lines           : Integer := -1;
      Brk_Flags           : Godot.TextServer.LineBreakFlag;
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation) return Godot.Vector2;

   procedure Draw_String
     (Self                : Godot.Font.Font;
      Canvas_Item         : Godot.RID;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0);

   procedure Draw_Multiline_String
     (Self                : Godot.Font.Font;
      Canvas_Item         : Godot.RID;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Max_Lines           : Integer := -1;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Brk_Flags           : Godot.TextServer.LineBreakFlag;
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0);

   procedure Draw_String_Outline
     (Self                : Godot.Font.Font;
      Canvas_Item         : Godot.RID;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Size                : Integer := 1;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0);

   procedure Draw_Multiline_String_Outline
     (Self                : Godot.Font.Font;
      Canvas_Item         : Godot.RID;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Max_Lines           : Integer := -1;
      Size                : Integer := 1;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Brk_Flags           : Godot.TextServer.LineBreakFlag;
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0);

   function Get_Char_Size
     (Self      : Godot.Font.Font;
      Char      : Wide_Wide_Character;
      Font_Size : Integer) return Godot.Vector2;

   function Draw_Char
     (Self         : Godot.Font.Font;
      Canvas_Item  : Godot.RID;
      Pos          : Godot.Vector2;
      Char         : Wide_Wide_Character;
      Font_Size    : Integer;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) return Float;

   function Draw_Char_Outline
     (Self         : Godot.Font.Font;
      Canvas_Item  : Godot.RID;
      Pos          : Godot.Vector2;
      Char         : Wide_Wide_Character;
      Font_Size    : Integer;
      Size         : Integer := -1;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) return Float;

   function Has_Char (Self : Godot.Font.Font; Char : Wide_Wide_Character) return Boolean;

   function Get_Supported_Chars (Self : Godot.Font.Font) return Godot.GString;

   function Is_Language_Supported (Self : Godot.Font.Font; Language : Godot.GString) return Boolean;

   function Is_Script_Supported (Self : Godot.Font.Font; Script : Godot.GString) return Boolean;

   function Get_Supported_Feature_List (Self : Godot.Font.Font) return Godot.Dictionary;

   function Get_Supported_Variation_List (Self : Godot.Font.Font) return Godot.Dictionary;

   function Get_Face_Count (Self : Godot.Font.Font) return Long_Long_Integer;

   --  Make Extended, an Ada type derived from Font, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Font.Font with private;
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

end Godot.Font;
