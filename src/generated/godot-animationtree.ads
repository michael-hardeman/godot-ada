--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationMixer;
with Interfaces;
limited with Godot.Animation;
limited with Godot.AnimationRootNode;
limited with Godot.InputEvent;

package Godot.AnimationTree is

   type AnimationTree is new Godot.AnimationMixer.AnimationMixer with null record;

   type AnimationProcessCallback is
     (ANIMATION_PROCESS_PHYSICS,
      ANIMATION_PROCESS_IDLE,
      ANIMATION_PROCESS_MANUAL);
   for AnimationProcessCallback use
     (ANIMATION_PROCESS_PHYSICS => 0,
      ANIMATION_PROCESS_IDLE => 1,
      ANIMATION_PROCESS_MANUAL => 2);
   for AnimationProcessCallback'Size use 64;

   --  A new AnimationTree, like AnimationTree.new () in GDScript.
   function Create return AnimationTree'Class;

   procedure Set_Tree_Root
     (Self           : Godot.AnimationTree.AnimationTree;
      Animation_Node : Godot.AnimationRootNode.AnimationRootNode'Class);

   function Get_Tree_Root
     (Self : Godot.AnimationTree.AnimationTree) return Godot.AnimationRootNode.AnimationRootNode'Class;

   procedure Set_Advance_Expression_Base_Node (Self : Godot.AnimationTree.AnimationTree; Path : Godot.NodePath);

   function Get_Advance_Expression_Base_Node (Self : Godot.AnimationTree.AnimationTree) return Godot.NodePath;

   procedure Set_Animation_Player (Self : Godot.AnimationTree.AnimationTree; Path : Godot.NodePath);

   function Get_Animation_Player (Self : Godot.AnimationTree.AnimationTree) return Godot.NodePath;

   procedure Set_Process_Callback
     (Self : Godot.AnimationTree.AnimationTree;
      Mode : Godot.AnimationTree.AnimationProcessCallback);

   function Get_Process_Callback
     (Self : Godot.AnimationTree.AnimationTree) return Godot.AnimationTree.AnimationProcessCallback;

   --  Make Extended, an Ada type derived from AnimationTree, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationTree.AnimationTree with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Post_Process_Key_Value :
        access function
          (Self            : in out Extended;
           Animation_Value : Godot.Animation.Animation'Class;
           Track           : Integer;
           Value           : Godot.Variant;
           Object_Id       : Interfaces.Unsigned_64;
           Object_Sub_Idx  : Integer)
          return Godot.Variant := null;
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

end Godot.AnimationTree;
