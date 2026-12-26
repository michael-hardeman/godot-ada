--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node;
with Godot.Object;
limited with Godot.EditorResourcePreviewGenerator;
limited with Godot.InputEvent;
limited with Godot.Resource;

package Godot.EditorResourcePreview is

   type EditorResourcePreview is new Godot.Node.Node with null record;

   procedure Queue_Resource_Preview
     (Self          : Godot.EditorResourcePreview.EditorResourcePreview;
      Path          : Godot.GString;
      Receiver      : Godot.Object.Object'Class;
      Receiver_Func : Godot.StringName;
      Userdata      : Godot.Variant);

   procedure Queue_Edited_Resource_Preview
     (Self           : Godot.EditorResourcePreview.EditorResourcePreview;
      Resource_Value : Godot.Resource.Resource'Class;
      Receiver       : Godot.Object.Object'Class;
      Receiver_Func  : Godot.StringName;
      Userdata       : Godot.Variant);

   procedure Add_Preview_Generator
     (Self      : Godot.EditorResourcePreview.EditorResourcePreview;
      Generator : Godot.EditorResourcePreviewGenerator.EditorResourcePreviewGenerator'Class);

   procedure Remove_Preview_Generator
     (Self      : Godot.EditorResourcePreview.EditorResourcePreview;
      Generator : Godot.EditorResourcePreviewGenerator.EditorResourcePreviewGenerator'Class);

   procedure Check_For_Invalidation (Self : Godot.EditorResourcePreview.EditorResourcePreview; Path : Godot.GString);

   --  Make Extended, an Ada type derived from EditorResourcePreview, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorResourcePreview.EditorResourcePreview with private;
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

end Godot.EditorResourcePreview;
