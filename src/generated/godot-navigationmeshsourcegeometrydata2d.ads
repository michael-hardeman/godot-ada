--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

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

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.NavigationMeshSourceGeometryData2D;
