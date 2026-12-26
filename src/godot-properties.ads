--  Properties an Ada class decides at run time, for the Property_List formal of the Extension generics.
with Godot.Global_Scope;

package Godot.Properties is

   --  One property as the inspector and get_property_list () see it. Kind TYPE_NIL is any Variant.
   type Property is record
      Name        : StringName;
      Kind        : Variant_Type := TYPE_NIL;
      Hint        : Global_Scope.PropertyHint := Global_Scope.PROPERTY_HINT_NONE;
      Hint_String : GString;
      Usage       : Global_Scope.PropertyUsageFlags := Global_Scope.PROPERTY_USAGE_DEFAULT;
   end record;

   type Property_List is array (Positive range <>) of Property;

end Godot.Properties;
