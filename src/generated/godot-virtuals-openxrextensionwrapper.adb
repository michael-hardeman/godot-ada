--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.OpenXRExtensionWrapper is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Get_Requested_Extensions (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Xr_Version_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Runtime.To_Unsigned_64 (Xr_Version_Value)));
   end Get_Requested_Extensions;

   procedure Set_System_Properties_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Next_Pointer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Next_Pointer_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Set_System_Properties_And_Get_Next_Pointer;

   procedure Set_Instance_Create_Info_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Xr_Version_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Next_Pointer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Runtime.To_Unsigned_64 (Xr_Version_Value),
           Next_Pointer_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Set_Instance_Create_Info_And_Get_Next_Pointer;

   procedure Set_Session_Create_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Next_Pointer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Next_Pointer_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Set_Session_Create_And_Get_Next_Pointer;

   procedure Set_Swapchain_Create_Info_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Next_Pointer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Next_Pointer_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Set_Swapchain_Create_Info_And_Get_Next_Pointer;

   procedure Set_Hand_Joint_Locations_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Hand_Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Next_Pointer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Integer (Hand_Index_Value), Next_Pointer_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Set_Hand_Joint_Locations_And_Get_Next_Pointer;

   procedure Set_Projection_Views_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      View_Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Next_Pointer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Integer (View_Index_Value), Next_Pointer_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Set_Projection_Views_And_Get_Next_Pointer;

   procedure Set_Frame_Wait_Info_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Next_Pointer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Next_Pointer_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Set_Frame_Wait_Info_And_Get_Next_Pointer;

   procedure Set_Frame_End_Info_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Next_Pointer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Next_Pointer_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Set_Frame_End_Info_And_Get_Next_Pointer;

   procedure Set_Projection_Layer_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Next_Pointer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Next_Pointer_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Set_Projection_Layer_And_Get_Next_Pointer;

   procedure Set_View_Locate_Info_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Next_Pointer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Next_Pointer_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Set_View_Locate_Info_And_Get_Next_Pointer;

   procedure Set_Spatial_Container_Views_Locate_Info_And_Get_Next_Pointer (Instance, Arguments,
     Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Spatial_Container_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Next_Pointer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Spatial_Container_Value, Next_Pointer_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Set_Spatial_Container_Views_Locate_Info_And_Get_Next_Pointer;

   procedure Set_Reference_Space_Create_Info_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Reference_Space_Type_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Next_Pointer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Integer (Reference_Space_Type_Value),
           Next_Pointer_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Set_Reference_Space_Create_Info_And_Get_Next_Pointer;

   procedure Set_Spatial_Container_Create_Info_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Spatial_Container_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Next_Pointer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Spatial_Container_Value, Next_Pointer_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Set_Spatial_Container_Create_Info_And_Get_Next_Pointer;

   procedure Prepare_View_Configuration (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      View_Count_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Integer (View_Count_Value));
   end Prepare_View_Configuration;

   procedure Set_View_Configuration_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      View_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Next_Pointer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Interfaces.Unsigned_32 (View_Value),
           Next_Pointer_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Set_View_Configuration_And_Get_Next_Pointer;

   procedure Print_View_Configuration_Info (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      View_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Integer (View_Value));
   end Print_View_Configuration_Info;

   procedure Get_Composition_Layer_Count (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Composition_Layer_Count;

   procedure Get_Composition_Layer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Integer (Index_Value));
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Get_Composition_Layer;

   procedure Get_Composition_Layer_Order (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self, Integer (Index_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Composition_Layer_Order;

   procedure Get_Suggested_Tracker_Names (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Suggested_Tracker_Names;

   procedure On_Register_Metadata (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Interaction_Profile_Metadata_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self,
        Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata'Class (Runtime.Wrap
        (Interaction_Profile_Metadata_Value,
        Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata'Tag, Counted => False,
        Owned => False)));
   end On_Register_Metadata;

   procedure On_Before_Instance_Created (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end On_Before_Instance_Created;

   procedure On_Instance_Created (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Instance_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Runtime.To_Unsigned_64 (Instance_Value));
   end On_Instance_Created;

   procedure On_Instance_Destroyed (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end On_Instance_Destroyed;

   procedure On_Session_Created (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Session_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Runtime.To_Unsigned_64 (Session_Value));
   end On_Session_Created;

   procedure On_Process (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end On_Process;

   procedure On_Sync_Actions (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end On_Sync_Actions;

   procedure On_Pre_Render (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end On_Pre_Render;

   procedure On_Main_Swapchains_Created (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end On_Main_Swapchains_Created;

   procedure On_Pre_Draw_Viewport (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Viewport_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Viewport_Value);
   end On_Pre_Draw_Viewport;

   procedure On_Post_Draw_Viewport (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Viewport_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Viewport_Value);
   end On_Post_Draw_Viewport;

   procedure On_Session_Destroyed (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end On_Session_Destroyed;

   procedure On_State_Idle (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end On_State_Idle;

   procedure On_State_Ready (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end On_State_Ready;

   procedure On_State_Synchronized (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end On_State_Synchronized;

   procedure On_State_Visible (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end On_State_Visible;

   procedure On_State_Focused (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end On_State_Focused;

   procedure On_State_Stopping (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end On_State_Stopping;

   procedure On_State_Loss_Pending (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end On_State_Loss_Pending;

   procedure On_State_Exiting (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end On_State_Exiting;

   procedure On_Event_Polled (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Event_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Event_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end On_Event_Polled;

   procedure Set_Viewport_Composition_Layer_And_Get_Next_Pointer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Layer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Next_Pointer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Layer_Value,
           Godot.Dictionary_At (Registry.Argument (Arguments, 2)), Next_Pointer_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Set_Viewport_Composition_Layer_And_Get_Next_Pointer;

   procedure Get_Viewport_Composition_Layer_Extension_Properties (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Viewport_Composition_Layer_Extension_Properties;

   procedure Get_Viewport_Composition_Layer_Extension_Property_Defaults (Instance, Arguments,
     Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Viewport_Composition_Layer_Extension_Property_Defaults;

   procedure On_Viewport_Composition_Layer_Destroyed (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Layer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Layer_Value);
   end On_Viewport_Composition_Layer_Destroyed;

   procedure Set_Android_Surface_Swapchain_Create_Info_And_Get_Next_Pointer (Instance, Arguments,
     Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Next_Pointer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_64 := Callback (Self, Godot.Dictionary_At (Registry.Argument (Arguments,
           1)), Next_Pointer_Value);
      begin
         Stored := Runtime.To_Integer_64 (Value);
      end;
   end Set_Android_Surface_Swapchain_Create_Info_And_Get_Next_Pointer;

   procedure Get_Camera_Projections (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Aspect_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
      Z_Near_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 3);
      Z_Far_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.StringName_At (Registry.Argument (Arguments, 1)), Aspect_Value,
        Z_Near_Value, Z_Far_Value));
   end Get_Camera_Projections;

   procedure Get_Camera_Offsets (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.StringName_At (Registry.Argument (Arguments, 1))));
   end Get_Camera_Offsets;

end Godot.Virtuals.OpenXRExtensionWrapper;
