--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Shader;
with Godot.Signals;
limited with Godot.VisualShaderNode;

package Godot.VisualShader is

   type VisualShader is new Godot.Shader.Shader with null record;

   NODE_ID_INVALID : constant := -1;
   NODE_ID_OUTPUT : constant := 0;

   type Type_Kind is
     (TYPE_VERTEX,
      TYPE_FRAGMENT,
      TYPE_LIGHT,
      TYPE_START,
      TYPE_PROCESS,
      TYPE_COLLIDE,
      TYPE_START_CUSTOM,
      TYPE_PROCESS_CUSTOM,
      TYPE_SKY,
      TYPE_FOG,
      TYPE_TEXTURE_BLIT,
      TYPE_MAX);
   for Type_Kind use
     (TYPE_VERTEX => 0,
      TYPE_FRAGMENT => 1,
      TYPE_LIGHT => 2,
      TYPE_START => 3,
      TYPE_PROCESS => 4,
      TYPE_COLLIDE => 5,
      TYPE_START_CUSTOM => 6,
      TYPE_PROCESS_CUSTOM => 7,
      TYPE_SKY => 8,
      TYPE_FOG => 9,
      TYPE_TEXTURE_BLIT => 10,
      TYPE_MAX => 11);
   for Type_Kind'Size use 64;

   type VaryingMode is
     (VARYING_MODE_VERTEX_TO_FRAG_LIGHT,
      VARYING_MODE_FRAG_TO_LIGHT,
      VARYING_MODE_MAX);
   for VaryingMode use
     (VARYING_MODE_VERTEX_TO_FRAG_LIGHT => 0,
      VARYING_MODE_FRAG_TO_LIGHT => 1,
      VARYING_MODE_MAX => 2);
   for VaryingMode'Size use 64;

   type VaryingType is
     (VARYING_TYPE_FLOAT,
      VARYING_TYPE_INT,
      VARYING_TYPE_UINT,
      VARYING_TYPE_VECTOR_2D,
      VARYING_TYPE_VECTOR_3D,
      VARYING_TYPE_VECTOR_4D,
      VARYING_TYPE_BOOLEAN,
      VARYING_TYPE_TRANSFORM,
      VARYING_TYPE_MAX);
   for VaryingType use
     (VARYING_TYPE_FLOAT => 0,
      VARYING_TYPE_INT => 1,
      VARYING_TYPE_UINT => 2,
      VARYING_TYPE_VECTOR_2D => 3,
      VARYING_TYPE_VECTOR_3D => 4,
      VARYING_TYPE_VECTOR_4D => 5,
      VARYING_TYPE_BOOLEAN => 6,
      VARYING_TYPE_TRANSFORM => 7,
      VARYING_TYPE_MAX => 8);
   for VaryingType'Size use 64;

   --  A new VisualShader, like VisualShader.new () in GDScript.
   function Create return VisualShader'Class;

   procedure Set_Mode (Self : Godot.VisualShader.VisualShader; Mode_Value : Godot.Shader.Mode);

   procedure Add_Node
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      Node       : Godot.VisualShaderNode.VisualShaderNode'Class;
      Position   : Godot.Vector2;
      Id         : Integer);

   function Get_Node
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      Id         : Integer) return Godot.VisualShaderNode.VisualShaderNode'Class;

   procedure Set_Node_Position
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      Id         : Integer;
      Position   : Godot.Vector2);

   function Get_Node_Position
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      Id         : Integer) return Godot.Vector2;

   function Get_Node_List
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind) return Godot.PackedInt32Array;

   function Get_Valid_Node_Id
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind) return Integer;

   procedure Remove_Node
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      Id         : Integer);

   procedure Replace_Node
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      Id         : Integer;
      New_Class  : Godot.StringName);

   function Is_Node_Connection
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      From_Node  : Integer;
      From_Port  : Integer;
      To_Node    : Integer;
      To_Port    : Integer) return Boolean;

   function Can_Connect_Nodes
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      From_Node  : Integer;
      From_Port  : Integer;
      To_Node    : Integer;
      To_Port    : Integer) return Boolean;

   function Connect_Nodes
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      From_Node  : Integer;
      From_Port  : Integer;
      To_Node    : Integer;
      To_Port    : Integer) return Godot.Global_Scope.Error;

   --  Connect_Nodes, raising Godot_Error unless the result is OK.
   procedure Connect_Nodes
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      From_Node  : Integer;
      From_Port  : Integer;
      To_Node    : Integer;
      To_Port    : Integer);

   procedure Disconnect_Nodes
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      From_Node  : Integer;
      From_Port  : Integer;
      To_Node    : Integer;
      To_Port    : Integer);

   procedure Connect_Nodes_Forced
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      From_Node  : Integer;
      From_Port  : Integer;
      To_Node    : Integer;
      To_Port    : Integer);

   --  Godot types: the result is Array[Dictionary].
   function Get_Node_Connections
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind) return Godot.GArray;

   procedure Attach_Node_To_Frame
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      Id         : Integer;
      Frame      : Integer);

   procedure Detach_Node_From_Frame
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      Id         : Integer);

   procedure Add_Varying
     (Self       : Godot.VisualShader.VisualShader;
      Name       : Godot.GString;
      Mode       : Godot.VisualShader.VaryingMode;
      Type_Value : Godot.VisualShader.VaryingType);

   procedure Remove_Varying (Self : Godot.VisualShader.VisualShader; Name : Godot.GString);

   function Has_Varying (Self : Godot.VisualShader.VisualShader; Name : Godot.GString) return Boolean;

   procedure Set_Graph_Offset (Self : Godot.VisualShader.VisualShader; Offset : Godot.Vector2);

   function Get_Graph_Offset (Self : Godot.VisualShader.VisualShader) return Godot.Vector2;

   --  Make Extended, an Ada type derived from VisualShader, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShader.VisualShader with private;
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

end Godot.VisualShader;
