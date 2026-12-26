--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CameraServer;
with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CameraFeed;

package body Godot.CameraFeed is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CameraFeed.CameraFeed do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return CameraFeed'Class is
   begin
      return CameraFeed'Class (Runtime.Construct_Object ("CameraFeed", CameraFeed'Tag, Counted => True));
   end Create;

   Get_Id_Bind : Runtime.Method_Cache;

   function Get_Id (Self : Godot.CameraFeed.CameraFeed) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Id_Bind, "CameraFeed", "get_id", 3905245786, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Integer (Result);
   end Get_Id;

   Is_Active_Bind : Runtime.Method_Cache;

   function Is_Active (Self : Godot.CameraFeed.CameraFeed) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Active_Bind, "CameraFeed", "is_active", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Active;

   Set_Active_Bind : Runtime.Method_Cache;

   procedure Set_Active (Self : Godot.CameraFeed.CameraFeed; Active : Boolean) is
      Active_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Active);
   begin
      Runtime.Call (Set_Active_Bind, "CameraFeed", "set_active", 2586408642, Godot.Handle (Self),
         [Active_Argument'Address], System.Null_Address);
   end Set_Active;

   Get_Name_Bind : Runtime.Method_Cache;

   function Get_Name (Self : Godot.CameraFeed.CameraFeed) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Name_Bind, "CameraFeed", "get_name", 201670096, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Name;

   Set_Name_Bind : Runtime.Method_Cache;

   procedure Set_Name (Self : Godot.CameraFeed.CameraFeed; Name : Godot.GString) is
   begin
      Runtime.Call (Set_Name_Bind, "CameraFeed", "set_name", 83702148, Godot.Handle (Self),
         [Name.Value.Native'Address], System.Null_Address);
   end Set_Name;

   Get_Position_Bind : Runtime.Method_Cache;

   function Get_Position (Self : Godot.CameraFeed.CameraFeed) return Godot.CameraFeed.FeedPosition is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Position_Bind, "CameraFeed", "get_position", 2711679033, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CameraFeed.FeedPosition'Enum_Val (Result);
   end Get_Position;

   Set_Position_Bind : Runtime.Method_Cache;

   procedure Set_Position (Self : Godot.CameraFeed.CameraFeed; Position : Godot.CameraFeed.FeedPosition) is
      Position_Argument : aliased constant Interfaces.Integer_64 := Godot.CameraFeed.FeedPosition'Enum_Rep (Position);
   begin
      Runtime.Call (Set_Position_Bind, "CameraFeed", "set_position", 611162623, Godot.Handle (Self),
         [Position_Argument'Address], System.Null_Address);
   end Set_Position;

   Get_Transform_Bind : Runtime.Method_Cache;

   function Get_Transform (Self : Godot.CameraFeed.CameraFeed) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Get_Transform_Bind, "CameraFeed", "get_transform", 3814499831, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Transform;

   Set_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Transform (Self : Godot.CameraFeed.CameraFeed; Transform : Godot.Transform2D) is
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Set_Transform_Bind, "CameraFeed", "set_transform", 2761652528, Godot.Handle (Self),
         [Transform_Argument'Address], System.Null_Address);
   end Set_Transform;

   Set_Rgb_Image_Bind : Runtime.Method_Cache;

   procedure Set_Rgb_Image (Self : Godot.CameraFeed.CameraFeed; Rgb_Image : Godot.Image.Image'Class) is
      Rgb_Image_Argument : aliased constant System.Address := Godot.Handle (Rgb_Image);
   begin
      Runtime.Call (Set_Rgb_Image_Bind, "CameraFeed", "set_rgb_image", 532598488, Godot.Handle (Self),
         [Rgb_Image_Argument'Address], System.Null_Address);
   end Set_Rgb_Image;

   Set_Ycbcr_Image_Bind : Runtime.Method_Cache;

   procedure Set_Ycbcr_Image (Self : Godot.CameraFeed.CameraFeed; Ycbcr_Image : Godot.Image.Image'Class) is
      Ycbcr_Image_Argument : aliased constant System.Address := Godot.Handle (Ycbcr_Image);
   begin
      Runtime.Call (Set_Ycbcr_Image_Bind, "CameraFeed", "set_ycbcr_image", 532598488, Godot.Handle (Self),
         [Ycbcr_Image_Argument'Address], System.Null_Address);
   end Set_Ycbcr_Image;

   Set_Ycbcr_Images_Bind : Runtime.Method_Cache;

   procedure Set_Ycbcr_Images
     (Self       : Godot.CameraFeed.CameraFeed;
      Y_Image    : Godot.Image.Image'Class;
      Cbcr_Image : Godot.Image.Image'Class) is
      Y_Image_Argument : aliased constant System.Address := Godot.Handle (Y_Image);
      Cbcr_Image_Argument : aliased constant System.Address := Godot.Handle (Cbcr_Image);
   begin
      Runtime.Call (Set_Ycbcr_Images_Bind, "CameraFeed", "set_ycbcr_images", 1986484629, Godot.Handle (Self),
         [Y_Image_Argument'Address, Cbcr_Image_Argument'Address], System.Null_Address);
   end Set_Ycbcr_Images;

   Set_External_Bind : Runtime.Method_Cache;

   procedure Set_External
     (Self   : Godot.CameraFeed.CameraFeed;
      Width  : Integer;
      Height : Integer) is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
   begin
      Runtime.Call (Set_External_Bind, "CameraFeed", "set_external", 3937882851, Godot.Handle (Self),
         [Width_Argument'Address, Height_Argument'Address], System.Null_Address);
   end Set_External;

   Get_Texture_Tex_Id_Bind : Runtime.Method_Cache;

   function Get_Texture_Tex_Id
     (Self            : Godot.CameraFeed.CameraFeed;
      Feed_Image_Type : Godot.CameraServer.FeedImage) return Interfaces.Unsigned_64 is
      Feed_Image_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.CameraServer.FeedImage'Enum_Rep (Feed_Image_Type);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Tex_Id_Bind, "CameraFeed", "get_texture_tex_id", 1135699418, Godot.Handle (Self),
         [Feed_Image_Type_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Texture_Tex_Id;

   Get_Datatype_Bind : Runtime.Method_Cache;

   function Get_Datatype (Self : Godot.CameraFeed.CameraFeed) return Godot.CameraFeed.FeedDataType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Datatype_Bind, "CameraFeed", "get_datatype", 1477782850, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CameraFeed.FeedDataType'Enum_Val (Result);
   end Get_Datatype;

   Get_Formats_Bind : Runtime.Method_Cache;

   function Get_Formats (Self : Godot.CameraFeed.CameraFeed) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Formats_Bind, "CameraFeed", "get_formats", 3995934104, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Formats;

   Set_Format_Bind : Runtime.Method_Cache;

   function Set_Format
     (Self       : Godot.CameraFeed.CameraFeed;
      Index      : Integer;
      Parameters : Godot.Dictionary) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Set_Format_Bind, "CameraFeed", "set_format", 31872775, Godot.Handle (Self),
         [Index_Argument'Address, Parameters.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Set_Format;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Activate_Feed_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Activate_Feed;
      procedure Activate_Feed_Thunk
        is new Godot.Virtuals.CameraFeed.Activate_Feed
          (Extended, Activate_Feed_Callback);
      Deactivate_Feed_Callback :
        access procedure
          (Self : in out Extended) := Deactivate_Feed;
      procedure Deactivate_Feed_Thunk
        is new Godot.Virtuals.CameraFeed.Deactivate_Feed
          (Extended, Deactivate_Feed_Callback);
      Set_Format_Callback :
        access function
          (Self       : in out Extended;
           Index      : Integer;
           Parameters : Godot.Dictionary)
          return Boolean := Set_Format;
      procedure Set_Format_Thunk
        is new Godot.Virtuals.CameraFeed.Set_Format
          (Extended, Set_Format_Callback);
      Get_Formats_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Formats;
      procedure Get_Formats_Thunk
        is new Godot.Virtuals.CameraFeed.Get_Formats
          (Extended, Get_Formats_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "CameraFeed", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Activate_Feed /= null then
            Registry.Add_Virtual (Class, "_activate_feed", Activate_Feed_Thunk'Unrestricted_Access);
         end if;
         if Deactivate_Feed /= null then
            Registry.Add_Virtual (Class, "_deactivate_feed", Deactivate_Feed_Thunk'Unrestricted_Access);
         end if;
         if Set_Format /= null then
            Registry.Add_Virtual (Class, "_set_format", Set_Format_Thunk'Unrestricted_Access);
         end if;
         if Get_Formats /= null then
            Registry.Add_Virtual (Class, "_get_formats", Get_Formats_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("CameraFeed", Godot.CameraFeed.CameraFeed'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.CameraFeed;
