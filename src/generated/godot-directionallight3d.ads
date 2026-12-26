--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Light3D;
limited with Godot.InputEvent;

package Godot.DirectionalLight3D is

   type DirectionalLight3D is new Godot.Light3D.Light3D with null record;

   type ShadowMode is
     (SHADOW_ORTHOGONAL,
      SHADOW_PARALLEL_2_SPLITS,
      SHADOW_PARALLEL_4_SPLITS);
   for ShadowMode use
     (SHADOW_ORTHOGONAL => 0,
      SHADOW_PARALLEL_2_SPLITS => 1,
      SHADOW_PARALLEL_4_SPLITS => 2);
   for ShadowMode'Size use 64;

   type SkyMode is
     (SKY_MODE_LIGHT_AND_SKY,
      SKY_MODE_LIGHT_ONLY,
      SKY_MODE_SKY_ONLY);
   for SkyMode use
     (SKY_MODE_LIGHT_AND_SKY => 0,
      SKY_MODE_LIGHT_ONLY => 1,
      SKY_MODE_SKY_ONLY => 2);
   for SkyMode'Size use 64;

   --  A new DirectionalLight3D, like DirectionalLight3D.new () in GDScript.
   function Create return DirectionalLight3D'Class;

   procedure Set_Shadow_Mode
     (Self : Godot.DirectionalLight3D.DirectionalLight3D;
      Mode : Godot.DirectionalLight3D.ShadowMode);

   function Get_Shadow_Mode
     (Self : Godot.DirectionalLight3D.DirectionalLight3D) return Godot.DirectionalLight3D.ShadowMode;

   procedure Set_Blend_Splits (Self : Godot.DirectionalLight3D.DirectionalLight3D; Enabled : Boolean);

   function Is_Blend_Splits_Enabled (Self : Godot.DirectionalLight3D.DirectionalLight3D) return Boolean;

   procedure Set_Sky_Mode
     (Self : Godot.DirectionalLight3D.DirectionalLight3D;
      Mode : Godot.DirectionalLight3D.SkyMode);

   function Get_Sky_Mode (Self : Godot.DirectionalLight3D.DirectionalLight3D) return Godot.DirectionalLight3D.SkyMode;

   --  Make Extended, an Ada type derived from DirectionalLight3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.DirectionalLight3D.DirectionalLight3D with private;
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

end Godot.DirectionalLight3D;
