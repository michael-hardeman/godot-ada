--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of Resource.
package Godot.Virtuals.Resource is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.Resource.Resource with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Setup_Local_To_Scene (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Resource.Resource with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Get_Rid (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Resource.Resource with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Reset_State (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Resource.Resource with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString);
   procedure Set_Path_Cache (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.Resource;
