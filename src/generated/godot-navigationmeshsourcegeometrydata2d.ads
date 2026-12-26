--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;

package Godot.NavigationMeshSourceGeometryData2D is

   type NavigationMeshSourceGeometryData2D is new Godot.Resource.Resource with null record;

   --  A new NavigationMeshSourceGeometryData2D, like NavigationMeshSourceGeometryData2D.new () in GDScript.
   function Create return NavigationMeshSourceGeometryData2D'Class;

   procedure Clear (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D);

   function Has_Data
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Boolean;

   --  Godot types: Traversable_Outlines is Array[PackedVector2Array].
   procedure Set_Traversable_Outlines
     (Self                 : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Traversable_Outlines : Godot.GArray);

   --  Godot types: the result is Array[PackedVector2Array].
   function Get_Traversable_Outlines
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Godot.GArray;

   --  Godot types: Obstruction_Outlines is Array[PackedVector2Array].
   procedure Set_Obstruction_Outlines
     (Self                 : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Obstruction_Outlines : Godot.GArray);

   --  Godot types: the result is Array[PackedVector2Array].
   function Get_Obstruction_Outlines
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Godot.GArray;

   --  Godot types: Traversable_Outlines is Array[PackedVector2Array].
   procedure Append_Traversable_Outlines
     (Self                 : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Traversable_Outlines : Godot.GArray);

   --  Godot types: Obstruction_Outlines is Array[PackedVector2Array].
   procedure Append_Obstruction_Outlines
     (Self                 : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Obstruction_Outlines : Godot.GArray);

   procedure Add_Traversable_Outline
     (Self          : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Shape_Outline : Godot.PackedVector2Array);

   procedure Add_Obstruction_Outline
     (Self          : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Shape_Outline : Godot.PackedVector2Array);

   procedure Merge
     (Self           : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Other_Geometry : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D'Class);

   procedure Add_Projected_Obstruction
     (Self     : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Vertices : Godot.PackedVector2Array;
      Carve    : Boolean);

   procedure Clear_Projected_Obstructions
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D);

   procedure Set_Projected_Obstructions
     (Self                   : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D;
      Projected_Obstructions : Godot.GArray);

   function Get_Projected_Obstructions
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Godot.GArray;

   function Get_Bounds
     (Self : Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D) return Godot.Rect2;

   --  Make Extended, an Ada type derived from NavigationMeshSourceGeometryData2D, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level
   --  (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationMeshSourceGeometryData2D.NavigationMeshSourceGeometryData2D with private;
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

      package Shared is new Godot.Classes (Extended, Name, "NavigationMeshSourceGeometryData2D", Runs_In_Editor,
        Notification);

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

end Godot.NavigationMeshSourceGeometryData2D;
