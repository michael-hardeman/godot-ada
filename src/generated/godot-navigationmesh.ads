--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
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

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed forms of Add_Property and Add_Method, for Ada values instead of Variants. A Value, Argument_N
      --  or Result_Type needs To_Variant and From_Variant, which default to the ones visible where you
      --  instantiate (Godot has them for Boolean, Long_Long_Integer, Long_Float, String, Wrapper'Class and
      --  the built-ins); Kind, Kind_N and Result_Kind are their Variant_Type. Instantiate at library level:
      --
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Typed_Property
      --       (Long_Float, TYPE_FLOAT, Speed, Set_Speed);
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, TYPE_FLOAT, Boolean, TYPE_BOOL, Jump);
      --     ...  after Register: Speed_Property.Add ("speed"); Jump_Method.Add ("jump", "height");
      --
      --  More arguments, defaults and static methods take the Variant forms.
      generic
         type Value (<>) is private;
         Kind : Godot.Variant_Type;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
      package Typed_Property is
         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);
      end Typed_Property;

      generic
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended) return Result_Type;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_0 is
         procedure Add (Method_Name : Standard.String);
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Function_2;

      generic
         with procedure Call (Self : in out Extended);
      package Procedure_0 is
         procedure Add (Method_Name : Standard.String);
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      package Procedure_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      package Procedure_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Procedure_2;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.NavigationMesh;
