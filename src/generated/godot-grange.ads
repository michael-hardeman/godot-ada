--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Control;
with Godot.Node;
with Godot.Object;
limited with Godot.InputEvent;

package Godot.GRange is

   type GRange is new Godot.Control.Control with null record;

   --  A new Range, like Range.new () in GDScript.
   function Create return GRange'Class;

   function Get_Value (Self : Godot.GRange.GRange) return Long_Float;

   function Get_Min (Self : Godot.GRange.GRange) return Long_Float;

   function Get_Max (Self : Godot.GRange.GRange) return Long_Float;

   function Get_Step (Self : Godot.GRange.GRange) return Long_Float;

   function Get_Page (Self : Godot.GRange.GRange) return Long_Float;

   function Get_As_Ratio (Self : Godot.GRange.GRange) return Long_Float;

   procedure Set_Value (Self : Godot.GRange.GRange; Value : Long_Float);

   procedure Set_Value_No_Signal (Self : Godot.GRange.GRange; Value : Long_Float);

   procedure Set_Min (Self : Godot.GRange.GRange; Minimum : Long_Float);

   procedure Set_Max (Self : Godot.GRange.GRange; Maximum : Long_Float);

   procedure Set_Step (Self : Godot.GRange.GRange; Step : Long_Float);

   procedure Set_Page (Self : Godot.GRange.GRange; Pagesize : Long_Float);

   procedure Set_As_Ratio (Self : Godot.GRange.GRange; Value : Long_Float);

   procedure Set_Use_Rounded_Values (Self : Godot.GRange.GRange; Enabled : Boolean);

   function Is_Using_Rounded_Values (Self : Godot.GRange.GRange) return Boolean;

   procedure Set_Exp_Ratio (Self : Godot.GRange.GRange; Enabled : Boolean);

   function Is_Ratio_Exp (Self : Godot.GRange.GRange) return Boolean;

   procedure Set_Allow_Greater (Self : Godot.GRange.GRange; Allow : Boolean);

   function Is_Greater_Allowed (Self : Godot.GRange.GRange) return Boolean;

   procedure Set_Allow_Lesser (Self : Godot.GRange.GRange; Allow : Boolean);

   function Is_Lesser_Allowed (Self : Godot.GRange.GRange) return Boolean;

   procedure Share (Self : Godot.GRange.GRange; With_Value : Godot.Node.Node'Class);

   procedure Unshare (Self : Godot.GRange.GRange);

   --  Make Extended, an Ada type derived from GRange, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GRange.GRange with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Value_Changed :
        access procedure
          (Self      : in out Extended;
           New_Value : Long_Float) := null;
      Has_Point :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean := null;
      Structured_Text_Parser :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray := null;
      Get_Maximum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_Tooltip :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString := null;
      Get_Tooltip_Auto_Translate_Mode_At :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode := null;
      Get_Drag_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant := null;
      Can_Drop_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean := null;
      Drop_Data :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant) := null;
      Make_Custom_Tooltip :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class := null;
      Get_Cursor_Shape :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer := null;
      Accessibility_Get_Contextual_Info :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Accessibility_Container_Name :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString := null;
      Gui_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Draw :
        access procedure
          (Self : in out Extended) := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.GRange;
