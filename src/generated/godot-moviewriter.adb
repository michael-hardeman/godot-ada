--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioServer;
with Godot.Callables;
with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.MovieWriter;

package body Godot.MovieWriter is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.MovieWriter.MovieWriter do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return MovieWriter'Class is
   begin
      return MovieWriter'Class (Runtime.Construct_Object ("MovieWriter", MovieWriter'Tag));
   end Create;

   Add_Writer_Bind : Runtime.Method_Cache;

   procedure Add_Writer (Writer : Godot.MovieWriter.MovieWriter'Class) is
      Writer_Argument : aliased constant System.Address := Godot.Handle (Writer);
   begin
      Runtime.Call (Add_Writer_Bind, "MovieWriter", "add_writer", 4023702871, System.Null_Address,
         [Writer_Argument'Address], System.Null_Address);
   end Add_Writer;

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
      Get_Audio_Mix_Rate_Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := Get_Audio_Mix_Rate;
      procedure Get_Audio_Mix_Rate_Thunk
        is new Godot.Virtuals.MovieWriter.Get_Audio_Mix_Rate
          (Extended, Get_Audio_Mix_Rate_Callback);
      Get_Audio_Speaker_Mode_Callback :
        access function
          (Self : in out Extended)
          return Godot.AudioServer.SpeakerMode := Get_Audio_Speaker_Mode;
      procedure Get_Audio_Speaker_Mode_Thunk
        is new Godot.Virtuals.MovieWriter.Get_Audio_Speaker_Mode
          (Extended, Get_Audio_Speaker_Mode_Callback);
      Handles_File_Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Boolean := Handles_File;
      procedure Handles_File_Thunk
        is new Godot.Virtuals.MovieWriter.Handles_File
          (Extended, Handles_File_Callback);
      Get_Supported_Extensions_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Supported_Extensions;
      procedure Get_Supported_Extensions_Thunk
        is new Godot.Virtuals.MovieWriter.Get_Supported_Extensions
          (Extended, Get_Supported_Extensions_Callback);
      Write_Begin_Callback :
        access function
          (Self       : in out Extended;
           Movie_Size : Godot.Vector2i;
           Fps        : Interfaces.Unsigned_32;
           Base_Path  : Godot.GString)
          return Godot.Global_Scope.Error := Write_Begin;
      procedure Write_Begin_Thunk
        is new Godot.Virtuals.MovieWriter.Write_Begin
          (Extended, Write_Begin_Callback);
      Write_Frame_Callback :
        access function
          (Self              : in out Extended;
           Frame_Image       : Godot.Image.Image'Class;
           Audio_Frame_Block : System.Address)
          return Godot.Global_Scope.Error := Write_Frame;
      procedure Write_Frame_Thunk
        is new Godot.Virtuals.MovieWriter.Write_Frame
          (Extended, Write_Frame_Callback);
      Write_End_Callback :
        access procedure
          (Self : in out Extended) := Write_End;
      procedure Write_End_Thunk
        is new Godot.Virtuals.MovieWriter.Write_End
          (Extended, Write_End_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "MovieWriter", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Audio_Mix_Rate /= null then
            Registry.Add_Virtual (Class, "_get_audio_mix_rate", Get_Audio_Mix_Rate_Thunk'Unrestricted_Access);
         end if;
         if Get_Audio_Speaker_Mode /= null then
            Registry.Add_Virtual (Class, "_get_audio_speaker_mode", Get_Audio_Speaker_Mode_Thunk'Unrestricted_Access);
         end if;
         if Handles_File /= null then
            Registry.Add_Virtual (Class, "_handles_file", Handles_File_Thunk'Unrestricted_Access);
         end if;
         if Get_Supported_Extensions /= null then
            Registry.Add_Virtual (Class, "_get_supported_extensions",
              Get_Supported_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Write_Begin /= null then
            Registry.Add_Virtual (Class, "_write_begin", Write_Begin_Thunk'Unrestricted_Access);
         end if;
         if Write_Frame /= null then
            Registry.Add_Virtual (Class, "_write_frame", Write_Frame_Thunk'Unrestricted_Access);
         end if;
         if Write_End /= null then
            Registry.Add_Virtual (Class, "_write_end", Write_End_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("MovieWriter", Godot.MovieWriter.MovieWriter'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.MovieWriter;
