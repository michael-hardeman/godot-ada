with Godot.ClassDB;
with Godot.Object;

package body Smoke.Signals is

   use Godot;

   Live    : Integer := 0;
   Rename_Count : Natural := 0;

   overriding procedure Initialize (Item : in out Tracker) is
   begin
      Live := Live + 1;
   end Initialize;

   overriding procedure Adjust (Item : in out Tracker) is
   begin
      Live := Live + 1;
   end Adjust;

   overriding procedure Finalize (Item : in out Tracker) is
   begin
      Live := Live - 1;
   end Finalize;

   overriding procedure Call (Self : in out Adder; Arguments : Variant_Array; Result : in out Variant) is
      Sum : Long_Long_Integer := 0;
   begin
      for Item of Arguments loop
         Sum := Sum + To_Integer (Item);
      end loop;
      Self.Total.all := Self.Total.all + Sum;
      Result := To_Variant (Sum);
   end Call;

   procedure On_Hit (Self : in out Receiver; Arguments : Variant_Array) is
   begin
      Self.Received := Self.Received + To_Integer (Arguments (1));
   end On_Hit;

   procedure Renamed (Arguments : Variant_Array) is
   begin
      Rename_Count := Rename_Count + Arguments'Length + 1;
   end Renamed;

   procedure Register is
   begin
      Emitter_Class.Register;
      Emitter_Class.Add_Signal ("hit", [("amount", TYPE_INT)]);
      Receiver_Class.Register;
   end Register;

   function Make (Name : String) return Node.Node'Class is
     (Node.Node'Class (To_Object (ClassDB.Instantiate (+Name))));

   procedure Run is
      Total : aliased Long_Long_Integer := 0;
   begin
      Check (ClassDB.Class_Has_Signal ("AdaEmitter", "hit"), "AdaEmitter has its signal");

      declare
         Sum   : constant Callable := Callables.To_Callable (Adder'(Total => Total'Unchecked_Access, others => <>));
         Pair  : GArray;
      begin
         Check (Is_Valid (Sum) and then Is_Custom (Sum), "a handler makes a valid custom Callable");
         Push_Back (Pair, 2);
         Push_Back (Pair, 3);
         Check (To_Integer (Callv (Sum, Pair)) = 5, "Callv returns the handler's result");
         Check (Total = 5, "the handler ran:" & Total'Image);
         Check (To_Integer (Call (Sum, [4, 6])) = 10, "Call (vararg) returns the handler's result");
         Check (To_Integer (Call (Bind (Sum, [100]), [1])) = 101, "a bound argument reaches the handler");
         Total := 5;

         declare
            Source : constant Node.Node'Class := Make ("AdaEmitter");
            Target : constant Node.Node'Class := Make ("AdaReceiver");
            Hit    : constant Callable :=
              Receiver_Class.To_Callable (Receiver_Class.Get (Target).all, Smoke.Signals.On_Hit'Access);
         begin
            begin
               Source.Emit_Signal ("hit", [1]);  --  Godot says ERR_UNAVAILABLE: nobody has connected yet.
               Check (True, "emitting a signal nobody listens to is not an error");
            exception
               when Godot_Error =>
                  Check (False, "emitting a signal nobody listens to is not an error");
            end;
            begin
               Source.Emit_Signal ("no_such_signal");
               Check (False, "emitting a signal the class lacks raises Godot_Error");
            exception
               when Godot_Error =>
                  null;
            end;
            Source.Connect ("hit", Sum);
            Source.Connect ("hit", Hit);
            Source.Emit_Signal ("hit", [7]);
            Check (Total = 12, "the handler got the signal:" & Total'Image);
            Check (Receiver_Class.Get (Target).Received = 7,
                   "the method got the signal:" & Receiver_Class.Get (Target).Received'Image);

            Object.Free (Target);
            Check (not Source.Is_Connected ("hit", Hit), "freeing the receiver disconnects its method");
            Emit (To_Signal (Source, "hit"), [1]);
            Check (Total = 13, "the handler still gets the signal:" & Total'Image);

            Source.Connect ("property_list_changed", Callables.To_Callable (Renamed'Access));
            Source.Notify_Property_List_Changed;
            Check (Rename_Count = 1, "the engine signal reached the procedure:" & Rename_Count'Image);
            Object.Free (Source);
         end;
      end;
      Check (Live = 0, "Godot freed every handler copy; live copies:" & Live'Image);
   end Run;

end Smoke.Signals;
