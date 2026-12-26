--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Control;
with Godot.Node;
with Godot.Object;
limited with Godot.InputEvent;
limited with Godot.Texture2D;
limited with Godot.VideoStream;

package Godot.VideoStreamPlayer is

   type VideoStreamPlayer is new Godot.Control.Control with null record;

   --  A new VideoStreamPlayer, like VideoStreamPlayer.new () in GDScript.
   function Create return VideoStreamPlayer'Class;

   procedure Set_Stream
     (Self   : Godot.VideoStreamPlayer.VideoStreamPlayer;
      Stream : Godot.VideoStream.VideoStream'Class);

   function Get_Stream (Self : Godot.VideoStreamPlayer.VideoStreamPlayer) return Godot.VideoStream.VideoStream'Class;

   procedure Play (Self : Godot.VideoStreamPlayer.VideoStreamPlayer);

   procedure Stop (Self : Godot.VideoStreamPlayer.VideoStreamPlayer);

   function Is_Playing (Self : Godot.VideoStreamPlayer.VideoStreamPlayer) return Boolean;

   procedure Set_Paused (Self : Godot.VideoStreamPlayer.VideoStreamPlayer; Paused : Boolean);

   function Is_Paused (Self : Godot.VideoStreamPlayer.VideoStreamPlayer) return Boolean;

   procedure Set_Loop (Self : Godot.VideoStreamPlayer.VideoStreamPlayer; Loop_Value : Boolean);

   function Has_Loop (Self : Godot.VideoStreamPlayer.VideoStreamPlayer) return Boolean;

   procedure Set_Volume (Self : Godot.VideoStreamPlayer.VideoStreamPlayer; Volume : Float);

   function Get_Volume (Self : Godot.VideoStreamPlayer.VideoStreamPlayer) return Float;

   procedure Set_Volume_Db (Self : Godot.VideoStreamPlayer.VideoStreamPlayer; Db : Float);

   function Get_Volume_Db (Self : Godot.VideoStreamPlayer.VideoStreamPlayer) return Float;

   procedure Set_Speed_Scale (Self : Godot.VideoStreamPlayer.VideoStreamPlayer; Speed_Scale : Float);

   function Get_Speed_Scale (Self : Godot.VideoStreamPlayer.VideoStreamPlayer) return Float;

   procedure Set_Audio_Track (Self : Godot.VideoStreamPlayer.VideoStreamPlayer; Track : Integer);

   function Get_Audio_Track (Self : Godot.VideoStreamPlayer.VideoStreamPlayer) return Integer;

   function Get_Stream_Name (Self : Godot.VideoStreamPlayer.VideoStreamPlayer) return Godot.GString;

   function Get_Stream_Length (Self : Godot.VideoStreamPlayer.VideoStreamPlayer) return Long_Float;

   procedure Set_Stream_Position (Self : Godot.VideoStreamPlayer.VideoStreamPlayer; Position : Long_Float);

   function Get_Stream_Position (Self : Godot.VideoStreamPlayer.VideoStreamPlayer) return Long_Float;

   procedure Set_Autoplay (Self : Godot.VideoStreamPlayer.VideoStreamPlayer; Enabled : Boolean);

   function Has_Autoplay (Self : Godot.VideoStreamPlayer.VideoStreamPlayer) return Boolean;

   procedure Set_Expand (Self : Godot.VideoStreamPlayer.VideoStreamPlayer; Enable : Boolean);

   function Has_Expand (Self : Godot.VideoStreamPlayer.VideoStreamPlayer) return Boolean;

   procedure Set_Buffering_Msec (Self : Godot.VideoStreamPlayer.VideoStreamPlayer; Msec : Integer);

   function Get_Buffering_Msec (Self : Godot.VideoStreamPlayer.VideoStreamPlayer) return Integer;

   procedure Set_Bus (Self : Godot.VideoStreamPlayer.VideoStreamPlayer; Bus : Godot.StringName);

   function Get_Bus (Self : Godot.VideoStreamPlayer.VideoStreamPlayer) return Godot.StringName;

   function Get_Video_Texture
     (Self : Godot.VideoStreamPlayer.VideoStreamPlayer) return Godot.Texture2D.Texture2D'Class;

   --  Make Extended, an Ada type derived from VideoStreamPlayer, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VideoStreamPlayer.VideoStreamPlayer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Has_Point :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean := null;
      Structured_Text_Parser :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray := null;
      Get_Maximum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_Tooltip :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString := null;
      Get_Tooltip_Auto_Translate_Mode_At :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode := null;
      Get_Drag_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant := null;
      Can_Drop_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean := null;
      Drop_Data :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant) := null;
      Make_Custom_Tooltip :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class := null;
      Get_Cursor_Shape :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer := null;
      Accessibility_Get_Contextual_Info :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Accessibility_Container_Name :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString := null;
      Gui_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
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

end Godot.VideoStreamPlayer;
