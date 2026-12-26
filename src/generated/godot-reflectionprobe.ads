--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualInstance3D;
with Interfaces;
limited with Godot.InputEvent;

package Godot.ReflectionProbe is

   type ReflectionProbe is new Godot.VisualInstance3D.VisualInstance3D with null record;

   type UpdateMode is
     (UPDATE_ONCE,
      UPDATE_ALWAYS);
   for UpdateMode use
     (UPDATE_ONCE => 0,
      UPDATE_ALWAYS => 1);
   for UpdateMode'Size use 64;

   type AmbientMode is
     (AMBIENT_DISABLED,
      AMBIENT_ENVIRONMENT,
      AMBIENT_COLOR);
   for AmbientMode use
     (AMBIENT_DISABLED => 0,
      AMBIENT_ENVIRONMENT => 1,
      AMBIENT_COLOR => 2);
   for AmbientMode'Size use 64;

   --  A new ReflectionProbe, like ReflectionProbe.new () in GDScript.
   function Create return ReflectionProbe'Class;

   procedure Set_Intensity (Self : Godot.ReflectionProbe.ReflectionProbe; Intensity : Float);

   function Get_Intensity (Self : Godot.ReflectionProbe.ReflectionProbe) return Float;

   procedure Set_Blend_Distance (Self : Godot.ReflectionProbe.ReflectionProbe; Blend_Distance : Float);

   function Get_Blend_Distance (Self : Godot.ReflectionProbe.ReflectionProbe) return Float;

   procedure Set_Ambient_Mode
     (Self    : Godot.ReflectionProbe.ReflectionProbe;
      Ambient : Godot.ReflectionProbe.AmbientMode);

   function Get_Ambient_Mode (Self : Godot.ReflectionProbe.ReflectionProbe) return Godot.ReflectionProbe.AmbientMode;

   procedure Set_Ambient_Color (Self : Godot.ReflectionProbe.ReflectionProbe; Ambient : Godot.Color);

   function Get_Ambient_Color (Self : Godot.ReflectionProbe.ReflectionProbe) return Godot.Color;

   procedure Set_Ambient_Color_Energy (Self : Godot.ReflectionProbe.ReflectionProbe; Ambient_Energy : Float);

   function Get_Ambient_Color_Energy (Self : Godot.ReflectionProbe.ReflectionProbe) return Float;

   procedure Set_Max_Distance (Self : Godot.ReflectionProbe.ReflectionProbe; Max_Distance : Float);

   function Get_Max_Distance (Self : Godot.ReflectionProbe.ReflectionProbe) return Float;

   procedure Set_Mesh_Lod_Threshold (Self : Godot.ReflectionProbe.ReflectionProbe; Ratio : Float);

   function Get_Mesh_Lod_Threshold (Self : Godot.ReflectionProbe.ReflectionProbe) return Float;

   procedure Set_Size (Self : Godot.ReflectionProbe.ReflectionProbe; Size : Godot.Vector3);

   function Get_Size (Self : Godot.ReflectionProbe.ReflectionProbe) return Godot.Vector3;

   procedure Set_Origin_Offset (Self : Godot.ReflectionProbe.ReflectionProbe; Origin_Offset : Godot.Vector3);

   function Get_Origin_Offset (Self : Godot.ReflectionProbe.ReflectionProbe) return Godot.Vector3;

   procedure Set_As_Interior (Self : Godot.ReflectionProbe.ReflectionProbe; Enable : Boolean);

   function Is_Set_As_Interior (Self : Godot.ReflectionProbe.ReflectionProbe) return Boolean;

   procedure Set_Enable_Box_Projection (Self : Godot.ReflectionProbe.ReflectionProbe; Enable : Boolean);

   function Is_Box_Projection_Enabled (Self : Godot.ReflectionProbe.ReflectionProbe) return Boolean;

   procedure Set_Enable_Shadows (Self : Godot.ReflectionProbe.ReflectionProbe; Enable : Boolean);

   function Are_Shadows_Enabled (Self : Godot.ReflectionProbe.ReflectionProbe) return Boolean;

   procedure Set_Cull_Mask (Self : Godot.ReflectionProbe.ReflectionProbe; Layers : Interfaces.Unsigned_32);

   function Get_Cull_Mask (Self : Godot.ReflectionProbe.ReflectionProbe) return Interfaces.Unsigned_32;

   procedure Set_Reflection_Mask (Self : Godot.ReflectionProbe.ReflectionProbe; Layers : Interfaces.Unsigned_32);

   function Get_Reflection_Mask (Self : Godot.ReflectionProbe.ReflectionProbe) return Interfaces.Unsigned_32;

   procedure Set_Update_Mode (Self : Godot.ReflectionProbe.ReflectionProbe; Mode : Godot.ReflectionProbe.UpdateMode);

   function Get_Update_Mode (Self : Godot.ReflectionProbe.ReflectionProbe) return Godot.ReflectionProbe.UpdateMode;

   --  Make Extended, an Ada type derived from ReflectionProbe, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ReflectionProbe.ReflectionProbe with private;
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

end Godot.ReflectionProbe;
