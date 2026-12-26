--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node2D;
limited with Godot.InputEvent;

package Godot.RemoteTransform2D is

   type RemoteTransform2D is new Godot.Node2D.Node2D with null record;

   --  A new RemoteTransform2D, like RemoteTransform2D.new () in GDScript.
   function Create return RemoteTransform2D'Class;

   procedure Set_Remote_Node (Self : Godot.RemoteTransform2D.RemoteTransform2D; Path : Godot.NodePath);

   function Get_Remote_Node (Self : Godot.RemoteTransform2D.RemoteTransform2D) return Godot.NodePath;

   procedure Force_Update_Cache (Self : Godot.RemoteTransform2D.RemoteTransform2D);

   procedure Set_Use_Global_Coordinates
     (Self                   : Godot.RemoteTransform2D.RemoteTransform2D;
      Use_Global_Coordinates : Boolean);

   function Get_Use_Global_Coordinates (Self : Godot.RemoteTransform2D.RemoteTransform2D) return Boolean;

   procedure Set_Update_Position (Self : Godot.RemoteTransform2D.RemoteTransform2D; Update_Remote_Position : Boolean);

   function Get_Update_Position (Self : Godot.RemoteTransform2D.RemoteTransform2D) return Boolean;

   procedure Set_Update_Rotation (Self : Godot.RemoteTransform2D.RemoteTransform2D; Update_Remote_Rotation : Boolean);

   function Get_Update_Rotation (Self : Godot.RemoteTransform2D.RemoteTransform2D) return Boolean;

   procedure Set_Update_Scale (Self : Godot.RemoteTransform2D.RemoteTransform2D; Update_Remote_Scale : Boolean);

   function Get_Update_Scale (Self : Godot.RemoteTransform2D.RemoteTransform2D) return Boolean;

   --  Make Extended, an Ada type derived from RemoteTransform2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RemoteTransform2D.RemoteTransform2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Draw :
        access procedure
          (Self : in out Extended) := null;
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

end Godot.RemoteTransform2D;
