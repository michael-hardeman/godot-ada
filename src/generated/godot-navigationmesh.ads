--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;
with Interfaces;
limited with Godot.Mesh;

package Godot.NavigationMesh is

   type NavigationMesh is new Godot.Resource.Resource with null record;

   type SamplePartitionType is
     (SAMPLE_PARTITION_WATERSHED,
      SAMPLE_PARTITION_MONOTONE,
      SAMPLE_PARTITION_LAYERS,
      SAMPLE_PARTITION_MAX);
   for SamplePartitionType use
     (SAMPLE_PARTITION_WATERSHED => 0,
      SAMPLE_PARTITION_MONOTONE => 1,
      SAMPLE_PARTITION_LAYERS => 2,
      SAMPLE_PARTITION_MAX => 3);
   for SamplePartitionType'Size use 64;

   type ParsedGeometryType is
     (PARSED_GEOMETRY_MESH_INSTANCES,
      PARSED_GEOMETRY_STATIC_COLLIDERS,
      PARSED_GEOMETRY_BOTH,
      PARSED_GEOMETRY_MAX);
   for ParsedGeometryType use
     (PARSED_GEOMETRY_MESH_INSTANCES => 0,
      PARSED_GEOMETRY_STATIC_COLLIDERS => 1,
      PARSED_GEOMETRY_BOTH => 2,
      PARSED_GEOMETRY_MAX => 3);
   for ParsedGeometryType'Size use 64;

   type SourceGeometryMode is
     (SOURCE_GEOMETRY_ROOT_NODE_CHILDREN,
      SOURCE_GEOMETRY_GROUPS_WITH_CHILDREN,
      SOURCE_GEOMETRY_GROUPS_EXPLICIT,
      SOURCE_GEOMETRY_MAX);
   for SourceGeometryMode use
     (SOURCE_GEOMETRY_ROOT_NODE_CHILDREN => 0,
      SOURCE_GEOMETRY_GROUPS_WITH_CHILDREN => 1,
      SOURCE_GEOMETRY_GROUPS_EXPLICIT => 2,
      SOURCE_GEOMETRY_MAX => 3);
   for SourceGeometryMode'Size use 64;

   --  A new NavigationMesh, like NavigationMesh.new () in GDScript.
   function Create return NavigationMesh'Class;

   procedure Set_Sample_Partition_Type
     (Self                  : Godot.NavigationMesh.NavigationMesh;
      Sample_Partition_Type : Godot.NavigationMesh.SamplePartitionType);

   function Get_Sample_Partition_Type
     (Self : Godot.NavigationMesh.NavigationMesh) return Godot.NavigationMesh.SamplePartitionType;

   procedure Set_Parsed_Geometry_Type
     (Self          : Godot.NavigationMesh.NavigationMesh;
      Geometry_Type : Godot.NavigationMesh.ParsedGeometryType);

   function Get_Parsed_Geometry_Type
     (Self : Godot.NavigationMesh.NavigationMesh) return Godot.NavigationMesh.ParsedGeometryType;

   procedure Set_Collision_Mask (Self : Godot.NavigationMesh.NavigationMesh; Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask (Self : Godot.NavigationMesh.NavigationMesh) return Interfaces.Unsigned_32;

   procedure Set_Collision_Mask_Value
     (Self         : Godot.NavigationMesh.NavigationMesh;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Collision_Mask_Value
     (Self         : Godot.NavigationMesh.NavigationMesh;
      Layer_Number : Integer) return Boolean;

   procedure Set_Source_Geometry_Mode
     (Self : Godot.NavigationMesh.NavigationMesh;
      Mask : Godot.NavigationMesh.SourceGeometryMode);

   function Get_Source_Geometry_Mode
     (Self : Godot.NavigationMesh.NavigationMesh) return Godot.NavigationMesh.SourceGeometryMode;

   procedure Set_Source_Group_Name (Self : Godot.NavigationMesh.NavigationMesh; Mask : Godot.StringName);

   function Get_Source_Group_Name (Self : Godot.NavigationMesh.NavigationMesh) return Godot.StringName;

   procedure Set_Cell_Size (Self : Godot.NavigationMesh.NavigationMesh; Cell_Size : Float);

   function Get_Cell_Size (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   procedure Set_Cell_Height (Self : Godot.NavigationMesh.NavigationMesh; Cell_Height : Float);

   function Get_Cell_Height (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   procedure Set_Border_Size (Self : Godot.NavigationMesh.NavigationMesh; Border_Size : Float);

   function Get_Border_Size (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   procedure Set_Agent_Height (Self : Godot.NavigationMesh.NavigationMesh; Agent_Height : Float);

   function Get_Agent_Height (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   procedure Set_Agent_Radius (Self : Godot.NavigationMesh.NavigationMesh; Agent_Radius : Float);

   function Get_Agent_Radius (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   procedure Set_Agent_Max_Climb (Self : Godot.NavigationMesh.NavigationMesh; Agent_Max_Climb : Float);

   function Get_Agent_Max_Climb (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   procedure Set_Agent_Max_Slope (Self : Godot.NavigationMesh.NavigationMesh; Agent_Max_Slope : Float);

   function Get_Agent_Max_Slope (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   procedure Set_Region_Min_Size (Self : Godot.NavigationMesh.NavigationMesh; Region_Min_Size : Float);

   function Get_Region_Min_Size (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   procedure Set_Region_Merge_Size (Self : Godot.NavigationMesh.NavigationMesh; Region_Merge_Size : Float);

   function Get_Region_Merge_Size (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   procedure Set_Edge_Max_Length (Self : Godot.NavigationMesh.NavigationMesh; Edge_Max_Length : Float);

   function Get_Edge_Max_Length (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   procedure Set_Edge_Max_Error (Self : Godot.NavigationMesh.NavigationMesh; Edge_Max_Error : Float);

   function Get_Edge_Max_Error (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   procedure Set_Vertices_Per_Polygon (Self : Godot.NavigationMesh.NavigationMesh; Vertices_Per_Polygon : Float);

   function Get_Vertices_Per_Polygon (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   procedure Set_Detail_Sample_Distance (Self : Godot.NavigationMesh.NavigationMesh; Detail_Sample_Dist : Float);

   function Get_Detail_Sample_Distance (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   procedure Set_Detail_Sample_Max_Error
     (Self                    : Godot.NavigationMesh.NavigationMesh;
      Detail_Sample_Max_Error : Float);

   function Get_Detail_Sample_Max_Error (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   procedure Set_Filter_Low_Hanging_Obstacles
     (Self                         : Godot.NavigationMesh.NavigationMesh;
      Filter_Low_Hanging_Obstacles : Boolean);

   function Get_Filter_Low_Hanging_Obstacles (Self : Godot.NavigationMesh.NavigationMesh) return Boolean;

   procedure Set_Filter_Ledge_Spans (Self : Godot.NavigationMesh.NavigationMesh; Filter_Ledge_Spans : Boolean);

   function Get_Filter_Ledge_Spans (Self : Godot.NavigationMesh.NavigationMesh) return Boolean;

   procedure Set_Filter_Walkable_Low_Height_Spans
     (Self                             : Godot.NavigationMesh.NavigationMesh;
      Filter_Walkable_Low_Height_Spans : Boolean);

   function Get_Filter_Walkable_Low_Height_Spans (Self : Godot.NavigationMesh.NavigationMesh) return Boolean;

   procedure Set_Filter_Baking_Aabb (Self : Godot.NavigationMesh.NavigationMesh; Baking_Aabb : Godot.AABB);

   function Get_Filter_Baking_Aabb (Self : Godot.NavigationMesh.NavigationMesh) return Godot.AABB;

   procedure Set_Filter_Baking_Aabb_Offset
     (Self               : Godot.NavigationMesh.NavigationMesh;
      Baking_Aabb_Offset : Godot.Vector3);

   function Get_Filter_Baking_Aabb_Offset (Self : Godot.NavigationMesh.NavigationMesh) return Godot.Vector3;

   procedure Set_Vertices (Self : Godot.NavigationMesh.NavigationMesh; Vertices : Godot.PackedVector3Array);

   function Get_Vertices (Self : Godot.NavigationMesh.NavigationMesh) return Godot.PackedVector3Array;

   procedure Add_Polygon (Self : Godot.NavigationMesh.NavigationMesh; Polygon : Godot.PackedInt32Array);

   function Get_Polygon_Count (Self : Godot.NavigationMesh.NavigationMesh) return Integer;

   function Get_Polygon (Self : Godot.NavigationMesh.NavigationMesh; Idx : Integer) return Godot.PackedInt32Array;

   procedure Clear_Polygons (Self : Godot.NavigationMesh.NavigationMesh);

   procedure Create_From_Mesh (Self : Godot.NavigationMesh.NavigationMesh; Mesh_Value : Godot.Mesh.Mesh'Class);

   procedure Clear (Self : Godot.NavigationMesh.NavigationMesh);

   --  Make Extended, an Ada type derived from NavigationMesh, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationMesh.NavigationMesh with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

      package Shared is new Godot.Classes (Extended, Name, "NavigationMesh", Runs_In_Editor, Notification);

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

end Godot.NavigationMesh;
