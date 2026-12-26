--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Tweener;
limited with Godot.Tween;

package Godot.PropertyTweener is

   type PropertyTweener is new Godot.Tweener.Tweener with null record;

   --  A new PropertyTweener, like PropertyTweener.new () in GDScript.
   function Create return PropertyTweener'Class;

   function From
     (Self  : Godot.PropertyTweener.PropertyTweener;
      Value : Godot.Variant) return Godot.PropertyTweener.PropertyTweener'Class;

   function From_Current
     (Self : Godot.PropertyTweener.PropertyTweener) return Godot.PropertyTweener.PropertyTweener'Class;

   function As_Relative
     (Self : Godot.PropertyTweener.PropertyTweener) return Godot.PropertyTweener.PropertyTweener'Class;

   function Set_Trans
     (Self  : Godot.PropertyTweener.PropertyTweener;
      Trans : Godot.Tween.TransitionType) return Godot.PropertyTweener.PropertyTweener'Class;

   function Set_Ease
     (Self : Godot.PropertyTweener.PropertyTweener;
      Ease : Godot.Tween.EaseType) return Godot.PropertyTweener.PropertyTweener'Class;

   function Set_Custom_Interpolator
     (Self                : Godot.PropertyTweener.PropertyTweener;
      Interpolator_Method : Godot.Callable) return Godot.PropertyTweener.PropertyTweener'Class;

   function Set_Delay
     (Self        : Godot.PropertyTweener.PropertyTweener;
      Delay_Value : Long_Float) return Godot.PropertyTweener.PropertyTweener'Class;

   --  Make Extended, an Ada type derived from PropertyTweener, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PropertyTweener.PropertyTweener with private;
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

end Godot.PropertyTweener;
