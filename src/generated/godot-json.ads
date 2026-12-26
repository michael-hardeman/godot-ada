--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Resource;

package Godot.JSON is

   type JSON is new Godot.Resource.Resource with null record;

   --  A new JSON, like JSON.new () in GDScript.
   function Create return JSON'Class;

   function Stringify
     (Data           : Godot.Variant;
      Indent         : Godot.GString := +"";
      Sort_Keys      : Boolean := True;
      Full_Precision : Boolean := False) return Godot.GString;

   function Parse_String (Json_String : Godot.GString) return Godot.Variant;

   function Parse
     (Self      : Godot.JSON.JSON;
      Json_Text : Godot.GString;
      Keep_Text : Boolean := False) return Godot.Global_Scope.Error;

   function Get_Data (Self : Godot.JSON.JSON) return Godot.Variant;

   procedure Set_Data (Self : Godot.JSON.JSON; Data : Godot.Variant);

   function Get_Parsed_Text (Self : Godot.JSON.JSON) return Godot.GString;

   function Get_Error_Line (Self : Godot.JSON.JSON) return Integer;

   function Get_Error_Message (Self : Godot.JSON.JSON) return Godot.GString;

   function From_Native (Variant_Value : Godot.Variant; Full_Objects : Boolean := False) return Godot.Variant;

   function To_Native (Json : Godot.Variant; Allow_Objects : Boolean := False) return Godot.Variant;

   --  Make Extended, an Ada type derived from JSON, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.JSON.JSON with private;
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

end Godot.JSON;
