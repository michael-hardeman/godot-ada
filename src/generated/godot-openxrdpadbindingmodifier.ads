--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRIPBindingModifier;
limited with Godot.OpenXRActionSet;
limited with Godot.OpenXRHapticBase;

package Godot.OpenXRDpadBindingModifier is

   type OpenXRDpadBindingModifier is new Godot.OpenXRIPBindingModifier.OpenXRIPBindingModifier with null record;

   --  A new OpenXRDpadBindingModifier, like OpenXRDpadBindingModifier.new () in GDScript.
   function Create return OpenXRDpadBindingModifier'Class;

   procedure Set_Action_Set
     (Self       : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier;
      Action_Set : Godot.OpenXRActionSet.OpenXRActionSet'Class);

   function Get_Action_Set
     (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier)
     return Godot.OpenXRActionSet.OpenXRActionSet'Class;

   procedure Set_Input_Path
     (Self       : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier;
      Input_Path : Godot.GString);

   function Get_Input_Path (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier) return Godot.GString;

   procedure Set_Threshold (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier; Threshold : Float);

   function Get_Threshold (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier) return Float;

   procedure Set_Threshold_Released
     (Self               : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier;
      Threshold_Released : Float);

   function Get_Threshold_Released (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier) return Float;

   procedure Set_Center_Region
     (Self          : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier;
      Center_Region : Float);

   function Get_Center_Region (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier) return Float;

   procedure Set_Wedge_Angle (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier; Wedge_Angle : Float);

   function Get_Wedge_Angle (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier) return Float;

   procedure Set_Is_Sticky (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier; Is_Sticky : Boolean);

   function Get_Is_Sticky (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier) return Boolean;

   procedure Set_On_Haptic
     (Self   : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier;
      Haptic : Godot.OpenXRHapticBase.OpenXRHapticBase'Class);

   function Get_On_Haptic
     (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier)
     return Godot.OpenXRHapticBase.OpenXRHapticBase'Class;

   procedure Set_Off_Haptic
     (Self   : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier;
      Haptic : Godot.OpenXRHapticBase.OpenXRHapticBase'Class);

   function Get_Off_Haptic
     (Self : Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier)
     return Godot.OpenXRHapticBase.OpenXRHapticBase'Class;

   --  Make Extended, an Ada type derived from OpenXRDpadBindingModifier, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRDpadBindingModifier.OpenXRDpadBindingModifier with private;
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

end Godot.OpenXRDpadBindingModifier;
