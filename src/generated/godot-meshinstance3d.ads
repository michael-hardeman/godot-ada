--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GeometryInstance3D;
limited with Godot.ArrayMesh;
limited with Godot.InputEvent;
limited with Godot.Material;
limited with Godot.Mesh;
limited with Godot.MeshConvexDecompositionSettings;
limited with Godot.Skin;
limited with Godot.SkinReference;

package Godot.MeshInstance3D is

   type MeshInstance3D is new Godot.GeometryInstance3D.GeometryInstance3D with null record;

   --  A new MeshInstance3D, like MeshInstance3D.new () in GDScript.
   function Create return MeshInstance3D'Class;

   procedure Set_Mesh (Self : Godot.MeshInstance3D.MeshInstance3D; Mesh_Value : Godot.Mesh.Mesh'Class);

   function Get_Mesh (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.Mesh.Mesh'Class;

   procedure Set_Skeleton_Path (Self : Godot.MeshInstance3D.MeshInstance3D; Skeleton_Path : Godot.NodePath);

   function Get_Skeleton_Path (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.NodePath;

   procedure Set_Skin (Self : Godot.MeshInstance3D.MeshInstance3D; Skin_Value : Godot.Skin.Skin'Class);

   function Get_Skin (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.Skin.Skin'Class;

   function Get_Skin_Reference
     (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.SkinReference.SkinReference'Class;

   function Get_Surface_Override_Material_Count (Self : Godot.MeshInstance3D.MeshInstance3D) return Integer;

   procedure Set_Surface_Override_Material
     (Self           : Godot.MeshInstance3D.MeshInstance3D;
      Surface        : Integer;
      Material_Value : Godot.Material.Material'Class);

   function Get_Surface_Override_Material
     (Self    : Godot.MeshInstance3D.MeshInstance3D;
      Surface : Integer) return Godot.Material.Material'Class;

   function Get_Active_Material
     (Self    : Godot.MeshInstance3D.MeshInstance3D;
      Surface : Integer) return Godot.Material.Material'Class;

   procedure Create_Trimesh_Collision (Self : Godot.MeshInstance3D.MeshInstance3D);

   procedure Create_Convex_Collision
     (Self     : Godot.MeshInstance3D.MeshInstance3D;
      Clean    : Boolean := True;
      Simplify : Boolean := False);

   procedure Create_Multiple_Convex_Collisions
     (Self     : Godot.MeshInstance3D.MeshInstance3D;
      Settings : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings'Class);

   function Get_Blend_Shape_Count (Self : Godot.MeshInstance3D.MeshInstance3D) return Integer;

   function Find_Blend_Shape_By_Name
     (Self : Godot.MeshInstance3D.MeshInstance3D;
      Name : Godot.StringName) return Integer;

   function Get_Blend_Shape_Value
     (Self            : Godot.MeshInstance3D.MeshInstance3D;
      Blend_Shape_Idx : Integer) return Float;

   procedure Set_Blend_Shape_Value
     (Self            : Godot.MeshInstance3D.MeshInstance3D;
      Blend_Shape_Idx : Integer;
      Value           : Float);

   procedure Create_Debug_Tangents (Self : Godot.MeshInstance3D.MeshInstance3D);

   function Bake_Mesh_From_Current_Blend_Shape_Mix
     (Self     : Godot.MeshInstance3D.MeshInstance3D;
      Existing : Godot.ArrayMesh.ArrayMesh'Class) return Godot.ArrayMesh.ArrayMesh'Class;

   function Bake_Mesh_From_Current_Skeleton_Pose
     (Self     : Godot.MeshInstance3D.MeshInstance3D;
      Existing : Godot.ArrayMesh.ArrayMesh'Class) return Godot.ArrayMesh.ArrayMesh'Class;

   --  Make Extended, an Ada type derived from MeshInstance3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MeshInstance3D.MeshInstance3D with private;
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

end Godot.MeshInstance3D;
