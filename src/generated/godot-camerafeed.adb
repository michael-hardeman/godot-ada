--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CameraServer;
with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CameraFeed;

package body Godot.CameraFeed is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CameraFeed.CameraFeed do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return CameraFeed'Class is
   begin
      return CameraFeed'Class (Runtime.Construct_Object ("CameraFeed", CameraFeed'Tag));
   end Create;

   Get_Id_Bind : Runtime.Method_Cache;

   function Get_Id (Self : Godot.CameraFeed.CameraFeed) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Id_Bind, "CameraFeed", "get_id", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Id;

   Is_Active_Bind : Runtime.Method_Cache;

   function Is_Active (Self : Godot.CameraFeed.CameraFeed) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Active_Bind, "CameraFeed", "is_active", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Active;

   Set_Active_Bind : Runtime.Method_Cache;

   procedure Set_Active (Self : Godot.CameraFeed.CameraFeed; Active : Boolean) is
      Active_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Active);
   begin
      Runtime.Call (Set_Active_Bind, "CameraFeed", "set_active", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Active_Argument'Address], System.Null_Address);
   end Set_Active;

   Get_Name_Bind : Runtime.Method_Cache;

   function Get_Name (Self : Godot.CameraFeed.CameraFeed) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Name_Bind, "CameraFeed", "get_name", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Name;

   Set_Name_Bind : Runtime.Method_Cache;

   procedure Set_Name (Self : Godot.CameraFeed.CameraFeed; Name : Godot.GString) is
   begin
      Runtime.Call (Set_Name_Bind, "CameraFeed", "set_name", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], System.Null_Address);
   end Set_Name;

   Get_Position_Bind : Runtime.Method_Cache;

   function Get_Position (Self : Godot.CameraFeed.CameraFeed) return Godot.CameraFeed.FeedPosition is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Position_Bind, "CameraFeed", "get_position", 2711679033,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CameraFeed.FeedPosition'Enum_Val (Result);
   end Get_Position;

   Set_Position_Bind : Runtime.Method_Cache;

   procedure Set_Position (Self : Godot.CameraFeed.CameraFeed; Position : Godot.CameraFeed.FeedPosition) is
      Position_Argument : aliased constant Interfaces.Integer_64 := Godot.CameraFeed.FeedPosition'Enum_Rep (Position);
   begin
      Runtime.Call (Set_Position_Bind, "CameraFeed", "set_position", 611162623,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], System.Null_Address);
   end Set_Position;

   Get_Transform_Bind : Runtime.Method_Cache;

   function Get_Transform (Self : Godot.CameraFeed.CameraFeed) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Get_Transform_Bind, "CameraFeed", "get_transform", 3814499831,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Transform;

   Set_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Transform (Self : Godot.CameraFeed.CameraFeed; Transform : Godot.Transform2D) is
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Set_Transform_Bind, "CameraFeed", "set_transform", 2761652528,
         Runtime.Not_Null (Godot.Handle (Self)), [Transform_Argument'Address], System.Null_Address);
   end Set_Transform;

   Set_Rgb_Image_Bind : Runtime.Method_Cache;

   procedure Set_Rgb_Image (Self : Godot.CameraFeed.CameraFeed; Rgb_Image : Godot.Image.Image'Class) is
      Rgb_Image_Argument : aliased constant System.Address := Godot.Handle (Rgb_Image);
   begin
      Runtime.Call (Set_Rgb_Image_Bind, "CameraFeed", "set_rgb_image", 532598488,
         Runtime.Not_Null (Godot.Handle (Self)), [Rgb_Image_Argument'Address], System.Null_Address);
   end Set_Rgb_Image;

   Set_Ycbcr_Image_Bind : Runtime.Method_Cache;

   procedure Set_Ycbcr_Image (Self : Godot.CameraFeed.CameraFeed; Ycbcr_Image : Godot.Image.Image'Class) is
      Ycbcr_Image_Argument : aliased constant System.Address := Godot.Handle (Ycbcr_Image);
   begin
      Runtime.Call (Set_Ycbcr_Image_Bind, "CameraFeed", "set_ycbcr_image", 532598488,
         Runtime.Not_Null (Godot.Handle (Self)), [Ycbcr_Image_Argument'Address], System.Null_Address);
   end Set_Ycbcr_Image;

   Set_Ycbcr_Images_Bind : Runtime.Method_Cache;

   procedure Set_Ycbcr_Images
     (Self       : Godot.CameraFeed.CameraFeed;
      Y_Image    : Godot.Image.Image'Class;
      Cbcr_Image : Godot.Image.Image'Class) is
      Y_Image_Argument : aliased constant System.Address := Godot.Handle (Y_Image);
      Cbcr_Image_Argument : aliased constant System.Address := Godot.Handle (Cbcr_Image);
   begin
      Runtime.Call (Set_Ycbcr_Images_Bind, "CameraFeed", "set_ycbcr_images", 1986484629,
         Runtime.Not_Null (Godot.Handle (Self)), [Y_Image_Argument'Address, Cbcr_Image_Argument'Address],
         System.Null_Address);
   end Set_Ycbcr_Images;

   Set_External_Bind : Runtime.Method_Cache;

   procedure Set_External
     (Self   : Godot.CameraFeed.CameraFeed;
      Width  : Integer;
      Height : Integer) is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
   begin
      Runtime.Call (Set_External_Bind, "CameraFeed", "set_external", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Width_Argument'Address, Height_Argument'Address],
         System.Null_Address);
   end Set_External;

   Get_Texture_Tex_Id_Bind : Runtime.Method_Cache;

   function Get_Texture_Tex_Id
     (Self            : Godot.CameraFeed.CameraFeed;
      Feed_Image_Type : Godot.CameraServer.FeedImage) return Interfaces.Unsigned_64 is
      Feed_Image_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.CameraServer.FeedImage'Enum_Rep (Feed_Image_Type);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Tex_Id_Bind, "CameraFeed", "get_texture_tex_id", 1135699418,
         Runtime.Not_Null (Godot.Handle (Self)), [Feed_Image_Type_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Texture_Tex_Id;

   Get_Datatype_Bind : Runtime.Method_Cache;

   function Get_Datatype (Self : Godot.CameraFeed.CameraFeed) return Godot.CameraFeed.FeedDataType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Datatype_Bind, "CameraFeed", "get_datatype", 1477782850,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CameraFeed.FeedDataType'Enum_Val (Result);
   end Get_Datatype;

   Get_Formats_Bind : Runtime.Method_Cache;

   function Get_Formats (Self : Godot.CameraFeed.CameraFeed) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Formats_Bind, "CameraFeed", "get_formats", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Formats;

   Set_Format_Bind : Runtime.Method_Cache;

   function Set_Format
     (Self       : Godot.CameraFeed.CameraFeed;
      Index      : Integer;
      Parameters : Godot.Dictionary) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Set_Format_Bind, "CameraFeed", "set_format", 31872775, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address, Parameters.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Set_Format;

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
      Activate_Feed_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Activate_Feed;
      procedure Activate_Feed_Thunk
        is new Godot.Virtuals.CameraFeed.Activate_Feed
          (Extended, Activate_Feed_Callback);
      Deactivate_Feed_Callback :
        access procedure
          (Self : in out Extended) := Deactivate_Feed;
      procedure Deactivate_Feed_Thunk
        is new Godot.Virtuals.CameraFeed.Deactivate_Feed
          (Extended, Deactivate_Feed_Callback);
      Set_Format_Callback :
        access function
          (Self       : in out Extended;
           Index      : Integer;
           Parameters : Godot.Dictionary)
          return Boolean := Set_Format;
      procedure Set_Format_Thunk
        is new Godot.Virtuals.CameraFeed.Set_Format
          (Extended, Set_Format_Callback);
      Get_Formats_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Formats;
      procedure Get_Formats_Thunk
        is new Godot.Virtuals.CameraFeed.Get_Formats
          (Extended, Get_Formats_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "CameraFeed", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Activate_Feed /= null then
            Registry.Add_Virtual (Class, "_activate_feed", Activate_Feed_Thunk'Unrestricted_Access);
         end if;
         if Deactivate_Feed /= null then
            Registry.Add_Virtual (Class, "_deactivate_feed", Deactivate_Feed_Thunk'Unrestricted_Access);
         end if;
         if Set_Format /= null then
            Registry.Add_Virtual (Class, "_set_format", Set_Format_Thunk'Unrestricted_Access);
         end if;
         if Get_Formats /= null then
            Registry.Add_Virtual (Class, "_get_formats", Get_Formats_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("CameraFeed", Godot.CameraFeed.CameraFeed'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.CameraFeed;
