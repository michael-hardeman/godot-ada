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
        AccessibilityServer'Tag, Counted => False, Owned => False));
   end Singleton;

   Is_Supported_Bind : Runtime.Method_Cache;

   function Is_Supported (Self : Godot.AccessibilityServer.AccessibilityServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Supported_Bind, "AccessibilityServer", "is_supported", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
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
      Runtime.Call (Create_Element_Bind, "AccessibilityServer", "create_element", 3846965249, Godot.Handle (Self),
         [Window_Id_Argument'Address, Role_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Parent_Rid_Argument'Address, Role_Argument'Address, Insert_Pos_Argument'Address],
         Result'Address);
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
         2702009895, Godot.Handle (Self), [Parent_Rid_Argument'Address, Shaped_Text_Argument'Address,
         Min_Height_Argument'Address, Insert_Pos_Argument'Address, Is_Last_Line_Argument'Address], Result'Address);
      return Result;
   end Create_Sub_Text_Edit_Elements;

   Has_Element_Bind : Runtime.Method_Cache;

   function Has_Element (Self : Godot.AccessibilityServer.AccessibilityServer; Id : Godot.RID) return Boolean is
      Id_Argument : aliased constant Godot.RID := Id;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Element_Bind, "AccessibilityServer", "has_element", 4155700596, Godot.Handle (Self),
         [Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Element;

   Free_Element_Bind : Runtime.Method_Cache;

   procedure Free_Element (Self : Godot.AccessibilityServer.AccessibilityServer; Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Free_Element_Bind, "AccessibilityServer", "free_element", 2722037293, Godot.Handle (Self),
         [Id_Argument'Address], System.Null_Address);
   end Free_Element;

   Element_Set_Meta_Bind : Runtime.Method_Cache;

   procedure Element_Set_Meta
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Meta : Godot.Variant) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Element_Set_Meta_Bind, "AccessibilityServer", "element_set_meta", 3175752987, Godot.Handle (Self),
         [Id_Argument'Address, Meta.Value.Native'Address], System.Null_Address);
   end Element_Set_Meta;

   Element_Get_Meta_Bind : Runtime.Method_Cache;

   function Element_Get_Meta
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID) return Godot.Variant is
      Id_Argument : aliased constant Godot.RID := Id;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Element_Get_Meta_Bind, "AccessibilityServer", "element_get_meta", 4171304767, Godot.Handle (Self),
         [Id_Argument'Address], Result.Value.Native'Address);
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
      Runtime.Call (Set_Window_Rect_Bind, "AccessibilityServer", "set_window_rect", 2386961724, Godot.Handle (Self),
         [Window_Id_Argument'Address, Rect_Out_Argument'Address, Rect_In_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Window_Id_Argument'Address, Focused_Argument'Address], System.Null_Address);
   end Set_Window_Focused;

   Update_Set_Focus_Bind : Runtime.Method_Cache;

   procedure Update_Set_Focus (Self : Godot.AccessibilityServer.AccessibilityServer; Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Focus_Bind, "AccessibilityServer", "update_set_focus", 2722037293, Godot.Handle (Self),
         [Id_Argument'Address], System.Null_Address);
   end Update_Set_Focus;

   Get_Window_Root_Bind : Runtime.Method_Cache;

   function Get_Window_Root
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Window_Id : Integer) return Godot.RID is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Window_Root_Bind, "AccessibilityServer", "get_window_root", 495598643, Godot.Handle (Self),
         [Window_Id_Argument'Address], Result'Address);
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
      Runtime.Call (Update_Set_Role_Bind, "AccessibilityServer", "update_set_role", 3747886520, Godot.Handle (Self),
         [Id_Argument'Address, Role_Argument'Address], System.Null_Address);
   end Update_Set_Role;

   Update_Set_Name_Bind : Runtime.Method_Cache;

   procedure Update_Set_Name
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Name : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Name_Bind, "AccessibilityServer", "update_set_name", 2726140452, Godot.Handle (Self),
         [Id_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Update_Set_Name;

   Update_Set_Braille_Label_Bind : Runtime.Method_Cache;

   procedure Update_Set_Braille_Label
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Name : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Braille_Label_Bind, "AccessibilityServer", "update_set_braille_label", 2726140452,
         Godot.Handle (Self), [Id_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Update_Set_Braille_Label;

   Update_Set_Braille_Role_Description_Bind : Runtime.Method_Cache;

   procedure Update_Set_Braille_Role_Description
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Description : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Braille_Role_Description_Bind, "AccessibilityServer",
         "update_set_braille_role_description", 2726140452, Godot.Handle (Self), [Id_Argument'Address,
         Description.Value.Native'Address], System.Null_Address);
   end Update_Set_Braille_Role_Description;

   Update_Set_Extra_Info_Bind : Runtime.Method_Cache;

   procedure Update_Set_Extra_Info
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Name : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Extra_Info_Bind, "AccessibilityServer", "update_set_extra_info", 2726140452,
         Godot.Handle (Self), [Id_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Update_Set_Extra_Info;

   Update_Set_Description_Bind : Runtime.Method_Cache;

   procedure Update_Set_Description
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Description : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Description_Bind, "AccessibilityServer", "update_set_description", 2726140452,
         Godot.Handle (Self), [Id_Argument'Address, Description.Value.Native'Address], System.Null_Address);
   end Update_Set_Description;

   Update_Set_Value_Bind : Runtime.Method_Cache;

   procedure Update_Set_Value
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Value : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Value_Bind, "AccessibilityServer", "update_set_value", 2726140452, Godot.Handle (Self),
         [Id_Argument'Address, Value.Value.Native'Address], System.Null_Address);
   end Update_Set_Value;

   Update_Set_Tooltip_Bind : Runtime.Method_Cache;

   procedure Update_Set_Tooltip
     (Self    : Godot.AccessibilityServer.AccessibilityServer;
      Id      : Godot.RID;
      Tooltip : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Tooltip_Bind, "AccessibilityServer", "update_set_tooltip", 2726140452,
         Godot.Handle (Self), [Id_Argument'Address, Tooltip.Value.Native'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Rect_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Transform_Argument'Address], System.Null_Address);
   end Update_Set_Transform;

   Update_Add_Child_Bind : Runtime.Method_Cache;

   procedure Update_Add_Child
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Child_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Child_Id_Argument : aliased constant Godot.RID := Child_Id;
   begin
      Runtime.Call (Update_Add_Child_Bind, "AccessibilityServer", "update_add_child", 395945892, Godot.Handle (Self),
         [Id_Argument'Address, Child_Id_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Related_Id_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Related_Id_Argument'Address], System.Null_Address);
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
         395945892, Godot.Handle (Self), [Id_Argument'Address, Related_Id_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Related_Id_Argument'Address], System.Null_Address);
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
         395945892, Godot.Handle (Self), [Id_Argument'Address, Related_Id_Argument'Address], System.Null_Address);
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
         395945892, Godot.Handle (Self), [Id_Argument'Address, Related_Id_Argument'Address], System.Null_Address);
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
         395945892, Godot.Handle (Self), [Id_Argument'Address, Other_Id_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Other_Id_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Other_Id_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Group_Id_Argument'Address], System.Null_Address);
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
         395945892, Godot.Handle (Self), [Id_Argument'Address, Other_Id_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Other_Id_Argument'Address], System.Null_Address);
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
      Runtime.Call (Update_Set_Live_Bind, "AccessibilityServer", "update_set_live", 2993365237, Godot.Handle (Self),
         [Id_Argument'Address, Live_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Action_Argument'Address, Callable_Value.Value.Native'Address],
         System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Action_Id_Argument'Address,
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
         Godot.Handle (Self), [Id_Argument'Address, Count_Argument'Address], System.Null_Address);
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
         3411492887, Godot.Handle (Self), [Id_Argument'Address, Count_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Index_Argument'Address], System.Null_Address);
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
         3411492887, Godot.Handle (Self), [Id_Argument'Address, Index_Argument'Address], System.Null_Address);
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
         4288446313, Godot.Handle (Self), [Id_Argument'Address, Row_Index_Argument'Address,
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
         Godot.Handle (Self), [Id_Argument'Address, Row_Span_Argument'Address, Column_Span_Argument'Address],
         System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Size_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Index_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Level_Argument'Address], System.Null_Address);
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
         1265174801, Godot.Handle (Self), [Id_Argument'Address, Selected_Argument'Address], System.Null_Address);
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
         1265174801, Godot.Handle (Self), [Id_Argument'Address, Expanded_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Popup_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Checekd_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Position_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Min_Argument'Address, Max_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Step_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Jump_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Position_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Min_Argument'Address, Max_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Position_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Min_Argument'Address, Max_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Underline_Argument'Address, Strikethrough_Argument'Address,
         Overline_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Align_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Text_Start_Id_Argument'Address, Start_Char_Argument'Address,
         Text_End_Id_Argument'Address, End_Char_Argument'Address], System.Null_Address);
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
      Runtime.Call (Update_Set_Flag_Bind, "AccessibilityServer", "update_set_flag", 1473043386, Godot.Handle (Self),
         [Id_Argument'Address, Flag_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Update_Set_Flag;

   Update_Set_Classname_Bind : Runtime.Method_Cache;

   procedure Update_Set_Classname
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Id        : Godot.RID;
      Classname : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Classname_Bind, "AccessibilityServer", "update_set_classname", 2726140452,
         Godot.Handle (Self), [Id_Argument'Address, Classname.Value.Native'Address], System.Null_Address);
   end Update_Set_Classname;

   Update_Set_Placeholder_Bind : Runtime.Method_Cache;

   procedure Update_Set_Placeholder
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Placeholder : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Placeholder_Bind, "AccessibilityServer", "update_set_placeholder", 2726140452,
         Godot.Handle (Self), [Id_Argument'Address, Placeholder.Value.Native'Address], System.Null_Address);
   end Update_Set_Placeholder;

   Update_Set_Language_Bind : Runtime.Method_Cache;

   procedure Update_Set_Language
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Language : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Language_Bind, "AccessibilityServer", "update_set_language", 2726140452,
         Godot.Handle (Self), [Id_Argument'Address, Language.Value.Native'Address], System.Null_Address);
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
         1265174801, Godot.Handle (Self), [Id_Argument'Address, Vertical_Argument'Address], System.Null_Address);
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
         1265174801, Godot.Handle (Self), [Id_Argument'Address, Vertical_Argument'Address], System.Null_Address);
   end Update_Set_List_Orientation;

   Update_Set_Shortcut_Bind : Runtime.Method_Cache;

   procedure Update_Set_Shortcut
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Shortcut : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Shortcut_Bind, "AccessibilityServer", "update_set_shortcut", 2726140452,
         Godot.Handle (Self), [Id_Argument'Address, Shortcut.Value.Native'Address], System.Null_Address);
   end Update_Set_Shortcut;

   Update_Set_Url_Bind : Runtime.Method_Cache;

   procedure Update_Set_Url
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Url  : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Url_Bind, "AccessibilityServer", "update_set_url", 2726140452, Godot.Handle (Self),
         [Id_Argument'Address, Url.Value.Native'Address], System.Null_Address);
   end Update_Set_Url;

   Update_Set_Role_Description_Bind : Runtime.Method_Cache;

   procedure Update_Set_Role_Description
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Description : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_Role_Description_Bind, "AccessibilityServer", "update_set_role_description",
         2726140452, Godot.Handle (Self), [Id_Argument'Address, Description.Value.Native'Address], System.Null_Address);
   end Update_Set_Role_Description;

   Update_Set_State_Description_Bind : Runtime.Method_Cache;

   procedure Update_Set_State_Description
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Description : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Update_Set_State_Description_Bind, "AccessibilityServer", "update_set_state_description",
         2726140452, Godot.Handle (Self), [Id_Argument'Address, Description.Value.Native'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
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
         2948539648, Godot.Handle (Self), [Id_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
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
         2948539648, Godot.Handle (Self), [Id_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
   end Update_Set_Foreground_Color;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "AccessibilityServer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AccessibilityServer", Godot.AccessibilityServer.AccessibilityServer'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.AccessibilityServer;
