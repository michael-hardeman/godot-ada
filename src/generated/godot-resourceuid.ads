--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;

package Godot.ResourceUID is

   type ResourceUID is new Godot.Object.Object with null record;

   INVALID_ID : constant := -1;

   --  The engine's one instance of this class.
   function Singleton return ResourceUID;

   function Id_To_Text (Self : Godot.ResourceUID.ResourceUID; Id : Long_Long_Integer) return Godot.GString;

   function Text_To_Id (Self : Godot.ResourceUID.ResourceUID; Text_Id : Godot.GString) return Long_Long_Integer;

   function Create_Id (Self : Godot.ResourceUID.ResourceUID) return Long_Long_Integer;

   function Create_Id_For_Path (Self : Godot.ResourceUID.ResourceUID; Path : Godot.GString) return Long_Long_Integer;

   function Has_Id (Self : Godot.ResourceUID.ResourceUID; Id : Long_Long_Integer) return Boolean;

   procedure Add_Id
     (Self : Godot.ResourceUID.ResourceUID;
      Id   : Long_Long_Integer;
      Path : Godot.GString);

   procedure Set_Id
     (Self : Godot.ResourceUID.ResourceUID;
      Id   : Long_Long_Integer;
      Path : Godot.GString);

   function Get_Id_Path (Self : Godot.ResourceUID.ResourceUID; Id : Long_Long_Integer) return Godot.GString;

   procedure Remove_Id (Self : Godot.ResourceUID.ResourceUID; Id : Long_Long_Integer);

   function Uid_To_Path (Uid : Godot.GString) return Godot.GString;

   function Path_To_Uid (Path : Godot.GString) return Godot.GString;

   function Ensure_Path (Path_Or_Uid : Godot.GString) return Godot.GString;

   --  Make Extended, an Ada type derived from ResourceUID, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ResourceUID.ResourceUID with private;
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

end Godot.ResourceUID;
