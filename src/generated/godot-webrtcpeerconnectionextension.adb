--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Runtime;
with Godot.Virtuals;
with Godot.WebRTCDataChannel;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.WebRTCPeerConnectionExtension;

package body Godot.WebRTCPeerConnectionExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.WebRTCPeerConnectionExtension.WebRTCPeerConnectionExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return WebRTCPeerConnectionExtension'Class is
   begin
      return WebRTCPeerConnectionExtension'Class (Runtime.Construct_Object ("WebRTCPeerConnectionExtension",
        WebRTCPeerConnectionExtension'Tag));
   end Create;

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
      Get_Connection_State_Callback :
        access function
          (Self : in out Extended)
          return Godot.WebRTCPeerConnection.ConnectionState := Get_Connection_State;
      procedure Get_Connection_State_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Get_Connection_State
          (Extended, Get_Connection_State_Callback);
      Get_Gathering_State_Callback :
        access function
          (Self : in out Extended)
          return Godot.WebRTCPeerConnection.GatheringState := Get_Gathering_State;
      procedure Get_Gathering_State_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Get_Gathering_State
          (Extended, Get_Gathering_State_Callback);
      Get_Signaling_State_Callback :
        access function
          (Self : in out Extended)
          return Godot.WebRTCPeerConnection.SignalingState := Get_Signaling_State;
      procedure Get_Signaling_State_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Get_Signaling_State
          (Extended, Get_Signaling_State_Callback);
      Initialize_Callback :
        access function
          (Self   : in out Extended;
           Config : Godot.Dictionary)
          return Godot.Global_Scope.Error := Initialize;
      procedure Initialize_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Initialize
          (Extended, Initialize_Callback);
      Create_Data_Channel_Callback :
        access function
          (Self   : in out Extended;
           Label  : Godot.GString;
           Config : Godot.Dictionary)
          return Godot.WebRTCDataChannel.WebRTCDataChannel'Class := Create_Data_Channel;
      procedure Create_Data_Channel_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Create_Data_Channel
          (Extended, Create_Data_Channel_Callback);
      Create_Offer_Callback :
        access function
          (Self : in out Extended)
          return Godot.Global_Scope.Error := Create_Offer;
      procedure Create_Offer_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Create_Offer
          (Extended, Create_Offer_Callback);
      Set_Remote_Description_Callback :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.GString;
           Sdp        : Godot.GString)
          return Godot.Global_Scope.Error := Set_Remote_Description;
      procedure Set_Remote_Description_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Set_Remote_Description
          (Extended, Set_Remote_Description_Callback);
      Set_Local_Description_Callback :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.GString;
           Sdp        : Godot.GString)
          return Godot.Global_Scope.Error := Set_Local_Description;
      procedure Set_Local_Description_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Set_Local_Description
          (Extended, Set_Local_Description_Callback);
      Add_Ice_Candidate_Callback :
        access function
          (Self            : in out Extended;
           Sdp_Mid_Name    : Godot.GString;
           Sdp_Mline_Index : Integer;
           Sdp_Name        : Godot.GString)
          return Godot.Global_Scope.Error := Add_Ice_Candidate;
      procedure Add_Ice_Candidate_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Add_Ice_Candidate
          (Extended, Add_Ice_Candidate_Callback);
      Poll_Callback :
        access function
          (Self : in out Extended)
          return Godot.Global_Scope.Error := Poll;
      procedure Poll_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Poll
          (Extended, Poll_Callback);
      Close_Callback :
        access procedure
          (Self : in out Extended) := Close;
      procedure Close_Thunk
        is new Godot.Virtuals.WebRTCPeerConnectionExtension.Close
          (Extended, Close_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "WebRTCPeerConnectionExtension", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Connection_State /= null then
            Registry.Add_Virtual (Class, "_get_connection_state", Get_Connection_State_Thunk'Unrestricted_Access);
         end if;
         if Get_Gathering_State /= null then
            Registry.Add_Virtual (Class, "_get_gathering_state", Get_Gathering_State_Thunk'Unrestricted_Access);
         end if;
         if Get_Signaling_State /= null then
            Registry.Add_Virtual (Class, "_get_signaling_state", Get_Signaling_State_Thunk'Unrestricted_Access);
         end if;
         if Initialize /= null then
            Registry.Add_Virtual (Class, "_initialize", Initialize_Thunk'Unrestricted_Access);
         end if;
         if Create_Data_Channel /= null then
            Registry.Add_Virtual (Class, "_create_data_channel", Create_Data_Channel_Thunk'Unrestricted_Access);
         end if;
         if Create_Offer /= null then
            Registry.Add_Virtual (Class, "_create_offer", Create_Offer_Thunk'Unrestricted_Access);
         end if;
         if Set_Remote_Description /= null then
            Registry.Add_Virtual (Class, "_set_remote_description", Set_Remote_Description_Thunk'Unrestricted_Access);
         end if;
         if Set_Local_Description /= null then
            Registry.Add_Virtual (Class, "_set_local_description", Set_Local_Description_Thunk'Unrestricted_Access);
         end if;
         if Add_Ice_Candidate /= null then
            Registry.Add_Virtual (Class, "_add_ice_candidate", Add_Ice_Candidate_Thunk'Unrestricted_Access);
         end if;
         if Poll /= null then
            Registry.Add_Virtual (Class, "_poll", Poll_Thunk'Unrestricted_Access);
         end if;
         if Close /= null then
            Registry.Add_Virtual (Class, "_close", Close_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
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
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True, Result => Result);
      end Add_Method;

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

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("WebRTCPeerConnectionExtension",
        Godot.WebRTCPeerConnectionExtension.WebRTCPeerConnectionExtension'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.WebRTCPeerConnectionExtension;
