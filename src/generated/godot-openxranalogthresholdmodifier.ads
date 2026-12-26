--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRActionBindingModifier;
limited with Godot.OpenXRHapticBase;

package Godot.OpenXRAnalogThresholdModifier is

   type OpenXRAnalogThresholdModifier is new Godot.OpenXRActionBindingModifier.OpenXRActionBindingModifier
     with null record;

   --  A new OpenXRAnalogThresholdModifier, like OpenXRAnalogThresholdModifier.new () in GDScript.
   function Create return OpenXRAnalogThresholdModifier'Class;

   procedure Set_On_Threshold
     (Self         : Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier;
      On_Threshold : Float);

   function Get_On_Threshold (Self : Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier) return Float;

   procedure Set_Off_Threshold
     (Self          : Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier;
      Off_Threshold : Float);

   function Get_Off_Threshold (Self : Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier) return Float;

   procedure Set_On_Haptic
     (Self   : Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier;
      Haptic : Godot.OpenXRHapticBase.OpenXRHapticBase'Class);

   function Get_On_Haptic
     (Self : Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier)
     return Godot.OpenXRHapticBase.OpenXRHapticBase'Class;

   procedure Set_Off_Haptic
     (Self   : Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier;
      Haptic : Godot.OpenXRHapticBase.OpenXRHapticBase'Class);

   function Get_Off_Haptic
     (Self : Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier)
     return Godot.OpenXRHapticBase.OpenXRHapticBase'Class;

   --  Make Extended, an Ada type derived from OpenXRAnalogThresholdModifier, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRAnalogThresholdModifier.OpenXRAnalogThresholdModifier with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Description :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Ip_Modification :
        access function
          (Self : in out Extended)
          return Godot.PackedByteArray := null;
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

end Godot.OpenXRAnalogThresholdModifier;
