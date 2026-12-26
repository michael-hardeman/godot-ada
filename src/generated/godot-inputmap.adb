--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Interfaces;
with System;

package body Godot.InputMap is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.InputMap.InputMap do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return InputMap is
   begin
      return InputMap (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "InputMap"), InputMap'Tag, Owned => False));
   end Singleton;

   function Create return InputMap'Class is
   begin
      return InputMap'Class (Runtime.Construct_Object ("InputMap", InputMap'Tag));
   end Create;

   Has_Action_Bind : Runtime.Method_Cache;

   function Has_Action (Self : Godot.InputMap.InputMap; Action : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Action_Bind, "InputMap", "has_action", 2619796661, Runtime.Not_Null (Godot.Handle (Self)),
         [Action.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Action;

   Get_Actions_Bind : Runtime.Method_Cache;

   function Get_Actions (Self : Godot.InputMap.InputMap) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Actions_Bind, "InputMap", "get_actions", 2915620761, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Actions;

   Add_Action_Bind : Runtime.Method_Cache;

   procedure Add_Action
     (Self     : Godot.InputMap.InputMap;
      Action   : Godot.StringName;
      Deadzone : Float := 0.2) is
      Deadzone_Argument : aliased constant Long_Float := Long_Float (Deadzone);
   begin
      Runtime.Call (Add_Action_Bind, "InputMap", "add_action", 1195233573, Runtime.Not_Null (Godot.Handle (Self)),
         [Action.Value.Native'Address, Deadzone_Argument'Address], System.Null_Address);
   end Add_Action;

   Erase_Action_Bind : Runtime.Method_Cache;

   procedure Erase_Action (Self : Godot.InputMap.InputMap; Action : Godot.StringName) is
   begin
      Runtime.Call (Erase_Action_Bind, "InputMap", "erase_action", 3304788590, Runtime.Not_Null (Godot.Handle (Self)),
         [Action.Value.Native'Address], System.Null_Address);
   end Erase_Action;

   Get_Action_Description_Bind : Runtime.Method_Cache;

   function Get_Action_Description (Self : Godot.InputMap.InputMap; Action : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Action_Description_Bind, "InputMap", "get_action_description", 957595536,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Action_Description;

   Action_Set_Deadzone_Bind : Runtime.Method_Cache;

   procedure Action_Set_Deadzone
     (Self     : Godot.InputMap.InputMap;
      Action   : Godot.StringName;
      Deadzone : Float) is
      Deadzone_Argument : aliased constant Long_Float := Long_Float (Deadzone);
   begin
      Runtime.Call (Action_Set_Deadzone_Bind, "InputMap", "action_set_deadzone", 4135858297,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address, Deadzone_Argument'Address],
         System.Null_Address);
   end Action_Set_Deadzone;

   Action_Get_Deadzone_Bind : Runtime.Method_Cache;

   function Action_Get_Deadzone (Self : Godot.InputMap.InputMap; Action : Godot.StringName) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Action_Get_Deadzone_Bind, "InputMap", "action_get_deadzone", 1391627649,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address], Result'Address);
      return Float (Result);
   end Action_Get_Deadzone;

   Action_Add_Event_Bind : Runtime.Method_Cache;

   procedure Action_Add_Event
     (Self   : Godot.InputMap.InputMap;
      Action : Godot.StringName;
      Event  : Godot.InputEvent.InputEvent'Class) is
      Event_Argument : aliased constant System.Address := Godot.Handle (Event);
   begin
      Runtime.Call (Action_Add_Event_Bind, "InputMap", "action_add_event", 518302593,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address, Event_Argument'Address],
         System.Null_Address);
   end Action_Add_Event;

   Action_Has_Event_Bind : Runtime.Method_Cache;

   function Action_Has_Event
     (Self   : Godot.InputMap.InputMap;
      Action : Godot.StringName;
      Event  : Godot.InputEvent.InputEvent'Class) return Boolean is
      Event_Argument : aliased constant System.Address := Godot.Handle (Event);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Action_Has_Event_Bind, "InputMap", "action_has_event", 1185871985,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address, Event_Argument'Address], Result'Address);
      return Result /= 0;
   end Action_Has_Event;

   Action_Erase_Event_Bind : Runtime.Method_Cache;

   procedure Action_Erase_Event
     (Self   : Godot.InputMap.InputMap;
      Action : Godot.StringName;
      Event  : Godot.InputEvent.InputEvent'Class) is
      Event_Argument : aliased constant System.Address := Godot.Handle (Event);
   begin
      Runtime.Call (Action_Erase_Event_Bind, "InputMap", "action_erase_event", 518302593,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address, Event_Argument'Address],
         System.Null_Address);
   end Action_Erase_Event;

   Action_Erase_Events_Bind : Runtime.Method_Cache;

   procedure Action_Erase_Events (Self : Godot.InputMap.InputMap; Action : Godot.StringName) is
   begin
      Runtime.Call (Action_Erase_Events_Bind, "InputMap", "action_erase_events", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address], System.Null_Address);
   end Action_Erase_Events;

   Action_Get_Events_Bind : Runtime.Method_Cache;

   function Action_Get_Events (Self : Godot.InputMap.InputMap; Action : Godot.StringName) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Action_Get_Events_Bind, "InputMap", "action_get_events", 689397652,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Action_Get_Events;

   Event_Is_Action_Bind : Runtime.Method_Cache;

   function Event_Is_Action
     (Self        : Godot.InputMap.InputMap;
      Event       : Godot.InputEvent.InputEvent'Class;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean is
      Event_Argument : aliased constant System.Address := Godot.Handle (Event);
      Exact_Match_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact_Match);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Event_Is_Action_Bind, "InputMap", "event_is_action", 3193353650,
         Runtime.Not_Null (Godot.Handle (Self)), [Event_Argument'Address, Action.Value.Native'Address,
         Exact_Match_Argument'Address], Result'Address);
      return Result /= 0;
   end Event_Is_Action;

   Load_From_Project_Settings_Bind : Runtime.Method_Cache;

   procedure Load_From_Project_Settings (Self : Godot.InputMap.InputMap) is
   begin
      Runtime.Call (Load_From_Project_Settings_Bind, "InputMap", "load_from_project_settings", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Load_From_Project_Settings;

   function Has_Action (Action : Godot.StringName) return Boolean is
   begin
      return Has_Action (Singleton, Action => Action);
   end Has_Action;

   function Get_Actions return Godot.GArray is
   begin
      return Get_Actions (Singleton);
   end Get_Actions;

   procedure Add_Action (Action : Godot.StringName; Deadzone : Float := 0.2) is
   begin
      Add_Action (Singleton, Action => Action, Deadzone => Deadzone);
   end Add_Action;

   procedure Erase_Action (Action : Godot.StringName) is
   begin
      Erase_Action (Singleton, Action => Action);
   end Erase_Action;

   function Get_Action_Description (Action : Godot.StringName) return Godot.GString is
   begin
      return Get_Action_Description (Singleton, Action => Action);
   end Get_Action_Description;

   procedure Action_Set_Deadzone (Action : Godot.StringName; Deadzone : Float) is
   begin
      Action_Set_Deadzone (Singleton, Action => Action, Deadzone => Deadzone);
   end Action_Set_Deadzone;

   function Action_Get_Deadzone (Action : Godot.StringName) return Float is
   begin
      return Action_Get_Deadzone (Singleton, Action => Action);
   end Action_Get_Deadzone;

   procedure Action_Add_Event (Action : Godot.StringName; Event : Godot.InputEvent.InputEvent'Class) is
   begin
      Action_Add_Event (Singleton, Action => Action, Event => Event);
   end Action_Add_Event;

   function Action_Has_Event (Action : Godot.StringName; Event : Godot.InputEvent.InputEvent'Class) return Boolean is
   begin
      return Action_Has_Event (Singleton, Action => Action, Event => Event);
   end Action_Has_Event;

   procedure Action_Erase_Event (Action : Godot.StringName; Event : Godot.InputEvent.InputEvent'Class) is
   begin
      Action_Erase_Event (Singleton, Action => Action, Event => Event);
   end Action_Erase_Event;

   procedure Action_Erase_Events (Action : Godot.StringName) is
   begin
      Action_Erase_Events (Singleton, Action => Action);
   end Action_Erase_Events;

   function Action_Get_Events (Action : Godot.StringName) return Godot.GArray is
   begin
      return Action_Get_Events (Singleton, Action => Action);
   end Action_Get_Events;

   function Event_Is_Action
     (Event       : Godot.InputEvent.InputEvent'Class;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean is
   begin
      return Event_Is_Action (Singleton, Event => Event, Action => Action, Exact_Match => Exact_Match);
   end Event_Is_Action;

   procedure Load_From_Project_Settings is
   begin
      Load_From_Project_Settings (Singleton);
   end Load_From_Project_Settings;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("InputMap", Godot.InputMap.InputMap'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.InputMap;
