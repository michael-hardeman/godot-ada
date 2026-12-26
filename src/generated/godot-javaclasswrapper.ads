--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
limited with Godot.JavaClass;
limited with Godot.JavaObject;

package Godot.JavaClassWrapper is

   type JavaClassWrapper is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return JavaClassWrapper;

   --  A new JavaClassWrapper, like JavaClassWrapper.new () in GDScript.
   function Create return JavaClassWrapper'Class;

   function Wrap
     (Self : Godot.JavaClassWrapper.JavaClassWrapper;
      Name : Godot.GString) return Godot.JavaClass.JavaClass'Class;

   function Get_Exception (Self : Godot.JavaClassWrapper.JavaClassWrapper) return Godot.JavaObject.JavaObject'Class;

   function Create_Sam_Callback
     (Self           : Godot.JavaClassWrapper.JavaClassWrapper;
      Sam_Interface  : Godot.GString;
      Callable_Value : Godot.Callable) return Godot.JavaObject.JavaObject'Class;

   function Create_Proxy
     (Self         : Godot.JavaClassWrapper.JavaClassWrapper;
      Object_Value : Godot.Object.Object'Class;
      Interfaces   : Godot.PackedStringArray) return Godot.JavaObject.JavaObject'Class;

   --  Make Extended, an Ada type derived from JavaClassWrapper, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.JavaClassWrapper.JavaClassWrapper with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.JavaClassWrapper;
