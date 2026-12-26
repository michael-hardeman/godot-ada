--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.JavaClass is

   type JavaClass is new Godot.RefCounted.RefCounted with null record;

   --  A new JavaClass, like JavaClass.new () in GDScript.
   function Create return JavaClass'Class;

   function Get_Java_Class_Name (Self : Godot.JavaClass.JavaClass) return Godot.GString;

   function Get_Java_Method_List (Self : Godot.JavaClass.JavaClass) return Godot.GArray;

   function Get_Java_Parent_Class (Self : Godot.JavaClass.JavaClass) return Godot.JavaClass.JavaClass'Class;

   function Has_Java_Method (Self : Godot.JavaClass.JavaClass; Method : Godot.StringName) return Boolean;

   --  Make Extended, an Ada type derived from JavaClass, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.JavaClass.JavaClass with private;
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

end Godot.JavaClass;
