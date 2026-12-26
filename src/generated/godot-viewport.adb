--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioListener2D;
with Godot.AudioListener3D;
with Godot.Camera2D;
with Godot.Camera3D;
with Godot.Control;
with Godot.InputEvent;
with Godot.Runtime;
with Godot.Texture2D;
with Godot.ViewportTexture;
with Godot.Virtuals;
with Godot.World2D;
with Godot.World3D;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;

package body Godot.Viewport is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Viewport.Viewport do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_World_2d_Bind : Runtime.Method_Cache;

   procedure Set_World_2d (Self : Godot.Viewport.Viewport; World_2d : Godot.World2D.World2D'Class) is
      World_2d_Argument : aliased constant System.Address := Godot.Handle (World_2d);
   begin
      Runtime.Call (Set_World_2d_Bind, "Viewport", "set_world_2d", 2736080068, Runtime.Not_Null (Godot.Handle (Self)),
         [World_2d_Argument'Address], System.Null_Address);
   end Set_World_2d;

   Get_World_2d_Bind : Runtime.Method_Cache;

   function Get_World_2d (Self : Godot.Viewport.Viewport) return Godot.World2D.World2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_World_2d_Bind, "Viewport", "get_world_2d", 2339128592, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.World2D.World2D'Class (Runtime.Wrap (Result, Godot.World2D.World2D'Tag, Owned => True));
   end Get_World_2d;

   Find_World_2d_Bind : Runtime.Method_Cache;

   function Find_World_2d (Self : Godot.Viewport.Viewport) return Godot.World2D.World2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Find_World_2d_Bind, "Viewport", "find_world_2d", 2339128592,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.World2D.World2D'Class (Runtime.Wrap (Result, Godot.World2D.World2D'Tag, Owned => True));
   end Find_World_2d;

   Set_Canvas_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Canvas_Transform (Self : Godot.Viewport.Viewport; Xform : Godot.Transform2D) is
      Xform_Argument : aliased constant Godot.Transform2D := Xform;
   begin
      Runtime.Call (Set_Canvas_Transform_Bind, "Viewport", "set_canvas_transform", 2761652528,
         Runtime.Not_Null (Godot.Handle (Self)), [Xform_Argument'Address], System.Null_Address);
   end Set_Canvas_Transform;

   Get_Canvas_Transform_Bind : Runtime.Method_Cache;

   function Get_Canvas_Transform (Self : Godot.Viewport.Viewport) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Get_Canvas_Transform_Bind, "Viewport", "get_canvas_transform", 3814499831,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Canvas_Transform;

   Set_Global_Canvas_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Global_Canvas_Transform (Self : Godot.Viewport.Viewport; Xform : Godot.Transform2D) is
      Xform_Argument : aliased constant Godot.Transform2D := Xform;
   begin
      Runtime.Call (Set_Global_Canvas_Transform_Bind, "Viewport", "set_global_canvas_transform", 2761652528,
         Runtime.Not_Null (Godot.Handle (Self)), [Xform_Argument'Address], System.Null_Address);
   end Set_Global_Canvas_Transform;

   Get_Global_Canvas_Transform_Bind : Runtime.Method_Cache;

   function Get_Global_Canvas_Transform (Self : Godot.Viewport.Viewport) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Get_Global_Canvas_Transform_Bind, "Viewport", "get_global_canvas_transform", 3814499831,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Global_Canvas_Transform;

   Get_Stretch_Transform_Bind : Runtime.Method_Cache;

   function Get_Stretch_Transform (Self : Godot.Viewport.Viewport) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Get_Stretch_Transform_Bind, "Viewport", "get_stretch_transform", 3814499831,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Stretch_Transform;

   Get_Final_Transform_Bind : Runtime.Method_Cache;

   function Get_Final_Transform (Self : Godot.Viewport.Viewport) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Get_Final_Transform_Bind, "Viewport", "get_final_transform", 3814499831,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Final_Transform;

   Get_Screen_Transform_Bind : Runtime.Method_Cache;

   function Get_Screen_Transform (Self : Godot.Viewport.Viewport) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Get_Screen_Transform_Bind, "Viewport", "get_screen_transform", 3814499831,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Screen_Transform;

   Get_Visible_Rect_Bind : Runtime.Method_Cache;

   function Get_Visible_Rect (Self : Godot.Viewport.Viewport) return Godot.Rect2 is
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Visible_Rect_Bind, "Viewport", "get_visible_rect", 1639390495,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Visible_Rect;

   Set_Transparent_Background_Bind : Runtime.Method_Cache;

   procedure Set_Transparent_Background (Self : Godot.Viewport.Viewport; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Transparent_Background_Bind, "Viewport", "set_transparent_background", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Transparent_Background;

   Has_Transparent_Background_Bind : Runtime.Method_Cache;

   function Has_Transparent_Background (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Transparent_Background_Bind, "Viewport", "has_transparent_background", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Transparent_Background;

   Set_Use_Hdr_2d_Bind : Runtime.Method_Cache;

   procedure Set_Use_Hdr_2d (Self : Godot.Viewport.Viewport; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Hdr_2d_Bind, "Viewport", "set_use_hdr_2d", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Hdr_2d;

   Is_Using_Hdr_2d_Bind : Runtime.Method_Cache;

   function Is_Using_Hdr_2d (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Hdr_2d_Bind, "Viewport", "is_using_hdr_2d", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Hdr_2d;

   Set_Msaa_2d_Bind : Runtime.Method_Cache;

   procedure Set_Msaa_2d (Self : Godot.Viewport.Viewport; Msaa_Value : Godot.Viewport.MSAA) is
      Msaa_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Viewport.MSAA'Enum_Rep (Msaa_Value);
   begin
      Runtime.Call (Set_Msaa_2d_Bind, "Viewport", "set_msaa_2d", 3330258708, Runtime.Not_Null (Godot.Handle (Self)),
         [Msaa_Value_Argument'Address], System.Null_Address);
   end Set_Msaa_2d;

   Get_Msaa_2d_Bind : Runtime.Method_Cache;

   function Get_Msaa_2d (Self : Godot.Viewport.Viewport) return Godot.Viewport.MSAA is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Msaa_2d_Bind, "Viewport", "get_msaa_2d", 2542055527, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Viewport.MSAA'Enum_Val (Result);
   end Get_Msaa_2d;

   Set_Msaa_3d_Bind : Runtime.Method_Cache;

   procedure Set_Msaa_3d (Self : Godot.Viewport.Viewport; Msaa_Value : Godot.Viewport.MSAA) is
      Msaa_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Viewport.MSAA'Enum_Rep (Msaa_Value);
   begin
      Runtime.Call (Set_Msaa_3d_Bind, "Viewport", "set_msaa_3d", 3330258708, Runtime.Not_Null (Godot.Handle (Self)),
         [Msaa_Value_Argument'Address], System.Null_Address);
   end Set_Msaa_3d;

   Get_Msaa_3d_Bind : Runtime.Method_Cache;

   function Get_Msaa_3d (Self : Godot.Viewport.Viewport) return Godot.Viewport.MSAA is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Msaa_3d_Bind, "Viewport", "get_msaa_3d", 2542055527, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Viewport.MSAA'Enum_Val (Result);
   end Get_Msaa_3d;

   Set_Screen_Space_Aa_Bind : Runtime.Method_Cache;

   procedure Set_Screen_Space_Aa (Self : Godot.Viewport.Viewport; Screen_Space_Aa : Godot.Viewport.ScreenSpaceAA) is
      Screen_Space_Aa_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Viewport.ScreenSpaceAA'Enum_Rep (Screen_Space_Aa);
   begin
      Runtime.Call (Set_Screen_Space_Aa_Bind, "Viewport", "set_screen_space_aa", 3544169389,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Space_Aa_Argument'Address], System.Null_Address);
   end Set_Screen_Space_Aa;

   Get_Screen_Space_Aa_Bind : Runtime.Method_Cache;

   function Get_Screen_Space_Aa (Self : Godot.Viewport.Viewport) return Godot.Viewport.ScreenSpaceAA is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Screen_Space_Aa_Bind, "Viewport", "get_screen_space_aa", 1390814124,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Viewport.ScreenSpaceAA'Enum_Val (Result);
   end Get_Screen_Space_Aa;

   Set_Use_Taa_Bind : Runtime.Method_Cache;

   procedure Set_Use_Taa (Self : Godot.Viewport.Viewport; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Taa_Bind, "Viewport", "set_use_taa", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Taa;

   Is_Using_Taa_Bind : Runtime.Method_Cache;

   function Is_Using_Taa (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Taa_Bind, "Viewport", "is_using_taa", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Taa;

   Set_Use_Debanding_Bind : Runtime.Method_Cache;

   procedure Set_Use_Debanding (Self : Godot.Viewport.Viewport; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Debanding_Bind, "Viewport", "set_use_debanding", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Debanding;

   Is_Using_Debanding_Bind : Runtime.Method_Cache;

   function Is_Using_Debanding (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Debanding_Bind, "Viewport", "is_using_debanding", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Debanding;

   Set_Use_Occlusion_Culling_Bind : Runtime.Method_Cache;

   procedure Set_Use_Occlusion_Culling (Self : Godot.Viewport.Viewport; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Occlusion_Culling_Bind, "Viewport", "set_use_occlusion_culling", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Occlusion_Culling;

   Is_Using_Occlusion_Culling_Bind : Runtime.Method_Cache;

   function Is_Using_Occlusion_Culling (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Occlusion_Culling_Bind, "Viewport", "is_using_occlusion_culling", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Occlusion_Culling;

   Set_Debug_Draw_Bind : Runtime.Method_Cache;

   procedure Set_Debug_Draw (Self : Godot.Viewport.Viewport; Debug_Draw : Godot.Viewport.DebugDraw) is
      Debug_Draw_Argument : aliased constant Interfaces.Integer_64 := Godot.Viewport.DebugDraw'Enum_Rep (Debug_Draw);
   begin
      Runtime.Call (Set_Debug_Draw_Bind, "Viewport", "set_debug_draw", 1970246205,
         Runtime.Not_Null (Godot.Handle (Self)), [Debug_Draw_Argument'Address], System.Null_Address);
   end Set_Debug_Draw;

   Get_Debug_Draw_Bind : Runtime.Method_Cache;

   function Get_Debug_Draw (Self : Godot.Viewport.Viewport) return Godot.Viewport.DebugDraw is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Debug_Draw_Bind, "Viewport", "get_debug_draw", 579191299,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Viewport.DebugDraw'Enum_Val (Result);
   end Get_Debug_Draw;

   Set_Use_Oversampling_Bind : Runtime.Method_Cache;

   procedure Set_Use_Oversampling (Self : Godot.Viewport.Viewport; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Oversampling_Bind, "Viewport", "set_use_oversampling", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Oversampling;

   Is_Using_Oversampling_Bind : Runtime.Method_Cache;

   function Is_Using_Oversampling (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Oversampling_Bind, "Viewport", "is_using_oversampling", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Oversampling;

   Set_Oversampling_Override_Bind : Runtime.Method_Cache;

   procedure Set_Oversampling_Override (Self : Godot.Viewport.Viewport; Oversampling : Float) is
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Set_Oversampling_Override_Bind, "Viewport", "set_oversampling_override", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Oversampling_Argument'Address], System.Null_Address);
   end Set_Oversampling_Override;

   Get_Oversampling_Override_Bind : Runtime.Method_Cache;

   function Get_Oversampling_Override (Self : Godot.Viewport.Viewport) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Oversampling_Override_Bind, "Viewport", "get_oversampling_override", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Oversampling_Override;

   Get_Oversampling_Bind : Runtime.Method_Cache;

   function Get_Oversampling (Self : Godot.Viewport.Viewport) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Oversampling_Bind, "Viewport", "get_oversampling", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Oversampling;

   Get_Render_Info_Bind : Runtime.Method_Cache;

   function Get_Render_Info
     (Self       : Godot.Viewport.Viewport;
      Type_Value : Godot.Viewport.RenderInfoType;
      Info       : Godot.Viewport.RenderInfo) return Integer is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Viewport.RenderInfoType'Enum_Rep (Type_Value);
      Info_Argument : aliased constant Interfaces.Integer_64 := Godot.Viewport.RenderInfo'Enum_Rep (Info);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Render_Info_Bind, "Viewport", "get_render_info", 481977019,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address, Info_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Render_Info;

   Get_Texture_Bind : Runtime.Method_Cache;

   function Get_Texture (Self : Godot.Viewport.Viewport) return Godot.ViewportTexture.ViewportTexture'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Texture_Bind, "Viewport", "get_texture", 1746695840, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ViewportTexture.ViewportTexture'Class (Runtime.Wrap (Result,
         Godot.ViewportTexture.ViewportTexture'Tag, Owned => True));
   end Get_Texture;

   Set_Physics_Object_Picking_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Object_Picking (Self : Godot.Viewport.Viewport; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Physics_Object_Picking_Bind, "Viewport", "set_physics_object_picking", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Physics_Object_Picking;

   Get_Physics_Object_Picking_Bind : Runtime.Method_Cache;

   function Get_Physics_Object_Picking (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Physics_Object_Picking_Bind, "Viewport", "get_physics_object_picking", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Physics_Object_Picking;

   Set_Physics_Object_Picking_Sort_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Object_Picking_Sort (Self : Godot.Viewport.Viewport; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Physics_Object_Picking_Sort_Bind, "Viewport", "set_physics_object_picking_sort", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Physics_Object_Picking_Sort;

   Get_Physics_Object_Picking_Sort_Bind : Runtime.Method_Cache;

   function Get_Physics_Object_Picking_Sort (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Physics_Object_Picking_Sort_Bind, "Viewport", "get_physics_object_picking_sort", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Physics_Object_Picking_Sort;

   Set_Physics_Object_Picking_First_Only_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Object_Picking_First_Only (Self : Godot.Viewport.Viewport; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Physics_Object_Picking_First_Only_Bind, "Viewport", "set_physics_object_picking_first_only",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Physics_Object_Picking_First_Only;

   Get_Physics_Object_Picking_First_Only_Bind : Runtime.Method_Cache;

   function Get_Physics_Object_Picking_First_Only (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Physics_Object_Picking_First_Only_Bind, "Viewport", "get_physics_object_picking_first_only",
         2240911060, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Physics_Object_Picking_First_Only;

   Get_Viewport_Rid_Bind : Runtime.Method_Cache;

   function Get_Viewport_Rid (Self : Godot.Viewport.Viewport) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Viewport_Rid_Bind, "Viewport", "get_viewport_rid", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Viewport_Rid;

   Push_Text_Input_Bind : Runtime.Method_Cache;

   procedure Push_Text_Input (Self : Godot.Viewport.Viewport; Text : Godot.GString) is
   begin
      Runtime.Call (Push_Text_Input_Bind, "Viewport", "push_text_input", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Text.Value.Native'Address], System.Null_Address);
   end Push_Text_Input;

   Push_Input_Bind : Runtime.Method_Cache;

   procedure Push_Input
     (Self            : Godot.Viewport.Viewport;
      Event           : Godot.InputEvent.InputEvent'Class;
      In_Local_Coords : Boolean := False) is
      Event_Argument : aliased constant System.Address := Godot.Handle (Event);
      In_Local_Coords_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (In_Local_Coords);
   begin
      Runtime.Call (Push_Input_Bind, "Viewport", "push_input", 3644664830, Runtime.Not_Null (Godot.Handle (Self)),
         [Event_Argument'Address, In_Local_Coords_Argument'Address], System.Null_Address);
   end Push_Input;

   Push_Unhandled_Input_Bind : Runtime.Method_Cache;

   procedure Push_Unhandled_Input
     (Self            : Godot.Viewport.Viewport;
      Event           : Godot.InputEvent.InputEvent'Class;
      In_Local_Coords : Boolean := False) is
      Event_Argument : aliased constant System.Address := Godot.Handle (Event);
      In_Local_Coords_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (In_Local_Coords);
   begin
      Runtime.Call (Push_Unhandled_Input_Bind, "Viewport", "push_unhandled_input", 3644664830,
         Runtime.Not_Null (Godot.Handle (Self)), [Event_Argument'Address, In_Local_Coords_Argument'Address],
         System.Null_Address);
   end Push_Unhandled_Input;

   Notify_Mouse_Entered_Bind : Runtime.Method_Cache;

   procedure Notify_Mouse_Entered (Self : Godot.Viewport.Viewport) is
   begin
      Runtime.Call (Notify_Mouse_Entered_Bind, "Viewport", "notify_mouse_entered", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Notify_Mouse_Entered;

   Notify_Mouse_Exited_Bind : Runtime.Method_Cache;

   procedure Notify_Mouse_Exited (Self : Godot.Viewport.Viewport) is
   begin
      Runtime.Call (Notify_Mouse_Exited_Bind, "Viewport", "notify_mouse_exited", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Notify_Mouse_Exited;

   Get_Mouse_Position_Bind : Runtime.Method_Cache;

   function Get_Mouse_Position (Self : Godot.Viewport.Viewport) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Mouse_Position_Bind, "Viewport", "get_mouse_position", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Mouse_Position;

   Warp_Mouse_Bind : Runtime.Method_Cache;

   procedure Warp_Mouse (Self : Godot.Viewport.Viewport; Position : Godot.Vector2) is
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Warp_Mouse_Bind, "Viewport", "warp_mouse", 743155724, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_Argument'Address], System.Null_Address);
   end Warp_Mouse;

   Update_Mouse_Cursor_State_Bind : Runtime.Method_Cache;

   procedure Update_Mouse_Cursor_State (Self : Godot.Viewport.Viewport) is
   begin
      Runtime.Call (Update_Mouse_Cursor_State_Bind, "Viewport", "update_mouse_cursor_state", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Update_Mouse_Cursor_State;

   Gui_Cancel_Drag_Bind : Runtime.Method_Cache;

   procedure Gui_Cancel_Drag (Self : Godot.Viewport.Viewport) is
   begin
      Runtime.Call (Gui_Cancel_Drag_Bind, "Viewport", "gui_cancel_drag", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Gui_Cancel_Drag;

   Gui_Get_Drag_Data_Bind : Runtime.Method_Cache;

   function Gui_Get_Drag_Data (Self : Godot.Viewport.Viewport) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Gui_Get_Drag_Data_Bind, "Viewport", "gui_get_drag_data", 1214101251,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Gui_Get_Drag_Data;

   Gui_Get_Drag_Description_Bind : Runtime.Method_Cache;

   function Gui_Get_Drag_Description (Self : Godot.Viewport.Viewport) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Gui_Get_Drag_Description_Bind, "Viewport", "gui_get_drag_description", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Gui_Get_Drag_Description;

   Gui_Set_Drag_Description_Bind : Runtime.Method_Cache;

   procedure Gui_Set_Drag_Description (Self : Godot.Viewport.Viewport; Description : Godot.GString) is
   begin
      Runtime.Call (Gui_Set_Drag_Description_Bind, "Viewport", "gui_set_drag_description", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Description.Value.Native'Address], System.Null_Address);
   end Gui_Set_Drag_Description;

   Gui_Is_Dragging_Bind : Runtime.Method_Cache;

   function Gui_Is_Dragging (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Gui_Is_Dragging_Bind, "Viewport", "gui_is_dragging", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Gui_Is_Dragging;

   Gui_Is_Drag_Successful_Bind : Runtime.Method_Cache;

   function Gui_Is_Drag_Successful (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Gui_Is_Drag_Successful_Bind, "Viewport", "gui_is_drag_successful", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Gui_Is_Drag_Successful;

   Gui_Release_Focus_Bind : Runtime.Method_Cache;

   procedure Gui_Release_Focus (Self : Godot.Viewport.Viewport) is
   begin
      Runtime.Call (Gui_Release_Focus_Bind, "Viewport", "gui_release_focus", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Gui_Release_Focus;

   Gui_Get_Focus_Owner_Bind : Runtime.Method_Cache;

   function Gui_Get_Focus_Owner (Self : Godot.Viewport.Viewport) return Godot.Control.Control'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Gui_Get_Focus_Owner_Bind, "Viewport", "gui_get_focus_owner", 2783021301,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.Control'Class (Runtime.Wrap (Result, Godot.Control.Control'Tag, Owned => False));
   end Gui_Get_Focus_Owner;

   Gui_Get_Hovered_Control_Bind : Runtime.Method_Cache;

   function Gui_Get_Hovered_Control (Self : Godot.Viewport.Viewport) return Godot.Control.Control'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Gui_Get_Hovered_Control_Bind, "Viewport", "gui_get_hovered_control", 2783021301,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.Control'Class (Runtime.Wrap (Result, Godot.Control.Control'Tag, Owned => False));
   end Gui_Get_Hovered_Control;

   Set_Disable_Input_Bind : Runtime.Method_Cache;

   procedure Set_Disable_Input (Self : Godot.Viewport.Viewport; Disable : Boolean) is
      Disable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disable);
   begin
      Runtime.Call (Set_Disable_Input_Bind, "Viewport", "set_disable_input", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Disable_Argument'Address], System.Null_Address);
   end Set_Disable_Input;

   Is_Input_Disabled_Bind : Runtime.Method_Cache;

   function Is_Input_Disabled (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Input_Disabled_Bind, "Viewport", "is_input_disabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Input_Disabled;

   Set_Positional_Shadow_Atlas_Size_Bind : Runtime.Method_Cache;

   procedure Set_Positional_Shadow_Atlas_Size (Self : Godot.Viewport.Viewport; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Positional_Shadow_Atlas_Size_Bind, "Viewport", "set_positional_shadow_atlas_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Positional_Shadow_Atlas_Size;

   Get_Positional_Shadow_Atlas_Size_Bind : Runtime.Method_Cache;

   function Get_Positional_Shadow_Atlas_Size (Self : Godot.Viewport.Viewport) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Positional_Shadow_Atlas_Size_Bind, "Viewport", "get_positional_shadow_atlas_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Positional_Shadow_Atlas_Size;

   Set_Positional_Shadow_Atlas_16_Bits_Bind : Runtime.Method_Cache;

   procedure Set_Positional_Shadow_Atlas_16_Bits (Self : Godot.Viewport.Viewport; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Positional_Shadow_Atlas_16_Bits_Bind, "Viewport", "set_positional_shadow_atlas_16_bits",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Positional_Shadow_Atlas_16_Bits;

   Get_Positional_Shadow_Atlas_16_Bits_Bind : Runtime.Method_Cache;

   function Get_Positional_Shadow_Atlas_16_Bits (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Positional_Shadow_Atlas_16_Bits_Bind, "Viewport", "get_positional_shadow_atlas_16_bits",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Positional_Shadow_Atlas_16_Bits;

   Set_Snap_Controls_To_Pixels_Bind : Runtime.Method_Cache;

   procedure Set_Snap_Controls_To_Pixels (Self : Godot.Viewport.Viewport; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Snap_Controls_To_Pixels_Bind, "Viewport", "set_snap_controls_to_pixels", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Snap_Controls_To_Pixels;

   Is_Snap_Controls_To_Pixels_Enabled_Bind : Runtime.Method_Cache;

   function Is_Snap_Controls_To_Pixels_Enabled (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Snap_Controls_To_Pixels_Enabled_Bind, "Viewport", "is_snap_controls_to_pixels_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Snap_Controls_To_Pixels_Enabled;

   Set_Snap_2d_Transforms_To_Pixel_Bind : Runtime.Method_Cache;

   procedure Set_Snap_2d_Transforms_To_Pixel (Self : Godot.Viewport.Viewport; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Snap_2d_Transforms_To_Pixel_Bind, "Viewport", "set_snap_2d_transforms_to_pixel", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Snap_2d_Transforms_To_Pixel;

   Is_Snap_2d_Transforms_To_Pixel_Enabled_Bind : Runtime.Method_Cache;

   function Is_Snap_2d_Transforms_To_Pixel_Enabled (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Snap_2d_Transforms_To_Pixel_Enabled_Bind, "Viewport", "is_snap_2d_transforms_to_pixel_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Snap_2d_Transforms_To_Pixel_Enabled;

   Set_Snap_2d_Vertices_To_Pixel_Bind : Runtime.Method_Cache;

   procedure Set_Snap_2d_Vertices_To_Pixel (Self : Godot.Viewport.Viewport; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Snap_2d_Vertices_To_Pixel_Bind, "Viewport", "set_snap_2d_vertices_to_pixel", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Snap_2d_Vertices_To_Pixel;

   Is_Snap_2d_Vertices_To_Pixel_Enabled_Bind : Runtime.Method_Cache;

   function Is_Snap_2d_Vertices_To_Pixel_Enabled (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Snap_2d_Vertices_To_Pixel_Enabled_Bind, "Viewport", "is_snap_2d_vertices_to_pixel_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Snap_2d_Vertices_To_Pixel_Enabled;

   Set_Positional_Shadow_Atlas_Quadrant_Subdiv_Bind : Runtime.Method_Cache;

   procedure Set_Positional_Shadow_Atlas_Quadrant_Subdiv
     (Self     : Godot.Viewport.Viewport;
      Quadrant : Integer;
      Subdiv   : Godot.Viewport.PositionalShadowAtlasQuadrantSubdiv) is
      Quadrant_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Quadrant);
      Subdiv_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Viewport.PositionalShadowAtlasQuadrantSubdiv'Enum_Rep (Subdiv);
   begin
      Runtime.Call (Set_Positional_Shadow_Atlas_Quadrant_Subdiv_Bind, "Viewport",
         "set_positional_shadow_atlas_quadrant_subdiv", 2596956071, Runtime.Not_Null (Godot.Handle (Self)),
         [Quadrant_Argument'Address, Subdiv_Argument'Address], System.Null_Address);
   end Set_Positional_Shadow_Atlas_Quadrant_Subdiv;

   Get_Positional_Shadow_Atlas_Quadrant_Subdiv_Bind : Runtime.Method_Cache;

   function Get_Positional_Shadow_Atlas_Quadrant_Subdiv
     (Self     : Godot.Viewport.Viewport;
      Quadrant : Integer) return Godot.Viewport.PositionalShadowAtlasQuadrantSubdiv is
      Quadrant_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Quadrant);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Positional_Shadow_Atlas_Quadrant_Subdiv_Bind, "Viewport",
         "get_positional_shadow_atlas_quadrant_subdiv", 2676778355, Runtime.Not_Null (Godot.Handle (Self)),
         [Quadrant_Argument'Address], Result'Address);
      return Godot.Viewport.PositionalShadowAtlasQuadrantSubdiv'Enum_Val (Result);
   end Get_Positional_Shadow_Atlas_Quadrant_Subdiv;

   Set_Input_As_Handled_Bind : Runtime.Method_Cache;

   procedure Set_Input_As_Handled (Self : Godot.Viewport.Viewport) is
   begin
      Runtime.Call (Set_Input_As_Handled_Bind, "Viewport", "set_input_as_handled", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Set_Input_As_Handled;

   Is_Input_Handled_Bind : Runtime.Method_Cache;

   function Is_Input_Handled (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Input_Handled_Bind, "Viewport", "is_input_handled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Input_Handled;

   Set_Handle_Input_Locally_Bind : Runtime.Method_Cache;

   procedure Set_Handle_Input_Locally (Self : Godot.Viewport.Viewport; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Handle_Input_Locally_Bind, "Viewport", "set_handle_input_locally", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Handle_Input_Locally;

   Is_Handling_Input_Locally_Bind : Runtime.Method_Cache;

   function Is_Handling_Input_Locally (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Handling_Input_Locally_Bind, "Viewport", "is_handling_input_locally", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Handling_Input_Locally;

   Set_Default_Canvas_Item_Texture_Filter_Bind : Runtime.Method_Cache;

   procedure Set_Default_Canvas_Item_Texture_Filter
     (Self : Godot.Viewport.Viewport;
      Mode : Godot.Viewport.DefaultCanvasItemTextureFilter) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Viewport.DefaultCanvasItemTextureFilter'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Default_Canvas_Item_Texture_Filter_Bind, "Viewport", "set_default_canvas_item_texture_filter",
         2815160100, Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Default_Canvas_Item_Texture_Filter;

   Get_Default_Canvas_Item_Texture_Filter_Bind : Runtime.Method_Cache;

   function Get_Default_Canvas_Item_Texture_Filter
     (Self : Godot.Viewport.Viewport) return Godot.Viewport.DefaultCanvasItemTextureFilter is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Default_Canvas_Item_Texture_Filter_Bind, "Viewport", "get_default_canvas_item_texture_filter",
         896601198, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Viewport.DefaultCanvasItemTextureFilter'Enum_Val (Result);
   end Get_Default_Canvas_Item_Texture_Filter;

   Set_Embedding_Subwindows_Bind : Runtime.Method_Cache;

   procedure Set_Embedding_Subwindows (Self : Godot.Viewport.Viewport; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Embedding_Subwindows_Bind, "Viewport", "set_embedding_subwindows", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Embedding_Subwindows;

   Is_Embedding_Subwindows_Bind : Runtime.Method_Cache;

   function Is_Embedding_Subwindows (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Embedding_Subwindows_Bind, "Viewport", "is_embedding_subwindows", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Embedding_Subwindows;

   Get_Embedded_Subwindows_Bind : Runtime.Method_Cache;

   function Get_Embedded_Subwindows (Self : Godot.Viewport.Viewport) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Embedded_Subwindows_Bind, "Viewport", "get_embedded_subwindows", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Embedded_Subwindows;

   Set_Drag_Threshold_Bind : Runtime.Method_Cache;

   procedure Set_Drag_Threshold (Self : Godot.Viewport.Viewport; Threshold : Integer) is
      Threshold_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Threshold);
   begin
      Runtime.Call (Set_Drag_Threshold_Bind, "Viewport", "set_drag_threshold", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Threshold_Argument'Address], System.Null_Address);
   end Set_Drag_Threshold;

   Get_Drag_Threshold_Bind : Runtime.Method_Cache;

   function Get_Drag_Threshold (Self : Godot.Viewport.Viewport) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Drag_Threshold_Bind, "Viewport", "get_drag_threshold", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Drag_Threshold;

   Set_Canvas_Cull_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Canvas_Cull_Mask (Self : Godot.Viewport.Viewport; Mask : Interfaces.Unsigned_32) is
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Set_Canvas_Cull_Mask_Bind, "Viewport", "set_canvas_cull_mask", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Mask_Argument'Address], System.Null_Address);
   end Set_Canvas_Cull_Mask;

   Get_Canvas_Cull_Mask_Bind : Runtime.Method_Cache;

   function Get_Canvas_Cull_Mask (Self : Godot.Viewport.Viewport) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Canvas_Cull_Mask_Bind, "Viewport", "get_canvas_cull_mask", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Canvas_Cull_Mask;

   Set_Canvas_Cull_Mask_Bit_Bind : Runtime.Method_Cache;

   procedure Set_Canvas_Cull_Mask_Bit
     (Self   : Godot.Viewport.Viewport;
      Layer  : Interfaces.Unsigned_32;
      Enable : Boolean) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Canvas_Cull_Mask_Bit_Bind, "Viewport", "set_canvas_cull_mask_bit", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Set_Canvas_Cull_Mask_Bit;

   Get_Canvas_Cull_Mask_Bit_Bind : Runtime.Method_Cache;

   function Get_Canvas_Cull_Mask_Bit (Self : Godot.Viewport.Viewport; Layer : Interfaces.Unsigned_32) return Boolean is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Canvas_Cull_Mask_Bit_Bind, "Viewport", "get_canvas_cull_mask_bit", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Canvas_Cull_Mask_Bit;

   Set_Default_Canvas_Item_Texture_Repeat_Bind : Runtime.Method_Cache;

   procedure Set_Default_Canvas_Item_Texture_Repeat
     (Self : Godot.Viewport.Viewport;
      Mode : Godot.Viewport.DefaultCanvasItemTextureRepeat) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Viewport.DefaultCanvasItemTextureRepeat'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Default_Canvas_Item_Texture_Repeat_Bind, "Viewport", "set_default_canvas_item_texture_repeat",
         1658513413, Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Default_Canvas_Item_Texture_Repeat;

   Get_Default_Canvas_Item_Texture_Repeat_Bind : Runtime.Method_Cache;

   function Get_Default_Canvas_Item_Texture_Repeat
     (Self : Godot.Viewport.Viewport) return Godot.Viewport.DefaultCanvasItemTextureRepeat is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Default_Canvas_Item_Texture_Repeat_Bind, "Viewport", "get_default_canvas_item_texture_repeat",
         4049774160, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Viewport.DefaultCanvasItemTextureRepeat'Enum_Val (Result);
   end Get_Default_Canvas_Item_Texture_Repeat;

   Set_Sdf_Oversize_Bind : Runtime.Method_Cache;

   procedure Set_Sdf_Oversize (Self : Godot.Viewport.Viewport; Oversize : Godot.Viewport.SDFOversize) is
      Oversize_Argument : aliased constant Interfaces.Integer_64 := Godot.Viewport.SDFOversize'Enum_Rep (Oversize);
   begin
      Runtime.Call (Set_Sdf_Oversize_Bind, "Viewport", "set_sdf_oversize", 2574159017,
         Runtime.Not_Null (Godot.Handle (Self)), [Oversize_Argument'Address], System.Null_Address);
   end Set_Sdf_Oversize;

   Get_Sdf_Oversize_Bind : Runtime.Method_Cache;

   function Get_Sdf_Oversize (Self : Godot.Viewport.Viewport) return Godot.Viewport.SDFOversize is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sdf_Oversize_Bind, "Viewport", "get_sdf_oversize", 2631427510,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Viewport.SDFOversize'Enum_Val (Result);
   end Get_Sdf_Oversize;

   Set_Sdf_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Sdf_Scale (Self : Godot.Viewport.Viewport; Scale : Godot.Viewport.SDFScale) is
      Scale_Argument : aliased constant Interfaces.Integer_64 := Godot.Viewport.SDFScale'Enum_Rep (Scale);
   begin
      Runtime.Call (Set_Sdf_Scale_Bind, "Viewport", "set_sdf_scale", 1402773951,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address], System.Null_Address);
   end Set_Sdf_Scale;

   Get_Sdf_Scale_Bind : Runtime.Method_Cache;

   function Get_Sdf_Scale (Self : Godot.Viewport.Viewport) return Godot.Viewport.SDFScale is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sdf_Scale_Bind, "Viewport", "get_sdf_scale", 3162688184,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Viewport.SDFScale'Enum_Val (Result);
   end Get_Sdf_Scale;

   Set_Mesh_Lod_Threshold_Bind : Runtime.Method_Cache;

   procedure Set_Mesh_Lod_Threshold (Self : Godot.Viewport.Viewport; Pixels : Float) is
      Pixels_Argument : aliased constant Long_Float := Long_Float (Pixels);
   begin
      Runtime.Call (Set_Mesh_Lod_Threshold_Bind, "Viewport", "set_mesh_lod_threshold", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Pixels_Argument'Address], System.Null_Address);
   end Set_Mesh_Lod_Threshold;

   Get_Mesh_Lod_Threshold_Bind : Runtime.Method_Cache;

   function Get_Mesh_Lod_Threshold (Self : Godot.Viewport.Viewport) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Mesh_Lod_Threshold_Bind, "Viewport", "get_mesh_lod_threshold", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Mesh_Lod_Threshold;

   Set_As_Audio_Listener_2d_Bind : Runtime.Method_Cache;

   procedure Set_As_Audio_Listener_2d (Self : Godot.Viewport.Viewport; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_As_Audio_Listener_2d_Bind, "Viewport", "set_as_audio_listener_2d", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_As_Audio_Listener_2d;

   Is_Audio_Listener_2d_Bind : Runtime.Method_Cache;

   function Is_Audio_Listener_2d (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Audio_Listener_2d_Bind, "Viewport", "is_audio_listener_2d", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Audio_Listener_2d;

   Get_Audio_Listener_2d_Bind : Runtime.Method_Cache;

   function Get_Audio_Listener_2d (Self : Godot.Viewport.Viewport) return Godot.AudioListener2D.AudioListener2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Audio_Listener_2d_Bind, "Viewport", "get_audio_listener_2d", 1840977180,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioListener2D.AudioListener2D'Class (Runtime.Wrap (Result,
         Godot.AudioListener2D.AudioListener2D'Tag, Owned => False));
   end Get_Audio_Listener_2d;

   Get_Camera_2d_Bind : Runtime.Method_Cache;

   function Get_Camera_2d (Self : Godot.Viewport.Viewport) return Godot.Camera2D.Camera2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Camera_2d_Bind, "Viewport", "get_camera_2d", 3551466917,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Camera2D.Camera2D'Class (Runtime.Wrap (Result, Godot.Camera2D.Camera2D'Tag, Owned => False));
   end Get_Camera_2d;

   Set_World_3d_Bind : Runtime.Method_Cache;

   procedure Set_World_3d (Self : Godot.Viewport.Viewport; World_3d : Godot.World3D.World3D'Class) is
      World_3d_Argument : aliased constant System.Address := Godot.Handle (World_3d);
   begin
      Runtime.Call (Set_World_3d_Bind, "Viewport", "set_world_3d", 1400875337, Runtime.Not_Null (Godot.Handle (Self)),
         [World_3d_Argument'Address], System.Null_Address);
   end Set_World_3d;

   Get_World_3d_Bind : Runtime.Method_Cache;

   function Get_World_3d (Self : Godot.Viewport.Viewport) return Godot.World3D.World3D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_World_3d_Bind, "Viewport", "get_world_3d", 317588385, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.World3D.World3D'Class (Runtime.Wrap (Result, Godot.World3D.World3D'Tag, Owned => True));
   end Get_World_3d;

   Find_World_3d_Bind : Runtime.Method_Cache;

   function Find_World_3d (Self : Godot.Viewport.Viewport) return Godot.World3D.World3D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Find_World_3d_Bind, "Viewport", "find_world_3d", 317588385,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.World3D.World3D'Class (Runtime.Wrap (Result, Godot.World3D.World3D'Tag, Owned => True));
   end Find_World_3d;

   Set_Use_Own_World_3d_Bind : Runtime.Method_Cache;

   procedure Set_Use_Own_World_3d (Self : Godot.Viewport.Viewport; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Own_World_3d_Bind, "Viewport", "set_use_own_world_3d", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Own_World_3d;

   Is_Using_Own_World_3d_Bind : Runtime.Method_Cache;

   function Is_Using_Own_World_3d (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Own_World_3d_Bind, "Viewport", "is_using_own_world_3d", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Own_World_3d;

   Get_Audio_Listener_3d_Bind : Runtime.Method_Cache;

   function Get_Audio_Listener_3d (Self : Godot.Viewport.Viewport) return Godot.AudioListener3D.AudioListener3D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Audio_Listener_3d_Bind, "Viewport", "get_audio_listener_3d", 3472246991,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioListener3D.AudioListener3D'Class (Runtime.Wrap (Result,
         Godot.AudioListener3D.AudioListener3D'Tag, Owned => False));
   end Get_Audio_Listener_3d;

   Get_Camera_3d_Bind : Runtime.Method_Cache;

   function Get_Camera_3d (Self : Godot.Viewport.Viewport) return Godot.Camera3D.Camera3D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Camera_3d_Bind, "Viewport", "get_camera_3d", 2285090890,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Camera3D.Camera3D'Class (Runtime.Wrap (Result, Godot.Camera3D.Camera3D'Tag, Owned => False));
   end Get_Camera_3d;

   Set_As_Audio_Listener_3d_Bind : Runtime.Method_Cache;

   procedure Set_As_Audio_Listener_3d (Self : Godot.Viewport.Viewport; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_As_Audio_Listener_3d_Bind, "Viewport", "set_as_audio_listener_3d", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_As_Audio_Listener_3d;

   Is_Audio_Listener_3d_Bind : Runtime.Method_Cache;

   function Is_Audio_Listener_3d (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Audio_Listener_3d_Bind, "Viewport", "is_audio_listener_3d", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Audio_Listener_3d;

   Set_Disable_3d_Bind : Runtime.Method_Cache;

   procedure Set_Disable_3d (Self : Godot.Viewport.Viewport; Disable : Boolean) is
      Disable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disable);
   begin
      Runtime.Call (Set_Disable_3d_Bind, "Viewport", "set_disable_3d", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Disable_Argument'Address], System.Null_Address);
   end Set_Disable_3d;

   Is_3d_Disabled_Bind : Runtime.Method_Cache;

   function Is_3d_Disabled (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_3d_Disabled_Bind, "Viewport", "is_3d_disabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_3d_Disabled;

   Set_Use_Xr_Bind : Runtime.Method_Cache;

   procedure Set_Use_Xr (Self : Godot.Viewport.Viewport; Use_Value : Boolean) is
      Use_Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Value);
   begin
      Runtime.Call (Set_Use_Xr_Bind, "Viewport", "set_use_xr", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Use_Value_Argument'Address], System.Null_Address);
   end Set_Use_Xr;

   Is_Using_Xr_Bind : Runtime.Method_Cache;

   function Is_Using_Xr (Self : Godot.Viewport.Viewport) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Xr_Bind, "Viewport", "is_using_xr", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Xr;

   Set_Scaling_3d_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Scaling_3d_Mode (Self : Godot.Viewport.Viewport; Scaling_3d_Mode : Godot.Viewport.Scaling3DMode) is
      Scaling_3d_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Viewport.Scaling3DMode'Enum_Rep (Scaling_3d_Mode);
   begin
      Runtime.Call (Set_Scaling_3d_Mode_Bind, "Viewport", "set_scaling_3d_mode", 1531597597,
         Runtime.Not_Null (Godot.Handle (Self)), [Scaling_3d_Mode_Argument'Address], System.Null_Address);
   end Set_Scaling_3d_Mode;

   Get_Scaling_3d_Mode_Bind : Runtime.Method_Cache;

   function Get_Scaling_3d_Mode (Self : Godot.Viewport.Viewport) return Godot.Viewport.Scaling3DMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Scaling_3d_Mode_Bind, "Viewport", "get_scaling_3d_mode", 2597660574,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Viewport.Scaling3DMode'Enum_Val (Result);
   end Get_Scaling_3d_Mode;

   Set_Scaling_3d_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Scaling_3d_Scale (Self : Godot.Viewport.Viewport; Scale : Float) is
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Set_Scaling_3d_Scale_Bind, "Viewport", "set_scaling_3d_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address], System.Null_Address);
   end Set_Scaling_3d_Scale;

   Get_Scaling_3d_Scale_Bind : Runtime.Method_Cache;

   function Get_Scaling_3d_Scale (Self : Godot.Viewport.Viewport) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Scaling_3d_Scale_Bind, "Viewport", "get_scaling_3d_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Scaling_3d_Scale;

   Set_Fsr_Sharpness_Bind : Runtime.Method_Cache;

   procedure Set_Fsr_Sharpness (Self : Godot.Viewport.Viewport; Fsr_Sharpness : Float) is
      Fsr_Sharpness_Argument : aliased constant Long_Float := Long_Float (Fsr_Sharpness);
   begin
      Runtime.Call (Set_Fsr_Sharpness_Bind, "Viewport", "set_fsr_sharpness", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Fsr_Sharpness_Argument'Address], System.Null_Address);
   end Set_Fsr_Sharpness;

   Get_Fsr_Sharpness_Bind : Runtime.Method_Cache;

   function Get_Fsr_Sharpness (Self : Godot.Viewport.Viewport) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fsr_Sharpness_Bind, "Viewport", "get_fsr_sharpness", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fsr_Sharpness;

   Set_Texture_Mipmap_Bias_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Mipmap_Bias (Self : Godot.Viewport.Viewport; Texture_Mipmap_Bias : Float) is
      Texture_Mipmap_Bias_Argument : aliased constant Long_Float := Long_Float (Texture_Mipmap_Bias);
   begin
      Runtime.Call (Set_Texture_Mipmap_Bias_Bind, "Viewport", "set_texture_mipmap_bias", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Mipmap_Bias_Argument'Address], System.Null_Address);
   end Set_Texture_Mipmap_Bias;

   Get_Texture_Mipmap_Bias_Bind : Runtime.Method_Cache;

   function Get_Texture_Mipmap_Bias (Self : Godot.Viewport.Viewport) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Texture_Mipmap_Bias_Bind, "Viewport", "get_texture_mipmap_bias", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Texture_Mipmap_Bias;

   Set_Anisotropic_Filtering_Level_Bind : Runtime.Method_Cache;

   procedure Set_Anisotropic_Filtering_Level
     (Self                        : Godot.Viewport.Viewport;
      Anisotropic_Filtering_Level : Godot.Viewport.AnisotropicFiltering) is
      Anisotropic_Filtering_Level_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Viewport.AnisotropicFiltering'Enum_Rep (Anisotropic_Filtering_Level);
   begin
      Runtime.Call (Set_Anisotropic_Filtering_Level_Bind, "Viewport", "set_anisotropic_filtering_level", 3445583046,
         Runtime.Not_Null (Godot.Handle (Self)), [Anisotropic_Filtering_Level_Argument'Address], System.Null_Address);
   end Set_Anisotropic_Filtering_Level;

   Get_Anisotropic_Filtering_Level_Bind : Runtime.Method_Cache;

   function Get_Anisotropic_Filtering_Level
     (Self : Godot.Viewport.Viewport) return Godot.Viewport.AnisotropicFiltering is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Anisotropic_Filtering_Level_Bind, "Viewport", "get_anisotropic_filtering_level", 3991528932,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Viewport.AnisotropicFiltering'Enum_Val (Result);
   end Get_Anisotropic_Filtering_Level;

   Set_Vrs_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Vrs_Mode (Self : Godot.Viewport.Viewport; Mode : Godot.Viewport.VRSMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Viewport.VRSMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Vrs_Mode_Bind, "Viewport", "set_vrs_mode", 2749867817, Runtime.Not_Null (Godot.Handle (Self)),
         [Mode_Argument'Address], System.Null_Address);
   end Set_Vrs_Mode;

   Get_Vrs_Mode_Bind : Runtime.Method_Cache;

   function Get_Vrs_Mode (Self : Godot.Viewport.Viewport) return Godot.Viewport.VRSMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Vrs_Mode_Bind, "Viewport", "get_vrs_mode", 349660525, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Viewport.VRSMode'Enum_Val (Result);
   end Get_Vrs_Mode;

   Set_Vrs_Update_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Vrs_Update_Mode (Self : Godot.Viewport.Viewport; Mode : Godot.Viewport.VRSUpdateMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Viewport.VRSUpdateMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Vrs_Update_Mode_Bind, "Viewport", "set_vrs_update_mode", 3182412319,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Vrs_Update_Mode;

   Get_Vrs_Update_Mode_Bind : Runtime.Method_Cache;

   function Get_Vrs_Update_Mode (Self : Godot.Viewport.Viewport) return Godot.Viewport.VRSUpdateMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Vrs_Update_Mode_Bind, "Viewport", "get_vrs_update_mode", 2255951583,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Viewport.VRSUpdateMode'Enum_Val (Result);
   end Get_Vrs_Update_Mode;

   Set_Vrs_Texture_Bind : Runtime.Method_Cache;

   procedure Set_Vrs_Texture (Self : Godot.Viewport.Viewport; Texture : Godot.Texture2D.Texture2D'Class) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Set_Vrs_Texture_Bind, "Viewport", "set_vrs_texture", 4051416890,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address], System.Null_Address);
   end Set_Vrs_Texture;

   Get_Vrs_Texture_Bind : Runtime.Method_Cache;

   function Get_Vrs_Texture (Self : Godot.Viewport.Viewport) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Vrs_Texture_Bind, "Viewport", "get_vrs_texture", 3635182373,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Vrs_Texture;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "Viewport", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Viewport", Godot.Viewport.Viewport'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Viewport;
