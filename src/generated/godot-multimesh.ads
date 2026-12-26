--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.Mesh;

package Godot.MultiMesh is

   type MultiMesh is new Godot.Resource.Resource with null record;

   type TransformFormat is
     (TRANSFORM_2D,
      TRANSFORM_3D);
   for TransformFormat use
     (TRANSFORM_2D => 0,
      TRANSFORM_3D => 1);
   for TransformFormat'Size use 64;

   type PhysicsInterpolationQuality is
     (INTERP_QUALITY_FAST,
      INTERP_QUALITY_HIGH);
   for PhysicsInterpolationQuality use
     (INTERP_QUALITY_FAST => 0,
      INTERP_QUALITY_HIGH => 1);
   for PhysicsInterpolationQuality'Size use 64;

   --  A new MultiMesh, like MultiMesh.new () in GDScript.
   function Create return MultiMesh'Class;

   procedure Set_Mesh (Self : Godot.MultiMesh.MultiMesh; Mesh_Value : Godot.Mesh.Mesh'Class);

   function Get_Mesh (Self : Godot.MultiMesh.MultiMesh) return Godot.Mesh.Mesh'Class;

   procedure Set_Use_Colors (Self : Godot.MultiMesh.MultiMesh; Enable : Boolean);

   function Is_Using_Colors (Self : Godot.MultiMesh.MultiMesh) return Boolean;

   procedure Set_Use_Custom_Data (Self : Godot.MultiMesh.MultiMesh; Enable : Boolean);

   function Is_Using_Custom_Data (Self : Godot.MultiMesh.MultiMesh) return Boolean;

   procedure Set_Transform_Format (Self : Godot.MultiMesh.MultiMesh; Format : Godot.MultiMesh.TransformFormat);

   function Get_Transform_Format (Self : Godot.MultiMesh.MultiMesh) return Godot.MultiMesh.TransformFormat;

   procedure Set_Instance_Count (Self : Godot.MultiMesh.MultiMesh; Count : Integer);

   function Get_Instance_Count (Self : Godot.MultiMesh.MultiMesh) return Integer;

   procedure Set_Visible_Instance_Count (Self : Godot.MultiMesh.MultiMesh; Count : Integer);

   function Get_Visible_Instance_Count (Self : Godot.MultiMesh.MultiMesh) return Integer;

   procedure Set_Physics_Interpolation_Quality
     (Self    : Godot.MultiMesh.MultiMesh;
      Quality : Godot.MultiMesh.PhysicsInterpolationQuality);

   function Get_Physics_Interpolation_Quality
     (Self : Godot.MultiMesh.MultiMesh) return Godot.MultiMesh.PhysicsInterpolationQuality;

   procedure Set_Instance_Transform
     (Self      : Godot.MultiMesh.MultiMesh;
      Instance  : Integer;
      Transform : Godot.Transform3D);

   procedure Set_Instance_Transform_2d
     (Self      : Godot.MultiMesh.MultiMesh;
      Instance  : Integer;
      Transform : Godot.Transform2D);

   function Get_Instance_Transform (Self : Godot.MultiMesh.MultiMesh; Instance : Integer) return Godot.Transform3D;

   function Get_Instance_Transform_2d (Self : Godot.MultiMesh.MultiMesh; Instance : Integer) return Godot.Transform2D;

   procedure Set_Instance_Color
     (Self        : Godot.MultiMesh.MultiMesh;
      Instance    : Integer;
      Color_Value : Godot.Color);

   function Get_Instance_Color (Self : Godot.MultiMesh.MultiMesh; Instance : Integer) return Godot.Color;

   procedure Set_Instance_Custom_Data
     (Self        : Godot.MultiMesh.MultiMesh;
      Instance    : Integer;
      Custom_Data : Godot.Color);

   function Get_Instance_Custom_Data (Self : Godot.MultiMesh.MultiMesh; Instance : Integer) return Godot.Color;

   procedure Reset_Instance_Physics_Interpolation (Self : Godot.MultiMesh.MultiMesh; Instance : Integer);

   procedure Reset_Instances_Physics_Interpolation (Self : Godot.MultiMesh.MultiMesh);

   procedure Set_Custom_Aabb (Self : Godot.MultiMesh.MultiMesh; Aabb_Value : Godot.AABB);

   function Get_Custom_Aabb (Self : Godot.MultiMesh.MultiMesh) return Godot.AABB;

   function Get_Aabb (Self : Godot.MultiMesh.MultiMesh) return Godot.AABB;

   function Get_Buffer (Self : Godot.MultiMesh.MultiMesh) return Godot.PackedFloat32Array;

   procedure Set_Buffer (Self : Godot.MultiMesh.MultiMesh; Buffer : Godot.PackedFloat32Array);

   procedure Set_Buffer_Interpolated
     (Self        : Godot.MultiMesh.MultiMesh;
      Buffer_Curr : Godot.PackedFloat32Array;
      Buffer_Prev : Godot.PackedFloat32Array);

   --  Make Extended, an Ada type derived from MultiMesh, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MultiMesh.MultiMesh with private;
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

end Godot.MultiMesh;
