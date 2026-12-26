--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Godot.RefCounted;
limited with Godot.Control;

package Godot.EditorInspectorPlugin is

   type EditorInspectorPlugin is new Godot.RefCounted.RefCounted with null record;

   --  A new EditorInspectorPlugin, like EditorInspectorPlugin.new () in GDScript.
   function Create return EditorInspectorPlugin'Class;

   procedure Add_Custom_Control
     (Self          : Godot.EditorInspectorPlugin.EditorInspectorPlugin;
      Control_Value : Godot.Control.Control'Class);

   procedure Add_Property_Editor
     (Self       : Godot.EditorInspectorPlugin.EditorInspectorPlugin;
      Property   : Godot.GString;
      Editor     : Godot.Control.Control'Class;
      Add_To_End : Boolean := False;
      Label      : Godot.GString := +"");

   procedure Add_Property_Editor_For_Multiple_Properties
     (Self       : Godot.EditorInspectorPlugin.EditorInspectorPlugin;
      Label      : Godot.GString;
      Properties : Godot.PackedStringArray;
      Editor     : Godot.Control.Control'Class);

   --  Make Extended, an Ada type derived from EditorInspectorPlugin, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorInspectorPlugin.EditorInspectorPlugin with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Can_Handle :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class)
          return Boolean := null;
      Parse_Begin :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class) := null;
      Parse_Category :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class;
           Category     : Godot.GString) := null;
      Parse_Group :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class;
           Group        : Godot.GString) := null;
      Parse_Property :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class;
           Type_Value   : Godot.Variant_Type;
           Name         : Godot.GString;
           Hint_Type    : Godot.Global_Scope.PropertyHint;
           Hint_String  : Godot.GString;
           Usage_Flags  : Godot.Global_Scope.PropertyUsageFlags;
           Wide         : Boolean)
          return Boolean := null;
      Parse_End :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorInspectorPlugin;
