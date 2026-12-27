--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.JavaScriptObject;

package Godot.JavaScriptBridge is

   --  Singleton that connects the engine with the browser's JavaScript context in Web export.
   --
   --  The JavaScriptBridge singleton is implemented only in the Web export. It's used to access the browser's
   --  JavaScript context. This allows interaction with embedding pages or calling third-party JavaScript APIs.
   --  Note: This singleton can be disabled at build-time to improve security. By default, the JavaScriptBridge
   --  singleton is enabled. Official export templates also have the JavaScriptBridge singleton enabled. See
   --  Compiling for the Web ($DOCS_URL/engine_details/development/compiling/compiling_for_web.html) in the
   --  documentation for more information.
   type JavaScriptBridge is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return JavaScriptBridge;

   --  Execute the string Code as JavaScript code within the browser window. This is a call to the actual global
   --  JavaScript function [code skip-lint]eval()[/code].
   --  If Use_Global_Execution_Context is true, the code will be evaluated in the global execution context.
   --  Otherwise, it is evaluated in the execution context of a function within the engine's runtime environment.
   function Eval
     (Self                         : Godot.JavaScriptBridge.JavaScriptBridge;
      Code                         : Godot.GString;
      Use_Global_Execution_Context : Boolean := False) return Godot.Variant;

   --  Returns an interface to a JavaScript object that can be used by scripts. The Interface_Value must be a
   --  valid property of the JavaScript window. The callback must accept a single Array argument, which will
   --  contain the JavaScript arguments. See JavaScriptObject for usage.
   function Get_Interface
     (Self            : Godot.JavaScriptBridge.JavaScriptBridge;
      Interface_Value : Godot.GString) return Godot.JavaScriptObject.JavaScriptObject'Class;

   --  Creates a reference to a Callable that can be used as a callback by JavaScript. The reference must be kept
   --  until the callback happens, or it won't be called at all. See JavaScriptObject for usage.
   --  Note: The callback function must take exactly one Array argument, which is going to be the JavaScript
   --  arguments object (https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Functions/arguments)
   --  converted to an array.
   function Create_Callback
     (Self           : Godot.JavaScriptBridge.JavaScriptBridge;
      Callable_Value : Godot.Callable) return Godot.JavaScriptObject.JavaScriptObject'Class;

   --  Returns true if the given Javascript_Object is of type ArrayBuffer
   --  (https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/ArrayBuffer), DataView
   --  (https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/DataView), or one of the
   --  many typed array objects
   --  (https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/TypedArray).
   function Is_Js_Buffer
     (Self              : Godot.JavaScriptBridge.JavaScriptBridge;
      Javascript_Object : Godot.JavaScriptObject.JavaScriptObject'Class) return Boolean;

   --  Returns a copy of Javascript_Buffer's contents as a PackedByteArray. See also Is_Js_Buffer.
   function Js_Buffer_To_Packed_Byte_Array
     (Self              : Godot.JavaScriptBridge.JavaScriptBridge;
      Javascript_Buffer : Godot.JavaScriptObject.JavaScriptObject'Class) return Godot.PackedByteArray;

   --  Creates a new JavaScript object using the new constructor. The Object must a valid property of the
   --  JavaScript window. See JavaScriptObject for usage.
   function Create_Object
     (Self      : Godot.JavaScriptBridge.JavaScriptBridge;
      Object    : Godot.GString;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant;

   --  Prompts the user to download a file containing the specified Buffer. The file will have the given Name and
   --  Mime type.
   --  Note: The browser may override the MIME type (https://en.wikipedia.org/wiki/Media_type) provided based on
   --  the file Name's extension.
   --  Note: Browsers might block the download if Download_Buffer is not being called from a user interaction
   --  (e.g. button click).
   --  Note: Browsers might ask the user for permission or block the download if multiple download requests are
   --  made in a quick succession.
   procedure Download_Buffer
     (Self   : Godot.JavaScriptBridge.JavaScriptBridge;
      Buffer : Godot.PackedByteArray;
      Name   : Godot.GString;
      Mime   : Godot.GString := "application/octet-stream");

   --  Returns true if a new version of the progressive web app is waiting to be activated.
   --  Note: Only relevant when exported as a Progressive Web App.
   function Pwa_Needs_Update (Self : Godot.JavaScriptBridge.JavaScriptBridge) return Boolean;

   --  Performs the live update of the progressive web app. Forcing the new version to be installed and the page
   --  to be reloaded.
   --  Note: Your application will be reloaded in all browser tabs.
   --  Note: Only relevant when exported as a Progressive Web App and Pwa_Needs_Update returns true.
   function Pwa_Update (Self : Godot.JavaScriptBridge.JavaScriptBridge) return Godot.Global_Scope.Error;

   --  Pwa_Update, raising Godot_Error unless the result is OK.
   procedure Pwa_Update (Self : Godot.JavaScriptBridge.JavaScriptBridge);

   --  Force synchronization of the persistent file system (when enabled).
   --  Note: This is only useful for modules or extensions that can't use FileAccess to write files.
   procedure Force_Fs_Sync (Self : Godot.JavaScriptBridge.JavaScriptBridge);

   --  The methods above, called on the Singleton.
   function Eval (Code : Godot.GString; Use_Global_Execution_Context : Boolean := False) return Godot.Variant;
   function Get_Interface (Interface_Value : Godot.GString) return Godot.JavaScriptObject.JavaScriptObject'Class;
   function Create_Callback (Callable_Value : Godot.Callable) return Godot.JavaScriptObject.JavaScriptObject'Class;
   function Is_Js_Buffer (Javascript_Object : Godot.JavaScriptObject.JavaScriptObject'Class) return Boolean;
   function Js_Buffer_To_Packed_Byte_Array
     (Javascript_Buffer : Godot.JavaScriptObject.JavaScriptObject'Class) return Godot.PackedByteArray;
   function Create_Object
     (Object    : Godot.GString;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant;
   procedure Download_Buffer
     (Buffer : Godot.PackedByteArray;
      Name   : Godot.GString;
      Mime   : Godot.GString := "application/octet-stream");
   function Pwa_Needs_Update return Boolean;
   function Pwa_Update return Godot.Global_Scope.Error;
   procedure Pwa_Update;
   procedure Force_Fs_Sync;

   --  Make Extended, an Ada type derived from JavaScriptBridge, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.JavaScriptBridge.JavaScriptBridge with private;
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
        (Extended, Name, "JavaScriptBridge", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.JavaScriptBridge;
