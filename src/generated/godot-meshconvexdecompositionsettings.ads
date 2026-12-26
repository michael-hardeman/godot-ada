--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;

package Godot.MeshConvexDecompositionSettings is

   type MeshConvexDecompositionSettings is new Godot.RefCounted.RefCounted with null record;

   type Mode is
     (CONVEX_DECOMPOSITION_MODE_VOXEL,
      CONVEX_DECOMPOSITION_MODE_TETRAHEDRON);
   for Mode use
     (CONVEX_DECOMPOSITION_MODE_VOXEL => 0,
      CONVEX_DECOMPOSITION_MODE_TETRAHEDRON => 1);
   for Mode'Size use 64;

   --  A new MeshConvexDecompositionSettings, like MeshConvexDecompositionSettings.new () in GDScript.
   function Create return MeshConvexDecompositionSettings'Class;

   procedure Set_Max_Concavity
     (Self          : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Max_Concavity : Float);

   function Get_Max_Concavity
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Float;

   procedure Set_Symmetry_Planes_Clipping_Bias
     (Self                          : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Symmetry_Planes_Clipping_Bias : Float);

   function Get_Symmetry_Planes_Clipping_Bias
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Float;

   procedure Set_Revolution_Axes_Clipping_Bias
     (Self                          : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Revolution_Axes_Clipping_Bias : Float);

   function Get_Revolution_Axes_Clipping_Bias
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Float;

   procedure Set_Min_Volume_Per_Convex_Hull
     (Self                       : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Min_Volume_Per_Convex_Hull : Float);

   function Get_Min_Volume_Per_Convex_Hull
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Float;

   procedure Set_Resolution
     (Self                       : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Min_Volume_Per_Convex_Hull : Interfaces.Unsigned_32);

   function Get_Resolution
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32;

   procedure Set_Max_Num_Vertices_Per_Convex_Hull
     (Self                             : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Max_Num_Vertices_Per_Convex_Hull : Interfaces.Unsigned_32);

   function Get_Max_Num_Vertices_Per_Convex_Hull
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32;

   procedure Set_Plane_Downsampling
     (Self               : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Plane_Downsampling : Interfaces.Unsigned_32);

   function Get_Plane_Downsampling
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32;

   procedure Set_Convex_Hull_Downsampling
     (Self                     : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Convex_Hull_Downsampling : Interfaces.Unsigned_32);

   function Get_Convex_Hull_Downsampling
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32;

   procedure Set_Normalize_Mesh
     (Self           : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Normalize_Mesh : Boolean);

   function Get_Normalize_Mesh
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Boolean;

   procedure Set_Mode
     (Self       : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Mode_Value : Godot.MeshConvexDecompositionSettings.Mode);

   function Get_Mode
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings)
     return Godot.MeshConvexDecompositionSettings.Mode;

   procedure Set_Convex_Hull_Approximation
     (Self                      : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Convex_Hull_Approximation : Boolean);

   function Get_Convex_Hull_Approximation
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Boolean;

   procedure Set_Max_Convex_Hulls
     (Self             : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Max_Convex_Hulls : Interfaces.Unsigned_32);

   function Get_Max_Convex_Hulls
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32;

   procedure Set_Project_Hull_Vertices
     (Self                  : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Project_Hull_Vertices : Boolean);

   function Get_Project_Hull_Vertices
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Boolean;

   --  Make Extended, an Ada type derived from MeshConvexDecompositionSettings, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.MeshConvexDecompositionSettings;
