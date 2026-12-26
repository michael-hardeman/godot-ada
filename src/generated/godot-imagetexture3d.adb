--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;
with Godot.Virtuals.Texture3D;

package body Godot.ImageTexture3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ImageTexture3D.ImageTexture3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ImageTexture3D'Class is
   begin
      return ImageTexture3D'Class (Runtime.Construct_Object ("ImageTexture3D", ImageTexture3D'Tag));
   end Create;

   Create_Bind : Runtime.Method_Cache;

   function Create
     (Self         : Godot.ImageTexture3D.ImageTexture3D;
      Format_Value : Godot.Image.Format;
      Width        : Integer;
      Height       : Integer;
      Depth        : Integer;
      Use_Mipmaps  : Boolean;
      Data         : Godot.GArray) return Godot.Global_Scope.Error is
      Format_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Image.Format'Enum_Rep (Format_Value);
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
      Depth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Depth);
      Use_Mipmaps_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Mipmaps);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Bind, "ImageTexture3D", "create", 1130379827, Runtime.Not_Null (Godot.Handle (Self)),
         [Format_Value_Argument'Address, Width_Argument'Address, Height_Argument'Address, Depth_Argument'Address,
         Use_Mipmaps_Argument'Address, Data.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create;

   procedure Create
     (Self         : Godot.ImageTexture3D.ImageTexture3D;
      Format_Value : Godot.Image.Format;
      Width        : Integer;
      Height       : Integer;
      Depth        : Integer;
      Use_Mipmaps  : Boolean;
      Data         : Godot.GArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Create (Self => Self, Format_Value => Format_Value,
        Width => Width, Height => Height, Depth => Depth, Use_Mipmaps => Use_Mipmaps, Data => Data);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ImageTexture3D.create: " & Status_Of_Call'Image;
      end if;
   end Create;

   Update_Bind : Runtime.Method_Cache;

   procedure Update (Self : Godot.ImageTexture3D.ImageTexture3D; Data : Godot.GArray) is
   begin
      Runtime.Call (Update_Bind, "ImageTexture3D", "update", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Data.Value.Native'Address], System.Null_Address);
   end Update;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Format_Callback :
        access function
          (Self : in out Extended)
          return Godot.Image.Format := Get_Format;
      procedure Get_Format_Thunk
        is new Godot.Virtuals.Texture3D.Get_Format
          (Extended, Get_Format_Callback);
      Get_Width_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Width;
      procedure Get_Width_Thunk
        is new Godot.Virtuals.Texture3D.Get_Width
          (Extended, Get_Width_Callback);
      Get_Height_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Height;
      procedure Get_Height_Thunk
        is new Godot.Virtuals.Texture3D.Get_Height
          (Extended, Get_Height_Callback);
      Get_Depth_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Depth;
      procedure Get_Depth_Thunk
        is new Godot.Virtuals.Texture3D.Get_Depth
          (Extended, Get_Depth_Callback);
      Has_Mipmaps_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Has_Mipmaps;
      procedure Has_Mipmaps_Thunk
        is new Godot.Virtuals.Texture3D.Has_Mipmaps
          (Extended, Has_Mipmaps_Callback);
      Get_Data_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Data;
      procedure Get_Data_Thunk
        is new Godot.Virtuals.Texture3D.Get_Data
          (Extended, Get_Data_Callback);
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Get_Format /= null then
            Shared.Add_Virtual ("_get_format", Get_Format_Thunk'Unrestricted_Access);
         end if;
         if Get_Width /= null then
            Shared.Add_Virtual ("_get_width", Get_Width_Thunk'Unrestricted_Access);
         end if;
         if Get_Height /= null then
            Shared.Add_Virtual ("_get_height", Get_Height_Thunk'Unrestricted_Access);
         end if;
         if Get_Depth /= null then
            Shared.Add_Virtual ("_get_depth", Get_Depth_Thunk'Unrestricted_Access);
         end if;
         if Has_Mipmaps /= null then
            Shared.Add_Virtual ("_has_mipmaps", Has_Mipmaps_Thunk'Unrestricted_Access);
         end if;
         if Get_Data /= null then
            Shared.Add_Virtual ("_get_data", Get_Data_Thunk'Unrestricted_Access);
         end if;
         if Setup_Local_To_Scene /= null then
            Shared.Add_Virtual ("_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Shared.Add_Virtual ("_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Shared.Add_Virtual ("_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Shared.Add_Virtual ("_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ImageTexture3D", Godot.ImageTexture3D.ImageTexture3D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.ImageTexture3D;
