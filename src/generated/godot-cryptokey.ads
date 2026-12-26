--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Resource;

package Godot.CryptoKey is

   type CryptoKey is new Godot.Resource.Resource with null record;

   --  A new CryptoKey, like CryptoKey.new () in GDScript.
   function Create return CryptoKey'Class;

   function Save
     (Self        : Godot.CryptoKey.CryptoKey;
      Path        : Godot.GString;
      Public_Only : Boolean := False) return Godot.Global_Scope.Error;

   function Load
     (Self        : Godot.CryptoKey.CryptoKey;
      Path        : Godot.GString;
      Public_Only : Boolean := False) return Godot.Global_Scope.Error;

   function Is_Public_Only (Self : Godot.CryptoKey.CryptoKey) return Boolean;

   function Save_To_String (Self : Godot.CryptoKey.CryptoKey; Public_Only : Boolean := False) return Godot.GString;

   function Load_From_String
     (Self        : Godot.CryptoKey.CryptoKey;
      String_Key  : Godot.GString;
      Public_Only : Boolean := False) return Godot.Global_Scope.Error;

   --  Make Extended, an Ada type derived from CryptoKey, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CryptoKey.CryptoKey with private;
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

end Godot.CryptoKey;
