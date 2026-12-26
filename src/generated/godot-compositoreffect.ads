--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.RenderData;

package Godot.CompositorEffect is

   type CompositorEffect is new Godot.Resource.Resource with null record;

   type EffectCallbackType is
     (EFFECT_CALLBACK_TYPE_PRE_OPAQUE,
      EFFECT_CALLBACK_TYPE_POST_OPAQUE,
      EFFECT_CALLBACK_TYPE_POST_SKY,
      EFFECT_CALLBACK_TYPE_PRE_TRANSPARENT,
      EFFECT_CALLBACK_TYPE_POST_TRANSPARENT,
      EFFECT_CALLBACK_TYPE_MAX);
   for EffectCallbackType use
     (EFFECT_CALLBACK_TYPE_PRE_OPAQUE => 0,
      EFFECT_CALLBACK_TYPE_POST_OPAQUE => 1,
      EFFECT_CALLBACK_TYPE_POST_SKY => 2,
      EFFECT_CALLBACK_TYPE_PRE_TRANSPARENT => 3,
      EFFECT_CALLBACK_TYPE_POST_TRANSPARENT => 4,
      EFFECT_CALLBACK_TYPE_MAX => 5);
   for EffectCallbackType'Size use 64;

   --  A new CompositorEffect, like CompositorEffect.new () in GDScript.
   function Create return CompositorEffect'Class;

   procedure Set_Enabled (Self : Godot.CompositorEffect.CompositorEffect; Enabled : Boolean);

   function Get_Enabled (Self : Godot.CompositorEffect.CompositorEffect) return Boolean;

   procedure Set_Effect_Callback_Type
     (Self                 : Godot.CompositorEffect.CompositorEffect;
      Effect_Callback_Type : Godot.CompositorEffect.EffectCallbackType);

   function Get_Effect_Callback_Type
     (Self : Godot.CompositorEffect.CompositorEffect) return Godot.CompositorEffect.EffectCallbackType;

   procedure Set_Access_Resolved_Color (Self : Godot.CompositorEffect.CompositorEffect; Enable : Boolean);

   function Get_Access_Resolved_Color (Self : Godot.CompositorEffect.CompositorEffect) return Boolean;

   procedure Set_Access_Resolved_Depth (Self : Godot.CompositorEffect.CompositorEffect; Enable : Boolean);

   function Get_Access_Resolved_Depth (Self : Godot.CompositorEffect.CompositorEffect) return Boolean;

   procedure Set_Needs_Motion_Vectors (Self : Godot.CompositorEffect.CompositorEffect; Enable : Boolean);

   function Get_Needs_Motion_Vectors (Self : Godot.CompositorEffect.CompositorEffect) return Boolean;

   procedure Set_Needs_Normal_Roughness (Self : Godot.CompositorEffect.CompositorEffect; Enable : Boolean);

   function Get_Needs_Normal_Roughness (Self : Godot.CompositorEffect.CompositorEffect) return Boolean;

   procedure Set_Needs_Separate_Specular (Self : Godot.CompositorEffect.CompositorEffect; Enable : Boolean);

   function Get_Needs_Separate_Specular (Self : Godot.CompositorEffect.CompositorEffect) return Boolean;

   --  Make Extended, an Ada type derived from CompositorEffect, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CompositorEffect.CompositorEffect with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Render_Callback :
        access procedure
          (Self                 : in out Extended;
           Effect_Callback_Type : Integer;
           Render_Data          : Godot.RenderData.RenderData'Class) := null;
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

end Godot.CompositorEffect;
