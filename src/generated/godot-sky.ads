--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.Material;

package Godot.Sky is

   type Sky is new Godot.Resource.Resource with null record;

   type RadianceSize is
     (RADIANCE_SIZE_32,
      RADIANCE_SIZE_64,
      RADIANCE_SIZE_128,
      RADIANCE_SIZE_256,
      RADIANCE_SIZE_512,
      RADIANCE_SIZE_1024,
      RADIANCE_SIZE_2048,
      RADIANCE_SIZE_MAX);
   for RadianceSize use
     (RADIANCE_SIZE_32 => 0,
      RADIANCE_SIZE_64 => 1,
      RADIANCE_SIZE_128 => 2,
      RADIANCE_SIZE_256 => 3,
      RADIANCE_SIZE_512 => 4,
      RADIANCE_SIZE_1024 => 5,
      RADIANCE_SIZE_2048 => 6,
      RADIANCE_SIZE_MAX => 7);
   for RadianceSize'Size use 64;

   type ProcessMode is
     (PROCESS_MODE_AUTOMATIC,
      PROCESS_MODE_QUALITY,
      PROCESS_MODE_INCREMENTAL,
      PROCESS_MODE_REALTIME);
   for ProcessMode use
     (PROCESS_MODE_AUTOMATIC => 0,
      PROCESS_MODE_QUALITY => 1,
      PROCESS_MODE_INCREMENTAL => 2,
      PROCESS_MODE_REALTIME => 3);
   for ProcessMode'Size use 64;

   --  A new Sky, like Sky.new () in GDScript.
   function Create return Sky'Class;

   procedure Set_Radiance_Size (Self : Godot.Sky.Sky; Size : Godot.Sky.RadianceSize);

   function Get_Radiance_Size (Self : Godot.Sky.Sky) return Godot.Sky.RadianceSize;

   procedure Set_Process_Mode (Self : Godot.Sky.Sky; Mode : Godot.Sky.ProcessMode);

   function Get_Process_Mode (Self : Godot.Sky.Sky) return Godot.Sky.ProcessMode;

   procedure Set_Material (Self : Godot.Sky.Sky; Material_Value : Godot.Material.Material'Class);

   function Get_Material (Self : Godot.Sky.Sky) return Godot.Material.Material'Class;

   --  Make Extended, an Ada type derived from Sky, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Sky.Sky with private;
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

end Godot.Sky;
