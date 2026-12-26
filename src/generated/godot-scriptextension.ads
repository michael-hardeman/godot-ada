--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Godot.Script;
with Godot.Signals;
with System;
limited with Godot.ScriptLanguage;

package Godot.ScriptExtension is

   type ScriptExtension is new Godot.Script.Script with null record;

   --  A new ScriptExtension, like ScriptExtension.new () in GDScript.
   function Create return ScriptExtension'Class;

   --  Make Extended, an Ada type derived from ScriptExtension, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ScriptExtension.ScriptExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Editor_Can_Reload_From_File :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Placeholder_Erased :
        access procedure
          (Self        : in out Extended;
           Placeholder : System.Address) := null;
      Can_Instantiate :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Base_Script :
        access function
          (Self : in out Extended)
          return Godot.Script.Script'Class := null;
      Get_Global_Name :
        access function
          (Self : in out Extended)
          return Godot.StringName := null;
      Inherits_Script :
        access function
          (Self         : in out Extended;
           Script_Value : Godot.Script.Script'Class)
          return Boolean := null;
      Get_Instance_Base_Type :
        access function
          (Self : in out Extended)
          return Godot.StringName := null;
      Instance_Create :
        access function
          (Self       : in out Extended;
           For_Object : Godot.Object.Object'Class)
          return System.Address := null;
      Placeholder_Instance_Create :
        access function
          (Self       : in out Extended;
           For_Object : Godot.Object.Object'Class)
          return System.Address := null;
      Has_Source_Code :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Source_Code :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Set_Source_Code :
        access procedure
          (Self : in out Extended;
           Code : Godot.GString) := null;
      Reload :
        access function
          (Self       : in out Extended;
           Keep_State : Boolean)
          return Godot.Global_Scope.Error := null;
      Get_Doc_Class_Name :
        access function
          (Self : in out Extended)
          return Godot.StringName := null;
      Get_Documentation :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Get_Class_Icon_Path :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Has_Method :
        access function
          (Self   : in out Extended;
           Method : Godot.StringName)
          return Boolean := null;
      Has_Static_Method :
        access function
          (Self   : in out Extended;
           Method : Godot.StringName)
          return Boolean := null;
      Get_Script_Method_Argument_Count :
        access function
          (Self   : in out Extended;
           Method : Godot.StringName)
          return Godot.Variant := null;
      Get_Method_Info :
        access function
          (Self   : in out Extended;
           Method : Godot.StringName)
          return Godot.Dictionary := null;
      Is_Tool :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Is_Valid :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Is_Abstract :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Language :
        access function
          (Self : in out Extended)
          return Godot.ScriptLanguage.ScriptLanguage'Class := null;
      Has_Script_Signal :
        access function
          (Self   : in out Extended;
           Signal : Godot.StringName)
          return Boolean := null;
      Get_Script_Signal_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Has_Property_Default_Value :
        access function
          (Self     : in out Extended;
           Property : Godot.StringName)
          return Boolean := null;
      Get_Property_Default_Value :
        access function
          (Self     : in out Extended;
           Property : Godot.StringName)
          return Godot.Variant := null;
      Update_Exports :
        access procedure
          (Self : in out Extended) := null;
      Get_Script_Method_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Get_Script_Property_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Get_Member_Line :
        access function
          (Self   : in out Extended;
           Member : Godot.StringName)
          return Integer := null;
      Get_Constants :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      Get_Members :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Is_Placeholder_Fallback_Enabled :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Rpc_Config :
        access function
          (Self : in out Extended)
          return Godot.Variant := null;
      Instance_Has :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class)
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

end Godot.ScriptExtension;
