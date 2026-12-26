--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;
limited with Godot.ArrayMesh;
limited with Godot.Material;
limited with Godot.Mesh;

package Godot.SurfaceTool is

   type SurfaceTool is new Godot.RefCounted.RefCounted with null record;

   type CustomFormat is
     (CUSTOM_RGBA8_UNORM,
      CUSTOM_RGBA8_SNORM,
      CUSTOM_RG_HALF,
      CUSTOM_RGBA_HALF,
      CUSTOM_R_FLOAT,
      CUSTOM_RG_FLOAT,
      CUSTOM_RGB_FLOAT,
      CUSTOM_RGBA_FLOAT,
      CUSTOM_MAX);
   for CustomFormat use
     (CUSTOM_RGBA8_UNORM => 0,
      CUSTOM_RGBA8_SNORM => 1,
      CUSTOM_RG_HALF => 2,
      CUSTOM_RGBA_HALF => 3,
      CUSTOM_R_FLOAT => 4,
      CUSTOM_RG_FLOAT => 5,
      CUSTOM_RGB_FLOAT => 6,
      CUSTOM_RGBA_FLOAT => 7,
      CUSTOM_MAX => 8);
   for CustomFormat'Size use 64;

   type SkinWeightCount is
     (SKIN_4_WEIGHTS,
      SKIN_8_WEIGHTS);
   for SkinWeightCount use
     (SKIN_4_WEIGHTS => 0,
      SKIN_8_WEIGHTS => 1);
   for SkinWeightCount'Size use 64;

   --  A new SurfaceTool, like SurfaceTool.new () in GDScript.
   function Create return SurfaceTool'Class;

   procedure Set_Skin_Weight_Count (Self : Godot.SurfaceTool.SurfaceTool; Count : Godot.SurfaceTool.SkinWeightCount);

   function Get_Skin_Weight_Count (Self : Godot.SurfaceTool.SurfaceTool) return Godot.SurfaceTool.SkinWeightCount;

   procedure Set_Custom_Format
     (Self          : Godot.SurfaceTool.SurfaceTool;
      Channel_Index : Integer;
      Format        : Godot.SurfaceTool.CustomFormat);

   function Get_Custom_Format
     (Self          : Godot.SurfaceTool.SurfaceTool;
      Channel_Index : Integer) return Godot.SurfaceTool.CustomFormat;

   procedure Begin_Value (Self : Godot.SurfaceTool.SurfaceTool; Primitive : Godot.Mesh.PrimitiveType);

   procedure Add_Vertex (Self : Godot.SurfaceTool.SurfaceTool; Vertex : Godot.Vector3);

   procedure Set_Color (Self : Godot.SurfaceTool.SurfaceTool; Color_Value : Godot.Color);

   procedure Set_Normal (Self : Godot.SurfaceTool.SurfaceTool; Normal : Godot.Vector3);

   procedure Set_Tangent (Self : Godot.SurfaceTool.SurfaceTool; Tangent : Godot.Plane);

   procedure Set_Uv (Self : Godot.SurfaceTool.SurfaceTool; Uv : Godot.Vector2);

   procedure Set_Uv_2 (Self : Godot.SurfaceTool.SurfaceTool; Uv_2 : Godot.Vector2);

   procedure Set_Bones (Self : Godot.SurfaceTool.SurfaceTool; Bones : Godot.PackedInt32Array);

   procedure Set_Weights (Self : Godot.SurfaceTool.SurfaceTool; Weights : Godot.PackedFloat32Array);

   procedure Set_Custom
     (Self          : Godot.SurfaceTool.SurfaceTool;
      Channel_Index : Integer;
      Custom_Color  : Godot.Color);

   procedure Set_Smooth_Group (Self : Godot.SurfaceTool.SurfaceTool; Index : Interfaces.Unsigned_32);

   --  Godot types: Tangents is Array[Plane].
   procedure Add_Triangle_Fan
     (Self     : Godot.SurfaceTool.SurfaceTool;
      Vertices : Godot.PackedVector3Array;
      Uvs      : Godot.PackedVector2Array := Godot.Empty;
      Colors   : Godot.PackedColorArray := Godot.Empty;
      Uv_2s    : Godot.PackedVector2Array := Godot.Empty;
      Normals  : Godot.PackedVector3Array := Godot.Empty;
      Tangents : Godot.GArray := Godot.Empty);

   procedure Add_Index (Self : Godot.SurfaceTool.SurfaceTool; Index : Integer);

   procedure Index (Self : Godot.SurfaceTool.SurfaceTool);

   procedure Deindex (Self : Godot.SurfaceTool.SurfaceTool);

   procedure Generate_Normals (Self : Godot.SurfaceTool.SurfaceTool; Flip : Boolean := False);

   procedure Generate_Tangents (Self : Godot.SurfaceTool.SurfaceTool);

   procedure Optimize_Indices_For_Cache (Self : Godot.SurfaceTool.SurfaceTool);

   function Get_Aabb (Self : Godot.SurfaceTool.SurfaceTool) return Godot.AABB;

   function Generate_Lod
     (Self               : Godot.SurfaceTool.SurfaceTool;
      Nd_Threshold       : Float;
      Target_Index_Count : Integer := 3) return Godot.PackedInt32Array;

   procedure Set_Material (Self : Godot.SurfaceTool.SurfaceTool; Material_Value : Godot.Material.Material'Class);

   function Get_Primitive_Type (Self : Godot.SurfaceTool.SurfaceTool) return Godot.Mesh.PrimitiveType;

   procedure Clear (Self : Godot.SurfaceTool.SurfaceTool);

   procedure Create_From
     (Self     : Godot.SurfaceTool.SurfaceTool;
      Existing : Godot.Mesh.Mesh'Class;
      Surface  : Integer);

   procedure Create_From_Arrays
     (Self           : Godot.SurfaceTool.SurfaceTool;
      Arrays         : Godot.GArray;
      Primitive_Type : Godot.Mesh.PrimitiveType);

   --  Create_From_Arrays with Primitive_Type at its default.
   procedure Create_From_Arrays (Self : Godot.SurfaceTool.SurfaceTool; Arrays : Godot.GArray);

   procedure Create_From_Blend_Shape
     (Self        : Godot.SurfaceTool.SurfaceTool;
      Existing    : Godot.Mesh.Mesh'Class;
      Surface     : Integer;
      Blend_Shape : Godot.GString);

   procedure Append_From
     (Self      : Godot.SurfaceTool.SurfaceTool;
      Existing  : Godot.Mesh.Mesh'Class;
      Surface   : Integer;
      Transform : Godot.Transform3D);

   function Commit
     (Self     : Godot.SurfaceTool.SurfaceTool;
      Existing : Godot.ArrayMesh.ArrayMesh'Class;
      Flags    : Interfaces.Unsigned_64 := 0) return Godot.ArrayMesh.ArrayMesh'Class;

   --  Commit with Existing at its default.
   function Commit
     (Self  : Godot.SurfaceTool.SurfaceTool;
      Flags : Interfaces.Unsigned_64 := 0) return Godot.ArrayMesh.ArrayMesh'Class;

   function Commit_To_Arrays (Self : Godot.SurfaceTool.SurfaceTool) return Godot.GArray;

   --  Make Extended, an Ada type derived from SurfaceTool, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SurfaceTool.SurfaceTool with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "SurfaceTool", Runs_In_Editor, Notification);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.SurfaceTool;
