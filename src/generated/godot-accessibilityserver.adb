--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.AccessibilityServer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AccessibilityServer.AccessibilityServer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return AccessibilityServer is
   begin
      return AccessibilityServer (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "AccessibilityServer"),
        AccessibilityServer'Tag, Owned => False));
   end Singleton;

   Is_Supported_Bind : Runtime.Method_Cache;

   function Is_Supported (Self : Godot.AccessibilityServer.AccessibilityServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Supported_Bind, "AccessibilityServer", "is_supported", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Supported;

   Create_Element_Bind : Runtime.Method_Cache;

   function Create_Element
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Window_Id : Integer;
      Role      : Godot.AccessibilityServer.AccessibilityRole) return Godot.RID is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Role_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AccessibilityServer.AccessibilityRole'Enum_Rep (Role);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Create_Element_Bind, "AccessibilityServer", "create_element", 3846965249,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address, Role_Argument'Address], Result'Address);
      return Result;
   end Create_Element;

   Create_Sub_Element_Bind : Runtime.Method_Cache;

   function Create_Sub_Element
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Parent_Rid : Godot.RID;
      Role       : Godot.AccessibilityServer.AccessibilityRole;
      Insert_Pos : Integer := -1) return Godot.RID is
      Parent_Rid_Argument : aliased constant Godot.RID := Parent_Rid;
      Role_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AccessibilityServer.AccessibilityRole'Enum_Rep (Role);
      Insert_Pos_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Insert_Pos);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Create_Sub_Element_Bind, "AccessibilityServer", "create_sub_element", 1151690429,
         Runtime.Not_Null (Godot.Handle (Self)), [Parent_Rid_Argument'Address, Role_Argument'Address,
         Insert_Pos_Argument'Address], Result'Address);
      return Result;
   end Create_Sub_Element;

   Create_Sub_Text_Edit_Elements_Bind : Runtime.Method_Cache;

   function Create_Sub_Text_Edit_Elements
     (Self         : Godot.AccessibilityServer.AccessibilityServer;
      Parent_Rid   : Godot.RID;
      Shaped_Text  : Godot.RID;
      Min_Height   : Float;
      Insert_Pos   : Integer := -1;
      Is_Last_Line : Boolean := False) return Godot.RID is
      Parent_Rid_Argument : aliased constant Godot.RID := Parent_Rid;
      Shaped_Text_Argument : aliased constant Godot.RID := Shaped_Text;
      Min_Height_Argument : aliased constant Long_Float := Long_Float (Min_Height);
      Insert_Pos_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Insert_Pos);
      Is_Last_Line_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_Last_Line);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Create_Sub_Text_Edit_Elements_Bind, "AccessibilityServer", "create_sub_text_edit_elements",
         2702009895, Runtime.Not_Null (Godot.Handle (Self)), [Parent_Rid_Argument'Address,
         Shaped_Text_Argument'Address, Min_Height_Argument'Address, Insert_Pos_Argument'Address,
         Is_Last_Line_Argument'Address], Result'Address);
      return Result;
   end Create_Sub_Text_Edit_Elements;

   Has_Element_Bind : Runtime.Method_Cache;

   function Has_Element (Self : Godot.AccessibilityServer.AccessibilityServer; Id : Godot.RID) return Boolean is
      Id_Argument : aliased constant Godot.RID := Id;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Element_Bind, "AccessibilityServer", "has_element", 4155700596,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Element;

   Free_Element_Bind : Runtime.Method_Cache;

   procedure Free_Element (Self : Godot.AccessibilityServer.AccessibilityServer; Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Free_Element_Bind, "AccessibilityServer", "free_element", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], System.Null_Address);
   end Free_Element;

   Element_Set_Meta_Bind : Runtime.Method_Cache;

   procedure Element_Set_Meta
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Meta : Godot.Variant) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Element_Set_Meta_Bind, "AccessibilityServer", "element_set_meta", 3175752987,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Meta.Value.Native'Address], System.Null_Address);
   end Element_Set_Meta;

   Element_Get_Meta_Bind : Runtime.Method_Cache;

   function Element_Get_Meta
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID) return Godot.Variant is
      Id_Argument : aliased constant Godot.RID := Id;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Element_Get_Meta_Bind, "AccessibilityServer", "element_get_meta", 4171304767,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Element_Get_Meta;

   Set_Window_Rect_Bind : Runtime.Method_Cache;

   procedure Set_Window_Rect
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Window_Id : Integer;
      Rect_Out  : Godot.Rect2;
      Rect_In   : Godot.Rect2) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Rect_Out_Argument : aliased constant Godot.Rect2 := Rect_Out;
      Rect_In_Argument : aliased constant Godot.Rect2 := Rect_In;
   begin
      Runtime.Call (Set_Window_Rect_Bind, "AccessibilityServer", "set_window_rect", 2386961724,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address, Rect_Out_Argument'Address,
         Rect_In_Argument'Address], System.Null_Address);
   end Set_Window_Rect;

   Set_Window_Focused_Bind : Runtime.Method_Cache;

   procedure Set_Window_Focused
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Window_Id : Integer;
      Focused   : Boolean) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Focused_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Focused);
   begin
      Runtime.Call (Set_Window_Focused_Bind, "AccessibilityServer", "set_window_focused", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address, Focused_Argument'Address],
         System.Null_Address);
   end Set_Window_Focused;

   Update_Set_Focus_Bind : Runtime.Method_Cache;

   procedure Update_Set_Focus (Self : Godot.AccessibilityServer.AccessibilityServer; Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Focus_Bind, "AccessibilityServer", "update_set_focus", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], System.Null_Address);
   end Update_Set_Focus;

   Get_Window_Root_Bind : Runtime.Method_Cache;

   function Get_Window_Root
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Window_Id : Integer) return Godot.RID is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Window_Root_Bind, "AccessibilityServer", "get_window_root", 495598643,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Result;
   end Get_Window_Root;

   Update_Set_Role_Bind : Runtime.Method_Cache;

   procedure Update_Set_Role
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Role : Godot.AccessibilityServer.AccessibilityRole) is
      Id_Argument : aliased constant Godot.RID := Id;
      Role_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AccessibilityServer.AccessibilityRole'Enum_Rep (Role);
   begin
      Runtime.Call (Update_Set_Role_Bind, "AccessibilityServer", "update_set_role", 3747886520,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Role_Argument'Address], System.Null_Address);
   end Update_Set_Role;

   Update_Set_Name_Bind : Runtime.Method_Cache;

   procedure Update_Set_Name
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Name : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Name_Bind, "AccessibilityServer", "update_set_name", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Update_Set_Name;

   Update_Set_Braille_Label_Bind : Runtime.Method_Cache;

   procedure Update_Set_Braille_Label
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Name : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Braille_Label_Bind, "AccessibilityServer", "update_set_braille_label", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Update_Set_Braille_Label;

   Update_Set_Braille_Role_Description_Bind : Runtime.Method_Cache;

   procedure Update_Set_Braille_Role_Description
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Description : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Braille_Role_Description_Bind, "AccessibilityServer",
         "update_set_braille_role_description", 2726140452, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Description.Value.Native'Address], System.Null_Address);
   end Update_Set_Braille_Role_Description;

   Update_Set_Extra_Info_Bind : Runtime.Method_Cache;

   procedure Update_Set_Extra_Info
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Name : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Extra_Info_Bind, "AccessibilityServer", "update_set_extra_info", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Update_Set_Extra_Info;

   Update_Set_Description_Bind : Runtime.Method_Cache;

   procedure Update_Set_Description
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Description : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Description_Bind, "AccessibilityServer", "update_set_description", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Description.Value.Native'Address],
         System.Null_Address);
   end Update_Set_Description;

   Update_Set_Value_Bind : Runtime.Method_Cache;

   procedure Update_Set_Value
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Value : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Value_Bind, "AccessibilityServer", "update_set_value", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Value.Value.Native'Address],
         System.Null_Address);
   end Update_Set_Value;

   Update_Set_Tooltip_Bind : Runtime.Method_Cache;

   procedure Update_Set_Tooltip
     (Self    : Godot.AccessibilityServer.AccessibilityServer;
      Id      : Godot.RID;
      Tooltip : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Tooltip_Bind, "AccessibilityServer", "update_set_tooltip", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Tooltip.Value.Native'Address],
         System.Null_Address);
   end Update_Set_Tooltip;

   Update_Set_Bounds_Bind : Runtime.Method_Cache;

   procedure Update_Set_Bounds
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Rect : Godot.Rect2) is
      Id_Argument : aliased constant Godot.RID := Id;
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
   begin
      Runtime.Call (Update_Set_Bounds_Bind, "AccessibilityServer", "update_set_bounds", 1378122625,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Rect_Argument'Address], System.Null_Address);
   end Update_Set_Bounds;

   Update_Set_Transform_Bind : Runtime.Method_Cache;

   procedure Update_Set_Transform
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Id        : Godot.RID;
      Transform : Godot.Transform2D) is
      Id_Argument : aliased constant Godot.RID := Id;
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Update_Set_Transform_Bind, "AccessibilityServer", "update_set_transform", 1246044741,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Transform_Argument'Address],
         System.Null_Address);
   end Update_Set_Transform;

   Update_Add_Child_Bind : Runtime.Method_Cache;

   procedure Update_Add_Child
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Child_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Child_Id_Argument : aliased constant Godot.RID := Child_Id;
   begin
      Runtime.Call (Update_Add_Child_Bind, "AccessibilityServer", "update_add_child", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Child_Id_Argument'Address], System.Null_Address);
   end Update_Add_Child;

   Update_Add_Related_Controls_Bind : Runtime.Method_Cache;

   procedure Update_Add_Related_Controls
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Related_Id_Argument : aliased constant Godot.RID := Related_Id;
   begin
      Runtime.Call (Update_Add_Related_Controls_Bind, "AccessibilityServer", "update_add_related_controls", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Related_Id_Argument'Address],
         System.Null_Address);
   end Update_Add_Related_Controls;

   Update_Add_Related_Details_Bind : Runtime.Method_Cache;

   procedure Update_Add_Related_Details
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Related_Id_Argument : aliased constant Godot.RID := Related_Id;
   begin
      Runtime.Call (Update_Add_Related_Details_Bind, "AccessibilityServer", "update_add_related_details", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Related_Id_Argument'Address],
         System.Null_Address);
   end Update_Add_Related_Details;

   Update_Add_Related_Described_By_Bind : Runtime.Method_Cache;

   procedure Update_Add_Related_Described_By
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Related_Id_Argument : aliased constant Godot.RID := Related_Id;
   begin
      Runtime.Call (Update_Add_Related_Described_By_Bind, "AccessibilityServer", "update_add_related_described_by",
         395945892, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Related_Id_Argument'Address],
         System.Null_Address);
   end Update_Add_Related_Described_By;

   Update_Add_Related_Flow_To_Bind : Runtime.Method_Cache;

   procedure Update_Add_Related_Flow_To
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Related_Id_Argument : aliased constant Godot.RID := Related_Id;
   begin
      Runtime.Call (Update_Add_Related_Flow_To_Bind, "AccessibilityServer", "update_add_related_flow_to", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Related_Id_Argument'Address],
         System.Null_Address);
   end Update_Add_Related_Flow_To;

   Update_Add_Related_Labeled_By_Bind : Runtime.Method_Cache;

   procedure Update_Add_Related_Labeled_By
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Related_Id_Argument : aliased constant Godot.RID := Related_Id;
   begin
      Runtime.Call (Update_Add_Related_Labeled_By_Bind, "AccessibilityServer", "update_add_related_labeled_by",
         395945892, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Related_Id_Argument'Address],
         System.Null_Address);
   end Update_Add_Related_Labeled_By;

   Update_Add_Related_Radio_Group_Bind : Runtime.Method_Cache;

   procedure Update_Add_Related_Radio_Group
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Related_Id_Argument : aliased constant Godot.RID := Related_Id;
   begin
      Runtime.Call (Update_Add_Related_Radio_Group_Bind, "AccessibilityServer", "update_add_related_radio_group",
         395945892, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Related_Id_Argument'Address],
         System.Null_Address);
   end Update_Add_Related_Radio_Group;

   Update_Set_Active_Descendant_Bind : Runtime.Method_Cache;

   procedure Update_Set_Active_Descendant
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Other_Id_Argument : aliased constant Godot.RID := Other_Id;
   begin
      Runtime.Call (Update_Set_Active_Descendant_Bind, "AccessibilityServer", "update_set_active_descendant",
         395945892, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Other_Id_Argument'Address],
         System.Null_Address);
   end Update_Set_Active_Descendant;

   Update_Set_Next_On_Line_Bind : Runtime.Method_Cache;

   procedure Update_Set_Next_On_Line
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Other_Id_Argument : aliased constant Godot.RID := Other_Id;
   begin
      Runtime.Call (Update_Set_Next_On_Line_Bind, "AccessibilityServer", "update_set_next_on_line", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Other_Id_Argument'Address], System.Null_Address);
   end Update_Set_Next_On_Line;

   Update_Set_Previous_On_Line_Bind : Runtime.Method_Cache;

   procedure Update_Set_Previous_On_Line
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Other_Id_Argument : aliased constant Godot.RID := Other_Id;
   begin
      Runtime.Call (Update_Set_Previous_On_Line_Bind, "AccessibilityServer", "update_set_previous_on_line", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Other_Id_Argument'Address], System.Null_Address);
   end Update_Set_Previous_On_Line;

   Update_Set_Member_Of_Bind : Runtime.Method_Cache;

   procedure Update_Set_Member_Of
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Group_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Group_Id_Argument : aliased constant Godot.RID := Group_Id;
   begin
      Runtime.Call (Update_Set_Member_Of_Bind, "AccessibilityServer", "update_set_member_of", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Group_Id_Argument'Address], System.Null_Address);
   end Update_Set_Member_Of;

   Update_Set_In_Page_Link_Target_Bind : Runtime.Method_Cache;

   procedure Update_Set_In_Page_Link_Target
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Other_Id_Argument : aliased constant Godot.RID := Other_Id;
   begin
      Runtime.Call (Update_Set_In_Page_Link_Target_Bind, "AccessibilityServer", "update_set_in_page_link_target",
         395945892, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Other_Id_Argument'Address],
         System.Null_Address);
   end Update_Set_In_Page_Link_Target;

   Update_Set_Error_Message_Bind : Runtime.Method_Cache;

   procedure Update_Set_Error_Message
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Other_Id_Argument : aliased constant Godot.RID := Other_Id;
   begin
      Runtime.Call (Update_Set_Error_Message_Bind, "AccessibilityServer", "update_set_error_message", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Other_Id_Argument'Address], System.Null_Address);
   end Update_Set_Error_Message;

   Update_Set_Live_Bind : Runtime.Method_Cache;

   procedure Update_Set_Live
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Live : Godot.AccessibilityServer.AccessibilityLiveMode) is
      Id_Argument : aliased constant Godot.RID := Id;
      Live_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AccessibilityServer.AccessibilityLiveMode'Enum_Rep (Live);
   begin
      Runtime.Call (Update_Set_Live_Bind, "AccessibilityServer", "update_set_live", 2993365237,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Live_Argument'Address], System.Null_Address);
   end Update_Set_Live;

   Update_Add_Action_Bind : Runtime.Method_Cache;

   procedure Update_Add_Action
     (Self           : Godot.AccessibilityServer.AccessibilityServer;
      Id             : Godot.RID;
      Action         : Godot.AccessibilityServer.AccessibilityAction;
      Callable_Value : Godot.Callable) is
      Id_Argument : aliased constant Godot.RID := Id;
      Action_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AccessibilityServer.AccessibilityAction'Enum_Rep (Action);
   begin
      Runtime.Call (Update_Add_Action_Bind, "AccessibilityServer", "update_add_action", 3960092835,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Action_Argument'Address,
         Callable_Value.Value.Native'Address], System.Null_Address);
   end Update_Add_Action;

   Update_Add_Custom_Action_Bind : Runtime.Method_Cache;

   procedure Update_Add_Custom_Action
     (Self               : Godot.AccessibilityServer.AccessibilityServer;
      Id                 : Godot.RID;
      Action_Id          : Integer;
      Action_Description : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
      Action_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Action_Id);
   begin
      Runtime.Call (Update_Add_Custom_Action_Bind, "AccessibilityServer", "update_add_custom_action", 4153150897,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Action_Id_Argument'Address,
         Action_Description.Value.Native'Address], System.Null_Address);
   end Update_Add_Custom_Action;

   Update_Set_Table_Row_Count_Bind : Runtime.Method_Cache;

   procedure Update_Set_Table_Row_Count
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Count : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Update_Set_Table_Row_Count_Bind, "AccessibilityServer", "update_set_table_row_count", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Count_Argument'Address], System.Null_Address);
   end Update_Set_Table_Row_Count;

   Update_Set_Table_Column_Count_Bind : Runtime.Method_Cache;

   procedure Update_Set_Table_Column_Count
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Count : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Update_Set_Table_Column_Count_Bind, "AccessibilityServer", "update_set_table_column_count",
         3411492887, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Count_Argument'Address],
         System.Null_Address);
   end Update_Set_Table_Column_Count;

   Update_Set_Table_Row_Index_Bind : Runtime.Method_Cache;

   procedure Update_Set_Table_Row_Index
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Index : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Update_Set_Table_Row_Index_Bind, "AccessibilityServer", "update_set_table_row_index", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Index_Argument'Address], System.Null_Address);
   end Update_Set_Table_Row_Index;

   Update_Set_Table_Column_Index_Bind : Runtime.Method_Cache;

   procedure Update_Set_Table_Column_Index
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Index : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Update_Set_Table_Column_Index_Bind, "AccessibilityServer", "update_set_table_column_index",
         3411492887, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Index_Argument'Address],
         System.Null_Address);
   end Update_Set_Table_Column_Index;

   Update_Set_Table_Cell_Position_Bind : Runtime.Method_Cache;

   procedure Update_Set_Table_Cell_Position
     (Self         : Godot.AccessibilityServer.AccessibilityServer;
      Id           : Godot.RID;
      Row_Index    : Integer;
      Column_Index : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Row_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Row_Index);
      Column_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column_Index);
   begin
      Runtime.Call (Update_Set_Table_Cell_Position_Bind, "AccessibilityServer", "update_set_table_cell_position",
         4288446313, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Row_Index_Argument'Address,
         Column_Index_Argument'Address], System.Null_Address);
   end Update_Set_Table_Cell_Position;

   Update_Set_Table_Cell_Span_Bind : Runtime.Method_Cache;

   procedure Update_Set_Table_Cell_Span
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Row_Span    : Integer;
      Column_Span : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Row_Span_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Row_Span);
      Column_Span_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column_Span);
   begin
      Runtime.Call (Update_Set_Table_Cell_Span_Bind, "AccessibilityServer", "update_set_table_cell_span", 4288446313,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Row_Span_Argument'Address,
         Column_Span_Argument'Address], System.Null_Address);
   end Update_Set_Table_Cell_Span;

   Update_Set_List_Item_Count_Bind : Runtime.Method_Cache;

   procedure Update_Set_List_Item_Count
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Size : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Update_Set_List_Item_Count_Bind, "AccessibilityServer", "update_set_list_item_count", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Size_Argument'Address], System.Null_Address);
   end Update_Set_List_Item_Count;

   Update_Set_List_Item_Index_Bind : Runtime.Method_Cache;

   procedure Update_Set_List_Item_Index
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Index : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Update_Set_List_Item_Index_Bind, "AccessibilityServer", "update_set_list_item_index", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Index_Argument'Address], System.Null_Address);
   end Update_Set_List_Item_Index;

   Update_Set_List_Item_Level_Bind : Runtime.Method_Cache;

   procedure Update_Set_List_Item_Level
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Level : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Level_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Level);
   begin
      Runtime.Call (Update_Set_List_Item_Level_Bind, "AccessibilityServer", "update_set_list_item_level", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Level_Argument'Address], System.Null_Address);
   end Update_Set_List_Item_Level;

   Update_Set_List_Item_Selected_Bind : Runtime.Method_Cache;

   procedure Update_Set_List_Item_Selected
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Selected : Boolean) is
      Id_Argument : aliased constant Godot.RID := Id;
      Selected_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Selected);
   begin
      Runtime.Call (Update_Set_List_Item_Selected_Bind, "AccessibilityServer", "update_set_list_item_selected",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Selected_Argument'Address],
         System.Null_Address);
   end Update_Set_List_Item_Selected;

   Update_Set_List_Item_Expanded_Bind : Runtime.Method_Cache;

   procedure Update_Set_List_Item_Expanded
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Expanded : Boolean) is
      Id_Argument : aliased constant Godot.RID := Id;
      Expanded_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Expanded);
   begin
      Runtime.Call (Update_Set_List_Item_Expanded_Bind, "AccessibilityServer", "update_set_list_item_expanded",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Expanded_Argument'Address],
         System.Null_Address);
   end Update_Set_List_Item_Expanded;

   Update_Set_Popup_Type_Bind : Runtime.Method_Cache;

   procedure Update_Set_Popup_Type
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Popup : Godot.AccessibilityServer.AccessibilityPopupType) is
      Id_Argument : aliased constant Godot.RID := Id;
      Popup_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AccessibilityServer.AccessibilityPopupType'Enum_Rep (Popup);
   begin
      Runtime.Call (Update_Set_Popup_Type_Bind, "AccessibilityServer", "update_set_popup_type", 690307634,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Popup_Argument'Address], System.Null_Address);
   end Update_Set_Popup_Type;

   Update_Set_Checked_Bind : Runtime.Method_Cache;

   procedure Update_Set_Checked
     (Self    : Godot.AccessibilityServer.AccessibilityServer;
      Id      : Godot.RID;
      Checekd : Boolean) is
      Id_Argument : aliased constant Godot.RID := Id;
      Checekd_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Checekd);
   begin
      Runtime.Call (Update_Set_Checked_Bind, "AccessibilityServer", "update_set_checked", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Checekd_Argument'Address], System.Null_Address);
   end Update_Set_Checked;

   Update_Set_Num_Value_Bind : Runtime.Method_Cache;

   procedure Update_Set_Num_Value
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Position : Long_Float) is
      Id_Argument : aliased constant Godot.RID := Id;
      Position_Argument : aliased constant Long_Float := Position;
   begin
      Runtime.Call (Update_Set_Num_Value_Bind, "AccessibilityServer", "update_set_num_value", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Position_Argument'Address], System.Null_Address);
   end Update_Set_Num_Value;

   Update_Set_Num_Range_Bind : Runtime.Method_Cache;

   procedure Update_Set_Num_Range
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Min  : Long_Float;
      Max  : Long_Float) is
      Id_Argument : aliased constant Godot.RID := Id;
      Min_Argument : aliased constant Long_Float := Min;
      Max_Argument : aliased constant Long_Float := Max;
   begin
      Runtime.Call (Update_Set_Num_Range_Bind, "AccessibilityServer", "update_set_num_range", 2513314492,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Min_Argument'Address, Max_Argument'Address],
         System.Null_Address);
   end Update_Set_Num_Range;

   Update_Set_Num_Step_Bind : Runtime.Method_Cache;

   procedure Update_Set_Num_Step
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Step : Long_Float) is
      Id_Argument : aliased constant Godot.RID := Id;
      Step_Argument : aliased constant Long_Float := Step;
   begin
      Runtime.Call (Update_Set_Num_Step_Bind, "AccessibilityServer", "update_set_num_step", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Step_Argument'Address], System.Null_Address);
   end Update_Set_Num_Step;

   Update_Set_Num_Jump_Bind : Runtime.Method_Cache;

   procedure Update_Set_Num_Jump
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Jump : Long_Float) is
      Id_Argument : aliased constant Godot.RID := Id;
      Jump_Argument : aliased constant Long_Float := Jump;
   begin
      Runtime.Call (Update_Set_Num_Jump_Bind, "AccessibilityServer", "update_set_num_jump", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Jump_Argument'Address], System.Null_Address);
   end Update_Set_Num_Jump;

   Update_Set_Scroll_X_Bind : Runtime.Method_Cache;

   procedure Update_Set_Scroll_X
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Position : Long_Float) is
      Id_Argument : aliased constant Godot.RID := Id;
      Position_Argument : aliased constant Long_Float := Position;
   begin
      Runtime.Call (Update_Set_Scroll_X_Bind, "AccessibilityServer", "update_set_scroll_x", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Position_Argument'Address], System.Null_Address);
   end Update_Set_Scroll_X;

   Update_Set_Scroll_X_Range_Bind : Runtime.Method_Cache;

   procedure Update_Set_Scroll_X_Range
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Min  : Long_Float;
      Max  : Long_Float) is
      Id_Argument : aliased constant Godot.RID := Id;
      Min_Argument : aliased constant Long_Float := Min;
      Max_Argument : aliased constant Long_Float := Max;
   begin
      Runtime.Call (Update_Set_Scroll_X_Range_Bind, "AccessibilityServer", "update_set_scroll_x_range", 2513314492,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Min_Argument'Address, Max_Argument'Address],
         System.Null_Address);
   end Update_Set_Scroll_X_Range;

   Update_Set_Scroll_Y_Bind : Runtime.Method_Cache;

   procedure Update_Set_Scroll_Y
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Position : Long_Float) is
      Id_Argument : aliased constant Godot.RID := Id;
      Position_Argument : aliased constant Long_Float := Position;
   begin
      Runtime.Call (Update_Set_Scroll_Y_Bind, "AccessibilityServer", "update_set_scroll_y", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Position_Argument'Address], System.Null_Address);
   end Update_Set_Scroll_Y;

   Update_Set_Scroll_Y_Range_Bind : Runtime.Method_Cache;

   procedure Update_Set_Scroll_Y_Range
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Min  : Long_Float;
      Max  : Long_Float) is
      Id_Argument : aliased constant Godot.RID := Id;
      Min_Argument : aliased constant Long_Float := Min;
      Max_Argument : aliased constant Long_Float := Max;
   begin
      Runtime.Call (Update_Set_Scroll_Y_Range_Bind, "AccessibilityServer", "update_set_scroll_y_range", 2513314492,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Min_Argument'Address, Max_Argument'Address],
         System.Null_Address);
   end Update_Set_Scroll_Y_Range;

   Update_Set_Text_Decorations_Bind : Runtime.Method_Cache;

   procedure Update_Set_Text_Decorations
     (Self          : Godot.AccessibilityServer.AccessibilityServer;
      Id            : Godot.RID;
      Underline     : Boolean;
      Strikethrough : Boolean;
      Overline      : Boolean;
      Color_Value   : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 1.0)) is
      Id_Argument : aliased constant Godot.RID := Id;
      Underline_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Underline);
      Strikethrough_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Strikethrough);
      Overline_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Overline);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Update_Set_Text_Decorations_Bind, "AccessibilityServer", "update_set_text_decorations", 457503484,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Underline_Argument'Address,
         Strikethrough_Argument'Address, Overline_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
   end Update_Set_Text_Decorations;

   Update_Set_Text_Align_Bind : Runtime.Method_Cache;

   procedure Update_Set_Text_Align
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Align : Godot.Global_Scope.HorizontalAlignment) is
      Id_Argument : aliased constant Godot.RID := Id;
      Align_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Align);
   begin
      Runtime.Call (Update_Set_Text_Align_Bind, "AccessibilityServer", "update_set_text_align", 3725995085,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Align_Argument'Address], System.Null_Address);
   end Update_Set_Text_Align;

   Update_Set_Text_Selection_Bind : Runtime.Method_Cache;

   procedure Update_Set_Text_Selection
     (Self          : Godot.AccessibilityServer.AccessibilityServer;
      Id            : Godot.RID;
      Text_Start_Id : Godot.RID;
      Start_Char    : Integer;
      Text_End_Id   : Godot.RID;
      End_Char      : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Text_Start_Id_Argument : aliased constant Godot.RID := Text_Start_Id;
      Start_Char_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Start_Char);
      Text_End_Id_Argument : aliased constant Godot.RID := Text_End_Id;
      End_Char_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Char);
   begin
      Runtime.Call (Update_Set_Text_Selection_Bind, "AccessibilityServer", "update_set_text_selection", 3119144029,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Text_Start_Id_Argument'Address,
         Start_Char_Argument'Address, Text_End_Id_Argument'Address, End_Char_Argument'Address], System.Null_Address);
   end Update_Set_Text_Selection;

   Update_Set_Flag_Bind : Runtime.Method_Cache;

   procedure Update_Set_Flag
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Flag  : Godot.AccessibilityServer.AccessibilityFlags;
      Value : Boolean) is
      Id_Argument : aliased constant Godot.RID := Id;
      Flag_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AccessibilityServer.AccessibilityFlags'Enum_Rep (Flag);
      Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Value);
   begin
      Runtime.Call (Update_Set_Flag_Bind, "AccessibilityServer", "update_set_flag", 1473043386,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Flag_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Update_Set_Flag;

   Update_Set_Classname_Bind : Runtime.Method_Cache;

   procedure Update_Set_Classname
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Id        : Godot.RID;
      Classname : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Classname_Bind, "AccessibilityServer", "update_set_classname", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Classname.Value.Native'Address],
         System.Null_Address);
   end Update_Set_Classname;

   Update_Set_Placeholder_Bind : Runtime.Method_Cache;

   procedure Update_Set_Placeholder
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Placeholder : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Placeholder_Bind, "AccessibilityServer", "update_set_placeholder", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Placeholder.Value.Native'Address],
         System.Null_Address);
   end Update_Set_Placeholder;

   Update_Set_Language_Bind : Runtime.Method_Cache;

   procedure Update_Set_Language
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Language : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Language_Bind, "AccessibilityServer", "update_set_language", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Language.Value.Native'Address],
         System.Null_Address);
   end Update_Set_Language;

   Update_Set_Text_Orientation_Bind : Runtime.Method_Cache;

   procedure Update_Set_Text_Orientation
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Vertical : Boolean) is
      Id_Argument : aliased constant Godot.RID := Id;
      Vertical_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Vertical);
   begin
      Runtime.Call (Update_Set_Text_Orientation_Bind, "AccessibilityServer", "update_set_text_orientation",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Vertical_Argument'Address],
         System.Null_Address);
   end Update_Set_Text_Orientation;

   Update_Set_List_Orientation_Bind : Runtime.Method_Cache;

   procedure Update_Set_List_Orientation
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Vertical : Boolean) is
      Id_Argument : aliased constant Godot.RID := Id;
      Vertical_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Vertical);
   begin
      Runtime.Call (Update_Set_List_Orientation_Bind, "AccessibilityServer", "update_set_list_orientation",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Vertical_Argument'Address],
         System.Null_Address);
   end Update_Set_List_Orientation;

   Update_Set_Shortcut_Bind : Runtime.Method_Cache;

   procedure Update_Set_Shortcut
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Shortcut : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Shortcut_Bind, "AccessibilityServer", "update_set_shortcut", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Shortcut.Value.Native'Address],
         System.Null_Address);
   end Update_Set_Shortcut;

   Update_Set_Url_Bind : Runtime.Method_Cache;

   procedure Update_Set_Url
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Url  : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Url_Bind, "AccessibilityServer", "update_set_url", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Url.Value.Native'Address], System.Null_Address);
   end Update_Set_Url;

   Update_Set_Role_Description_Bind : Runtime.Method_Cache;

   procedure Update_Set_Role_Description
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Description : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Role_Description_Bind, "AccessibilityServer", "update_set_role_description",
         2726140452, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Description.Value.Native'Address],
         System.Null_Address);
   end Update_Set_Role_Description;

   Update_Set_State_Description_Bind : Runtime.Method_Cache;

   procedure Update_Set_State_Description
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Description : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_State_Description_Bind, "AccessibilityServer", "update_set_state_description",
         2726140452, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Description.Value.Native'Address],
         System.Null_Address);
   end Update_Set_State_Description;

   Update_Set_Color_Value_Bind : Runtime.Method_Cache;

   procedure Update_Set_Color_Value
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Color_Value : Godot.Color) is
      Id_Argument : aliased constant Godot.RID := Id;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Update_Set_Color_Value_Bind, "AccessibilityServer", "update_set_color_value", 2948539648,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Update_Set_Color_Value;

   Update_Set_Background_Color_Bind : Runtime.Method_Cache;

   procedure Update_Set_Background_Color
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Color_Value : Godot.Color) is
      Id_Argument : aliased constant Godot.RID := Id;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Update_Set_Background_Color_Bind, "AccessibilityServer", "update_set_background_color",
         2948539648, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Update_Set_Background_Color;

   Update_Set_Foreground_Color_Bind : Runtime.Method_Cache;

   procedure Update_Set_Foreground_Color
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Color_Value : Godot.Color) is
      Id_Argument : aliased constant Godot.RID := Id;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Update_Set_Foreground_Color_Bind, "AccessibilityServer", "update_set_foreground_color",
         2948539648, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Update_Set_Foreground_Color;

   function Is_Supported return Boolean is
   begin
      return Is_Supported (Singleton);
   end Is_Supported;

   function Create_Element (Window_Id : Integer; Role : Godot.AccessibilityServer.AccessibilityRole) return Godot.RID is
   begin
      return Create_Element (Singleton, Window_Id => Window_Id, Role => Role);
   end Create_Element;

   function Create_Sub_Element
     (Parent_Rid : Godot.RID;
      Role       : Godot.AccessibilityServer.AccessibilityRole;
      Insert_Pos : Integer := -1) return Godot.RID is
   begin
      return Create_Sub_Element (Singleton, Parent_Rid => Parent_Rid, Role => Role, Insert_Pos => Insert_Pos);
   end Create_Sub_Element;

   function Create_Sub_Text_Edit_Elements
     (Parent_Rid   : Godot.RID;
      Shaped_Text  : Godot.RID;
      Min_Height   : Float;
      Insert_Pos   : Integer := -1;
      Is_Last_Line : Boolean := False) return Godot.RID is
   begin
      return Create_Sub_Text_Edit_Elements (Singleton, Parent_Rid => Parent_Rid, Shaped_Text => Shaped_Text,
        Min_Height => Min_Height, Insert_Pos => Insert_Pos, Is_Last_Line => Is_Last_Line);
   end Create_Sub_Text_Edit_Elements;

   function Has_Element (Id : Godot.RID) return Boolean is
   begin
      return Has_Element (Singleton, Id => Id);
   end Has_Element;

   procedure Free_Element (Id : Godot.RID) is
   begin
      Free_Element (Singleton, Id => Id);
   end Free_Element;

   procedure Element_Set_Meta (Id : Godot.RID; Meta : Godot.Variant) is
   begin
      Element_Set_Meta (Singleton, Id => Id, Meta => Meta);
   end Element_Set_Meta;

   function Element_Get_Meta (Id : Godot.RID) return Godot.Variant is
   begin
      return Element_Get_Meta (Singleton, Id => Id);
   end Element_Get_Meta;

   procedure Set_Window_Rect
     (Window_Id : Integer;
      Rect_Out  : Godot.Rect2;
      Rect_In   : Godot.Rect2) is
   begin
      Set_Window_Rect (Singleton, Window_Id => Window_Id, Rect_Out => Rect_Out, Rect_In => Rect_In);
   end Set_Window_Rect;

   procedure Set_Window_Focused (Window_Id : Integer; Focused : Boolean) is
   begin
      Set_Window_Focused (Singleton, Window_Id => Window_Id, Focused => Focused);
   end Set_Window_Focused;

   procedure Update_Set_Focus (Id : Godot.RID) is
   begin
      Update_Set_Focus (Singleton, Id => Id);
   end Update_Set_Focus;

   function Get_Window_Root (Window_Id : Integer) return Godot.RID is
   begin
      return Get_Window_Root (Singleton, Window_Id => Window_Id);
   end Get_Window_Root;

   procedure Update_Set_Role (Id : Godot.RID; Role : Godot.AccessibilityServer.AccessibilityRole) is
   begin
      Update_Set_Role (Singleton, Id => Id, Role => Role);
   end Update_Set_Role;

   procedure Update_Set_Name (Id : Godot.RID; Name : Godot.GString) is
   begin
      Update_Set_Name (Singleton, Id => Id, Name => Name);
   end Update_Set_Name;

   procedure Update_Set_Braille_Label (Id : Godot.RID; Name : Godot.GString) is
   begin
      Update_Set_Braille_Label (Singleton, Id => Id, Name => Name);
   end Update_Set_Braille_Label;

   procedure Update_Set_Braille_Role_Description (Id : Godot.RID; Description : Godot.GString) is
   begin
      Update_Set_Braille_Role_Description (Singleton, Id => Id, Description => Description);
   end Update_Set_Braille_Role_Description;

   procedure Update_Set_Extra_Info (Id : Godot.RID; Name : Godot.GString) is
   begin
      Update_Set_Extra_Info (Singleton, Id => Id, Name => Name);
   end Update_Set_Extra_Info;

   procedure Update_Set_Description (Id : Godot.RID; Description : Godot.GString) is
   begin
      Update_Set_Description (Singleton, Id => Id, Description => Description);
   end Update_Set_Description;

   procedure Update_Set_Value (Id : Godot.RID; Value : Godot.GString) is
   begin
      Update_Set_Value (Singleton, Id => Id, Value => Value);
   end Update_Set_Value;

   procedure Update_Set_Tooltip (Id : Godot.RID; Tooltip : Godot.GString) is
   begin
      Update_Set_Tooltip (Singleton, Id => Id, Tooltip => Tooltip);
   end Update_Set_Tooltip;

   procedure Update_Set_Bounds (Id : Godot.RID; Rect : Godot.Rect2) is
   begin
      Update_Set_Bounds (Singleton, Id => Id, Rect => Rect);
   end Update_Set_Bounds;

   procedure Update_Set_Transform (Id : Godot.RID; Transform : Godot.Transform2D) is
   begin
      Update_Set_Transform (Singleton, Id => Id, Transform => Transform);
   end Update_Set_Transform;

   procedure Update_Add_Child (Id : Godot.RID; Child_Id : Godot.RID) is
   begin
      Update_Add_Child (Singleton, Id => Id, Child_Id => Child_Id);
   end Update_Add_Child;

   procedure Update_Add_Related_Controls (Id : Godot.RID; Related_Id : Godot.RID) is
   begin
      Update_Add_Related_Controls (Singleton, Id => Id, Related_Id => Related_Id);
   end Update_Add_Related_Controls;

   procedure Update_Add_Related_Details (Id : Godot.RID; Related_Id : Godot.RID) is
   begin
      Update_Add_Related_Details (Singleton, Id => Id, Related_Id => Related_Id);
   end Update_Add_Related_Details;

   procedure Update_Add_Related_Described_By (Id : Godot.RID; Related_Id : Godot.RID) is
   begin
      Update_Add_Related_Described_By (Singleton, Id => Id, Related_Id => Related_Id);
   end Update_Add_Related_Described_By;

   procedure Update_Add_Related_Flow_To (Id : Godot.RID; Related_Id : Godot.RID) is
   begin
      Update_Add_Related_Flow_To (Singleton, Id => Id, Related_Id => Related_Id);
   end Update_Add_Related_Flow_To;

   procedure Update_Add_Related_Labeled_By (Id : Godot.RID; Related_Id : Godot.RID) is
   begin
      Update_Add_Related_Labeled_By (Singleton, Id => Id, Related_Id => Related_Id);
   end Update_Add_Related_Labeled_By;

   procedure Update_Add_Related_Radio_Group (Id : Godot.RID; Related_Id : Godot.RID) is
   begin
      Update_Add_Related_Radio_Group (Singleton, Id => Id, Related_Id => Related_Id);
   end Update_Add_Related_Radio_Group;

   procedure Update_Set_Active_Descendant (Id : Godot.RID; Other_Id : Godot.RID) is
   begin
      Update_Set_Active_Descendant (Singleton, Id => Id, Other_Id => Other_Id);
   end Update_Set_Active_Descendant;

   procedure Update_Set_Next_On_Line (Id : Godot.RID; Other_Id : Godot.RID) is
   begin
      Update_Set_Next_On_Line (Singleton, Id => Id, Other_Id => Other_Id);
   end Update_Set_Next_On_Line;

   procedure Update_Set_Previous_On_Line (Id : Godot.RID; Other_Id : Godot.RID) is
   begin
      Update_Set_Previous_On_Line (Singleton, Id => Id, Other_Id => Other_Id);
   end Update_Set_Previous_On_Line;

   procedure Update_Set_Member_Of (Id : Godot.RID; Group_Id : Godot.RID) is
   begin
      Update_Set_Member_Of (Singleton, Id => Id, Group_Id => Group_Id);
   end Update_Set_Member_Of;

   procedure Update_Set_In_Page_Link_Target (Id : Godot.RID; Other_Id : Godot.RID) is
   begin
      Update_Set_In_Page_Link_Target (Singleton, Id => Id, Other_Id => Other_Id);
   end Update_Set_In_Page_Link_Target;

   procedure Update_Set_Error_Message (Id : Godot.RID; Other_Id : Godot.RID) is
   begin
      Update_Set_Error_Message (Singleton, Id => Id, Other_Id => Other_Id);
   end Update_Set_Error_Message;

   procedure Update_Set_Live (Id : Godot.RID; Live : Godot.AccessibilityServer.AccessibilityLiveMode) is
   begin
      Update_Set_Live (Singleton, Id => Id, Live => Live);
   end Update_Set_Live;

   procedure Update_Add_Action
     (Id             : Godot.RID;
      Action         : Godot.AccessibilityServer.AccessibilityAction;
      Callable_Value : Godot.Callable) is
   begin
      Update_Add_Action (Singleton, Id => Id, Action => Action, Callable_Value => Callable_Value);
   end Update_Add_Action;

   procedure Update_Add_Custom_Action
     (Id                 : Godot.RID;
      Action_Id          : Integer;
      Action_Description : Godot.GString) is
   begin
      Update_Add_Custom_Action (Singleton, Id => Id, Action_Id => Action_Id, Action_Description => Action_Description);
   end Update_Add_Custom_Action;

   procedure Update_Set_Table_Row_Count (Id : Godot.RID; Count : Integer) is
   begin
      Update_Set_Table_Row_Count (Singleton, Id => Id, Count => Count);
   end Update_Set_Table_Row_Count;

   procedure Update_Set_Table_Column_Count (Id : Godot.RID; Count : Integer) is
   begin
      Update_Set_Table_Column_Count (Singleton, Id => Id, Count => Count);
   end Update_Set_Table_Column_Count;

   procedure Update_Set_Table_Row_Index (Id : Godot.RID; Index : Integer) is
   begin
      Update_Set_Table_Row_Index (Singleton, Id => Id, Index => Index);
   end Update_Set_Table_Row_Index;

   procedure Update_Set_Table_Column_Index (Id : Godot.RID; Index : Integer) is
   begin
      Update_Set_Table_Column_Index (Singleton, Id => Id, Index => Index);
   end Update_Set_Table_Column_Index;

   procedure Update_Set_Table_Cell_Position
     (Id           : Godot.RID;
      Row_Index    : Integer;
      Column_Index : Integer) is
   begin
      Update_Set_Table_Cell_Position (Singleton, Id => Id, Row_Index => Row_Index, Column_Index => Column_Index);
   end Update_Set_Table_Cell_Position;

   procedure Update_Set_Table_Cell_Span
     (Id          : Godot.RID;
      Row_Span    : Integer;
      Column_Span : Integer) is
   begin
      Update_Set_Table_Cell_Span (Singleton, Id => Id, Row_Span => Row_Span, Column_Span => Column_Span);
   end Update_Set_Table_Cell_Span;

   procedure Update_Set_List_Item_Count (Id : Godot.RID; Size : Integer) is
   begin
      Update_Set_List_Item_Count (Singleton, Id => Id, Size => Size);
   end Update_Set_List_Item_Count;

   procedure Update_Set_List_Item_Index (Id : Godot.RID; Index : Integer) is
   begin
      Update_Set_List_Item_Index (Singleton, Id => Id, Index => Index);
   end Update_Set_List_Item_Index;

   procedure Update_Set_List_Item_Level (Id : Godot.RID; Level : Integer) is
   begin
      Update_Set_List_Item_Level (Singleton, Id => Id, Level => Level);
   end Update_Set_List_Item_Level;

   procedure Update_Set_List_Item_Selected (Id : Godot.RID; Selected : Boolean) is
   begin
      Update_Set_List_Item_Selected (Singleton, Id => Id, Selected => Selected);
   end Update_Set_List_Item_Selected;

   procedure Update_Set_List_Item_Expanded (Id : Godot.RID; Expanded : Boolean) is
   begin
      Update_Set_List_Item_Expanded (Singleton, Id => Id, Expanded => Expanded);
   end Update_Set_List_Item_Expanded;

   procedure Update_Set_Popup_Type (Id : Godot.RID; Popup : Godot.AccessibilityServer.AccessibilityPopupType) is
   begin
      Update_Set_Popup_Type (Singleton, Id => Id, Popup => Popup);
   end Update_Set_Popup_Type;

   procedure Update_Set_Checked (Id : Godot.RID; Checekd : Boolean) is
   begin
      Update_Set_Checked (Singleton, Id => Id, Checekd => Checekd);
   end Update_Set_Checked;

   procedure Update_Set_Num_Value (Id : Godot.RID; Position : Long_Float) is
   begin
      Update_Set_Num_Value (Singleton, Id => Id, Position => Position);
   end Update_Set_Num_Value;

   procedure Update_Set_Num_Range
     (Id  : Godot.RID;
      Min : Long_Float;
      Max : Long_Float) is
   begin
      Update_Set_Num_Range (Singleton, Id => Id, Min => Min, Max => Max);
   end Update_Set_Num_Range;

   procedure Update_Set_Num_Step (Id : Godot.RID; Step : Long_Float) is
   begin
      Update_Set_Num_Step (Singleton, Id => Id, Step => Step);
   end Update_Set_Num_Step;

   procedure Update_Set_Num_Jump (Id : Godot.RID; Jump : Long_Float) is
   begin
      Update_Set_Num_Jump (Singleton, Id => Id, Jump => Jump);
   end Update_Set_Num_Jump;

   procedure Update_Set_Scroll_X (Id : Godot.RID; Position : Long_Float) is
   begin
      Update_Set_Scroll_X (Singleton, Id => Id, Position => Position);
   end Update_Set_Scroll_X;

   procedure Update_Set_Scroll_X_Range
     (Id  : Godot.RID;
      Min : Long_Float;
      Max : Long_Float) is
   begin
      Update_Set_Scroll_X_Range (Singleton, Id => Id, Min => Min, Max => Max);
   end Update_Set_Scroll_X_Range;

   procedure Update_Set_Scroll_Y (Id : Godot.RID; Position : Long_Float) is
   begin
      Update_Set_Scroll_Y (Singleton, Id => Id, Position => Position);
   end Update_Set_Scroll_Y;

   procedure Update_Set_Scroll_Y_Range
     (Id  : Godot.RID;
      Min : Long_Float;
      Max : Long_Float) is
   begin
      Update_Set_Scroll_Y_Range (Singleton, Id => Id, Min => Min, Max => Max);
   end Update_Set_Scroll_Y_Range;

   procedure Update_Set_Text_Decorations
     (Id            : Godot.RID;
      Underline     : Boolean;
      Strikethrough : Boolean;
      Overline      : Boolean;
      Color_Value   : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 1.0)) is
   begin
      Update_Set_Text_Decorations (Singleton, Id => Id, Underline => Underline, Strikethrough => Strikethrough,
        Overline => Overline, Color_Value => Color_Value);
   end Update_Set_Text_Decorations;

   procedure Update_Set_Text_Align (Id : Godot.RID; Align : Godot.Global_Scope.HorizontalAlignment) is
   begin
      Update_Set_Text_Align (Singleton, Id => Id, Align => Align);
   end Update_Set_Text_Align;

   procedure Update_Set_Text_Selection
     (Id            : Godot.RID;
      Text_Start_Id : Godot.RID;
      Start_Char    : Integer;
      Text_End_Id   : Godot.RID;
      End_Char      : Integer) is
   begin
      Update_Set_Text_Selection (Singleton, Id => Id, Text_Start_Id => Text_Start_Id, Start_Char => Start_Char,
        Text_End_Id => Text_End_Id, End_Char => End_Char);
   end Update_Set_Text_Selection;

   procedure Update_Set_Flag
     (Id    : Godot.RID;
      Flag  : Godot.AccessibilityServer.AccessibilityFlags;
      Value : Boolean) is
   begin
      Update_Set_Flag (Singleton, Id => Id, Flag => Flag, Value => Value);
   end Update_Set_Flag;

   procedure Update_Set_Classname (Id : Godot.RID; Classname : Godot.GString) is
   begin
      Update_Set_Classname (Singleton, Id => Id, Classname => Classname);
   end Update_Set_Classname;

   procedure Update_Set_Placeholder (Id : Godot.RID; Placeholder : Godot.GString) is
   begin
      Update_Set_Placeholder (Singleton, Id => Id, Placeholder => Placeholder);
   end Update_Set_Placeholder;

   procedure Update_Set_Language (Id : Godot.RID; Language : Godot.GString) is
   begin
      Update_Set_Language (Singleton, Id => Id, Language => Language);
   end Update_Set_Language;

   procedure Update_Set_Text_Orientation (Id : Godot.RID; Vertical : Boolean) is
   begin
      Update_Set_Text_Orientation (Singleton, Id => Id, Vertical => Vertical);
   end Update_Set_Text_Orientation;

   procedure Update_Set_List_Orientation (Id : Godot.RID; Vertical : Boolean) is
   begin
      Update_Set_List_Orientation (Singleton, Id => Id, Vertical => Vertical);
   end Update_Set_List_Orientation;

   procedure Update_Set_Shortcut (Id : Godot.RID; Shortcut : Godot.GString) is
   begin
      Update_Set_Shortcut (Singleton, Id => Id, Shortcut => Shortcut);
   end Update_Set_Shortcut;

   procedure Update_Set_Url (Id : Godot.RID; Url : Godot.GString) is
   begin
      Update_Set_Url (Singleton, Id => Id, Url => Url);
   end Update_Set_Url;

   procedure Update_Set_Role_Description (Id : Godot.RID; Description : Godot.GString) is
   begin
      Update_Set_Role_Description (Singleton, Id => Id, Description => Description);
   end Update_Set_Role_Description;

   procedure Update_Set_State_Description (Id : Godot.RID; Description : Godot.GString) is
   begin
      Update_Set_State_Description (Singleton, Id => Id, Description => Description);
   end Update_Set_State_Description;

   procedure Update_Set_Color_Value (Id : Godot.RID; Color_Value : Godot.Color) is
   begin
      Update_Set_Color_Value (Singleton, Id => Id, Color_Value => Color_Value);
   end Update_Set_Color_Value;

   procedure Update_Set_Background_Color (Id : Godot.RID; Color_Value : Godot.Color) is
   begin
      Update_Set_Background_Color (Singleton, Id => Id, Color_Value => Color_Value);
   end Update_Set_Background_Color;

   procedure Update_Set_Foreground_Color (Id : Godot.RID; Color_Value : Godot.Color) is
   begin
      Update_Set_Foreground_Color (Singleton, Id => Id, Color_Value => Color_Value);
   end Update_Set_Foreground_Color;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "AccessibilityServer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("AccessibilityServer", Godot.AccessibilityServer.AccessibilityServer'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.AccessibilityServer;
