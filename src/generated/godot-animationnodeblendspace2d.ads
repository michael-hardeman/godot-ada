--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationNode;
with Godot.AnimationRootNode;
with Godot.Callables;
with Godot.Global_Scope;
with Godot.Signals;

package Godot.AnimationNodeBlendSpace2D is

   type AnimationNodeBlendSpace2D is new Godot.AnimationRootNode.AnimationRootNode with null record;

   type BlendMode is
     (BLEND_MODE_INTERPOLATED,
      BLEND_MODE_DISCRETE,
      BLEND_MODE_DISCRETE_CARRY);
   for BlendMode use
     (BLEND_MODE_INTERPOLATED => 0,
      BLEND_MODE_DISCRETE => 1,
      BLEND_MODE_DISCRETE_CARRY => 2);
   for BlendMode'Size use 64;

   type SyncMode is
     (SYNC_MODE_NONE,
      SYNC_MODE_INDEPENDENT,
      SYNC_MODE_CYCLIC_MUTABLE,
      SYNC_MODE_CYCLIC_CONSTANT);
   for SyncMode use
     (SYNC_MODE_NONE => 0,
      SYNC_MODE_INDEPENDENT => 1,
      SYNC_MODE_CYCLIC_MUTABLE => 2,
      SYNC_MODE_CYCLIC_CONSTANT => 3);
   for SyncMode'Size use 64;

   --  A new AnimationNodeBlendSpace2D, like AnimationNodeBlendSpace2D.new () in GDScript.
   function Create return AnimationNodeBlendSpace2D'Class;

   procedure Add_Blend_Point
     (Self     : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Node     : Godot.AnimationRootNode.AnimationRootNode'Class;
      Pos      : Godot.Vector2;
      At_Index : Integer := -1;
      Name     : Godot.StringName := "");

   procedure Set_Blend_Point_Position
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer;
      Pos   : Godot.Vector2);

   function Get_Blend_Point_Position
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer) return Godot.Vector2;

   procedure Set_Blend_Point_Node
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer;
      Node  : Godot.AnimationRootNode.AnimationRootNode'Class);

   function Get_Blend_Point_Node
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer) return Godot.AnimationRootNode.AnimationRootNode'Class;

   procedure Set_Blend_Point_Name
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer;
      Name  : Godot.StringName);

   function Get_Blend_Point_Name
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer) return Godot.StringName;

   function Find_Blend_Point_By_Name
     (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Name : Godot.StringName) return Integer;

   procedure Remove_Blend_Point (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Point : Integer);

   function Get_Blend_Point_Count (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Integer;

   procedure Reorder_Blend_Point
     (Self       : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      From_Index : Integer;
      To_Index   : Integer);

   procedure Add_Triangle
     (Self     : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      X        : Integer;
      Y        : Integer;
      Z        : Integer;
      At_Index : Integer := -1);

   function Get_Triangle_Point
     (Self     : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Triangle : Integer;
      Point    : Integer) return Integer;

   procedure Remove_Triangle (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Triangle : Integer);

   function Get_Triangle_Count (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Integer;

   procedure Set_Min_Space
     (Self      : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Min_Space : Godot.Vector2);

   function Get_Min_Space (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.Vector2;

   procedure Set_Max_Space
     (Self      : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Max_Space : Godot.Vector2);

   function Get_Max_Space (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.Vector2;

   procedure Set_Snap (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Snap : Godot.Vector2);

   function Get_Snap (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.Vector2;

   procedure Set_X_Label (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Text : Godot.GString);

   function Get_X_Label (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.GString;

   procedure Set_Y_Label (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Text : Godot.GString);

   function Get_Y_Label (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.GString;

   procedure Set_Auto_Triangles (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Enable : Boolean);

   function Get_Auto_Triangles (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Boolean;

   procedure Set_Blend_Mode
     (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Mode : Godot.AnimationNodeBlendSpace2D.BlendMode);

   function Get_Blend_Mode
     (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D)
     return Godot.AnimationNodeBlendSpace2D.BlendMode;

   procedure Set_Use_Sync (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Enable : Boolean);

   function Is_Using_Sync (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Boolean;

   procedure Set_Sync_Mode
     (Self      : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Sync_Mode : Godot.AnimationNodeBlendSpace2D.SyncMode);

   function Get_Sync_Mode
     (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D)
     return Godot.AnimationNodeBlendSpace2D.SyncMode;

   procedure Set_Cyclic_Length
     (Self   : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Length : Long_Float);

   function Get_Cyclic_Length (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Long_Float;

   --  Make Extended, an Ada type derived from AnimationNodeBlendSpace2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Child_Nodes :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      Get_Parameter_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Get_Child_By_Name :
        access function
          (Self : in out Extended;
           Name : Godot.StringName)
          return Godot.AnimationNode.AnimationNode'Class := null;
      Get_Parameter_Default_Value :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Godot.Variant := null;
      Is_Parameter_Read_Only :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Boolean := null;
      Process :
        access function
          (Self                : in out Extended;
           Time                : Long_Float;
           Seek                : Boolean;
           Is_External_Seeking : Boolean;
           Test_Only           : Boolean)
          return Long_Float := null;
      Get_Caption :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Has_Filter :
        access function
          (Self : in out Extended)
          return Boolean := null;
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

end Godot.AnimationNodeBlendSpace2D;
