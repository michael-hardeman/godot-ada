--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
limited with Godot.Node;

package Godot.Resource is

   type Resource is new Godot.RefCounted.RefCounted with null record;

   type DeepDuplicateMode is
     (DEEP_DUPLICATE_NONE,
      DEEP_DUPLICATE_INTERNAL,
      DEEP_DUPLICATE_ALL);
   for DeepDuplicateMode use
     (DEEP_DUPLICATE_NONE => 0,
      DEEP_DUPLICATE_INTERNAL => 1,
      DEEP_DUPLICATE_ALL => 2);
   for DeepDuplicateMode'Size use 64;

   --  A new Resource, like Resource.new () in GDScript.
   function Create return Resource'Class;

   procedure Set_Path (Self : Godot.Resource.Resource; Path : Godot.GString);

   procedure Take_Over_Path (Self : Godot.Resource.Resource; Path : Godot.GString);

   function Get_Path (Self : Godot.Resource.Resource) return Godot.GString;

   procedure Set_Path_Cache (Self : Godot.Resource.Resource; Path : Godot.GString);

   procedure Set_Name (Self : Godot.Resource.Resource; Name : Godot.GString);

   function Get_Name (Self : Godot.Resource.Resource) return Godot.GString;

   function Get_Rid (Self : Godot.Resource.Resource) return Godot.RID;

   procedure Set_Local_To_Scene (Self : Godot.Resource.Resource; Enable : Boolean);

   function Is_Local_To_Scene (Self : Godot.Resource.Resource) return Boolean;

   function Get_Local_Scene (Self : Godot.Resource.Resource) return Godot.Node.Node'Class;

   procedure Setup_Local_To_Scene (Self : Godot.Resource.Resource);

   procedure Reset_State (Self : Godot.Resource.Resource);

   procedure Set_Id_For_Path
     (Self : Godot.Resource.Resource;
      Path : Godot.GString;
      Id   : Godot.GString);

   function Get_Id_For_Path (Self : Godot.Resource.Resource; Path : Godot.GString) return Godot.GString;

   function Is_Built_In (Self : Godot.Resource.Resource) return Boolean;

   function Generate_Scene_Unique_Id return Godot.GString;

   procedure Set_Scene_Unique_Id (Self : Godot.Resource.Resource; Id : Godot.GString);

   function Get_Scene_Unique_Id (Self : Godot.Resource.Resource) return Godot.GString;

   procedure Emit_Changed (Self : Godot.Resource.Resource);

   function Duplicate (Self : Godot.Resource.Resource; Deep : Boolean := False) return Godot.Resource.Resource'Class;

   function Duplicate_Deep
     (Self                   : Godot.Resource.Resource;
      Deep_Subresources_Mode : Godot.Resource.DeepDuplicateMode := Godot.Resource.DEEP_DUPLICATE_INTERNAL)
     return Godot.Resource.Resource'Class;

   function Copy_From_Resource
     (Self           : Godot.Resource.Resource;
      Resource_Value : Godot.Resource.Resource'Class) return Godot.Global_Scope.Error;

   --  Make Extended, an Ada type derived from Resource, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Resource.Resource with private;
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

end Godot.Resource;
