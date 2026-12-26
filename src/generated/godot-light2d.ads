--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node2D;
limited with Godot.InputEvent;

package Godot.Light2D is

   type Light2D is new Godot.Node2D.Node2D with null record;

   type ShadowFilter is
     (SHADOW_FILTER_NONE,
      SHADOW_FILTER_PCF5,
      SHADOW_FILTER_PCF13);
   for ShadowFilter use
     (SHADOW_FILTER_NONE => 0,
      SHADOW_FILTER_PCF5 => 1,
      SHADOW_FILTER_PCF13 => 2);
   for ShadowFilter'Size use 64;

   type BlendMode is
     (BLEND_MODE_ADD,
      BLEND_MODE_SUB,
      BLEND_MODE_MIX);
   for BlendMode use
     (BLEND_MODE_ADD => 0,
      BLEND_MODE_SUB => 1,
      BLEND_MODE_MIX => 2);
   for BlendMode'Size use 64;

   procedure Set_Enabled (Self : Godot.Light2D.Light2D; Enabled : Boolean);

   function Is_Enabled (Self : Godot.Light2D.Light2D) return Boolean;

   procedure Set_Editor_Only (Self : Godot.Light2D.Light2D; Editor_Only : Boolean);

   function Is_Editor_Only (Self : Godot.Light2D.Light2D) return Boolean;

   procedure Set_Color (Self : Godot.Light2D.Light2D; Color_Value : Godot.Color);

   function Get_Color (Self : Godot.Light2D.Light2D) return Godot.Color;

   procedure Set_Energy (Self : Godot.Light2D.Light2D; Energy : Float);

   function Get_Energy (Self : Godot.Light2D.Light2D) return Float;

   procedure Set_Z_Range_Min (Self : Godot.Light2D.Light2D; Z : Integer);

   function Get_Z_Range_Min (Self : Godot.Light2D.Light2D) return Integer;

   procedure Set_Z_Range_Max (Self : Godot.Light2D.Light2D; Z : Integer);

   function Get_Z_Range_Max (Self : Godot.Light2D.Light2D) return Integer;

   procedure Set_Layer_Range_Min (Self : Godot.Light2D.Light2D; Layer : Integer);

   function Get_Layer_Range_Min (Self : Godot.Light2D.Light2D) return Integer;

   procedure Set_Layer_Range_Max (Self : Godot.Light2D.Light2D; Layer : Integer);

   function Get_Layer_Range_Max (Self : Godot.Light2D.Light2D) return Integer;

   procedure Set_Item_Cull_Mask (Self : Godot.Light2D.Light2D; Item_Cull_Mask : Integer);

   function Get_Item_Cull_Mask (Self : Godot.Light2D.Light2D) return Integer;

   procedure Set_Item_Shadow_Cull_Mask (Self : Godot.Light2D.Light2D; Item_Shadow_Cull_Mask : Integer);

   function Get_Item_Shadow_Cull_Mask (Self : Godot.Light2D.Light2D) return Integer;

   procedure Set_Shadow_Enabled (Self : Godot.Light2D.Light2D; Enabled : Boolean);

   function Is_Shadow_Enabled (Self : Godot.Light2D.Light2D) return Boolean;

   procedure Set_Shadow_Smooth (Self : Godot.Light2D.Light2D; Smooth : Float);

   function Get_Shadow_Smooth (Self : Godot.Light2D.Light2D) return Float;

   procedure Set_Shadow_Filter (Self : Godot.Light2D.Light2D; Filter : Godot.Light2D.ShadowFilter);

   function Get_Shadow_Filter (Self : Godot.Light2D.Light2D) return Godot.Light2D.ShadowFilter;

   procedure Set_Shadow_Color (Self : Godot.Light2D.Light2D; Shadow_Color : Godot.Color);

   function Get_Shadow_Color (Self : Godot.Light2D.Light2D) return Godot.Color;

   procedure Set_Blend_Mode (Self : Godot.Light2D.Light2D; Mode : Godot.Light2D.BlendMode);

   function Get_Blend_Mode (Self : Godot.Light2D.Light2D) return Godot.Light2D.BlendMode;

   procedure Set_Height (Self : Godot.Light2D.Light2D; Height : Float);

   function Get_Height (Self : Godot.Light2D.Light2D) return Float;

   --  Make Extended, an Ada type derived from Light2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Light2D.Light2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

end Godot.Light2D;
