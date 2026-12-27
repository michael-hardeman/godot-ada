--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Material;
with Godot.Properties;
with Godot.Signals;
limited with Godot.Shader;
limited with Godot.Texture2D;

package Godot.PhysicalSkyMaterial is

   --  A material that defines a sky for a Sky resource by a set of physical properties.
   --
   --  The PhysicalSkyMaterial uses the Preetham analytic daylight model to draw a sky based on physical
   --  properties. This results in a substantially more realistic sky than the ProceduralSkyMaterial, but it is
   --  slightly slower and less flexible.
   --  The PhysicalSkyMaterial only supports one sun. The color, energy, and direction of the sun are taken from
   --  the first DirectionalLight3D in the scene tree.
   type PhysicalSkyMaterial is new Godot.Material.Material with null record;

   --  A new PhysicalSkyMaterial, like PhysicalSkyMaterial.new () in GDScript.
   function Create return PhysicalSkyMaterial'Class;

   --  Controls the strength of the Rayleigh scattering (https://en.wikipedia.org/wiki/Rayleigh_scattering).
   --  Rayleigh scattering results from light colliding with small particles. It is responsible for the blue
   --  color of the sky.
   procedure Set_Rayleigh_Coefficient (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Rayleigh : Float);

   --  Controls the strength of the Rayleigh scattering (https://en.wikipedia.org/wiki/Rayleigh_scattering).
   --  Rayleigh scattering results from light colliding with small particles. It is responsible for the blue
   --  color of the sky.
   function Get_Rayleigh_Coefficient (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Float;

   --  Controls the Color of the Rayleigh scattering (https://en.wikipedia.org/wiki/Rayleigh_scattering). While
   --  not physically accurate, this allows for the creation of alien-looking planets. For example, setting this
   --  to a red Color results in a Mars-looking atmosphere with a corresponding blue sunset.
   procedure Set_Rayleigh_Color (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Color_Value : Godot.Color);

   --  Controls the Color of the Rayleigh scattering (https://en.wikipedia.org/wiki/Rayleigh_scattering). While
   --  not physically accurate, this allows for the creation of alien-looking planets. For example, setting this
   --  to a red Color results in a Mars-looking atmosphere with a corresponding blue sunset.
   function Get_Rayleigh_Color (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Godot.Color;

   --  Controls the strength of Mie scattering (https://en.wikipedia.org/wiki/Mie_scattering) for the sky. Mie
   --  scattering results from light colliding with larger particles (like water). On earth, Mie scattering
   --  results in a whitish color around the sun and horizon.
   procedure Set_Mie_Coefficient (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Mie : Float);

   --  Controls the strength of Mie scattering (https://en.wikipedia.org/wiki/Mie_scattering) for the sky. Mie
   --  scattering results from light colliding with larger particles (like water). On earth, Mie scattering
   --  results in a whitish color around the sun and horizon.
   function Get_Mie_Coefficient (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Float;

   --  Controls the direction of the Mie scattering (https://en.wikipedia.org/wiki/Mie_scattering). A value of 1
   --  means that when light hits a particle it's passing through straight forward. A value of -1 means that all
   --  light is scatter backwards.
   procedure Set_Mie_Eccentricity (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Eccentricity : Float);

   --  Controls the direction of the Mie scattering (https://en.wikipedia.org/wiki/Mie_scattering). A value of 1
   --  means that when light hits a particle it's passing through straight forward. A value of -1 means that all
   --  light is scatter backwards.
   function Get_Mie_Eccentricity (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Float;

   --  Controls the Color of the Mie scattering (https://en.wikipedia.org/wiki/Mie_scattering) effect. While not
   --  physically accurate, this allows for the creation of alien-looking planets.
   procedure Set_Mie_Color (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Color_Value : Godot.Color);

   --  Controls the Color of the Mie scattering (https://en.wikipedia.org/wiki/Mie_scattering) effect. While not
   --  physically accurate, this allows for the creation of alien-looking planets.
   function Get_Mie_Color (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Godot.Color;

   --  Sets the thickness of the atmosphere. High turbidity creates a foggy-looking atmosphere, while a low
   --  turbidity results in a clearer atmosphere.
   procedure Set_Turbidity (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Turbidity : Float);

   --  Sets the thickness of the atmosphere. High turbidity creates a foggy-looking atmosphere, while a low
   --  turbidity results in a clearer atmosphere.
   function Get_Turbidity (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Float;

   --  Sets the size of the sun disk. Default value is based on Sol's perceived size from Earth.
   procedure Set_Sun_Disk_Scale (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Scale : Float);

   --  Sets the size of the sun disk. Default value is based on Sol's perceived size from Earth.
   function Get_Sun_Disk_Scale (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Float;

   --  Modulates the Color on the bottom half of the sky to represent the ground.
   procedure Set_Ground_Color (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Color_Value : Godot.Color);

   --  Modulates the Color on the bottom half of the sky to represent the ground.
   function Get_Ground_Color (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Godot.Color;

   --  The sky's overall brightness multiplier. Higher values result in a brighter sky.
   procedure Set_Energy_Multiplier (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Multiplier : Float);

   --  The sky's overall brightness multiplier. Higher values result in a brighter sky.
   function Get_Energy_Multiplier (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Float;

   --  If true, enables debanding. Debanding adds a small amount of noise which helps reduce banding that appears
   --  from the smooth changes in color in the sky.
   procedure Set_Use_Debanding (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial; Use_Debanding : Boolean);

   --  If true, enables debanding. Debanding adds a small amount of noise which helps reduce banding that appears
   --  from the smooth changes in color in the sky.
   function Get_Use_Debanding (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Boolean;

   --  Texture2D for the night sky. This is added to the sky, so if it is bright enough, it may be visible during
   --  the day.
   procedure Set_Night_Sky
     (Self      : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial;
      Night_Sky : Godot.Texture2D.Texture2D'Class);

   --  Texture2D for the night sky. This is added to the sky, so if it is bright enough, it may be visible during
   --  the day.
   function Get_Night_Sky
     (Self : Godot.PhysicalSkyMaterial.PhysicalSkyMaterial) return Godot.Texture2D.Texture2D'Class;

   --  Make Extended, an Ada type derived from PhysicalSkyMaterial, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicalSkyMaterial.PhysicalSkyMaterial with private;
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
      --  Only exposed for the purpose of overriding. You cannot call this function directly. Used internally
      --  by various editor tools. Used to access the RID of the Material's Shader. (Godot's _get_shader_rid;
      --  in full: Godot.Material.Extension)
      Get_Shader_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Only exposed for the purpose of overriding. You cannot call this function directly. Used internally
      --  by various editor tools. (Godot's _get_shader_mode; in full: Godot.Material.Extension)
      Get_Shader_Mode :
        access function
          (Self : in out Extended)
          return Godot.Shader.Mode := null;
      --  Only exposed for the purpose of overriding. You cannot call this function directly. Used internally
      --  to determine if next_pass should be shown in the editor or not. (Godot's _can_do_next_pass; in full:
      --  Godot.Material.Extension)
      Can_Do_Next_Pass :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Only exposed for the purpose of overriding. You cannot call this function directly. Used internally
      --  to determine if render_priority should be shown in the editor or not. (Godot's
      --  _can_use_render_priority; in full: Godot.Material.Extension)
      Can_Use_Render_Priority :
        access function
          (Self : in out Extended)
          return Boolean := null;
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
        (Extended, Name, "PhysicalSkyMaterial", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.PhysicalSkyMaterial;
