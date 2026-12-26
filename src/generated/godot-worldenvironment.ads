--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node;
limited with Godot.CameraAttributes;
limited with Godot.Compositor;
limited with Godot.Environment;
limited with Godot.InputEvent;

package Godot.WorldEnvironment is

   type WorldEnvironment is new Godot.Node.Node with null record;

   --  A new WorldEnvironment, like WorldEnvironment.new () in GDScript.
   function Create return WorldEnvironment'Class;

   procedure Set_Environment
     (Self : Godot.WorldEnvironment.WorldEnvironment;
      Env  : Godot.Environment.Environment'Class);

   function Get_Environment
     (Self : Godot.WorldEnvironment.WorldEnvironment) return Godot.Environment.Environment'Class;

   procedure Set_Camera_Attributes
     (Self              : Godot.WorldEnvironment.WorldEnvironment;
      Camera_Attributes : Godot.CameraAttributes.CameraAttributes'Class);

   function Get_Camera_Attributes
     (Self : Godot.WorldEnvironment.WorldEnvironment) return Godot.CameraAttributes.CameraAttributes'Class;

   procedure Set_Compositor
     (Self             : Godot.WorldEnvironment.WorldEnvironment;
      Compositor_Value : Godot.Compositor.Compositor'Class);

   function Get_Compositor (Self : Godot.WorldEnvironment.WorldEnvironment) return Godot.Compositor.Compositor'Class;

   --  Make Extended, an Ada type derived from WorldEnvironment, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.WorldEnvironment.WorldEnvironment with private;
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

end Godot.WorldEnvironment;
