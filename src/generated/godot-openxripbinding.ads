--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;
limited with Godot.OpenXRAction;
limited with Godot.OpenXRActionBindingModifier;

package Godot.OpenXRIPBinding is

   type OpenXRIPBinding is new Godot.Resource.Resource with null record;

   --  A new OpenXRIPBinding, like OpenXRIPBinding.new () in GDScript.
   function Create return OpenXRIPBinding'Class;

   procedure Set_Action
     (Self   : Godot.OpenXRIPBinding.OpenXRIPBinding;
      Action : Godot.OpenXRAction.OpenXRAction'Class);

   function Get_Action (Self : Godot.OpenXRIPBinding.OpenXRIPBinding) return Godot.OpenXRAction.OpenXRAction'Class;

   procedure Set_Binding_Path (Self : Godot.OpenXRIPBinding.OpenXRIPBinding; Binding_Path : Godot.GString);

   function Get_Binding_Path (Self : Godot.OpenXRIPBinding.OpenXRIPBinding) return Godot.GString;

   function Get_Binding_Modifier_Count (Self : Godot.OpenXRIPBinding.OpenXRIPBinding) return Integer;

   function Get_Binding_Modifier
     (Self  : Godot.OpenXRIPBinding.OpenXRIPBinding;
      Index : Integer) return Godot.OpenXRActionBindingModifier.OpenXRActionBindingModifier'Class;

   procedure Set_Binding_Modifiers (Self : Godot.OpenXRIPBinding.OpenXRIPBinding; Binding_Modifiers : Godot.GArray);

   function Get_Binding_Modifiers (Self : Godot.OpenXRIPBinding.OpenXRIPBinding) return Godot.GArray;

   procedure Set_Paths (Self : Godot.OpenXRIPBinding.OpenXRIPBinding; Paths : Godot.PackedStringArray);

   function Get_Paths (Self : Godot.OpenXRIPBinding.OpenXRIPBinding) return Godot.PackedStringArray;

   function Get_Path_Count (Self : Godot.OpenXRIPBinding.OpenXRIPBinding) return Integer;

   function Has_Path (Self : Godot.OpenXRIPBinding.OpenXRIPBinding; Path : Godot.GString) return Boolean;

   procedure Add_Path (Self : Godot.OpenXRIPBinding.OpenXRIPBinding; Path : Godot.GString);

   procedure Remove_Path (Self : Godot.OpenXRIPBinding.OpenXRIPBinding; Path : Godot.GString);

   --  Make Extended, an Ada type derived from OpenXRIPBinding, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRIPBinding.OpenXRIPBinding with private;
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

end Godot.OpenXRIPBinding;
