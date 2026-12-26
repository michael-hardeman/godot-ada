--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Godot.RefCounted;

package Godot.Expression is

   type Expression is new Godot.RefCounted.RefCounted with null record;

   --  A new Expression, like Expression.new () in GDScript.
   function Create return Expression'Class;

   function Parse
     (Self             : Godot.Expression.Expression;
      Expression_Value : Godot.GString;
      Input_Names      : Godot.PackedStringArray := Godot.Empty) return Godot.Global_Scope.Error;

   function Execute
     (Self             : Godot.Expression.Expression;
      Inputs           : Godot.GArray := Godot.Empty;
      Base_Instance    : Godot.Object.Object'Class;
      Show_Error       : Boolean := True;
      Const_Calls_Only : Boolean := False) return Godot.Variant;

   function Has_Execute_Failed (Self : Godot.Expression.Expression) return Boolean;

   function Get_Error_Text (Self : Godot.Expression.Expression) return Godot.GString;

   --  Make Extended, an Ada type derived from Expression, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Expression.Expression with private;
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

end Godot.Expression;
