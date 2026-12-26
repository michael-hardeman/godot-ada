--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRHapticBase;

package Godot.OpenXRHapticVibration is

   type OpenXRHapticVibration is new Godot.OpenXRHapticBase.OpenXRHapticBase with null record;

   --  A new OpenXRHapticVibration, like OpenXRHapticVibration.new () in GDScript.
   function Create return OpenXRHapticVibration'Class;

   procedure Set_Duration (Self : Godot.OpenXRHapticVibration.OpenXRHapticVibration; Duration : Long_Long_Integer);

   function Get_Duration (Self : Godot.OpenXRHapticVibration.OpenXRHapticVibration) return Long_Long_Integer;

   procedure Set_Frequency (Self : Godot.OpenXRHapticVibration.OpenXRHapticVibration; Frequency : Float);

   function Get_Frequency (Self : Godot.OpenXRHapticVibration.OpenXRHapticVibration) return Float;

   procedure Set_Amplitude (Self : Godot.OpenXRHapticVibration.OpenXRHapticVibration; Amplitude : Float);

   function Get_Amplitude (Self : Godot.OpenXRHapticVibration.OpenXRHapticVibration) return Float;

   --  Make Extended, an Ada type derived from OpenXRHapticVibration, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRHapticVibration.OpenXRHapticVibration with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.OpenXRHapticVibration;
