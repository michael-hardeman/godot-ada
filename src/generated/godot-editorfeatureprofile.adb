--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.EditorFeatureProfile is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorFeatureProfile.EditorFeatureProfile do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorFeatureProfile'Class is
   begin
      return EditorFeatureProfile'Class (Runtime.Construct_Object ("EditorFeatureProfile", EditorFeatureProfile'Tag,
        Counted => True));
   end Create;

   Set_Disable_Class_Bind : Runtime.Method_Cache;

   procedure Set_Disable_Class
     (Self       : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Class_Name : Godot.StringName;
      Disable    : Boolean) is
      Disable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disable);
   begin
      Runtime.Call (Set_Disable_Class_Bind, "EditorFeatureProfile", "set_disable_class", 2524380260,
         Godot.Handle (Self), [Class_Name.Value.Native'Address, Disable_Argument'Address], System.Null_Address);
   end Set_Disable_Class;

   Is_Class_Disabled_Bind : Runtime.Method_Cache;

   function Is_Class_Disabled
     (Self       : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Class_Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Class_Disabled_Bind, "EditorFeatureProfile", "is_class_disabled", 2619796661,
         Godot.Handle (Self), [Class_Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Class_Disabled;

   Set_Disable_Class_Editor_Bind : Runtime.Method_Cache;

   procedure Set_Disable_Class_Editor
     (Self       : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Class_Name : Godot.StringName;
      Disable    : Boolean) is
      Disable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disable);
   begin
      Runtime.Call (Set_Disable_Class_Editor_Bind, "EditorFeatureProfile", "set_disable_class_editor", 2524380260,
         Godot.Handle (Self), [Class_Name.Value.Native'Address, Disable_Argument'Address], System.Null_Address);
   end Set_Disable_Class_Editor;

   Is_Class_Editor_Disabled_Bind : Runtime.Method_Cache;

   function Is_Class_Editor_Disabled
     (Self       : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Class_Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Class_Editor_Disabled_Bind, "EditorFeatureProfile", "is_class_editor_disabled", 2619796661,
         Godot.Handle (Self), [Class_Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Class_Editor_Disabled;

   Set_Disable_Class_Property_Bind : Runtime.Method_Cache;

   procedure Set_Disable_Class_Property
     (Self       : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Class_Name : Godot.StringName;
      Property   : Godot.StringName;
      Disable    : Boolean) is
      Disable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disable);
   begin
      Runtime.Call (Set_Disable_Class_Property_Bind, "EditorFeatureProfile", "set_disable_class_property", 865197084,
         Godot.Handle (Self), [Class_Name.Value.Native'Address, Property.Value.Native'Address,
         Disable_Argument'Address], System.Null_Address);
   end Set_Disable_Class_Property;

   Is_Class_Property_Disabled_Bind : Runtime.Method_Cache;

   function Is_Class_Property_Disabled
     (Self       : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Class_Name : Godot.StringName;
      Property   : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Class_Property_Disabled_Bind, "EditorFeatureProfile", "is_class_property_disabled", 471820014,
         Godot.Handle (Self), [Class_Name.Value.Native'Address, Property.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Class_Property_Disabled;

   Set_Disable_Feature_Bind : Runtime.Method_Cache;

   procedure Set_Disable_Feature
     (Self          : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Feature_Value : Godot.EditorFeatureProfile.Feature;
      Disable       : Boolean) is
      Feature_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.EditorFeatureProfile.Feature'Enum_Rep (Feature_Value);
      Disable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disable);
   begin
      Runtime.Call (Set_Disable_Feature_Bind, "EditorFeatureProfile", "set_disable_feature", 1884871044,
         Godot.Handle (Self), [Feature_Value_Argument'Address, Disable_Argument'Address], System.Null_Address);
   end Set_Disable_Feature;

   Is_Feature_Disabled_Bind : Runtime.Method_Cache;

   function Is_Feature_Disabled
     (Self          : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Feature_Value : Godot.EditorFeatureProfile.Feature) return Boolean is
      Feature_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.EditorFeatureProfile.Feature'Enum_Rep (Feature_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Feature_Disabled_Bind, "EditorFeatureProfile", "is_feature_disabled", 2974403161,
         Godot.Handle (Self), [Feature_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Feature_Disabled;

   Get_Feature_Name_Bind : Runtime.Method_Cache;

   function Get_Feature_Name
     (Self          : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Feature_Value : Godot.EditorFeatureProfile.Feature) return Godot.GString is
      Feature_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.EditorFeatureProfile.Feature'Enum_Rep (Feature_Value);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Feature_Name_Bind, "EditorFeatureProfile", "get_feature_name", 3401335809,
         Godot.Handle (Self), [Feature_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Feature_Name;

   Save_To_File_Bind : Runtime.Method_Cache;

   function Save_To_File
     (Self : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_To_File_Bind, "EditorFeatureProfile", "save_to_file", 166001499, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save_To_File;

   Load_From_File_Bind : Runtime.Method_Cache;

   function Load_From_File
     (Self : Godot.EditorFeatureProfile.EditorFeatureProfile;
      Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_From_File_Bind, "EditorFeatureProfile", "load_from_file", 166001499, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_From_File;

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
         Class := Registry.New_Class (Name, "EditorFeatureProfile", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorFeatureProfile", Godot.EditorFeatureProfile.EditorFeatureProfile'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EditorFeatureProfile;
