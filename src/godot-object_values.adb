with Ada.Tags;
with Godot.Object;

package body Godot.Object_Values is

   function From_Variant (Item : Variant) return Class is
      Object : constant Wrapper'Class := To_Object (Item);
   begin
      if Object not in Class'Class then
         raise Godot_Error with "got a " & To_String (Godot.Object.Object (Object).Get_Class) & " where a "
           & Ada.Tags.Expanded_Name (Class'Tag) & " was expected";
      end if;
      return Class (Object);
   end From_Variant;

   function To_Variant (Item : Class) return Variant is (Godot.To_Variant (Wrapper'Class (Item)));

   function Kind_Of (Item : access Class) return Variant_Type is
      pragma Unreferenced (Item);
   begin
      return TYPE_OBJECT;
   end Kind_Of;

end Godot.Object_Values;
