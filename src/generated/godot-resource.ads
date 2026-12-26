--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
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

   --  Copy_From_Resource, raising Godot_Error unless the result is OK.
   procedure Copy_From_Resource (Self : Godot.Resource.Resource; Resource_Value : Godot.Resource.Resource'Class);

   --  Make Extended, an Ada type derived from Resource, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Resource.Resource with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

      package Shared is new Godot.Classes (Extended, Name, "Resource", Runs_In_Editor, Notification);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Resource;
