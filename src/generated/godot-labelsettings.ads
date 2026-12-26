--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.Font;

package Godot.LabelSettings is

   type LabelSettings is new Godot.Resource.Resource with null record;

   --  A new LabelSettings, like LabelSettings.new () in GDScript.
   function Create return LabelSettings'Class;

   procedure Set_Line_Spacing (Self : Godot.LabelSettings.LabelSettings; Spacing : Float);

   function Get_Line_Spacing (Self : Godot.LabelSettings.LabelSettings) return Float;

   procedure Set_Paragraph_Spacing (Self : Godot.LabelSettings.LabelSettings; Spacing : Float);

   function Get_Paragraph_Spacing (Self : Godot.LabelSettings.LabelSettings) return Float;

   procedure Set_Font (Self : Godot.LabelSettings.LabelSettings; Font_Value : Godot.Font.Font'Class);

   function Get_Font (Self : Godot.LabelSettings.LabelSettings) return Godot.Font.Font'Class;

   procedure Set_Font_Size (Self : Godot.LabelSettings.LabelSettings; Size : Integer);

   function Get_Font_Size (Self : Godot.LabelSettings.LabelSettings) return Integer;

   procedure Set_Font_Color (Self : Godot.LabelSettings.LabelSettings; Color_Value : Godot.Color);

   function Get_Font_Color (Self : Godot.LabelSettings.LabelSettings) return Godot.Color;

   procedure Set_Outline_Size (Self : Godot.LabelSettings.LabelSettings; Size : Integer);

   function Get_Outline_Size (Self : Godot.LabelSettings.LabelSettings) return Integer;

   procedure Set_Outline_Color (Self : Godot.LabelSettings.LabelSettings; Color_Value : Godot.Color);

   function Get_Outline_Color (Self : Godot.LabelSettings.LabelSettings) return Godot.Color;

   procedure Set_Shadow_Size (Self : Godot.LabelSettings.LabelSettings; Size : Integer);

   function Get_Shadow_Size (Self : Godot.LabelSettings.LabelSettings) return Integer;

   procedure Set_Shadow_Color (Self : Godot.LabelSettings.LabelSettings; Color_Value : Godot.Color);

   function Get_Shadow_Color (Self : Godot.LabelSettings.LabelSettings) return Godot.Color;

   procedure Set_Shadow_Offset (Self : Godot.LabelSettings.LabelSettings; Offset : Godot.Vector2);

   function Get_Shadow_Offset (Self : Godot.LabelSettings.LabelSettings) return Godot.Vector2;

   function Get_Stacked_Outline_Count (Self : Godot.LabelSettings.LabelSettings) return Integer;

   procedure Set_Stacked_Outline_Count (Self : Godot.LabelSettings.LabelSettings; Count : Integer);

   procedure Add_Stacked_Outline (Self : Godot.LabelSettings.LabelSettings; Index : Integer := -1);

   procedure Move_Stacked_Outline
     (Self        : Godot.LabelSettings.LabelSettings;
      From_Index  : Integer;
      To_Position : Integer);

   procedure Remove_Stacked_Outline (Self : Godot.LabelSettings.LabelSettings; Index : Integer);

   procedure Set_Stacked_Outline_Size
     (Self  : Godot.LabelSettings.LabelSettings;
      Index : Integer;
      Size  : Integer);

   function Get_Stacked_Outline_Size (Self : Godot.LabelSettings.LabelSettings; Index : Integer) return Integer;

   procedure Set_Stacked_Outline_Color
     (Self        : Godot.LabelSettings.LabelSettings;
      Index       : Integer;
      Color_Value : Godot.Color);

   function Get_Stacked_Outline_Color (Self : Godot.LabelSettings.LabelSettings; Index : Integer) return Godot.Color;

   function Get_Stacked_Shadow_Count (Self : Godot.LabelSettings.LabelSettings) return Integer;

   procedure Set_Stacked_Shadow_Count (Self : Godot.LabelSettings.LabelSettings; Count : Integer);

   procedure Add_Stacked_Shadow (Self : Godot.LabelSettings.LabelSettings; Index : Integer := -1);

   procedure Move_Stacked_Shadow
     (Self        : Godot.LabelSettings.LabelSettings;
      From_Index  : Integer;
      To_Position : Integer);

   procedure Remove_Stacked_Shadow (Self : Godot.LabelSettings.LabelSettings; Index : Integer);

   procedure Set_Stacked_Shadow_Offset
     (Self   : Godot.LabelSettings.LabelSettings;
      Index  : Integer;
      Offset : Godot.Vector2);

   function Get_Stacked_Shadow_Offset
     (Self  : Godot.LabelSettings.LabelSettings;
      Index : Integer) return Godot.Vector2;

   procedure Set_Stacked_Shadow_Color
     (Self        : Godot.LabelSettings.LabelSettings;
      Index       : Integer;
      Color_Value : Godot.Color);

   function Get_Stacked_Shadow_Color (Self : Godot.LabelSettings.LabelSettings; Index : Integer) return Godot.Color;

   procedure Set_Stacked_Shadow_Outline_Size
     (Self  : Godot.LabelSettings.LabelSettings;
      Index : Integer;
      Size  : Integer);

   function Get_Stacked_Shadow_Outline_Size
     (Self  : Godot.LabelSettings.LabelSettings;
      Index : Integer) return Integer;

   --  Make Extended, an Ada type derived from LabelSettings, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.LabelSettings.LabelSettings with private;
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

end Godot.LabelSettings;
