--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;
limited with Godot.AnimationPlayer;
limited with Godot.GLTFNode;
limited with Godot.Node;

package Godot.GLTFState is

   type GLTFState is new Godot.Resource.Resource with null record;

   HANDLE_BINARY_DISCARD_TEXTURES : constant := 0;
   HANDLE_BINARY_EXTRACT_TEXTURES : constant := 1;
   HANDLE_BINARY_EMBED_AS_BASISU : constant := 2;
   HANDLE_BINARY_EMBED_AS_UNCOMPRESSED : constant := 3;

   type HandleBinaryImageMode is
     (HANDLE_BINARY_IMAGE_MODE_DISCARD_TEXTURES,
      HANDLE_BINARY_IMAGE_MODE_EXTRACT_TEXTURES,
      HANDLE_BINARY_IMAGE_MODE_EMBED_AS_BASISU,
      HANDLE_BINARY_IMAGE_MODE_EMBED_AS_UNCOMPRESSED);
   for HandleBinaryImageMode use
     (HANDLE_BINARY_IMAGE_MODE_DISCARD_TEXTURES => 0,
      HANDLE_BINARY_IMAGE_MODE_EXTRACT_TEXTURES => 1,
      HANDLE_BINARY_IMAGE_MODE_EMBED_AS_BASISU => 2,
      HANDLE_BINARY_IMAGE_MODE_EMBED_AS_UNCOMPRESSED => 3);
   for HandleBinaryImageMode'Size use 64;

   --  A new GLTFState, like GLTFState.new () in GDScript.
   function Create return GLTFState'Class;

   procedure Add_Used_Extension
     (Self           : Godot.GLTFState.GLTFState;
      Extension_Name : Godot.GString;
      Required       : Boolean);

   function Append_Data_To_Buffers
     (Self          : Godot.GLTFState.GLTFState;
      Data          : Godot.PackedByteArray;
      Deduplication : Boolean) return Integer;

   function Append_Gltf_Node
     (Self              : Godot.GLTFState.GLTFState;
      Gltf_Node         : Godot.GLTFNode.GLTFNode'Class;
      Godot_Scene_Node  : Godot.Node.Node'Class;
      Parent_Node_Index : Integer) return Integer;

   function Get_Json (Self : Godot.GLTFState.GLTFState) return Godot.Dictionary;

   procedure Set_Json (Self : Godot.GLTFState.GLTFState; Json : Godot.Dictionary);

   function Get_Major_Version (Self : Godot.GLTFState.GLTFState) return Integer;

   procedure Set_Major_Version (Self : Godot.GLTFState.GLTFState; Major_Version : Integer);

   function Get_Minor_Version (Self : Godot.GLTFState.GLTFState) return Integer;

   procedure Set_Minor_Version (Self : Godot.GLTFState.GLTFState; Minor_Version : Integer);

   function Get_Copyright (Self : Godot.GLTFState.GLTFState) return Godot.GString;

   procedure Set_Copyright (Self : Godot.GLTFState.GLTFState; Copyright : Godot.GString);

   function Get_Glb_Data (Self : Godot.GLTFState.GLTFState) return Godot.PackedByteArray;

   procedure Set_Glb_Data (Self : Godot.GLTFState.GLTFState; Glb_Data : Godot.PackedByteArray);

   function Get_Use_Named_Skin_Binds (Self : Godot.GLTFState.GLTFState) return Boolean;

   procedure Set_Use_Named_Skin_Binds (Self : Godot.GLTFState.GLTFState; Use_Named_Skin_Binds : Boolean);

   --  Godot types: the result is Array[GLTFNode].
   function Get_Nodes (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Nodes is Array[GLTFNode].
   procedure Set_Nodes (Self : Godot.GLTFState.GLTFState; Nodes : Godot.GArray);

   --  Godot types: the result is Array[PackedByteArray].
   function Get_Buffers (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Buffers is Array[PackedByteArray].
   procedure Set_Buffers (Self : Godot.GLTFState.GLTFState; Buffers : Godot.GArray);

   --  Godot types: the result is Array[GLTFBufferView].
   function Get_Buffer_Views (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Buffer_Views is Array[GLTFBufferView].
   procedure Set_Buffer_Views (Self : Godot.GLTFState.GLTFState; Buffer_Views : Godot.GArray);

   --  Godot types: the result is Array[GLTFAccessor].
   function Get_Accessors (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Accessors is Array[GLTFAccessor].
   procedure Set_Accessors (Self : Godot.GLTFState.GLTFState; Accessors : Godot.GArray);

   --  Godot types: the result is Array[GLTFMesh].
   function Get_Meshes (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Meshes is Array[GLTFMesh].
   procedure Set_Meshes (Self : Godot.GLTFState.GLTFState; Meshes : Godot.GArray);

   function Get_Animation_Players_Count
     (Self              : Godot.GLTFState.GLTFState;
      Anim_Player_Index : Integer) return Integer;

   function Get_Animation_Player
     (Self              : Godot.GLTFState.GLTFState;
      Anim_Player_Index : Integer) return Godot.AnimationPlayer.AnimationPlayer'Class;

   --  Godot types: the result is Array[Material].
   function Get_Materials (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Materials is Array[Material].
   procedure Set_Materials (Self : Godot.GLTFState.GLTFState; Materials : Godot.GArray);

   function Get_Scene_Name (Self : Godot.GLTFState.GLTFState) return Godot.GString;

   procedure Set_Scene_Name (Self : Godot.GLTFState.GLTFState; Scene_Name : Godot.GString);

   function Get_Base_Path (Self : Godot.GLTFState.GLTFState) return Godot.GString;

   procedure Set_Base_Path (Self : Godot.GLTFState.GLTFState; Base_Path : Godot.GString);

   function Get_Filename (Self : Godot.GLTFState.GLTFState) return Godot.GString;

   procedure Set_Filename (Self : Godot.GLTFState.GLTFState; Filename : Godot.GString);

   function Get_Root_Nodes (Self : Godot.GLTFState.GLTFState) return Godot.PackedInt32Array;

   procedure Set_Root_Nodes (Self : Godot.GLTFState.GLTFState; Root_Nodes : Godot.PackedInt32Array);

   --  Godot types: the result is Array[GLTFTexture].
   function Get_Textures (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Textures is Array[GLTFTexture].
   procedure Set_Textures (Self : Godot.GLTFState.GLTFState; Textures : Godot.GArray);

   --  Godot types: the result is Array[GLTFTextureSampler].
   function Get_Texture_Samplers (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Texture_Samplers is Array[GLTFTextureSampler].
   procedure Set_Texture_Samplers (Self : Godot.GLTFState.GLTFState; Texture_Samplers : Godot.GArray);

   --  Godot types: the result is Array[Texture2D].
   function Get_Images (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Images is Array[Texture2D].
   procedure Set_Images (Self : Godot.GLTFState.GLTFState; Images : Godot.GArray);

   --  Godot types: the result is Array[GLTFSkin].
   function Get_Skins (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Skins is Array[GLTFSkin].
   procedure Set_Skins (Self : Godot.GLTFState.GLTFState; Skins : Godot.GArray);

   --  Godot types: the result is Array[GLTFCamera].
   function Get_Cameras (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Cameras is Array[GLTFCamera].
   procedure Set_Cameras (Self : Godot.GLTFState.GLTFState; Cameras : Godot.GArray);

   --  Godot types: the result is Array[GLTFLight].
   function Get_Lights (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Lights is Array[GLTFLight].
   procedure Set_Lights (Self : Godot.GLTFState.GLTFState; Lights : Godot.GArray);

   --  Godot types: the result is Array[String].
   function Get_Unique_Names (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Unique_Names is Array[String].
   procedure Set_Unique_Names (Self : Godot.GLTFState.GLTFState; Unique_Names : Godot.GArray);

   --  Godot types: the result is Array[String].
   function Get_Unique_Animation_Names (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Unique_Animation_Names is Array[String].
   procedure Set_Unique_Animation_Names (Self : Godot.GLTFState.GLTFState; Unique_Animation_Names : Godot.GArray);

   --  Godot types: the result is Array[GLTFSkeleton].
   function Get_Skeletons (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Skeletons is Array[GLTFSkeleton].
   procedure Set_Skeletons (Self : Godot.GLTFState.GLTFState; Skeletons : Godot.GArray);

   function Get_Create_Animations (Self : Godot.GLTFState.GLTFState) return Boolean;

   procedure Set_Create_Animations (Self : Godot.GLTFState.GLTFState; Create_Animations : Boolean);

   function Get_Import_As_Skeleton_Bones (Self : Godot.GLTFState.GLTFState) return Boolean;

   procedure Set_Import_As_Skeleton_Bones (Self : Godot.GLTFState.GLTFState; Import_As_Skeleton_Bones : Boolean);

   --  Godot types: the result is Array[GLTFAnimation].
   function Get_Animations (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Animations is Array[GLTFAnimation].
   procedure Set_Animations (Self : Godot.GLTFState.GLTFState; Animations : Godot.GArray);

   function Get_Scene_Node (Self : Godot.GLTFState.GLTFState; Gltf_Node_Index : Integer) return Godot.Node.Node'Class;

   function Get_Node_Index (Self : Godot.GLTFState.GLTFState; Scene_Node : Godot.Node.Node'Class) return Integer;

   function Get_Additional_Data
     (Self           : Godot.GLTFState.GLTFState;
      Extension_Name : Godot.StringName) return Godot.Variant;

   procedure Set_Additional_Data
     (Self            : Godot.GLTFState.GLTFState;
      Extension_Name  : Godot.StringName;
      Additional_Data : Godot.Variant);

   function Get_Handle_Binary_Image_Mode
     (Self : Godot.GLTFState.GLTFState) return Godot.GLTFState.HandleBinaryImageMode;

   procedure Set_Handle_Binary_Image_Mode
     (Self   : Godot.GLTFState.GLTFState;
      Method : Godot.GLTFState.HandleBinaryImageMode);

   procedure Set_Bake_Fps (Self : Godot.GLTFState.GLTFState; Value : Long_Float);

   function Get_Bake_Fps (Self : Godot.GLTFState.GLTFState) return Long_Float;

   function Get_Handle_Binary_Image (Self : Godot.GLTFState.GLTFState) return Integer;

   procedure Set_Handle_Binary_Image (Self : Godot.GLTFState.GLTFState; Method : Integer);

   --  Make Extended, an Ada type derived from GLTFState, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFState.GLTFState with private;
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
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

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

      --  Typed forms of Add_Property and Add_Method, for Ada values instead of Variants. A Value, Argument_N
      --  or Result_Type needs To_Variant and From_Variant, which default to the ones visible where you
      --  instantiate (Godot has them for Boolean, Long_Long_Integer, Long_Float, String, Wrapper'Class and
      --  the built-ins); Kind, Kind_N and Result_Kind are their Variant_Type. Instantiate at library level:
      --
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Typed_Property
      --       (Long_Float, TYPE_FLOAT, Speed, Set_Speed);
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, TYPE_FLOAT, Boolean, TYPE_BOOL, Jump);
      --     ...  after Register: Speed_Property.Add ("speed"); Jump_Method.Add ("jump", "height");
      --
      --  More arguments, defaults and static methods take the Variant forms.
      generic
         type Value (<>) is private;
         Kind : Godot.Variant_Type;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
      package Typed_Property is
         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);
      end Typed_Property;

      generic
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended) return Result_Type;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_0 is
         procedure Add (Method_Name : Standard.String);
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Function_2;

      generic
         with procedure Call (Self : in out Extended);
      package Procedure_0 is
         procedure Add (Method_Name : Standard.String);
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      package Procedure_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      package Procedure_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Procedure_2;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.GLTFState;
