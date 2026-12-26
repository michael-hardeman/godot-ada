--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Control;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.EditorInspectorPlugin;

package body Godot.EditorInspectorPlugin is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorInspectorPlugin.EditorInspectorPlugin do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorInspectorPlugin'Class is
   begin
      return EditorInspectorPlugin'Class (Runtime.Construct_Object ("EditorInspectorPlugin",
        EditorInspectorPlugin'Tag));
   end Create;

   Add_Custom_Control_Bind : Runtime.Method_Cache;

   procedure Add_Custom_Control
     (Self          : Godot.EditorInspectorPlugin.EditorInspectorPlugin;
      Control_Value : Godot.Control.Control'Class) is
      Control_Value_Argument : aliased constant System.Address := Godot.Handle (Control_Value);
   begin
      Runtime.Call (Add_Custom_Control_Bind, "EditorInspectorPlugin", "add_custom_control", 1496901182,
         Runtime.Not_Null (Godot.Handle (Self)), [Control_Value_Argument'Address], System.Null_Address);
   end Add_Custom_Control;

   Add_Property_Editor_Bind : Runtime.Method_Cache;

   procedure Add_Property_Editor
     (Self       : Godot.EditorInspectorPlugin.EditorInspectorPlugin;
      Property   : Godot.GString;
      Editor     : Godot.Control.Control'Class;
      Add_To_End : Boolean := False;
      Label      : Godot.GString := "") is
      Editor_Argument : aliased constant System.Address := Godot.Handle (Editor);
      Add_To_End_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Add_To_End);
   begin
      Runtime.Call (Add_Property_Editor_Bind, "EditorInspectorPlugin", "add_property_editor", 2042698479,
         Runtime.Not_Null (Godot.Handle (Self)), [Property.Value.Native'Address, Editor_Argument'Address,
         Add_To_End_Argument'Address, Label.Value.Native'Address], System.Null_Address);
   end Add_Property_Editor;

   Add_Property_Editor_For_Multiple_Properties_Bind : Runtime.Method_Cache;

   procedure Add_Property_Editor_For_Multiple_Properties
     (Self       : Godot.EditorInspectorPlugin.EditorInspectorPlugin;
      Label      : Godot.GString;
      Properties : Godot.PackedStringArray;
      Editor     : Godot.Control.Control'Class) is
      Editor_Argument : aliased constant System.Address := Godot.Handle (Editor);
   begin
      Runtime.Call (Add_Property_Editor_For_Multiple_Properties_Bind, "EditorInspectorPlugin",
         "add_property_editor_for_multiple_properties", 788598683, Runtime.Not_Null (Godot.Handle (Self)),
         [Label.Value.Native'Address, Properties.Value.Native'Address, Editor_Argument'Address], System.Null_Address);
   end Add_Property_Editor_For_Multiple_Properties;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Can_Handle_Callback :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class)
          return Boolean := Can_Handle;
      procedure Can_Handle_Thunk
        is new Godot.Virtuals.EditorInspectorPlugin.Can_Handle
          (Extended, Can_Handle_Callback);
      Parse_Begin_Callback :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class) := Parse_Begin;
      procedure Parse_Begin_Thunk
        is new Godot.Virtuals.EditorInspectorPlugin.Parse_Begin
          (Extended, Parse_Begin_Callback);
      Parse_Category_Callback :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class;
           Category     : Godot.GString) := Parse_Category;
      procedure Parse_Category_Thunk
        is new Godot.Virtuals.EditorInspectorPlugin.Parse_Category
          (Extended, Parse_Category_Callback);
      Parse_Group_Callback :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class;
           Group        : Godot.GString) := Parse_Group;
      procedure Parse_Group_Thunk
        is new Godot.Virtuals.EditorInspectorPlugin.Parse_Group
          (Extended, Parse_Group_Callback);
      Parse_Property_Callback :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class;
           Type_Value   : Godot.Variant_Type;
           Name         : Godot.GString;
           Hint_Type    : Godot.Global_Scope.PropertyHint;
           Hint_String  : Godot.GString;
           Usage_Flags  : Godot.Global_Scope.PropertyUsageFlags;
           Wide         : Boolean)
          return Boolean := Parse_Property;
      procedure Parse_Property_Thunk
        is new Godot.Virtuals.EditorInspectorPlugin.Parse_Property
          (Extended, Parse_Property_Callback);
      Parse_End_Callback :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class) := Parse_End;
      procedure Parse_End_Thunk
        is new Godot.Virtuals.EditorInspectorPlugin.Parse_End
          (Extended, Parse_End_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Can_Handle /= null then
            Shared.Add_Virtual ("_can_handle", Can_Handle_Thunk'Unrestricted_Access);
         end if;
         if Parse_Begin /= null then
            Shared.Add_Virtual ("_parse_begin", Parse_Begin_Thunk'Unrestricted_Access);
         end if;
         if Parse_Category /= null then
            Shared.Add_Virtual ("_parse_category", Parse_Category_Thunk'Unrestricted_Access);
         end if;
         if Parse_Group /= null then
            Shared.Add_Virtual ("_parse_group", Parse_Group_Thunk'Unrestricted_Access);
         end if;
         if Parse_Property /= null then
            Shared.Add_Virtual ("_parse_property", Parse_Property_Thunk'Unrestricted_Access);
         end if;
         if Parse_End /= null then
            Shared.Add_Virtual ("_parse_end", Parse_End_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorInspectorPlugin", Godot.EditorInspectorPlugin.EditorInspectorPlugin'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.EditorInspectorPlugin;
