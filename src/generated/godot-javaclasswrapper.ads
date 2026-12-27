--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.JavaClass;
limited with Godot.JavaObject;

package Godot.JavaClassWrapper is

   --  Provides access to the Java Native Interface.
   --
   --  The JavaClassWrapper singleton provides a way for the Godot application to send and receive data through
   --  the Java Native Interface (https://developer.android.com/training/articles/perf-jni) (JNI).
   --  Note: This singleton is only available in Android builds.
   --
   --    var LocalDateTime = JavaClassWrapper.wrap("java.time.LocalDateTime")
   --    var DateTimeFormatter = JavaClassWrapper.wrap("java.time.format.DateTimeFormatter")
   --
   --    var datetime = LocalDateTime.now()
   --    var formatter = DateTimeFormatter.ofPattern("dd-MM-yyyy HH:mm:ss")
   --
   --    print(datetime.format(formatter))
   --
   --  Warning: When calling Java methods, be sure to check JavaClassWrapper.Get_Exception to check if the method
   --  threw an exception.
   type JavaClassWrapper is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return JavaClassWrapper;

   --  A new JavaClassWrapper, like JavaClassWrapper.new () in GDScript.
   function Create return JavaClassWrapper'Class;

   --  Wraps a class defined in Java, and returns it as a JavaClass Object type that Godot can interact with.
   --  When wrapping inner (nested) classes, use $ instead of . to separate them. For example,
   --  JavaClassWrapper.wrap("android.view.WindowManager$LayoutParams") wraps the WindowManager.LayoutParams
   --  class.
   --  Note: To invoke a constructor, call a method with the same name as the class. For example:
   --
   --    var Intent = JavaClassWrapper.wrap("android.content.Intent")
   --    var intent = Intent.Intent()
   --
   --  Note: This method only works on Android. On every other platform, this method does nothing and returns an
   --  empty JavaClass.
   function Wrap
     (Self : Godot.JavaClassWrapper.JavaClassWrapper;
      Name : Godot.GString) return Godot.JavaClass.JavaClass'Class;

   --  Returns the Java exception from the last call into a Java class. If there was no exception, it will return
   --  null.
   --  Note: This method only works on Android. On every other platform, this method will always return null.
   function Get_Exception (Self : Godot.JavaClassWrapper.JavaClassWrapper) return Godot.JavaObject.JavaObject'Class;

   --  Creates a JavaObject implementing the Java Single Abstract Method (SAM) interface using the Godot Callable
   --  as the implementation.
   --  The Sam_Interface must be a Java SAM interface, meaning it must only have a single abstract method to
   --  implement.
   --  The Callable must be able to handle the same parameter types as the SAM interface method, and must provide
   --  the same return type. The Callable will be invoked as a callback, passing the arguments from the Java SAM
   --  interface method.
   --
   --    var cb = func (content: String) -> void:
   --        print(content)
   --    var callback = JavaClassWrapper.create_sam_callback("android.util.Printer", cb)
   --    callback.println("Hello Godot World!")
   --
   --  Note: This method only works on Android. On every other platform, this method will always return null.
   function Create_Sam_Callback
     (Self           : Godot.JavaClassWrapper.JavaClassWrapper;
      Sam_Interface  : Godot.GString;
      Callable_Value : Godot.Callable) return Godot.JavaObject.JavaObject'Class;

   --  Creates a JavaObject implementing the given Java interfaces using the given Object as the implementation.
   --  The Object must contain methods signatures matching the methods signatures from the passed Java
   --  Interfaces. Invoking methods from the Java Interfaces will route to the matching Object method.
   --
   --    class PrintProxy:
   --        func println(content: String) -> void:
   --            print(content)
   --
   --    var print_proxy = PrintProxy.new()
   --    var printer_object = JavaClassWrapper.create_proxy(print_proxy, ["android.util.Printer"])
   --    printer_object.println("Hello Godot World!")
   --
   --  Note: This method only works on Android. On every other platform, this method will always return null.
   function Create_Proxy
     (Self         : Godot.JavaClassWrapper.JavaClassWrapper;
      Object_Value : Godot.Object.Object'Class;
      Interfaces   : Godot.PackedStringArray) return Godot.JavaObject.JavaObject'Class;

   --  The methods above, called on the Singleton.
   function Wrap (Name : Godot.GString) return Godot.JavaClass.JavaClass'Class;
   function Get_Exception return Godot.JavaObject.JavaObject'Class;
   function Create_Sam_Callback
     (Sam_Interface  : Godot.GString;
      Callable_Value : Godot.Callable) return Godot.JavaObject.JavaObject'Class;
   function Create_Proxy
     (Object_Value : Godot.Object.Object'Class;
      Interfaces   : Godot.PackedStringArray) return Godot.JavaObject.JavaObject'Class;

   --  Make Extended, an Ada type derived from JavaClassWrapper, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.JavaClassWrapper.JavaClassWrapper with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "JavaClassWrapper", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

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
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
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
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.JavaClassWrapper;
