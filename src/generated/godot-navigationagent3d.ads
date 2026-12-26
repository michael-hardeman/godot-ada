--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Signals;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.NavigationPathQueryParameters3D;
limited with Godot.NavigationPathQueryResult3D;

package Godot.NavigationAgent3D is

   type NavigationAgent3D is new Godot.Node.Node with null record;

   --  A new NavigationAgent3D, like NavigationAgent3D.new () in GDScript.
   function Create return NavigationAgent3D'Class;

   function Get_Rid (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.RID;

   procedure Set_Avoidance_Enabled (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean);

   function Get_Avoidance_Enabled (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   procedure Set_Path_Desired_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Desired_Distance : Float);

   function Get_Path_Desired_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Target_Desired_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Desired_Distance : Float);

   function Get_Target_Desired_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Radius (Self : Godot.NavigationAgent3D.NavigationAgent3D; Radius : Float);

   function Get_Radius (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Height (Self : Godot.NavigationAgent3D.NavigationAgent3D; Height : Float);

   function Get_Height (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Path_Height_Offset (Self : Godot.NavigationAgent3D.NavigationAgent3D; Path_Height_Offset : Float);

   function Get_Path_Height_Offset (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Use_3d_Avoidance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean);

   function Get_Use_3d_Avoidance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   procedure Set_Keep_Y_Velocity (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean);

   function Get_Keep_Y_Velocity (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   procedure Set_Neighbor_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Neighbor_Distance : Float);

   function Get_Neighbor_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Max_Neighbors (Self : Godot.NavigationAgent3D.NavigationAgent3D; Max_Neighbors : Integer);

   function Get_Max_Neighbors (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Integer;

   procedure Set_Time_Horizon_Agents (Self : Godot.NavigationAgent3D.NavigationAgent3D; Time_Horizon : Float);

   function Get_Time_Horizon_Agents (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Time_Horizon_Obstacles (Self : Godot.NavigationAgent3D.NavigationAgent3D; Time_Horizon : Float);

   function Get_Time_Horizon_Obstacles (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Max_Speed (Self : Godot.NavigationAgent3D.NavigationAgent3D; Max_Speed : Float);

   function Get_Max_Speed (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Path_Max_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Max_Speed : Float);

   function Get_Path_Max_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Navigation_Layers
     (Self              : Godot.NavigationAgent3D.NavigationAgent3D;
      Navigation_Layers : Interfaces.Unsigned_32);

   function Get_Navigation_Layers (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Interfaces.Unsigned_32;

   procedure Set_Navigation_Layer_Value
     (Self         : Godot.NavigationAgent3D.NavigationAgent3D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Navigation_Layer_Value
     (Self         : Godot.NavigationAgent3D.NavigationAgent3D;
      Layer_Number : Integer) return Boolean;

   procedure Set_Pathfinding_Algorithm
     (Self                  : Godot.NavigationAgent3D.NavigationAgent3D;
      Pathfinding_Algorithm : Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm);

   function Get_Pathfinding_Algorithm
     (Self : Godot.NavigationAgent3D.NavigationAgent3D)
     return Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm;

   procedure Set_Path_Postprocessing
     (Self                : Godot.NavigationAgent3D.NavigationAgent3D;
      Path_Postprocessing : Godot.NavigationPathQueryParameters3D.PathPostProcessing);

   function Get_Path_Postprocessing
     (Self : Godot.NavigationAgent3D.NavigationAgent3D)
     return Godot.NavigationPathQueryParameters3D.PathPostProcessing;

   procedure Set_Path_Metadata_Flags
     (Self  : Godot.NavigationAgent3D.NavigationAgent3D;
      Flags : Godot.NavigationPathQueryParameters3D.PathMetadataFlags);

   function Get_Path_Metadata_Flags
     (Self : Godot.NavigationAgent3D.NavigationAgent3D)
     return Godot.NavigationPathQueryParameters3D.PathMetadataFlags;

   procedure Set_Navigation_Map (Self : Godot.NavigationAgent3D.NavigationAgent3D; Navigation_Map : Godot.RID);

   function Get_Navigation_Map (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.RID;

   procedure Set_Target_Position (Self : Godot.NavigationAgent3D.NavigationAgent3D; Position : Godot.Vector3);

   function Get_Target_Position (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Vector3;

   procedure Set_Simplify_Path (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean);

   function Get_Simplify_Path (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   procedure Set_Simplify_Epsilon (Self : Godot.NavigationAgent3D.NavigationAgent3D; Epsilon : Float);

   function Get_Simplify_Epsilon (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Path_Return_Max_Length (Self : Godot.NavigationAgent3D.NavigationAgent3D; Length : Float);

   function Get_Path_Return_Max_Length (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Path_Return_Max_Radius (Self : Godot.NavigationAgent3D.NavigationAgent3D; Radius : Float);

   function Get_Path_Return_Max_Radius (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Path_Search_Max_Polygons (Self : Godot.NavigationAgent3D.NavigationAgent3D; Max_Polygons : Integer);

   function Get_Path_Search_Max_Polygons (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Integer;

   procedure Set_Path_Search_Max_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Distance : Float);

   function Get_Path_Search_Max_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   function Get_Path_Length (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   function Get_Next_Path_Position (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Vector3;

   procedure Set_Velocity_Forced (Self : Godot.NavigationAgent3D.NavigationAgent3D; Velocity : Godot.Vector3);

   procedure Set_Velocity (Self : Godot.NavigationAgent3D.NavigationAgent3D; Velocity : Godot.Vector3);

   function Get_Velocity (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Vector3;

   function Distance_To_Target (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   function Get_Current_Navigation_Result
     (Self : Godot.NavigationAgent3D.NavigationAgent3D)
     return Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D'Class;

   function Get_Current_Navigation_Path
     (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.PackedVector3Array;

   function Get_Current_Navigation_Path_Index (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Integer;

   function Is_Target_Reached (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   function Is_Target_Reachable (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   function Is_Navigation_Finished (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   function Get_Final_Position (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Vector3;

   procedure Set_Avoidance_Layers (Self : Godot.NavigationAgent3D.NavigationAgent3D; Layers : Interfaces.Unsigned_32);

   function Get_Avoidance_Layers (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Interfaces.Unsigned_32;

   procedure Set_Avoidance_Mask (Self : Godot.NavigationAgent3D.NavigationAgent3D; Mask : Interfaces.Unsigned_32);

   function Get_Avoidance_Mask (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Interfaces.Unsigned_32;

   procedure Set_Avoidance_Layer_Value
     (Self         : Godot.NavigationAgent3D.NavigationAgent3D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Avoidance_Layer_Value
     (Self         : Godot.NavigationAgent3D.NavigationAgent3D;
      Layer_Number : Integer) return Boolean;

   procedure Set_Avoidance_Mask_Value
     (Self        : Godot.NavigationAgent3D.NavigationAgent3D;
      Mask_Number : Integer;
      Value       : Boolean);

   function Get_Avoidance_Mask_Value
     (Self        : Godot.NavigationAgent3D.NavigationAgent3D;
      Mask_Number : Integer) return Boolean;

   procedure Set_Avoidance_Priority (Self : Godot.NavigationAgent3D.NavigationAgent3D; Priority : Float);

   function Get_Avoidance_Priority (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Debug_Enabled (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean);

   function Get_Debug_Enabled (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   procedure Set_Debug_Use_Custom (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean);

   function Get_Debug_Use_Custom (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   procedure Set_Debug_Path_Custom_Color
     (Self        : Godot.NavigationAgent3D.NavigationAgent3D;
      Color_Value : Godot.Color);

   function Get_Debug_Path_Custom_Color (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Color;

   procedure Set_Debug_Path_Custom_Point_Size (Self : Godot.NavigationAgent3D.NavigationAgent3D; Point_Size : Float);

   function Get_Debug_Path_Custom_Point_Size (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  Make Extended, an Ada type derived from NavigationAgent3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationAgent3D.NavigationAgent3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.NavigationAgent3D;
