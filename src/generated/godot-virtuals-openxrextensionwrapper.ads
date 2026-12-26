--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRExtensionWrapper;
with Godot.OpenXRInteractionProfileMetadata;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of OpenXRExtensionWrapper.
package Godot.Virtuals.OpenXRExtensionWrapper is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self       : in out Extended;
           Xr_Version : Interfaces.Unsigned_64)
          return Godot.Dictionary;
   procedure Get_Requested_Extensions (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64;
   procedure Set_System_Properties_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self         : in out Extended;
           Xr_Version   : Interfaces.Unsigned_64;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64;
   procedure Set_Instance_Create_Info_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64;
   procedure Set_Session_Create_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64;
   procedure Set_Swapchain_Create_Info_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self         : in out Extended;
           Hand_Index   : Integer;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64;
   procedure Set_Hand_Joint_Locations_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self         : in out Extended;
           View_Index   : Integer;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64;
   procedure Set_Projection_Views_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64;
   procedure Set_Frame_Wait_Info_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64;
   procedure Set_Frame_End_Info_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64;
   procedure Set_Projection_Layer_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64;
   procedure Set_View_Locate_Info_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self              : in out Extended;
           Spatial_Container : Godot.RID;
           Next_Pointer      : System.Address)
          return Interfaces.Unsigned_64;
   procedure Set_Spatial_Container_Views_Locate_Info_And_Get_Next_Pointer (Instance, Arguments,
     Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self                 : in out Extended;
           Reference_Space_Type : Integer;
           Next_Pointer         : System.Address)
          return Interfaces.Unsigned_64;
   procedure Set_Reference_Space_Create_Info_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self              : in out Extended;
           Spatial_Container : Godot.RID;
           Next_Pointer      : System.Address)
          return Interfaces.Unsigned_64;
   procedure Set_Spatial_Container_Create_Info_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           View_Count : Integer);
   procedure Prepare_View_Configuration (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self         : in out Extended;
           View         : Interfaces.Unsigned_32;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64;
   procedure Set_View_Configuration_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self : in out Extended;
           View : Integer);
   procedure Print_View_Configuration_Info (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Composition_Layer_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_64;
   procedure Get_Composition_Layer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer;
   procedure Get_Composition_Layer_Order (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Suggested_Tracker_Names (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self                         : in out Extended;
           Interaction_Profile_Metadata :
               Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata'Class);
   procedure On_Register_Metadata (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure On_Before_Instance_Created (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Instance : Interfaces.Unsigned_64);
   procedure On_Instance_Created (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure On_Instance_Destroyed (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Session : Interfaces.Unsigned_64);
   procedure On_Session_Created (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure On_Process (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure On_Sync_Actions (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure On_Pre_Render (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure On_Main_Swapchains_Created (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Viewport : Godot.RID);
   procedure On_Pre_Draw_Viewport (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Viewport : Godot.RID);
   procedure On_Post_Draw_Viewport (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure On_Session_Destroyed (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure On_State_Idle (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure On_State_Ready (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure On_State_Synchronized (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure On_State_Visible (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure On_State_Focused (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure On_State_Stopping (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure On_State_Loss_Pending (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure On_State_Exiting (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self  : in out Extended;
           Event : System.Address)
          return Boolean;
   procedure On_Event_Polled (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self            : in out Extended;
           Layer           : System.Address;
           Property_Values : Godot.Dictionary;
           Next_Pointer    : System.Address)
          return Interfaces.Unsigned_64;
   procedure Set_Viewport_Composition_Layer_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray;
   procedure Get_Viewport_Composition_Layer_Extension_Properties (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Dictionary;
   procedure Get_Viewport_Composition_Layer_Extension_Property_Defaults (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Layer : System.Address);
   procedure On_Viewport_Composition_Layer_Destroyed (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self            : in out Extended;
           Property_Values : Godot.Dictionary;
           Next_Pointer    : System.Address)
          return Interfaces.Unsigned_64;
   procedure Set_Android_Surface_Swapchain_Create_Info_And_Get_Next_Pointer (Instance, Arguments,
     Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName;
           Aspect       : Long_Float;
           Z_Near       : Long_Float;
           Z_Far        : Long_Float)
          return Godot.GArray;
   procedure Get_Camera_Projections (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
      Callback :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName)
          return Godot.GArray;
   procedure Get_Camera_Offsets (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.OpenXRExtensionWrapper;
