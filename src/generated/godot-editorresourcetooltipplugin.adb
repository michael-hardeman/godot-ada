--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Control;
with Godot.Runtime;
with Godot.TextureRect;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.EditorResourceTooltipPlugin;

package body Godot.EditorResourceTooltipPlugin is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorResourceTooltipPlugin.EditorResourceTooltipPlugin do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorResourceTooltipPlugin'Class is
   begin
      return EditorResourceTooltipPlugin'Class (Runtime.Construct_Object ("EditorResourceTooltipPlugin",
        EditorResourceTooltipPlugin'Tag, Counted => True));
   end Create;

   Request_Thumbnail_Bind : Runtime.Method_Cache;

   procedure Request_Thumbnail
     (Self    : Godot.EditorResourceTooltipPlugin.EditorResourceTooltipPlugin;
      Path    : Godot.GString;
      Control : Godot.TextureRect.TextureRect'Class) is
      Control_Argument : aliased constant System.Address := Godot.Handle (Control);
   begin
      Runtime.Call (Request_Thumbnail_Bind, "EditorResourceTooltipPlugin", "request_thumbnail", 3245519720,
         Godot.Handle (Self), [Path.Value.Native'Address, Control_Argument'Address], System.Null_Address);
   end Request_Thumbnail;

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

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Handles_Callback :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.GString)
          return Boolean := Handles;
      procedure Handles_Thunk
        is new Godot.Virtuals.EditorResourceTooltipPlugin.Handles
          (Extended, Handles_Callback);
      Make_Tooltip_For_Path_Callback :
        access function
          (Self     : in out Extended;
           Path     : Godot.GString;
           Metadata : Godot.Dictionary;
           Base     : Godot.Control.Control'Class)
          return Godot.Control.Control'Class := Make_Tooltip_For_Path;
      procedure Make_Tooltip_For_Path_Thunk
        is new Godot.Virtuals.EditorResourceTooltipPlugin.Make_Tooltip_For_Path
          (Extended, Make_Tooltip_For_Path_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "EditorResourceTooltipPlugin", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Handles /= null then
            Registry.Add_Virtual (Class, "_handles", Handles_Thunk'Unrestricted_Access);
         end if;
         if Make_Tooltip_For_Path /= null then
            Registry.Add_Virtual (Class, "_make_tooltip_for_path", Make_Tooltip_For_Path_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorResourceTooltipPlugin",
        Godot.EditorResourceTooltipPlugin.EditorResourceTooltipPlugin'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EditorResourceTooltipPlugin;
