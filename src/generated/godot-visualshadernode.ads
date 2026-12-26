--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;

package Godot.VisualShaderNode is

   type VisualShaderNode is new Godot.Resource.Resource with null record;

   type PortType is
     (PORT_TYPE_SCALAR,
      PORT_TYPE_SCALAR_INT,
      PORT_TYPE_SCALAR_UINT,
      PORT_TYPE_VECTOR_2D,
      PORT_TYPE_VECTOR_3D,
      PORT_TYPE_VECTOR_4D,
      PORT_TYPE_BOOLEAN,
      PORT_TYPE_TRANSFORM,
      PORT_TYPE_SAMPLER,
      PORT_TYPE_MAX);
   for PortType use
     (PORT_TYPE_SCALAR => 0,
      PORT_TYPE_SCALAR_INT => 1,
      PORT_TYPE_SCALAR_UINT => 2,
      PORT_TYPE_VECTOR_2D => 3,
      PORT_TYPE_VECTOR_3D => 4,
      PORT_TYPE_VECTOR_4D => 5,
      PORT_TYPE_BOOLEAN => 6,
      PORT_TYPE_TRANSFORM => 7,
      PORT_TYPE_SAMPLER => 8,
      PORT_TYPE_MAX => 9);
   for PortType'Size use 64;

   function Get_Default_Input_Port
     (Self       : Godot.VisualShaderNode.VisualShaderNode;
      Type_Value : Godot.VisualShaderNode.PortType) return Integer;

   procedure Set_Output_Port_For_Preview (Self : Godot.VisualShaderNode.VisualShaderNode; Port : Integer);

   function Get_Output_Port_For_Preview (Self : Godot.VisualShaderNode.VisualShaderNode) return Integer;

   procedure Set_Input_Port_Default_Value
     (Self       : Godot.VisualShaderNode.VisualShaderNode;
      Port       : Integer;
      Value      : Godot.Variant;
      Prev_Value : Godot.Variant := Godot.NIL);

   function Get_Input_Port_Default_Value
     (Self : Godot.VisualShaderNode.VisualShaderNode;
      Port : Integer) return Godot.Variant;

   procedure Remove_Input_Port_Default_Value (Self : Godot.VisualShaderNode.VisualShaderNode; Port : Integer);

   procedure Clear_Default_Input_Values (Self : Godot.VisualShaderNode.VisualShaderNode);

   procedure Set_Default_Input_Values (Self : Godot.VisualShaderNode.VisualShaderNode; Values : Godot.GArray);

   function Get_Default_Input_Values (Self : Godot.VisualShaderNode.VisualShaderNode) return Godot.GArray;

   procedure Set_Frame (Self : Godot.VisualShaderNode.VisualShaderNode; Frame : Integer);

   function Get_Frame (Self : Godot.VisualShaderNode.VisualShaderNode) return Integer;

   --  Make Extended, an Ada type derived from VisualShaderNode, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNode.VisualShaderNode with private;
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
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.VisualShaderNode;
