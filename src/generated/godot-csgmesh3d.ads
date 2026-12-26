--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CSGPrimitive3D;
limited with Godot.InputEvent;
limited with Godot.Material;
limited with Godot.Mesh;

package Godot.CSGMesh3D is

   type CSGMesh3D is new Godot.CSGPrimitive3D.CSGPrimitive3D with null record;

   --  A new CSGMesh3D, like CSGMesh3D.new () in GDScript.
   function Create return CSGMesh3D'Class;

   procedure Set_Mesh (Self : Godot.CSGMesh3D.CSGMesh3D; Mesh_Value : Godot.Mesh.Mesh'Class);

   function Get_Mesh (Self : Godot.CSGMesh3D.CSGMesh3D) return Godot.Mesh.Mesh'Class;

   procedure Set_Material (Self : Godot.CSGMesh3D.CSGMesh3D; Material_Value : Godot.Material.Material'Class);

   function Get_Material (Self : Godot.CSGMesh3D.CSGMesh3D) return Godot.Material.Material'Class;

   --  Make Extended, an Ada type derived from CSGMesh3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CSGMesh3D.CSGMesh3D with private;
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

end Godot.CSGMesh3D;
