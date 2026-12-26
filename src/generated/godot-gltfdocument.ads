--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;
with Interfaces;
limited with Godot.GLTFDocumentExtension;
limited with Godot.GLTFObjectModelProperty;
limited with Godot.GLTFState;
limited with Godot.Node;

package Godot.GLTFDocument is

   type GLTFDocument is new Godot.Resource.Resource with null record;

   type RootNodeMode is
     (ROOT_NODE_MODE_SINGLE_ROOT,
      ROOT_NODE_MODE_KEEP_ROOT,
      ROOT_NODE_MODE_MULTI_ROOT);
   for RootNodeMode use
     (ROOT_NODE_MODE_SINGLE_ROOT => 0,
      ROOT_NODE_MODE_KEEP_ROOT => 1,
      ROOT_NODE_MODE_MULTI_ROOT => 2);
   for RootNodeMode'Size use 64;

   type TextureMapMode is
     (TEXTURE_MAP_MODE_DO_NOT_REMAP,
      TEXTURE_MAP_MODE_REMAP_TO_STANDARD_MATERIAL);
   for TextureMapMode use
     (TEXTURE_MAP_MODE_DO_NOT_REMAP => 0,
      TEXTURE_MAP_MODE_REMAP_TO_STANDARD_MATERIAL => 1);
   for TextureMapMode'Size use 64;

   type VisibilityMode is
     (VISIBILITY_MODE_INCLUDE_REQUIRED,
      VISIBILITY_MODE_INCLUDE_OPTIONAL,
      VISIBILITY_MODE_EXCLUDE);
   for VisibilityMode use
     (VISIBILITY_MODE_INCLUDE_REQUIRED => 0,
      VISIBILITY_MODE_INCLUDE_OPTIONAL => 1,
      VISIBILITY_MODE_EXCLUDE => 2);
   for VisibilityMode'Size use 64;

   type ImportFlags is new Interfaces.Unsigned_64;
   IMPORT_FLAG_GENERATE_TANGENT_ARRAYS        : constant ImportFlags := 8;
   IMPORT_FLAG_USE_NAMED_SKIN_BINDS           : constant ImportFlags := 16;
   IMPORT_FLAG_DISCARD_MESHES_AND_MATERIALS   : constant ImportFlags := 32;
   IMPORT_FLAG_FORCE_DISABLE_MESH_COMPRESSION : constant ImportFlags := 64;

   --  A new GLTFDocument, like GLTFDocument.new () in GDScript.
   function Create return GLTFDocument'Class;

   procedure Set_Image_Format (Self : Godot.GLTFDocument.GLTFDocument; Image_Format : Godot.GString);

   function Get_Image_Format (Self : Godot.GLTFDocument.GLTFDocument) return Godot.GString;

   procedure Set_Lossy_Quality (Self : Godot.GLTFDocument.GLTFDocument; Lossy_Quality : Float);

   function Get_Lossy_Quality (Self : Godot.GLTFDocument.GLTFDocument) return Float;

   procedure Set_Fallback_Image_Format
     (Self                  : Godot.GLTFDocument.GLTFDocument;
      Fallback_Image_Format : Godot.GString);

   function Get_Fallback_Image_Format (Self : Godot.GLTFDocument.GLTFDocument) return Godot.GString;

   procedure Set_Fallback_Image_Quality (Self : Godot.GLTFDocument.GLTFDocument; Fallback_Image_Quality : Float);

   function Get_Fallback_Image_Quality (Self : Godot.GLTFDocument.GLTFDocument) return Float;

   procedure Set_Root_Node_Mode
     (Self           : Godot.GLTFDocument.GLTFDocument;
      Root_Node_Mode : Godot.GLTFDocument.RootNodeMode);

   function Get_Root_Node_Mode (Self : Godot.GLTFDocument.GLTFDocument) return Godot.GLTFDocument.RootNodeMode;

   procedure Set_Texture_Map_Mode
     (Self             : Godot.GLTFDocument.GLTFDocument;
      Texture_Map_Mode : Godot.GLTFDocument.TextureMapMode);

   function Get_Texture_Map_Mode (Self : Godot.GLTFDocument.GLTFDocument) return Godot.GLTFDocument.TextureMapMode;

   procedure Set_Visibility_Mode
     (Self            : Godot.GLTFDocument.GLTFDocument;
      Visibility_Mode : Godot.GLTFDocument.VisibilityMode);

   function Get_Visibility_Mode (Self : Godot.GLTFDocument.GLTFDocument) return Godot.GLTFDocument.VisibilityMode;

   function Append_From_File
     (Self      : Godot.GLTFDocument.GLTFDocument;
      Path      : Godot.GString;
      State     : Godot.GLTFState.GLTFState'Class;
      Flags     : Interfaces.Unsigned_32 := 0;
      Base_Path : Godot.GString := "") return Godot.Global_Scope.Error;

   --  Append_From_File, raising Godot_Error unless the result is OK.
   procedure Append_From_File
     (Self      : Godot.GLTFDocument.GLTFDocument;
      Path      : Godot.GString;
      State     : Godot.GLTFState.GLTFState'Class;
      Flags     : Interfaces.Unsigned_32 := 0;
      Base_Path : Godot.GString := "");

   function Append_From_Buffer
     (Self      : Godot.GLTFDocument.GLTFDocument;
      Bytes     : Godot.PackedByteArray;
      Base_Path : Godot.GString;
      State     : Godot.GLTFState.GLTFState'Class;
      Flags     : Interfaces.Unsigned_32 := 0) return Godot.Global_Scope.Error;

   --  Append_From_Buffer, raising Godot_Error unless the result is OK.
   procedure Append_From_Buffer
     (Self      : Godot.GLTFDocument.GLTFDocument;
      Bytes     : Godot.PackedByteArray;
      Base_Path : Godot.GString;
      State     : Godot.GLTFState.GLTFState'Class;
      Flags     : Interfaces.Unsigned_32 := 0);

   function Append_From_Scene
     (Self       : Godot.GLTFDocument.GLTFDocument;
      Node_Value : Godot.Node.Node'Class;
      State      : Godot.GLTFState.GLTFState'Class;
      Flags      : Interfaces.Unsigned_32 := 0) return Godot.Global_Scope.Error;

   --  Append_From_Scene, raising Godot_Error unless the result is OK.
   procedure Append_From_Scene
     (Self       : Godot.GLTFDocument.GLTFDocument;
      Node_Value : Godot.Node.Node'Class;
      State      : Godot.GLTFState.GLTFState'Class;
      Flags      : Interfaces.Unsigned_32 := 0);

   function Generate_Scene
     (Self                    : Godot.GLTFDocument.GLTFDocument;
      State                   : Godot.GLTFState.GLTFState'Class;
      Bake_Fps                : Float := 30.0;
      Trimming                : Boolean := False;
      Remove_Immutable_Tracks : Boolean := True) return Godot.Node.Node'Class;

   function Generate_Buffer
     (Self  : Godot.GLTFDocument.GLTFDocument;
      State : Godot.GLTFState.GLTFState'Class) return Godot.PackedByteArray;

   function Write_To_Filesystem
     (Self  : Godot.GLTFDocument.GLTFDocument;
      State : Godot.GLTFState.GLTFState'Class;
      Path  : Godot.GString) return Godot.Global_Scope.Error;

   --  Write_To_Filesystem, raising Godot_Error unless the result is OK.
   procedure Write_To_Filesystem
     (Self  : Godot.GLTFDocument.GLTFDocument;
      State : Godot.GLTFState.GLTFState'Class;
      Path  : Godot.GString);

   function Import_Object_Model_Property
     (State        : Godot.GLTFState.GLTFState'Class;
      Json_Pointer : Godot.GString) return Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Class;

   function Export_Object_Model_Property
     (State           : Godot.GLTFState.GLTFState'Class;
      Node_Path       : Godot.NodePath;
      Godot_Node      : Godot.Node.Node'Class;
      Gltf_Node_Index : Integer) return Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Class;

   procedure Register_Gltf_Document_Extension
     (Extension      : Godot.GLTFDocumentExtension.GLTFDocumentExtension'Class;
      First_Priority : Boolean := False);

   procedure Unregister_Gltf_Document_Extension (Extension : Godot.GLTFDocumentExtension.GLTFDocumentExtension'Class);

   function Get_Supported_Gltf_Extensions return Godot.PackedStringArray;

   --  Make Extended, an Ada type derived from GLTFDocument, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFDocument.GLTFDocument with private;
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

      package Shared is new Godot.Classes (Extended, Name, "GLTFDocument", Runs_In_Editor, Notification);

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

end Godot.GLTFDocument;
