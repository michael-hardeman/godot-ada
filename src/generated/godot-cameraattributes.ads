--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.CameraAttributes is

   type CameraAttributes is new Godot.Resource.Resource with null record;

   --  A new CameraAttributes, like CameraAttributes.new () in GDScript.
   function Create return CameraAttributes'Class;

   procedure Set_Exposure_Multiplier (Self : Godot.CameraAttributes.CameraAttributes; Multiplier : Float);

   function Get_Exposure_Multiplier (Self : Godot.CameraAttributes.CameraAttributes) return Float;

   procedure Set_Exposure_Sensitivity (Self : Godot.CameraAttributes.CameraAttributes; Sensitivity : Float);

   function Get_Exposure_Sensitivity (Self : Godot.CameraAttributes.CameraAttributes) return Float;

   procedure Set_Auto_Exposure_Enabled (Self : Godot.CameraAttributes.CameraAttributes; Enabled : Boolean);

   function Is_Auto_Exposure_Enabled (Self : Godot.CameraAttributes.CameraAttributes) return Boolean;

   procedure Set_Auto_Exposure_Speed (Self : Godot.CameraAttributes.CameraAttributes; Exposure_Speed : Float);

   function Get_Auto_Exposure_Speed (Self : Godot.CameraAttributes.CameraAttributes) return Float;

   procedure Set_Auto_Exposure_Scale (Self : Godot.CameraAttributes.CameraAttributes; Exposure_Grey : Float);

   function Get_Auto_Exposure_Scale (Self : Godot.CameraAttributes.CameraAttributes) return Float;

   --  Make Extended, an Ada type derived from CameraAttributes, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CameraAttributes.CameraAttributes with private;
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

end Godot.CameraAttributes;
