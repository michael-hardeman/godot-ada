--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.JSON is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.JSON.JSON do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return JSON'Class is
   begin
      return JSON'Class (Runtime.Construct_Object ("JSON", JSON'Tag, Counted => True));
   end Create;

   Stringify_Bind : Runtime.Method_Cache;

   function Stringify
     (Data           : Godot.Variant;
      Indent         : Godot.GString := +"";
      Sort_Keys      : Boolean := True;
      Full_Precision : Boolean := False) return Godot.GString is
      Sort_Keys_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Sort_Keys);
      Full_Precision_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Full_Precision);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Stringify_Bind, "JSON", "stringify", 462733549, System.Null_Address, [Data.Value.Native'Address,
         Indent.Value.Native'Address, Sort_Keys_Argument'Address, Full_Precision_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Stringify;

   Parse_String_Bind : Runtime.Method_Cache;

   function Parse_String (Json_String : Godot.GString) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Parse_String_Bind, "JSON", "parse_string", 309047738, System.Null_Address,
         [Json_String.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Parse_String;

   Parse_Bind : Runtime.Method_Cache;

   function Parse
     (Self      : Godot.JSON.JSON;
      Json_Text : Godot.GString;
      Keep_Text : Boolean := False) return Godot.Global_Scope.Error is
      Keep_Text_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Keep_Text);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Parse_Bind, "JSON", "parse", 885841341, Godot.Handle (Self), [Json_Text.Value.Native'Address,
         Keep_Text_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Parse;

   Get_Data_Bind : Runtime.Method_Cache;

   function Get_Data (Self : Godot.JSON.JSON) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Data_Bind, "JSON", "get_data", 1214101251, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Data;

   Set_Data_Bind : Runtime.Method_Cache;

   procedure Set_Data (Self : Godot.JSON.JSON; Data : Godot.Variant) is
   begin
      Runtime.Call (Set_Data_Bind, "JSON", "set_data", 1114965689, Godot.Handle (Self), [Data.Value.Native'Address],
         System.Null_Address);
   end Set_Data;

   Get_Parsed_Text_Bind : Runtime.Method_Cache;

   function Get_Parsed_Text (Self : Godot.JSON.JSON) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Parsed_Text_Bind, "JSON", "get_parsed_text", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Parsed_Text;

   Get_Error_Line_Bind : Runtime.Method_Cache;

   function Get_Error_Line (Self : Godot.JSON.JSON) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Error_Line_Bind, "JSON", "get_error_line", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Error_Line;

   Get_Error_Message_Bind : Runtime.Method_Cache;

   function Get_Error_Message (Self : Godot.JSON.JSON) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Error_Message_Bind, "JSON", "get_error_message", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Error_Message;

   From_Native_Bind : Runtime.Method_Cache;

   function From_Native (Variant_Value : Godot.Variant; Full_Objects : Boolean := False) return Godot.Variant is
      Full_Objects_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Full_Objects);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (From_Native_Bind, "JSON", "from_native", 2963479484, System.Null_Address,
         [Variant_Value.Value.Native'Address, Full_Objects_Argument'Address], Result.Value.Native'Address);
      return Result;
   end From_Native;

   To_Native_Bind : Runtime.Method_Cache;

   function To_Native (Json : Godot.Variant; Allow_Objects : Boolean := False) return Godot.Variant is
      Allow_Objects_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Objects);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (To_Native_Bind, "JSON", "to_native", 2963479484, System.Null_Address, [Json.Value.Native'Address,
         Allow_Objects_Argument'Address], Result.Value.Native'Address);
      return Result;
   end To_Native;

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
         Class := Registry.New_Class (Name, "JSON", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("JSON", Godot.JSON.JSON'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.JSON;
