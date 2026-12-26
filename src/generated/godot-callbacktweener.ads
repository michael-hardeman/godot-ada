--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Tweener;

package Godot.CallbackTweener is

   type CallbackTweener is new Godot.Tweener.Tweener with null record;

   --  A new CallbackTweener, like CallbackTweener.new () in GDScript.
   function Create return CallbackTweener'Class;

   function Set_Delay
     (Self        : Godot.CallbackTweener.CallbackTweener;
      Delay_Value : Long_Float) return Godot.CallbackTweener.CallbackTweener'Class;

   --  Make Extended, an Ada type derived from CallbackTweener, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CallbackTweener.CallbackTweener with private;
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

end Godot.CallbackTweener;
