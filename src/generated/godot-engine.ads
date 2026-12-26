--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Interfaces;
limited with Godot.MainLoop;
limited with Godot.ScriptLanguage;

package Godot.Engine is

   type Engine is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return Engine;

   --  A new Engine, like Engine.new () in GDScript.
   function Create return Engine'Class;

   procedure Set_Physics_Ticks_Per_Second (Self : Godot.Engine.Engine; Physics_Ticks_Per_Second : Integer);

   function Get_Physics_Ticks_Per_Second (Self : Godot.Engine.Engine) return Integer;

   procedure Set_Max_Physics_Steps_Per_Frame (Self : Godot.Engine.Engine; Max_Physics_Steps : Integer);

   function Get_Max_Physics_Steps_Per_Frame (Self : Godot.Engine.Engine) return Integer;

   procedure Set_Physics_Jitter_Fix (Self : Godot.Engine.Engine; Physics_Jitter_Fix : Long_Float);

   function Get_Physics_Jitter_Fix (Self : Godot.Engine.Engine) return Long_Float;

   function Get_Physics_Interpolation_Fraction (Self : Godot.Engine.Engine) return Long_Float;

   procedure Set_Max_Fps (Self : Godot.Engine.Engine; Max_Fps : Integer);

   function Get_Max_Fps (Self : Godot.Engine.Engine) return Integer;

   procedure Set_Time_Scale (Self : Godot.Engine.Engine; Time_Scale : Long_Float);

   function Get_Time_Scale (Self : Godot.Engine.Engine) return Long_Float;

   function Get_Frames_Drawn (Self : Godot.Engine.Engine) return Integer;

   function Get_Frames_Per_Second (Self : Godot.Engine.Engine) return Long_Float;

   function Get_Physics_Frames (Self : Godot.Engine.Engine) return Interfaces.Unsigned_64;

   function Get_Process_Frames (Self : Godot.Engine.Engine) return Interfaces.Unsigned_64;

   function Get_Main_Loop (Self : Godot.Engine.Engine) return Godot.MainLoop.MainLoop'Class;

   function Get_Version_Info (Self : Godot.Engine.Engine) return Godot.Dictionary;

   function Get_Author_Info (Self : Godot.Engine.Engine) return Godot.Dictionary;

   function Get_Copyright_Info (Self : Godot.Engine.Engine) return Godot.GArray;

   function Get_Donor_Info (Self : Godot.Engine.Engine) return Godot.Dictionary;

   function Get_License_Info (Self : Godot.Engine.Engine) return Godot.Dictionary;

   function Get_License_Text (Self : Godot.Engine.Engine) return Godot.GString;

   function Get_Architecture_Name (Self : Godot.Engine.Engine) return Godot.GString;

   function Is_In_Physics_Frame (Self : Godot.Engine.Engine) return Boolean;

   function Has_Singleton (Self : Godot.Engine.Engine; Name : Godot.StringName) return Boolean;

   function Get_Singleton (Self : Godot.Engine.Engine; Name : Godot.StringName) return Godot.Object.Object'Class;

   procedure Register_Singleton
     (Self     : Godot.Engine.Engine;
      Name     : Godot.StringName;
      Instance : Godot.Object.Object'Class);

   procedure Unregister_Singleton (Self : Godot.Engine.Engine; Name : Godot.StringName);

   function Get_Singleton_List (Self : Godot.Engine.Engine) return Godot.PackedStringArray;

   function Register_Script_Language
     (Self     : Godot.Engine.Engine;
      Language : Godot.ScriptLanguage.ScriptLanguage'Class) return Godot.Global_Scope.Error;

   function Unregister_Script_Language
     (Self     : Godot.Engine.Engine;
      Language : Godot.ScriptLanguage.ScriptLanguage'Class) return Godot.Global_Scope.Error;

   function Get_Script_Language_Count (Self : Godot.Engine.Engine) return Integer;

   function Get_Script_Language
     (Self  : Godot.Engine.Engine;
      Index : Integer) return Godot.ScriptLanguage.ScriptLanguage'Class;

   function Capture_Script_Backtraces
     (Self              : Godot.Engine.Engine;
      Include_Variables : Boolean := False) return Godot.GArray;

   function Is_Editor_Hint (Self : Godot.Engine.Engine) return Boolean;

   function Is_Embedded_In_Editor (Self : Godot.Engine.Engine) return Boolean;

   function Get_Write_Movie_Path (Self : Godot.Engine.Engine) return Godot.GString;

   procedure Set_Print_To_Stdout (Self : Godot.Engine.Engine; Enabled : Boolean);

   function Is_Printing_To_Stdout (Self : Godot.Engine.Engine) return Boolean;

   procedure Set_Print_Error_Messages (Self : Godot.Engine.Engine; Enabled : Boolean);

   function Is_Printing_Error_Messages (Self : Godot.Engine.Engine) return Boolean;

   --  Make Extended, an Ada type derived from Engine, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Engine.Engine with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Engine;
