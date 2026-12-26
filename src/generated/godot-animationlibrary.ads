--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Resource;
limited with Godot.Animation;

package Godot.AnimationLibrary is

   type AnimationLibrary is new Godot.Resource.Resource with null record;

   --  A new AnimationLibrary, like AnimationLibrary.new () in GDScript.
   function Create return AnimationLibrary'Class;

   function Add_Animation
     (Self            : Godot.AnimationLibrary.AnimationLibrary;
      Name            : Godot.StringName;
      Animation_Value : Godot.Animation.Animation'Class) return Godot.Global_Scope.Error;

   procedure Remove_Animation (Self : Godot.AnimationLibrary.AnimationLibrary; Name : Godot.StringName);

   procedure Rename_Animation
     (Self    : Godot.AnimationLibrary.AnimationLibrary;
      Name    : Godot.StringName;
      Newname : Godot.StringName);

   function Has_Animation (Self : Godot.AnimationLibrary.AnimationLibrary; Name : Godot.StringName) return Boolean;

   function Get_Animation
     (Self : Godot.AnimationLibrary.AnimationLibrary;
      Name : Godot.StringName) return Godot.Animation.Animation'Class;

   function Get_Animation_List (Self : Godot.AnimationLibrary.AnimationLibrary) return Godot.GArray;

   function Get_Animation_List_Size (Self : Godot.AnimationLibrary.AnimationLibrary) return Integer;

   --  Make Extended, an Ada type derived from AnimationLibrary, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationLibrary.AnimationLibrary with private;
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

end Godot.AnimationLibrary;
