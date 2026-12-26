--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.EditorScenePostImportPlugin is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Get_Internal_Import_Options (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Category_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Integer (Category_Value));
   end Get_Internal_Import_Options;

   procedure Get_Internal_Option_Visibility (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Category_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      For_Animation_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Integer (Category_Value), For_Animation_Value /= 0,
        Godot.GString_At (Registry.Argument (Arguments, 3))));
   end Get_Internal_Option_Visibility;

   procedure Get_Internal_Option_Update_View_Required (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Category_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Integer (Category_Value), Godot.GString_At (Registry.Argument (Arguments,
        2))));
   end Get_Internal_Option_Update_View_Required;

   procedure Internal_Process (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Category_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Base_Node_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
      Node_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 3);
      Resource_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Integer (Category_Value), Godot.Node.Node'Class (Runtime.Wrap (Base_Node_Value,
        Godot.Node.Node'Tag, Counted => False, Owned => False)), Godot.Node.Node'Class (Runtime.Wrap (Node_Value_Value,
        Godot.Node.Node'Tag, Counted => False, Owned => False)),
        Godot.Resource.Resource'Class (Runtime.Wrap (Resource_Value_Value, Godot.Resource.Resource'Tag,
        Counted => True, Owned => False)));
   end Internal_Process;

   procedure Get_Import_Options (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)));
   end Get_Import_Options;

   procedure Get_Option_Visibility (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      For_Animation_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
        For_Animation_Value /= 0, Godot.GString_At (Registry.Argument (Arguments, 3))));
   end Get_Option_Visibility;

   procedure Pre_Process (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Scene_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.Node.Node'Class (Runtime.Wrap (Scene_Value, Godot.Node.Node'Tag, Counted => False,
        Owned => False)));
   end Pre_Process;

   procedure Post_Process (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Scene_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.Node.Node'Class (Runtime.Wrap (Scene_Value, Godot.Node.Node'Tag, Counted => False,
        Owned => False)));
   end Post_Process;

end Godot.Virtuals.EditorScenePostImportPlugin;
