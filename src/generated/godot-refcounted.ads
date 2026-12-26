--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;

package Godot.RefCounted is

   type RefCounted is new Godot.Object.Object with null record;

   --  A new RefCounted, like RefCounted.new () in GDScript.
   function Create return RefCounted'Class;

   function Init_Ref (Self : Godot.RefCounted.RefCounted) return Boolean;

   function Reference (Self : Godot.RefCounted.RefCounted) return Boolean;

   function Unreference (Self : Godot.RefCounted.RefCounted) return Boolean;

   function Get_Reference_Count (Self : Godot.RefCounted.RefCounted) return Integer;

   --  Make Extended, an Ada type derived from RefCounted, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RefCounted.RefCounted with private;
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

end Godot.RefCounted;
