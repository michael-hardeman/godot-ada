--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.TileSetSource;
limited with Godot.PackedScene;

package Godot.TileSetScenesCollectionSource is

   --  Exposes a set of scenes as tiles for a TileSet resource.
   --
   --  When placed on a TileMapLayer, tiles from TileSetScenesCollectionSource will automatically instantiate an
   --  associated scene at the cell's position in the TileMapLayer.
   --  Scenes are instantiated as children of the TileMapLayer after it enters the tree, at the end of the frame
   --  (their creation is deferred). If you add/remove a scene tile in the TileMapLayer that is already inside
   --  the tree, the TileMapLayer will automatically instantiate/free the scene accordingly.
   --  Note: Scene tiles all occupy one tile slot and instead use alternate tile ID to identify scene index.
   --  TileSetSource.Get_Tiles_Count will always return 1. Use Get_Scene_Tiles_Count to get a number of scenes in
   --  a TileSetScenesCollectionSource.
   --  Use this code if you want to find the scene path at a given tile in TileMapLayer:
   --
   --    var source_id = tile_map_layer.get_cell_source_id(Vector2i(x, y))
   --    if source_id > -1:
   --        var scene_source = tile_map_layer.tile_set.get_source(source_id)
   --        if scene_source is TileSetScenesCollectionSource:
   --            var alt_id = tile_map_layer.get_cell_alternative_tile(Vector2i(x, y))
   --            # The assigned PackedScene.
   --            var scene = scene_source.get_scene_tile_scene(alt_id)
   type TileSetScenesCollectionSource is new Godot.TileSetSource.TileSetSource with null record;

   --  A new TileSetScenesCollectionSource, like TileSetScenesCollectionSource.new () in GDScript.
   function Create return TileSetScenesCollectionSource'Class;

   --  Returns the number or scene tiles this TileSet source has.
   function Get_Scene_Tiles_Count
     (Self : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource) return Integer;

   --  Returns the scene tile ID of the scene tile at Index.
   function Get_Scene_Tile_Id
     (Self  : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Index : Integer) return Integer;

   --  Returns whether this TileSet source has a scene tile with Id.
   function Has_Scene_Tile_Id
     (Self : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id   : Integer) return Boolean;

   --  Creates a scene-based tile out of the given scene.
   --  Returns a newly generated unique ID.
   function Create_Scene_Tile
     (Self         : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Packed_Scene : Godot.PackedScene.PackedScene'Class;
      Id_Override  : Integer := -1) return Integer;

   --  Changes a scene tile's ID from Id to New_Id. This will fail if there is already a tile with an ID equal to
   --  New_Id.
   procedure Set_Scene_Tile_Id
     (Self   : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id     : Integer;
      New_Id : Integer);

   --  Assigns a PackedScene resource to the scene tile with Id. This will fail if the scene does not extend
   --  CanvasItem, as positioning properties are needed to place the scene on the TileMapLayer.
   procedure Set_Scene_Tile_Scene
     (Self         : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id           : Integer;
      Packed_Scene : Godot.PackedScene.PackedScene'Class);

   --  Returns the PackedScene resource of scene tile with Id.
   function Get_Scene_Tile_Scene
     (Self : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id   : Integer) return Godot.PackedScene.PackedScene'Class;

   --  Sets whether or not the scene tile with Id should display a placeholder in the editor. This might be
   --  useful for scenes that are not visible.
   procedure Set_Scene_Tile_Display_Placeholder
     (Self                : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id                  : Integer;
      Display_Placeholder : Boolean);

   --  Returns whether the scene tile with Id displays a placeholder in the editor.
   function Get_Scene_Tile_Display_Placeholder
     (Self : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id   : Integer) return Boolean;

   --  Remove the scene tile with Id.
   procedure Remove_Scene_Tile
     (Self : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id   : Integer);

   --  Returns the scene ID a following call to Create_Scene_Tile would return.
   function Get_Next_Scene_Tile_Id
     (Self : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource) return Integer;

   --  Make Extended, an Ada type derived from TileSetScenesCollectionSource, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "TileSetScenesCollectionSource", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon,
          Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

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
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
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
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.TileSetScenesCollectionSource;
