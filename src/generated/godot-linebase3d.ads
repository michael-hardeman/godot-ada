--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GeometryInstance3D;
limited with Godot.InputEvent;

package Godot.LineBase3D is

   type LineBase3D is new Godot.GeometryInstance3D.GeometryInstance3D with null record;

   type MeshAlignment is
     (MESH_ALIGNMENT_LOCAL,
      MESH_ALIGNMENT_BILLBOARD,
      MESH_ALIGNMENT_MAX);
   for MeshAlignment use
     (MESH_ALIGNMENT_LOCAL => 0,
      MESH_ALIGNMENT_BILLBOARD => 1,
      MESH_ALIGNMENT_MAX => 2);
   for MeshAlignment'Size use 64;

   type TilingMode is
     (TILING_MODE_STRETCH,
      TILING_MODE_TILE,
      TILING_MAX);
   for TilingMode use
     (TILING_MODE_STRETCH => 0,
      TILING_MODE_TILE => 1,
      TILING_MAX => 2);
   for TilingMode'Size use 64;

   type MaterialMode is
     (MATERIAL_MODE_MIX,
      MATERIAL_MODE_ADD,
      MATERIAL_MODE_CUSTOM,
      MATERIAL_MODE_MAX);
   for MaterialMode use
     (MATERIAL_MODE_MIX => 0,
      MATERIAL_MODE_ADD => 1,
      MATERIAL_MODE_CUSTOM => 2,
      MATERIAL_MODE_MAX => 3);
   for MaterialMode'Size use 64;

   --  Make Extended, an Ada type derived from LineBase3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.LineBase3D.LineBase3D with private;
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

end Godot.LineBase3D;
