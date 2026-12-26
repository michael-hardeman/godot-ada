--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.LineBase3D;
limited with Godot.Curve;
limited with Godot.Gradient;
limited with Godot.InputEvent;
limited with Godot.ShaderMaterial;

package Godot.Trail3D is

   type Trail3D is new Godot.LineBase3D.LineBase3D with null record;

   type LimitMode is
     (LIMIT_MODE_LIFETIME,
      LIMIT_MODE_MAX_LENGTH,
      LIMIT_MODE_MAX);
   for LimitMode use
     (LIMIT_MODE_LIFETIME => 0,
      LIMIT_MODE_MAX_LENGTH => 1,
      LIMIT_MODE_MAX => 2);
   for LimitMode'Size use 64;

   --  A new Trail3D, like Trail3D.new () in GDScript.
   function Create return Trail3D'Class;

   procedure Set_Width (Self : Godot.Trail3D.Trail3D; Width : Float);

   function Get_Width (Self : Godot.Trail3D.Trail3D) return Float;

   procedure Set_Width_Curve (Self : Godot.Trail3D.Trail3D; Curve_Value : Godot.Curve.Curve'Class);

   function Get_Width_Curve (Self : Godot.Trail3D.Trail3D) return Godot.Curve.Curve'Class;

   procedure Set_Emitting (Self : Godot.Trail3D.Trail3D; Emitting : Boolean);

   function Is_Emitting (Self : Godot.Trail3D.Trail3D) return Boolean;

   procedure Set_Color (Self : Godot.Trail3D.Trail3D; Color_Value : Godot.Color);

   function Get_Color (Self : Godot.Trail3D.Trail3D) return Godot.Color;

   procedure Set_Color_Gradient (Self : Godot.Trail3D.Trail3D; Gradient_Value : Godot.Gradient.Gradient'Class);

   function Get_Color_Gradient (Self : Godot.Trail3D.Trail3D) return Godot.Gradient.Gradient'Class;

   procedure Set_Material_Mode (Self : Godot.Trail3D.Trail3D; Material_Mode : Godot.LineBase3D.MaterialMode);

   function Get_Material_Mode (Self : Godot.Trail3D.Trail3D) return Godot.LineBase3D.MaterialMode;

   procedure Set_Material (Self : Godot.Trail3D.Trail3D; Material : Godot.ShaderMaterial.ShaderMaterial'Class);

   function Get_Material (Self : Godot.Trail3D.Trail3D) return Godot.ShaderMaterial.ShaderMaterial'Class;

   procedure Set_Mesh_Alignment (Self : Godot.Trail3D.Trail3D; Alignment : Godot.LineBase3D.MeshAlignment);

   function Get_Mesh_Alignment (Self : Godot.Trail3D.Trail3D) return Godot.LineBase3D.MeshAlignment;

   procedure Set_Tiling_Multiplier (Self : Godot.Trail3D.Trail3D; Tiling_Multiplier : Float);

   function Get_Tiling_Multiplier (Self : Godot.Trail3D.Trail3D) return Float;

   procedure Set_Tiling_Mode (Self : Godot.Trail3D.Trail3D; Tiling_Mode : Godot.LineBase3D.TilingMode);

   function Get_Tiling_Mode (Self : Godot.Trail3D.Trail3D) return Godot.LineBase3D.TilingMode;

   procedure Clear (Self : Godot.Trail3D.Trail3D);

   procedure Set_Min_Section_Length (Self : Godot.Trail3D.Trail3D; Min_Section_Length : Float);

   function Get_Min_Section_Length (Self : Godot.Trail3D.Trail3D) return Float;

   procedure Set_Limit_Mode (Self : Godot.Trail3D.Trail3D; Limit_Mode : Godot.Trail3D.LimitMode);

   function Get_Limit_Mode (Self : Godot.Trail3D.Trail3D) return Godot.Trail3D.LimitMode;

   procedure Set_Lifetime (Self : Godot.Trail3D.Trail3D; Lifetime : Float);

   function Get_Lifetime (Self : Godot.Trail3D.Trail3D) return Float;

   procedure Set_Max_Length (Self : Godot.Trail3D.Trail3D; Max_Length : Float);

   function Get_Max_Length (Self : Godot.Trail3D.Trail3D) return Float;

   procedure Set_Pin_Uv (Self : Godot.Trail3D.Trail3D; Pin_Uv : Boolean);

   function Get_Pin_Uv (Self : Godot.Trail3D.Trail3D) return Boolean;

   function Get_Current_Length (Self : Godot.Trail3D.Trail3D) return Float;

   --  Make Extended, an Ada type derived from Trail3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Trail3D.Trail3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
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

end Godot.Trail3D;
