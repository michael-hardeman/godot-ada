--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CameraAttributes;

package Godot.CameraAttributesPhysical is

   type CameraAttributesPhysical is new Godot.CameraAttributes.CameraAttributes with null record;

   --  A new CameraAttributesPhysical, like CameraAttributesPhysical.new () in GDScript.
   function Create return CameraAttributesPhysical'Class;

   procedure Set_Aperture (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical; Aperture : Float);

   function Get_Aperture (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float;

   procedure Set_Shutter_Speed
     (Self          : Godot.CameraAttributesPhysical.CameraAttributesPhysical;
      Shutter_Speed : Float);

   function Get_Shutter_Speed (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float;

   procedure Set_Focal_Length (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical; Focal_Length : Float);

   function Get_Focal_Length (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float;

   procedure Set_Focus_Distance
     (Self           : Godot.CameraAttributesPhysical.CameraAttributesPhysical;
      Focus_Distance : Float);

   function Get_Focus_Distance (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float;

   procedure Set_Near (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical; Near : Float);

   function Get_Near (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float;

   procedure Set_Far (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical; Far : Float);

   function Get_Far (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float;

   function Get_Fov (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float;

   procedure Set_Auto_Exposure_Max_Exposure_Value
     (Self               : Godot.CameraAttributesPhysical.CameraAttributesPhysical;
      Exposure_Value_Max : Float);

   function Get_Auto_Exposure_Max_Exposure_Value
     (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float;

   procedure Set_Auto_Exposure_Min_Exposure_Value
     (Self               : Godot.CameraAttributesPhysical.CameraAttributesPhysical;
      Exposure_Value_Min : Float);

   function Get_Auto_Exposure_Min_Exposure_Value
     (Self : Godot.CameraAttributesPhysical.CameraAttributesPhysical) return Float;

   --  Make Extended, an Ada type derived from CameraAttributesPhysical, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CameraAttributesPhysical.CameraAttributesPhysical with private;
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

end Godot.CameraAttributesPhysical;
