--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Animation;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.AnimationNode;
with Godot.Virtuals.Resource;

package body Godot.AnimationNode is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AnimationNode.AnimationNode do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AnimationNode'Class is
   begin
      return AnimationNode'Class (Runtime.Construct_Object ("AnimationNode", AnimationNode'Tag));
   end Create;

   Add_Input_Bind : Runtime.Method_Cache;

   function Add_Input (Self : Godot.AnimationNode.AnimationNode; Name : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Add_Input_Bind, "AnimationNode", "add_input", 2323990056, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Add_Input;

   Remove_Input_Bind : Runtime.Method_Cache;

   procedure Remove_Input (Self : Godot.AnimationNode.AnimationNode; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Remove_Input_Bind, "AnimationNode", "remove_input", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], System.Null_Address);
   end Remove_Input;

   Set_Input_Name_Bind : Runtime.Method_Cache;

   function Set_Input_Name
     (Self  : Godot.AnimationNode.AnimationNode;
      Input : Integer;
      Name  : Godot.GString) return Boolean is
      Input_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Input);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Set_Input_Name_Bind, "AnimationNode", "set_input_name", 215573526,
         Runtime.Not_Null (Godot.Handle (Self)), [Input_Argument'Address, Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Set_Input_Name;

   Get_Input_Name_Bind : Runtime.Method_Cache;

   function Get_Input_Name (Self : Godot.AnimationNode.AnimationNode; Input : Integer) return Godot.GString is
      Input_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Input);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Input_Name_Bind, "AnimationNode", "get_input_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Input_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Input_Name;

   Get_Input_Count_Bind : Runtime.Method_Cache;

   function Get_Input_Count (Self : Godot.AnimationNode.AnimationNode) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Input_Count_Bind, "AnimationNode", "get_input_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Input_Count;

   Find_Input_Bind : Runtime.Method_Cache;

   function Find_Input (Self : Godot.AnimationNode.AnimationNode; Name : Godot.GString) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Find_Input_Bind, "AnimationNode", "find_input", 1321353865,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Find_Input;

   Set_Filter_Path_Bind : Runtime.Method_Cache;

   procedure Set_Filter_Path
     (Self   : Godot.AnimationNode.AnimationNode;
      Path   : Godot.NodePath;
      Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Filter_Path_Bind, "AnimationNode", "set_filter_path", 3868023870,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, Enable_Argument'Address],
         System.Null_Address);
   end Set_Filter_Path;

   Is_Path_Filtered_Bind : Runtime.Method_Cache;

   function Is_Path_Filtered (Self : Godot.AnimationNode.AnimationNode; Path : Godot.NodePath) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Path_Filtered_Bind, "AnimationNode", "is_path_filtered", 861721659,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Path_Filtered;

   Set_Filter_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Filter_Enabled (Self : Godot.AnimationNode.AnimationNode; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Filter_Enabled_Bind, "AnimationNode", "set_filter_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Filter_Enabled;

   Is_Filter_Enabled_Bind : Runtime.Method_Cache;

   function Is_Filter_Enabled (Self : Godot.AnimationNode.AnimationNode) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Filter_Enabled_Bind, "AnimationNode", "is_filter_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Filter_Enabled;

   Get_Processing_Animation_Tree_Instance_Id_Bind : Runtime.Method_Cache;

   function Get_Processing_Animation_Tree_Instance_Id
     (Self : Godot.AnimationNode.AnimationNode) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Processing_Animation_Tree_Instance_Id_Bind, "AnimationNode",
         "get_processing_animation_tree_instance_id", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Processing_Animation_Tree_Instance_Id;

   Is_Process_Testing_Bind : Runtime.Method_Cache;

   function Is_Process_Testing (Self : Godot.AnimationNode.AnimationNode) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Process_Testing_Bind, "AnimationNode", "is_process_testing", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Process_Testing;

   Blend_Animation_Bind : Runtime.Method_Cache;

   procedure Blend_Animation
     (Self                : Godot.AnimationNode.AnimationNode;
      Animation_Value     : Godot.StringName;
      Time                : Long_Float;
      Delta_Value         : Long_Float;
      Seeked              : Boolean;
      Is_External_Seeking : Boolean;
      Blend               : Float;
      Looped_Flag         : Godot.Animation.LoopedFlag) is
      Time_Argument : aliased constant Long_Float := Time;
      Delta_Value_Argument : aliased constant Long_Float := Delta_Value;
      Seeked_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Seeked);
      Is_External_Seeking_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_External_Seeking);
      Blend_Argument : aliased constant Long_Float := Long_Float (Blend);
      Looped_Flag_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Animation.LoopedFlag'Enum_Rep (Looped_Flag);
   begin
      Runtime.Call (Blend_Animation_Bind, "AnimationNode", "blend_animation", 1630801826,
         Runtime.Not_Null (Godot.Handle (Self)), [Animation_Value.Value.Native'Address, Time_Argument'Address,
         Delta_Value_Argument'Address, Seeked_Argument'Address, Is_External_Seeking_Argument'Address,
         Blend_Argument'Address, Looped_Flag_Argument'Address], System.Null_Address);
   end Blend_Animation;

   procedure Blend_Animation
     (Self                : Godot.AnimationNode.AnimationNode;
      Animation_Value     : Godot.StringName;
      Time                : Long_Float;
      Delta_Value         : Long_Float;
      Seeked              : Boolean;
      Is_External_Seeking : Boolean;
      Blend               : Float) is
      Time_Argument : aliased constant Long_Float := Time;
      Delta_Value_Argument : aliased constant Long_Float := Delta_Value;
      Seeked_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Seeked);
      Is_External_Seeking_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_External_Seeking);
      Blend_Argument : aliased constant Long_Float := Long_Float (Blend);
      Looped_Flag_Argument : aliased constant Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Blend_Animation_Bind, "AnimationNode", "blend_animation", 1630801826,
         Runtime.Not_Null (Godot.Handle (Self)), [Animation_Value.Value.Native'Address, Time_Argument'Address,
         Delta_Value_Argument'Address, Seeked_Argument'Address, Is_External_Seeking_Argument'Address,
         Blend_Argument'Address, Looped_Flag_Argument'Address], System.Null_Address);
   end Blend_Animation;

   Blend_Node_Bind : Runtime.Method_Cache;

   function Blend_Node
     (Self                : Godot.AnimationNode.AnimationNode;
      Name                : Godot.StringName;
      Node                : Godot.AnimationNode.AnimationNode'Class;
      Time                : Long_Float;
      Seek                : Boolean;
      Is_External_Seeking : Boolean;
      Blend               : Float;
      Filter              : Godot.AnimationNode.FilterAction := Godot.AnimationNode.FILTER_IGNORE;
      Sync                : Boolean := True;
      Test_Only           : Boolean := False) return Long_Float is
      Node_Argument : aliased constant System.Address := Godot.Handle (Node);
      Time_Argument : aliased constant Long_Float := Time;
      Seek_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Seek);
      Is_External_Seeking_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_External_Seeking);
      Blend_Argument : aliased constant Long_Float := Long_Float (Blend);
      Filter_Argument : aliased constant Interfaces.Integer_64 := Godot.AnimationNode.FilterAction'Enum_Rep (Filter);
      Sync_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Sync);
      Test_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Test_Only);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Blend_Node_Bind, "AnimationNode", "blend_node", 1746075988,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Node_Argument'Address,
         Time_Argument'Address, Seek_Argument'Address, Is_External_Seeking_Argument'Address, Blend_Argument'Address,
         Filter_Argument'Address, Sync_Argument'Address, Test_Only_Argument'Address], Result'Address);
      return Result;
   end Blend_Node;

   Blend_Input_Bind : Runtime.Method_Cache;

   function Blend_Input
     (Self                : Godot.AnimationNode.AnimationNode;
      Input_Index         : Integer;
      Time                : Long_Float;
      Seek                : Boolean;
      Is_External_Seeking : Boolean;
      Blend               : Float;
      Filter              : Godot.AnimationNode.FilterAction := Godot.AnimationNode.FILTER_IGNORE;
      Sync                : Boolean := True;
      Test_Only           : Boolean := False) return Long_Float is
      Input_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Input_Index);
      Time_Argument : aliased constant Long_Float := Time;
      Seek_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Seek);
      Is_External_Seeking_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_External_Seeking);
      Blend_Argument : aliased constant Long_Float := Long_Float (Blend);
      Filter_Argument : aliased constant Interfaces.Integer_64 := Godot.AnimationNode.FilterAction'Enum_Rep (Filter);
      Sync_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Sync);
      Test_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Test_Only);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Blend_Input_Bind, "AnimationNode", "blend_input", 1361527350,
         Runtime.Not_Null (Godot.Handle (Self)), [Input_Index_Argument'Address, Time_Argument'Address,
         Seek_Argument'Address, Is_External_Seeking_Argument'Address, Blend_Argument'Address, Filter_Argument'Address,
         Sync_Argument'Address, Test_Only_Argument'Address], Result'Address);
      return Result;
   end Blend_Input;

   Set_Parameter_Bind : Runtime.Method_Cache;

   procedure Set_Parameter
     (Self  : Godot.AnimationNode.AnimationNode;
      Name  : Godot.StringName;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Set_Parameter_Bind, "AnimationNode", "set_parameter", 3776071444,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Value.Value.Native'Address],
         System.Null_Address);
   end Set_Parameter;

   Get_Parameter_Bind : Runtime.Method_Cache;

   function Get_Parameter (Self : Godot.AnimationNode.AnimationNode; Name : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Parameter_Bind, "AnimationNode", "get_parameter", 2760726917,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Parameter;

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
      Get_Child_Nodes_Callback :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := Get_Child_Nodes;
      procedure Get_Child_Nodes_Thunk
        is new Godot.Virtuals.AnimationNode.Get_Child_Nodes
          (Extended, Get_Child_Nodes_Callback);
      Get_Parameter_List_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Parameter_List;
      procedure Get_Parameter_List_Thunk
        is new Godot.Virtuals.AnimationNode.Get_Parameter_List
          (Extended, Get_Parameter_List_Callback);
      Get_Child_By_Name_Callback :
        access function
          (Self : in out Extended;
           Name : Godot.StringName)
          return Godot.AnimationNode.AnimationNode'Class := Get_Child_By_Name;
      procedure Get_Child_By_Name_Thunk
        is new Godot.Virtuals.AnimationNode.Get_Child_By_Name
          (Extended, Get_Child_By_Name_Callback);
      Get_Parameter_Default_Value_Callback :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Godot.Variant := Get_Parameter_Default_Value;
      procedure Get_Parameter_Default_Value_Thunk
        is new Godot.Virtuals.AnimationNode.Get_Parameter_Default_Value
          (Extended, Get_Parameter_Default_Value_Callback);
      Is_Parameter_Read_Only_Callback :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Boolean := Is_Parameter_Read_Only;
      procedure Is_Parameter_Read_Only_Thunk
        is new Godot.Virtuals.AnimationNode.Is_Parameter_Read_Only
          (Extended, Is_Parameter_Read_Only_Callback);
      Process_Callback :
        access function
          (Self                : in out Extended;
           Time                : Long_Float;
           Seek                : Boolean;
           Is_External_Seeking : Boolean;
           Test_Only           : Boolean)
          return Long_Float := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.AnimationNode.Process
          (Extended, Process_Callback);
      Get_Caption_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Caption;
      procedure Get_Caption_Thunk
        is new Godot.Virtuals.AnimationNode.Get_Caption
          (Extended, Get_Caption_Callback);
      Has_Filter_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Has_Filter;
      procedure Has_Filter_Thunk
        is new Godot.Virtuals.AnimationNode.Has_Filter
          (Extended, Has_Filter_Callback);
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
         Class := Registry.New_Class (Name, "AnimationNode", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Child_Nodes /= null then
            Registry.Add_Virtual (Class, "_get_child_nodes", Get_Child_Nodes_Thunk'Unrestricted_Access);
         end if;
         if Get_Parameter_List /= null then
            Registry.Add_Virtual (Class, "_get_parameter_list", Get_Parameter_List_Thunk'Unrestricted_Access);
         end if;
         if Get_Child_By_Name /= null then
            Registry.Add_Virtual (Class, "_get_child_by_name", Get_Child_By_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Parameter_Default_Value /= null then
            Registry.Add_Virtual (Class, "_get_parameter_default_value",
              Get_Parameter_Default_Value_Thunk'Unrestricted_Access);
         end if;
         if Is_Parameter_Read_Only /= null then
            Registry.Add_Virtual (Class, "_is_parameter_read_only", Is_Parameter_Read_Only_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Get_Caption /= null then
            Registry.Add_Virtual (Class, "_get_caption", Get_Caption_Thunk'Unrestricted_Access);
         end if;
         if Has_Filter /= null then
            Registry.Add_Virtual (Class, "_has_filter", Has_Filter_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("AnimationNode", Godot.AnimationNode.AnimationNode'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.AnimationNode;
