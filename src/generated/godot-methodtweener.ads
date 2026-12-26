--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Tweener;
limited with Godot.Tween;

package Godot.MethodTweener is

   type MethodTweener is new Godot.Tweener.Tweener with null record;

   --  A new MethodTweener, like MethodTweener.new () in GDScript.
   function Create return MethodTweener'Class;

   function Set_Delay
     (Self        : Godot.MethodTweener.MethodTweener;
      Delay_Value : Long_Float) return Godot.MethodTweener.MethodTweener'Class;

   function Set_Trans
     (Self  : Godot.MethodTweener.MethodTweener;
      Trans : Godot.Tween.TransitionType) return Godot.MethodTweener.MethodTweener'Class;

   function Set_Ease
     (Self : Godot.MethodTweener.MethodTweener;
      Ease : Godot.Tween.EaseType) return Godot.MethodTweener.MethodTweener'Class;

   --  Make Extended, an Ada type derived from MethodTweener, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MethodTweener.MethodTweener with private;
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

end Godot.MethodTweener;
