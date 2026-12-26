--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node3D;
limited with Godot.InputEvent;
limited with Godot.JavaObject;
limited with Godot.SubViewport;

package Godot.OpenXRCompositionLayer is

   type OpenXRCompositionLayer is new Godot.Node3D.Node3D with null record;

   type Filter is
     (FILTER_NEAREST,
      FILTER_LINEAR,
      FILTER_CUBIC);
   for Filter use
     (FILTER_NEAREST => 0,
      FILTER_LINEAR => 1,
      FILTER_CUBIC => 2);
   for Filter'Size use 64;

   type MipmapMode is
     (MIPMAP_MODE_DISABLED,
      MIPMAP_MODE_NEAREST,
      MIPMAP_MODE_LINEAR);
   for MipmapMode use
     (MIPMAP_MODE_DISABLED => 0,
      MIPMAP_MODE_NEAREST => 1,
      MIPMAP_MODE_LINEAR => 2);
   for MipmapMode'Size use 64;

   type Wrap is
     (WRAP_CLAMP_TO_BORDER,
      WRAP_CLAMP_TO_EDGE,
      WRAP_REPEAT,
      WRAP_MIRRORED_REPEAT,
      WRAP_MIRROR_CLAMP_TO_EDGE);
   for Wrap use
     (WRAP_CLAMP_TO_BORDER => 0,
      WRAP_CLAMP_TO_EDGE => 1,
      WRAP_REPEAT => 2,
      WRAP_MIRRORED_REPEAT => 3,
      WRAP_MIRROR_CLAMP_TO_EDGE => 4);
   for Wrap'Size use 64;

   type Swizzle is
     (SWIZZLE_RED,
      SWIZZLE_GREEN,
      SWIZZLE_BLUE,
      SWIZZLE_ALPHA,
      SWIZZLE_ZERO,
      SWIZZLE_ONE);
   for Swizzle use
     (SWIZZLE_RED => 0,
      SWIZZLE_GREEN => 1,
      SWIZZLE_BLUE => 2,
      SWIZZLE_ALPHA => 3,
      SWIZZLE_ZERO => 4,
      SWIZZLE_ONE => 5);
   for Swizzle'Size use 64;

   type EyeVisibility is
     (EYE_VISIBILITY_BOTH,
      EYE_VISIBILITY_LEFT,
      EYE_VISIBILITY_RIGHT);
   for EyeVisibility use
     (EYE_VISIBILITY_BOTH => 0,
      EYE_VISIBILITY_LEFT => 1,
      EYE_VISIBILITY_RIGHT => 2);
   for EyeVisibility'Size use 64;

   procedure Set_Layer_Viewport
     (Self     : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Viewport : Godot.SubViewport.SubViewport'Class);

   function Get_Layer_Viewport
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.SubViewport.SubViewport'Class;

   procedure Set_Use_Android_Surface (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer; Enable : Boolean);

   function Get_Use_Android_Surface (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Boolean;

   procedure Set_Android_Surface_Size
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Size : Godot.Vector2i);

   function Get_Android_Surface_Size
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.Vector2i;

   procedure Set_Enable_Hole_Punch (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer; Enable : Boolean);

   function Get_Enable_Hole_Punch (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Boolean;

   procedure Set_Sort_Order (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer; Order : Integer);

   function Get_Sort_Order (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Integer;

   procedure Set_Alpha_Blend (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer; Enabled : Boolean);

   function Get_Alpha_Blend (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Boolean;

   function Get_Android_Surface
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.JavaObject.JavaObject'Class;

   function Is_Natively_Supported (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Boolean;

   function Is_Protected_Content (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Boolean;

   procedure Set_Protected_Content
     (Self              : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Protected_Content : Boolean);

   procedure Set_Min_Filter
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Filter);

   function Get_Min_Filter
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Filter;

   procedure Set_Mag_Filter
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Filter);

   function Get_Mag_Filter
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Filter;

   procedure Set_Mipmap_Mode
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.MipmapMode);

   function Get_Mipmap_Mode
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.MipmapMode;

   procedure Set_Horizontal_Wrap
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Wrap);

   function Get_Horizontal_Wrap
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Wrap;

   procedure Set_Vertical_Wrap
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Wrap);

   function Get_Vertical_Wrap
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Wrap;

   procedure Set_Red_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Swizzle);

   function Get_Red_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Swizzle;

   procedure Set_Green_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Swizzle);

   function Get_Green_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Swizzle;

   procedure Set_Blue_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Swizzle);

   function Get_Blue_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Swizzle;

   procedure Set_Alpha_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Swizzle);

   function Get_Alpha_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Swizzle;

   procedure Set_Max_Anisotropy (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer; Value : Float);

   function Get_Max_Anisotropy (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Float;

   procedure Set_Border_Color (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer; Color_Value : Godot.Color);

   function Get_Border_Color (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.Color;

   procedure Set_Eye_Visibility
     (Self           : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Eye_Visibility : Godot.OpenXRCompositionLayer.EyeVisibility);

   function Get_Eye_Visibility
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.EyeVisibility;

   function Intersects_Ray
     (Self      : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Origin    : Godot.Vector3;
      Direction : Godot.Vector3) return Godot.Vector2;

   --  Make Extended, an Ada type derived from OpenXRCompositionLayer, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRCompositionLayer.OpenXRCompositionLayer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

end Godot.OpenXRCompositionLayer;
