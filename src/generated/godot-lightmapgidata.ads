--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.TextureLayered;

package Godot.LightmapGIData is

   type LightmapGIData is new Godot.Resource.Resource with null record;

   type ShadowmaskMode is
     (SHADOWMASK_MODE_NONE,
      SHADOWMASK_MODE_REPLACE,
      SHADOWMASK_MODE_OVERLAY);
   for ShadowmaskMode use
     (SHADOWMASK_MODE_NONE => 0,
      SHADOWMASK_MODE_REPLACE => 1,
      SHADOWMASK_MODE_OVERLAY => 2);
   for ShadowmaskMode'Size use 64;

   --  A new LightmapGIData, like LightmapGIData.new () in GDScript.
   function Create return LightmapGIData'Class;

   procedure Set_Lightmap_Textures (Self : Godot.LightmapGIData.LightmapGIData; Light_Textures : Godot.GArray);

   function Get_Lightmap_Textures (Self : Godot.LightmapGIData.LightmapGIData) return Godot.GArray;

   procedure Set_Shadowmask_Textures (Self : Godot.LightmapGIData.LightmapGIData; Shadowmask_Textures : Godot.GArray);

   function Get_Shadowmask_Textures (Self : Godot.LightmapGIData.LightmapGIData) return Godot.GArray;

   procedure Set_Uses_Spherical_Harmonics
     (Self                     : Godot.LightmapGIData.LightmapGIData;
      Uses_Spherical_Harmonics : Boolean);

   function Is_Using_Spherical_Harmonics (Self : Godot.LightmapGIData.LightmapGIData) return Boolean;

   procedure Add_User
     (Self         : Godot.LightmapGIData.LightmapGIData;
      Path         : Godot.NodePath;
      Uv_Scale     : Godot.Rect2;
      Slice_Index  : Integer;
      Sub_Instance : Integer);

   function Get_User_Count (Self : Godot.LightmapGIData.LightmapGIData) return Integer;

   function Get_User_Path (Self : Godot.LightmapGIData.LightmapGIData; User_Idx : Integer) return Godot.NodePath;

   procedure Clear_Users (Self : Godot.LightmapGIData.LightmapGIData);

   procedure Set_Light_Texture
     (Self          : Godot.LightmapGIData.LightmapGIData;
      Light_Texture : Godot.TextureLayered.TextureLayered'Class);

   function Get_Light_Texture
     (Self : Godot.LightmapGIData.LightmapGIData) return Godot.TextureLayered.TextureLayered'Class;

   --  Make Extended, an Ada type derived from LightmapGIData, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.LightmapGIData.LightmapGIData with private;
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

end Godot.LightmapGIData;
