--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.Gradient is

   type Gradient is new Godot.Resource.Resource with null record;

   type InterpolationMode is
     (GRADIENT_INTERPOLATE_LINEAR,
      GRADIENT_INTERPOLATE_CONSTANT,
      GRADIENT_INTERPOLATE_CUBIC);
   for InterpolationMode use
     (GRADIENT_INTERPOLATE_LINEAR => 0,
      GRADIENT_INTERPOLATE_CONSTANT => 1,
      GRADIENT_INTERPOLATE_CUBIC => 2);
   for InterpolationMode'Size use 64;

   type ColorSpace is
     (GRADIENT_COLOR_SPACE_SRGB,
      GRADIENT_COLOR_SPACE_LINEAR_SRGB,
      GRADIENT_COLOR_SPACE_OKLAB);
   for ColorSpace use
     (GRADIENT_COLOR_SPACE_SRGB => 0,
      GRADIENT_COLOR_SPACE_LINEAR_SRGB => 1,
      GRADIENT_COLOR_SPACE_OKLAB => 2);
   for ColorSpace'Size use 64;

   --  A new Gradient, like Gradient.new () in GDScript.
   function Create return Gradient'Class;

   procedure Add_Point
     (Self        : Godot.Gradient.Gradient;
      Offset      : Float;
      Color_Value : Godot.Color);

   procedure Remove_Point (Self : Godot.Gradient.Gradient; Point : Integer);

   procedure Set_Offset
     (Self   : Godot.Gradient.Gradient;
      Point  : Integer;
      Offset : Float);

   function Get_Offset (Self : Godot.Gradient.Gradient; Point : Integer) return Float;

   procedure Reverse_Value (Self : Godot.Gradient.Gradient);

   procedure Set_Color
     (Self        : Godot.Gradient.Gradient;
      Point       : Integer;
      Color_Value : Godot.Color);

   function Get_Color (Self : Godot.Gradient.Gradient; Point : Integer) return Godot.Color;

   function Sample (Self : Godot.Gradient.Gradient; Offset : Float) return Godot.Color;

   function Get_Point_Count (Self : Godot.Gradient.Gradient) return Integer;

   procedure Set_Offsets (Self : Godot.Gradient.Gradient; Offsets : Godot.PackedFloat32Array);

   function Get_Offsets (Self : Godot.Gradient.Gradient) return Godot.PackedFloat32Array;

   procedure Set_Colors (Self : Godot.Gradient.Gradient; Colors : Godot.PackedColorArray);

   function Get_Colors (Self : Godot.Gradient.Gradient) return Godot.PackedColorArray;

   procedure Set_Interpolation_Mode
     (Self               : Godot.Gradient.Gradient;
      Interpolation_Mode : Godot.Gradient.InterpolationMode);

   function Get_Interpolation_Mode (Self : Godot.Gradient.Gradient) return Godot.Gradient.InterpolationMode;

   procedure Set_Interpolation_Color_Space
     (Self                      : Godot.Gradient.Gradient;
      Interpolation_Color_Space : Godot.Gradient.ColorSpace);

   function Get_Interpolation_Color_Space (Self : Godot.Gradient.Gradient) return Godot.Gradient.ColorSpace;

   --  Make Extended, an Ada type derived from Gradient, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Gradient.Gradient with private;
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

end Godot.Gradient;
