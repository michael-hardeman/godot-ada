--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;

package Godot.OpenXRFutureResult is

   type OpenXRFutureResult is new Godot.RefCounted.RefCounted with null record;

   type ResultStatus is
     (RESULT_RUNNING,
      RESULT_FINISHED,
      RESULT_CANCELLED);
   for ResultStatus use
     (RESULT_RUNNING => 0,
      RESULT_FINISHED => 1,
      RESULT_CANCELLED => 2);
   for ResultStatus'Size use 64;

   function Get_Status
     (Self : Godot.OpenXRFutureResult.OpenXRFutureResult) return Godot.OpenXRFutureResult.ResultStatus;

   function Get_Future (Self : Godot.OpenXRFutureResult.OpenXRFutureResult) return Interfaces.Unsigned_64;

   procedure Cancel_Future (Self : Godot.OpenXRFutureResult.OpenXRFutureResult);

   procedure Set_Result_Value (Self : Godot.OpenXRFutureResult.OpenXRFutureResult; Result_Value : Godot.Variant);

   function Get_Result_Value (Self : Godot.OpenXRFutureResult.OpenXRFutureResult) return Godot.Variant;

   --  Make Extended, an Ada type derived from OpenXRFutureResult, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRFutureResult.OpenXRFutureResult with private;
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

end Godot.OpenXRFutureResult;
