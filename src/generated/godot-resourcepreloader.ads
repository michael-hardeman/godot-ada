--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node;
limited with Godot.InputEvent;
limited with Godot.Resource;

package Godot.ResourcePreloader is

   type ResourcePreloader is new Godot.Node.Node with null record;

   --  A new ResourcePreloader, like ResourcePreloader.new () in GDScript.
   function Create return ResourcePreloader'Class;

   procedure Add_Resource
     (Self           : Godot.ResourcePreloader.ResourcePreloader;
      Name           : Godot.StringName;
      Resource_Value : Godot.Resource.Resource'Class);

   procedure Remove_Resource (Self : Godot.ResourcePreloader.ResourcePreloader; Name : Godot.StringName);

   procedure Rename_Resource
     (Self    : Godot.ResourcePreloader.ResourcePreloader;
      Name    : Godot.StringName;
      Newname : Godot.StringName);

   function Has_Resource (Self : Godot.ResourcePreloader.ResourcePreloader; Name : Godot.StringName) return Boolean;

   function Get_Resource
     (Self : Godot.ResourcePreloader.ResourcePreloader;
      Name : Godot.StringName) return Godot.Resource.Resource'Class;

   function Get_Resource_List (Self : Godot.ResourcePreloader.ResourcePreloader) return Godot.PackedStringArray;

   --  Make Extended, an Ada type derived from ResourcePreloader, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ResourcePreloader.ResourcePreloader with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.ResourcePreloader;
