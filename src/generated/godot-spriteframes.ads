--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.Texture2D;

package Godot.SpriteFrames is

   type SpriteFrames is new Godot.Resource.Resource with null record;

   type LoopMode is
     (LOOP_NONE,
      LOOP_LINEAR,
      LOOP_PINGPONG);
   for LoopMode use
     (LOOP_NONE => 0,
      LOOP_LINEAR => 1,
      LOOP_PINGPONG => 2);
   for LoopMode'Size use 64;

   --  A new SpriteFrames, like SpriteFrames.new () in GDScript.
   function Create return SpriteFrames'Class;

   procedure Add_Animation (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName);

   function Has_Animation (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName) return Boolean;

   procedure Duplicate_Animation
     (Self      : Godot.SpriteFrames.SpriteFrames;
      Anim_From : Godot.StringName;
      Anim_To   : Godot.StringName);

   procedure Remove_Animation (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName);

   procedure Rename_Animation
     (Self    : Godot.SpriteFrames.SpriteFrames;
      Anim    : Godot.StringName;
      Newname : Godot.StringName);

   function Get_Animation_Names (Self : Godot.SpriteFrames.SpriteFrames) return Godot.PackedStringArray;

   procedure Set_Animation_Speed
     (Self : Godot.SpriteFrames.SpriteFrames;
      Anim : Godot.StringName;
      Fps  : Long_Float);

   function Get_Animation_Speed (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName) return Long_Float;

   procedure Set_Animation_Loop
     (Self       : Godot.SpriteFrames.SpriteFrames;
      Anim       : Godot.StringName;
      Loop_Value : Boolean);

   function Get_Animation_Loop (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName) return Boolean;

   procedure Set_Animation_Loop_Mode
     (Self      : Godot.SpriteFrames.SpriteFrames;
      Anim      : Godot.StringName;
      Loop_Mode : Godot.SpriteFrames.LoopMode);

   function Get_Animation_Loop_Mode
     (Self : Godot.SpriteFrames.SpriteFrames;
      Anim : Godot.StringName) return Godot.SpriteFrames.LoopMode;

   procedure Add_Frame
     (Self        : Godot.SpriteFrames.SpriteFrames;
      Anim        : Godot.StringName;
      Texture     : Godot.Texture2D.Texture2D'Class;
      Duration    : Float := 1.0;
      At_Position : Integer := -1);

   procedure Set_Frame
     (Self     : Godot.SpriteFrames.SpriteFrames;
      Anim     : Godot.StringName;
      Idx      : Integer;
      Texture  : Godot.Texture2D.Texture2D'Class;
      Duration : Float := 1.0);

   procedure Remove_Frame
     (Self : Godot.SpriteFrames.SpriteFrames;
      Anim : Godot.StringName;
      Idx  : Integer);

   function Get_Frame_Count (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName) return Integer;

   function Get_Frame_Texture
     (Self : Godot.SpriteFrames.SpriteFrames;
      Anim : Godot.StringName;
      Idx  : Integer) return Godot.Texture2D.Texture2D'Class;

   function Get_Frame_Duration
     (Self : Godot.SpriteFrames.SpriteFrames;
      Anim : Godot.StringName;
      Idx  : Integer) return Float;

   procedure Clear (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName);

   procedure Clear_All (Self : Godot.SpriteFrames.SpriteFrames);

   --  Make Extended, an Ada type derived from SpriteFrames, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SpriteFrames.SpriteFrames with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.SpriteFrames;
