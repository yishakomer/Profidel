unit KeyBoardLayout;
 // this unit helps implement different keyboard layouts, if needed
 // and translates all key strokes into a global character encoding
 // format, the program uses to support different fonts
interface
 uses
  KeyConstants,windows;
 function GetCharKeyCode(var KbLayout:TKeyBoardMode;KeyCode:LongInt;IsNewkey:Boolean):Longint;
 function IsKeyVowel:Boolean;
 function IsOtherChar:Boolean;
 function IsVowelKey(var KeyCode:LongInt):Boolean;
 function GetMainKey:Longint;
 function IsMainKeyDead:Boolean;
implementation
 VAR
  IsVowel,LastVowel,Dirty,IsDeadMainKey:Boolean;
  OtherChar,NewKey,Jump:Boolean;
  CapsKeyOn,ShiftDown,NumPad,AltDn,ctrlDn:Boolean;
  Mod1,Mod2:TModifier; //modifier keys for typewritter layout
  MainKey:Longint;//for typewritter layout only

  function GetMainKey:Longint;
  begin
    Result:=Mainkey;
  end;
  function IsMainKeyDead:Boolean;
  begin
        Result:=IsDeadMainKey;
  end;
 FUNCTION IsKeyVowel:Boolean;
 begin
   result:=IsVowel;
 end;
  function IsVowelKey(var Keycode:LongInt):Boolean;
   var
      tempcapsKeyON,TempShiftDown:Boolean;
  begin

   // tempcapsKeyON:=false;
   // TempShiftDown:=false;
    tempcapsKeyON:=((GetkeyState(VK_CAPITAL)and $00FF)=1);
    TempShiftDown:=((GetkeyState(VK_SHIFT)and $FF00)=$FF00);
     case keycode of
      //VOWEL USED FOR EXTENSION
      VK_SA,VK_CA,VK_SE,VK_CE,VK_SI,
      VK_CI,VK_SO,VK_CO,VK_SY,VK_SU,VK_CU:Result:=true;
      VK_CY:
      // this key is used as consonant besides vowel
          if (((tempcapskeyon=FALSE) and (TempShiftDown=false)) OR ((tempcapskeyon=true) and (TempShiftDown=true))) then begin
            result:=true ;
            end
          else begin
            result:=false;
          end;
      else Result:=false;
      end;

  end;
 FUNCTION TypeWritterModifier(keyCode:LongInt):Boolean;
  begin
    case keycode of
    61,91,93,39,47,43,123,125,34,62,63:Result:=true;
    46:begin
             NumPad:=false;
             NumPad:=((Getkeystate(VK_DECIMAL)and $FF00)=$FF00);
             If (NumPad) then begin
               Result:=false;
             end else begin
               Result:=true;
             end;
          end;

    else Result:=False
    end;
   end;
 function ProcessProfidel(KeyCode:Longint):LongInt;
  begin
    LastVowel:=IsVowel;
    IsVowel:=False;
   // result:=5;
   OtherChar:=false;
    //messagebox(0,pchar(keycode),'get it',0);
    case keycode of
      //VOWEL USED FOR EXTENSION
      VK_SA:
       begin
         if capskeyon then begin
           IsVowel:=TRUE;
           RESULT:=ELEVENTH;
          end
          else begin
            IsVowel:=TRUE;
            RESULT:=RABE;
         end;
       end;
       VK_CA:
       begin
       if capskeyon then begin
          IsVowel:=TRUE;
          RESULT:=RABE;
        end
        else begin
           IsVowel:=TRUE;
           RESULT:=ELEVENTH;
         end;
         end;
      VK_SE:
       begin
        if capskeyon then begin
          IsVowel:=TRUE;
          RESULT:=TWELFTH;
        end
        else begin
          IsVowel:=TRUE;
          RESULT:=SADES;
        end;
       end;
      VK_CE:
       begin
        if capskeyon then begin
          IsVowel:=TRUE;
          RESULT:=SADES;
        end
        else begin
         IsVowel:=TRUE;
         RESULT:=TWELFTH;
        end;

       end;
      VK_SI:
       begin
        if capskeyon then begin
           IsVowel:=TRUE;
           RESULT:=NINTH;
        end
        else begin
          IsVowel:=TRUE;
          RESULT:=SALES;
        end;
       end;
      VK_CI:
       begin
         if capskeyon then begin
          IsVowel:=TRUE;
          RESULT:=SALES;
        end
        else begin
             IsVowel:=TRUE;
             RESULT:=NINTH;
        end;

       end;
      VK_SO:
       begin
         if capskeyon then begin
           IsVowel:=TRUE;
            RESULT:=EIGTH;
         end
         else begin
           IsVowel:=TRUE;
           RESULT:=SABATH;
         end;
       end;
      VK_CO:
       begin
         if capskeyon then begin
           IsVowel:=TRUE;
           RESULT:=SABATH;
         end
         else begin

            IsVowel:=TRUE;
            RESULT:=EIGTH;
         end;

       end;
      VK_SY:
       begin

        if capskeyon then begin
           IsVowel:=false;
           Result:=YE;
        END
        else begin
           IsVowel:=TRUE;
           RESULT:=HAMES;
        end;
       end;
      VK_SU:
       begin
         if capskeyon then begin
           IsVowel:=TRUE;
           RESULT:=TENTH;
         end
         else begin
           IsVowel:=TRUE;
           RESULT:=KAEB;
         end;
       end;
      VK_CU:
       begin
         if capskeyon then begin
           IsVowel:=TRUE;
           RESULT:=KAEB;
         end
         else begin
             IsVowel:=TRUE;
             RESULT:=TENTH;
         end;
       end;
       // CONSONANTS AND OTHER CHARACTERS
      VK_SH:begin
        if capskeyOn and shiftDown then begin
          Result:=keyconstants.HA3;
         end
        else begin
          Result:=HA1;
        end;  
       end;
      VK_SL:Result:=LE;
      VK_CH: begin
        if capskeyOn then begin
           result:=keyconstants.HE;
        end
        else begin
           Result:=HA2;
        end;

       end;
      VK_SM:Result:=ME;
      VK_CS:begin
         if CapsKeyOn then begin
             Result:=SHE;
         end
         else begin
             Result:=SE1;
         end;
        end;
      VK_SR:Result:=RE;
      VK_SS:Result:=SE2;
      VK_SQ:Result:=QE;
      VK_CQ:Result:=KWA;
      VK_SB:Result:=BE;
      VK_SV:Result:=VE;
      VK_CG:Result:=GUA;
      VK_ST:begin
         if capskeyon and ShiftDown then begin
            Result:=TEA1;
         end
         else begin
            Result:=TE;
         end;
        end;
      VK_SC:Result:=CHE;
     // VK_SH:
    //     Result:=HA3;   //DOUBLE MAP FIND OTHER KEY FOR IT!!!!  KING HA
      VK_SN:Result:=NE;
      VK_CN:Result:=GNEE;
      VK_SX: Result:=AA1;
      VK_SK:Result:=KE;
   //   VK_CD:          //IMPROPER MAP FIND OTHER KEY FOR IT!!!!
     //    Result:=HE;
      VK_SW:Result:=WE;
      VK_CX:Result:=AA2;
      VK_SZ:Result:=ZE;
      VK_CJ:Result:=JE;
      VK_CY: begin
        if capskeyon then begin
           IsVowel:=TRUE;
           RESULT:=HAMES;
        END
        else begin
           IsVowel:=false;
           Result:=YE;
         end;
       end;
      VK_SD:Result:=DE;
      VK_CP:Result:=PPE;
      VK_SJ:Result:=GHE;
      VK_SG:Result:=GE;
      //VK_SG:
        // Result:=65;  HWAAA
    //  VK_CM:Result:=TEE;
      VK_CC:Result:=CHEE;
      VK_CT:begin
       if capsKeyOn then begin
           Result:=TEA2;
        end
       else begin
          Result:=TEE;
         end;
        end;
    //  VK_CZ:Result:=GHE;
      VK_SF:Result:=FE;
      VK_SP:Result:=P;
      //control characters
      VK_BACKSPACE:Result:=CTRL_BACKSPACE;
      VK_SPACE:Result:=CTRL_SPACE;
      VK_ENTER:Result:=CTRL_ENTER;
      VK_TAB:result:=ctrl_tab;
      // numbers
      VK_0:Begin

         if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
        else if (capsKeyOn)and(NumPad) then begin
           Result:=0;
        end
        else if (NumPad) then begin
           Result:=0;
        end
        else begin
         Result:=NUM_ZERO;
         end;
       end;
      VK_1:Begin
        NumPad:=((Getkeystate(VK_NUMPAD1)and $FF00)=$FF00);
        if (capskeyon) and (NumPad=false) then begin
           Result:=NUM_ETH_HUNDRED;
        end
        else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_TEN;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_ONE;
        end
        else begin
          Result:=NUM_ONE;
         end;
       end;


      VK_2: BEGIN
            NumPad:=((Getkeystate(VK_NUMPAD2)and $FF00)=$FF00);
        if (capskeyon) and (NumPad=false) then begin
           Result:=NUM_ETH_THOUSAND;
        end
        else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_TWENTY;
        end
       else if (NumPad) then begin
           Result:=NUM_ETH_TWO;
        end
        else begin
          Result:=NUM_TWO;
         end;
       end;

      VK_3:BEGIN
        NumPad:=((Getkeystate(VK_NUMPAD3)and $FF00)=$FF00);
        if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
         else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_THIRTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_THREE;
        end
        else begin
          Result:=NUM_THREE;
         end;
       end;

      VK_4:Begin
       NumPad:=((Getkeystate(VK_NUMPAD4)and $FF00)=$FF00);
       if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
        else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_FOURTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_FOUR;
        end
        else begin
          Result:=NUM_FOUR;
         end;
       end;
      VK_5:Begin
        NumPad:=((Getkeystate(VK_NUMPAD5)and $FF00)=$FF00);
        if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
         else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_FIFTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_FIVE;
        end
        else begin
          Result:=NUM_FIVE;
         end;
       end;
      VK_6:Begin
      NumPad:=((Getkeystate(VK_NUMPAD6)and $FF00)=$FF00);
      if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
         else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_SIXTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_SIX;
        end
        else begin
         Result:=NUM_SIX;
         end;
       end;
      VK_7:Begin
       NumPad:=((Getkeystate(VK_NUMPAD7)and $FF00)=$FF00);
       if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
         else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_SEVENTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_SEVEN;
        end
        else begin
          Result:=NUM_SEVEN;
         end;
       end;
      VK_8:Begin
      NumPad:=((Getkeystate(VK_NUMPAD8)and $FF00)=$FF00);
       if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
         else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_EIGHTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_EIGHT;
        end
        else begin
          Result:=NUM_EIGHT;
         end;
       end;
      VK_9:Begin
        NumPad:=((Getkeystate(VK_NUMPAD9)and $FF00)=$FF00);
        if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
        else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_NINTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_NINE;
        end
        else begin
          Result:=NUM_NINE;
         end;
       end;
         // Other keys
      VK_33:begin
         if CapsKeyOn then begin
           Result:=EXCLAMATION_ETH;
         end
         else begin
           Result:=EXCLAMATION;
         end

       end;
      VK_34:Result:=DOUBLE_QUOTE;
      VK_35:Result:=SHARP;   // VK_35:Result:=SLASH;//SHARP;
      VK_36:Result:=DOLLAR;    //SEMI_COLON_ETH;//DOLLAR;
      VK_37:Result:=PERCENT;
      VK_38:Result:=AMPERSAND;
      VK_39:Result:=SINGLE_QUOTE;
      VK_40:Result:=BRACE_LEFT;
      VK_41:Result:=BRACE_RIGHT;
      VK_42:Result:=STAR;
      VK_43:Result:=PLUS;
      VK_44: begin
        //Altdn:=((Getkeystate(VK_MENU)and $FF00)=$FF00);
               if CapsKeyOn or ctrldn then begin
                  Result:=COMMA;
                end else begin
                  Result:=COMMA_ETH;
                end

            end;
      VK_45: begin
           //  Altdn:=((Getkeystate(VK_MENU)and $FF00)=$FF00);
             NumPad:=((Getkeystate(VK_NUMPAD9)and $FF00)=$FF00);
                if (CapsKeyOn) or (NumPad) then begin
                  Result:=DASH;
                end else  begin
                  Result:=DASH_ETH;
                end
             end;     
      VK_46: begin
             NumPad:=false;
             NumPad:=((Getkeystate(VK_DECIMAL)and $FF00)=$FF00);
           //  Altdn:=((Getkeystate(VK_MENU)and $FF00)=$FF00);
             If (NumPad) or (CapsKeyOn) then begin
               Result:=FULL_STOP;
             end else begin
               Result:=FULL_STOP_ETH;
             end
             end;
      VK_47:Result:=SLASH;
      VK_58:begin
            // Altdn:=((Getkeystate(VK_MENU)and $FF00)=$FF00);
                if CapsKeyOn then begin
                   Result:=COLON;
                end else begin
                    Result:=COLON_ETH;
                end
            end;        
      VK_59: begin
            // Altdn:=((Getkeystate(VK_MENU)and $FF00)=$FF00);
                if CapsKeyOn then begin
                   Result:=SEMI_COLON;
                end else begin
                  Result:=SEMI_COLON_ETH;
                end
              end;    
      60:Result:=LESS_THAN;
      61:Result:=EQUAL;
      62:Result:=GREATER_THAN;
      63: begin
           //  Altdn:=((Getkeystate(VK_MENU)and $FF00)=$FF00);
                if CapsKeyOn then begin
                   Result:=QUESTION_MARK;
                end else begin
                  Result:=QUESTION_MARK_ETH;
                end
          end;         
      64:Result:=SBL_AT;  //COMMA_ETH;//SBL_AT;
     VK_91:Result:=BRACKET_LEFT;
      VK_92:Result:=BACK_SLASH;
     VK_93:Result:=BRACKET_RIGHT;
      VK_94:Result:=CAP;
      VK_95:Result:=UNDER_SCORE;
      VK_96:Result:=DIAGONAL_QUOTE;
      123: begin
            // Altdn:=((Getkeystate(VK_MENU)and $FF00)=$FF00);
                if CapsKeyOn then begin
                   Result:=CURLY_BRACKET_LEFT;
                end else begin
                  Result:=PARAGRAPH_SEPARATOR_ETH;
                end
           end;
      124:begin
             //Altdn:=((Getkeystate(VK_MENU)and $FF00)=$FF00);
                if CapsKeyOn then begin
                   Result:=BAR;
                end else begin
                  Result:=WORD_SEPARATOR_ETH;
                end
          end;          
      125:Result:=CURLY_BRACKET_RIGHT;
      126:Result:=TILDE;
      else
        begin
        if (keycode<32) and (KeyCode<>8) then  begin
         Result:=VK_CTRL;
         end
         else begin
        result:=UNKNOWN_KEY;
        OtherChar:=true;
        end;
       end
     end;
   // if (LastVowel=true)and(isVowel=true) then Result:= UNKNOWN_KEY;
  end;
  //******************************** ETHIOPIAN KEYBOARD STANDARD***********
 Function ProcessEtStandard(KeyCode:Longint):LongInt;
  begin
    LastVowel:=IsVowel;
    IsVowel:=False;
   // result:=5;
    OtherChar:=false;
    MainKey:=0;
    IsDeadMainKey:=false;
    case keycode of
      //VOWEL USED FOR EXTENSION
      VK_SA:
       begin
         if capskeyon then begin
           IsVowel:=TRUE;
           RESULT:=ELEVENTH;
          end
          else begin
            IsVowel:=TRUE;
            RESULT:=RABE;
         end;
       end;
       VK_CA:
       begin
       if capskeyon then begin
          IsVowel:=TRUE;
          RESULT:=RABE;
        end
        else begin
           IsVowel:=TRUE;
           RESULT:=ELEVENTH;
         end;
         end;
      VK_SE:
       begin
        if capskeyon then begin
          IsVowel:=TRUE;
          RESULT:=TWELFTH;
        end
        else begin
          IsVowel:=TRUE;
          RESULT:=HAMES;
        end;
       end;
      VK_CE:
       begin
        if capskeyon then begin
          IsVowel:=TRUE;
          RESULT:=HAMES;
        end
        else begin
         IsVowel:=TRUE;
         RESULT:=TWELFTH;
        end;

       end;
      VK_SI:
       begin
        if capskeyon then begin
           IsVowel:=TRUE;
           RESULT:=NINTH;
        end
        else begin
          IsVowel:=TRUE;
          RESULT:=SALES;
        end;
       end;
      VK_CI:
       begin
         if capskeyon then begin
          IsVowel:=TRUE;
          RESULT:=SALES;
        end
        else begin
             IsVowel:=TRUE;
             RESULT:=NINTH;
        end;

       end;
      VK_SO:
       begin
         if capskeyon then begin
           IsVowel:=TRUE;
            RESULT:=EIGTH;
         end
         else begin
           IsVowel:=TRUE;
           RESULT:=SABATH;
         end;
       end;
      VK_CO:
       begin
         if capskeyon then begin
           IsVowel:=TRUE;
           RESULT:=SABATH;
         end
         else begin

            IsVowel:=TRUE;
            RESULT:=EIGTH;
         end;

       end;
      VK_SY: Result:=YE;

      VK_SU:
       begin
         if capskeyon then begin
           IsVowel:=TRUE;
           RESULT:=TENTH;
         end
         else begin
           IsVowel:=TRUE;
           RESULT:=KAEB;
         end;
       end;
      VK_CU:
       begin
         if capskeyon then begin
           IsVowel:=TRUE;
           RESULT:=KAEB;
         end
         else begin
             IsVowel:=TRUE;
             RESULT:=TENTH;
         end;
       end;
       // CONSONANTS AND OTHER CHARACTERS
      VK_SH:begin
        if  shiftDown then begin
          Result:=keyconstants.HA2;
         end
        else begin
          Result:=HA1;
        end;
       end;
      VK_SL:Result:=LE;
      VK_CH: begin
        if shiftDown then begin
           result:=keyconstants.HA2;
        end
        else begin
           Result:=HA1;
        end;

       end;
      VK_SM:Result:=ME;
      VK_CS:begin
         if ShiftDown then begin
             Result:=SE1;
         end
         else begin
             Result:=SE2;
         end;
        end;
      VK_SR:Result:=RE;
      VK_SS:begin
         if ShiftDown then begin
             Result:=SE1;
         end
         else begin
             Result:=SE2;
         end;
      end;
      VK_SQ:begin
         if ShiftDown then begin
             Result:=KWA;
         end
         else begin
             Result:=QE;
         end;
      end;
      VK_CQ:begin
         if ShiftDown then begin
             Result:=KWA;
         end
         else begin
             Result:=QE;
         end;
      end;
      VK_SB:Result:=BE;
      VK_SV: begin
         if ShiftDown then begin
             Result:=VE;
         end
         else begin
             Result:=SHE;
         end;

      end;
      VK_CV: begin
         if ShiftDown then begin
             Result:=VE;
         end
         else begin
             Result:=SHE;
         end;
      end;
      VK_CG:  begin
         if ShiftDown then begin
             Result:=GUA;
         end
         else begin
             Result:=GE;
         end;
      end;
      VK_ST:begin
         if ShiftDown then begin
            Result:=TEE;
         end
         else begin
            Result:=TE;
         end;
        end;
      VK_SC:  begin
         if ShiftDown then begin
            Result:=CHE;
         end
         else begin
            IsDeadMainKey:=true;
           OtherChar:=true;
            MainKey:=ETHIOPIA_STANDARD_MODIFIER_C_COMMA;
            Result:=0;
         end;
        end;
     // VK_SH:
    //     Result:=HA3;   //DOUBLE MAP FIND OTHER KEY FOR IT!!!!  KING HA
      VK_SN:begin
         if ShiftDown then begin
            Result:=GNEE;
         end
         else begin
            Result:=NE;
         end;
        end;
      VK_CN:begin
         if ShiftDown then begin
            Result:=GNEE;
         end
         else begin
            Result:=NE;
         end;
        end;
      VK_SX: begin
         if ShiftDown then begin
            Result:=AA2;
         end
         else begin
            Result:=AA1;
         end;
        end;
      VK_SK:begin
         if ShiftDown then begin
            Result:=HE;
         end
         else begin
            Result:=KE;
         end;
        end;
     VK_CK:begin
         if ShiftDown then begin
            Result:=HE;
         end
         else begin
            Result:=KE;
         end;
        end;
      VK_SW:Result:=WE;
      VK_CX:begin
         if ShiftDown then begin
            Result:=AA2;
         end
         else begin
            Result:=AA1;
         end;
        end;
      VK_SZ:begin
         if ShiftDown then begin
            Result:=GHE;
         end
         else begin
            Result:=ZE;
         end;
        end;
      VK_CZ:begin
         if ShiftDown then begin
            Result:=GHE;
         end
         else begin
            Result:=ZE;
         end;
        end;
      VK_CJ:Result:=JE;
      VK_CY:Result:=YE;
      VK_SD:begin
         if ShiftDown then begin
            Result:=PPE;
         end
         else begin
            Result:=DE;
         end;
        end;
      VK_CD:begin
         if ShiftDown then begin
            Result:=PPE;
         end
         else begin
            Result:=DE;
         end;
        end;
      VK_CP: begin
         if ShiftDown then begin
            Result:=PPE;
         end
         else begin
            Result:=P;
         end;
        end;
      VK_SJ:Result:=JE;
      VK_SG: begin
         if ShiftDown then begin
             Result:=GUA;
         end
         else begin
             Result:=GE;
         end;
      end;
      VK_CC: begin
         if ShiftDown then begin
            Result:=CHE;
         end
         else begin
            IsDeadMainKey:=true;
             OtherChar:=true;
            MainKey:=ETHIOPIA_STANDARD_MODIFIER_C_COMMA;
            Result:=0;
         end;
        end;
      VK_CT:begin
         if ShiftDown then begin
            Result:=TEE;
         end
         else begin
            Result:=TE;
         end;
        end;
    //  VK_CZ:Result:=GHE;
       VK_SF,VK_CF:begin
         if ShiftDown then begin
            Result:=FE;
         end
         else begin
            Result:=FE;
         end;
        end;
      VK_SP:begin
         if ShiftDown then begin
            Result:=PPE;
         end
         else begin
            Result:=P;
         end;
        end;

      VK_91:begin
         if ShiftDown then begin
            Result:=TEA1;
         end
         else begin
            Result:=TEA2;
         end;
        end;
     123:begin
         if ShiftDown then begin
            Result:=TEA1;
         end
         else begin
            Result:=TEA2;
         end;
        end;
     VK_93:begin
         if ShiftDown then begin
            Result:=HA3;
         end
         else begin
            Result:=CHEE;
         end;
        end;
      125:begin
         if ShiftDown then begin
            Result:=HA3;
         end
         else begin
            Result:=CHEE;
         end;
        end;
      //control characters
      VK_BACKSPACE:Result:=CTRL_BACKSPACE;
      VK_SPACE:Result:=CTRL_SPACE;
      VK_ENTER:Result:=CTRL_ENTER;
      VK_TAB:result:=ctrl_tab;
      // numbers
      VK_0:Begin

         if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
        else if (capsKeyOn)and(NumPad) then begin
           Result:=0;
        end
        else if (NumPad) then begin
           Result:=0;
        end
        else begin
         Result:=NUM_ZERO;
         end;
       end;
      VK_1:Begin
        NumPad:=((Getkeystate(VK_NUMPAD1)and $FF00)=$FF00);
        if (capskeyon) and (NumPad=false) then begin
           Result:=NUM_ETH_HUNDRED;
        end
        else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_TEN;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_ONE;
        end
        else begin
          Result:=NUM_ONE;
         end;
       end;


      VK_2: BEGIN
            NumPad:=((Getkeystate(VK_NUMPAD2)and $FF00)=$FF00);
        if (capskeyon) and (NumPad=false) then begin
           Result:=NUM_ETH_THOUSAND;
        end
        else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_TWENTY;
        end
       else if (NumPad) then begin
           Result:=NUM_ETH_TWO;
        end
        else begin
          Result:=NUM_TWO;
         end;
       end;

      VK_3:BEGIN
        NumPad:=((Getkeystate(VK_NUMPAD3)and $FF00)=$FF00);
        if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
         else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_THIRTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_THREE;
        end
        else begin
          Result:=NUM_THREE;
         end;
       end;

      VK_4:Begin
       NumPad:=((Getkeystate(VK_NUMPAD4)and $FF00)=$FF00);
       if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
        else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_FOURTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_FOUR;
        end
        else begin
          Result:=NUM_FOUR;
         end;
       end;
      VK_5:Begin
        NumPad:=((Getkeystate(VK_NUMPAD5)and $FF00)=$FF00);
        if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
         else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_FIFTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_FIVE;
        end
        else begin
          Result:=NUM_FIVE;
         end;
       end;
      VK_6:Begin
      NumPad:=((Getkeystate(VK_NUMPAD6)and $FF00)=$FF00);
      if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
         else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_SIXTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_SIX;
        end
        else begin
         Result:=NUM_SIX;
         end;
       end;
      VK_7:Begin
       NumPad:=((Getkeystate(VK_NUMPAD7)and $FF00)=$FF00);
       if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
         else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_SEVENTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_SEVEN;
        end
        else begin
          Result:=NUM_SEVEN;
         end;
       end;
      VK_8:Begin
      NumPad:=((Getkeystate(VK_NUMPAD8)and $FF00)=$FF00);
       if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
         else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_EIGHTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_EIGHT;
        end
        else begin
          Result:=NUM_EIGHT;
         end;
       end;
      VK_9:Begin
        NumPad:=((Getkeystate(VK_NUMPAD9)and $FF00)=$FF00);
        if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
        else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_NINTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_NINE;
        end
        else begin
          Result:=NUM_NINE;
         end;
       end;
         // Other keys
      VK_33:begin
         if CapsKeyOn then begin
           Result:=EXCLAMATION_ETH;
         end
         else begin
           Result:=EXCLAMATION;
         end

       end;
      VK_34:Result:=DOUBLE_QUOTE;
      VK_35:Result:=SHARP;   // VK_35:Result:=SLASH;//SHARP;
      VK_36:Result:=DOLLAR;    //SEMI_COLON_ETH;//DOLLAR;
      VK_37:Result:=PERCENT;
      VK_38:Result:=AMPERSAND;
      VK_39:Result:=SINGLE_QUOTE;
      VK_40:Result:=BRACE_LEFT;
      VK_41:Result:=BRACE_RIGHT;
      VK_42:Result:=STAR;
      VK_43:Result:=PLUS;
      VK_44: begin
        //Altdn:=((Getkeystate(VK_MENU)and $FF00)=$FF00);
               if CapsKeyOn or ctrldn then begin
                  Result:=COMMA;
                end else begin
                  Result:=COMMA_ETH;
                end

            end;
      VK_45: begin
           //  Altdn:=((Getkeystate(VK_MENU)and $FF00)=$FF00);
             NumPad:=((Getkeystate(VK_NUMPAD9)and $FF00)=$FF00);
                if (CapsKeyOn) or (NumPad) then begin
                  Result:=DASH;
                end else  begin
                  Result:=DASH_ETH;
                end
             end;
      VK_46: begin
             NumPad:=false;
             NumPad:=((Getkeystate(VK_DECIMAL)and $FF00)=$FF00);
           //  Altdn:=((Getkeystate(VK_MENU)and $FF00)=$FF00);
             If (NumPad) or (CapsKeyOn) then begin
               Result:=FULL_STOP;
             end else begin
               Result:=FULL_STOP_ETH;
             end
             end;
      VK_47:Result:=SLASH;
      VK_58:begin
            // Altdn:=((Getkeystate(VK_MENU)and $FF00)=$FF00);
                if CapsKeyOn then begin
                   Result:=COLON;
                end else begin
                    Result:=COLON_ETH;
                end
            end;
      VK_59: begin
            // Altdn:=((Getkeystate(VK_MENU)and $FF00)=$FF00);
                if CapsKeyOn then begin
                   Result:=SEMI_COLON;
                end else begin
                  Result:=SEMI_COLON_ETH;
                end
              end;
      60:Result:=LESS_THAN;
      61:Result:=EQUAL;
      62:Result:=GREATER_THAN;
      63: begin
           //  Altdn:=((Getkeystate(VK_MENU)and $FF00)=$FF00);
                if CapsKeyOn then begin
                   Result:=QUESTION_MARK;
                end else begin
                  Result:=QUESTION_MARK_ETH;
                end
          end;
      64:Result:=SBL_AT;  //COMMA_ETH;//SBL_AT;
     // VK_91:Result:=BRACKET_LEFT;
      VK_92:Result:=BACK_SLASH;
     // VK_93:Result:=BRACKET_RIGHT;
      VK_94:Result:=CAP;
      VK_95:Result:=UNDER_SCORE;
      VK_96:Result:=DIAGONAL_QUOTE;
      {123: begin
            // Altdn:=((Getkeystate(VK_MENU)and $FF00)=$FF00);
                if CapsKeyOn then begin
                   Result:=CURLY_BRACKET_LEFT;
                end else begin
                  Result:=PARAGRAPH_SEPARATOR_ETH;
                end
           end;  }
      124:begin
             //Altdn:=((Getkeystate(VK_MENU)and $FF00)=$FF00);
                if CapsKeyOn then begin
                   Result:=BAR;
                end else begin
                  Result:=WORD_SEPARATOR_ETH;
                end
          end;
     // 125:Result:=CURLY_BRACKET_RIGHT;
      126:Result:=TILDE;
      else
        begin
        if (keycode<32) and (KeyCode<>8) then  begin
         Result:=VK_CTRL;
         end
         else begin
        result:=UNKNOWN_KEY;
        OtherChar:=true;
        end;
       end
     end;
   // if (LastVowel=true)and(isVowel=true) then Result:= UNKNOWN_KEY;
  end;

  //************************************end ETHIOPIAN KEYBOARD STANDARD
 function ProcessVisualGeez(KeyCode:LongInt):LongInt;
  begin
          result:=0;
  end;
 function ProcessTypeWritter(KeyCode:LongInt):LongInt;

  begin
   IsVowel:=False;
   OtherChar:=false;
   result:=0;
   if (NewKey=true) then  MainKey:=0;
   if (NewKey=true)and(Jump=False) then begin
       if not (TypeWritterModifier(KeyCode)) then begin
          Jump:=true; end
       else begin
          Mod2:=Mod1;
       end;
     end
    else if (NewKey=true)and(Jump=true) then begin

      if (TypeWritterModifier(KeyCode)) and (Mod1<>M0) then begin   //and(mod2<>M0)
         Mod2:=Mod1;end
      else begin
         Mod1:=M0;Mod2:=M0;Jump:=false; Dirty:=false;
      end;

    end;

   case keycode of
     //modifier keys
    //keys handler  in geez alphabet order
    //Ha1
    VK_45:begin
      if capskeyon then begin Result:=DASH_ETH;end
      else begin
       case mod1 of
       M0:begin IsVowel:=false;Result:=HA1;end;
       M6:begin IsVowel:=true;MainKey:=HA1;Result:=KAEB;Dirty:=true; end;
       M4:begin IsVowel:=true;MainKey:=HA1;Result:=SABATH;Dirty:=true;end;
       M12:begin IsVowel:=true;MainKey:=HA1;Result:=SALES;Dirty:=true; end;
      else begin IsVowel:=false;MainKey:=0;Result:=HA1;end;
       end;
       end;//sub case
      end;
    VK_SP:begin
       case mod1 of
       M0: begin IsVowel:=true;MainKey:=HA1;Result:=RABE;end;
       M12:begin IsVowel:=true;MainKey:=HA1;Result:=SALES;Dirty:=true; end;
       M10:begin IsVowel:=true;MainKey:=HA1;Result:=HAMES;Dirty:=true; end;
       else begin IsVowel:=false;MainKey:=UNKNOWN_KEY;Result:=UNKNOWN_KEY; end;
       end;
       end;//sub case
    VK_95:begin
       if capskeyon then begin Result:=UNDER_SCORE;end
       else begin IsVowel:=true;MainKey:=HA1;Result:=SADES; end;
       end;
   //le
    VK_SS:begin
       case mod1 of
       M6:begin IsVowel:=true;MainKey:=LE;Result:=KAEB; end;
       M12:begin
           CASE mod2 of
           M7:begin IsVowel:=true;MainKey:=LE;Result:=ELEVENTH; end;
           else begin IsVowel:=true;MainKey:=LE;Result:=SALES;end;
           END;//SUB CASE
           end;
       M3:begin IsVowel:=true;MainKey:=LE;Result:=RABE;end;
       M10:begin IsVowel:=true;MainKey:=LE;Result:=HAMES;end;
       M5:begin IsVowel:=true;MainKey:=LE;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=LE;end;
       end;
       end;//sub case
    VK_CS:begin IsVowel:=true;MainKey:=LE;Result:=SADES; end;
    //HA2
    VK_SA:begin
       case mod1 of
       M6:begin IsVowel:=true;MainKey:=HA2;Result:=KAEB; end;
       M12:begin
           CASE mod2 of
           M7:begin IsVowel:=true;MainKey:=HA2;Result:=ELEVENTH; end;
           else begin IsVowel:=true;MainKey:=HA2;Result:=SALES;end;
           END;//SUB CASE
           end;
       M3:begin IsVowel:=true;MainKey:=HA2;Result:=RABE;end;
       M10:begin IsVowel:=true;MainKey:=HA2;Result:=HAMES;end;
       M9:begin IsVowel:=true;MainKey:=HA2;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=HA2;end;
       end;
       end;//sub case
     VK_CA:begin IsVowel:=true;MainKey:=HA2;Result:=SADES; end;
     //ME
     VK_SE:begin
       case mod1 of
       M6:begin IsVowel:=true;MainKey:=ME;Result:=KAEB; end;
       M12:begin IsVowel:=true;MainKey:=ME;Result:=SALES;end;
       //M3:begin IsVowel:=tru e;MainKey:=ME;Result:=RABE;end;
       M10:begin IsVowel:=true;MainKey:=ME;Result:=HAMES;end;
       M9:begin IsVowel:=true;MainKey:=ME;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=ME;end;
       end;
       end;//sub case
     VK_SD:begin
         case mod1 of
         M12:begin
              case mod2 of
                M7:begin IsVowel:=true;MainKey:=ME;Result:=ELEVENTH;end;
                else begin IsVowel:=true;MainKey:=ME;Result:=SALES;end;
               end;
             end;
         M10:begin IsVowel:=true;MainKey:=ME;Result:=HAMES;end;
         else begin IsVowel:=true;MainKey:=ME;Result:=RABE;end;
         end;
         end;
     VK_CE:begin IsVowel:=true;MainKey:=ME;Result:=SADES; end;
     //SE1
     VK_SC:begin
       case mod1 of
       M6:begin IsVowel:=true;MainKey:=SE1;Result:=KAEB; end;
       M12:begin IsVowel:=true;MainKey:=SE1;Result:=SALES;end;
       M10:begin IsVowel:=true;MainKey:=SE1;Result:=HAMES;end;
       M7:begin IsVowel:=true;MainKey:=SE1;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=SE1;end;
       end;
       end;//sub case
     VK_CD:begin
        case mod1 OF
          M12:begin
             case mod2 of
              M7:begin IsVowel:=true;MainKey:=SE1;Result:=ELEVENTH;end;
              else begin IsVowel:=true;MainKey:=SE1;Result:=SALES;end;
              end;//sub case
              END;
          M10:begin IsVowel:=true;MainKey:=SE1;Result:=HAMES;end;
          else begin IsVowel:=true;MainKey:=SE1;Result:=RABE;end;
         end;//END CASE
         end;
     VK_CC:begin IsVowel:=true;MainKey:=SE1;Result:=SADES; end;
     //RE
     VK_SI:begin
       case mod1 of
       M7:begin IsVowel:=true;MainKey:=RE;Result:=KAEB; end;
       M10:begin IsVowel:=true;MainKey:=RE;Result:=HAMES;end;
       //M4:begin IsVowel:=true;MainKey:=RE;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=RE;end;
       end;
       end;//sub case
     VK_SK:begin IsVowel:=true;MainKey:=RE;Result:=SALES; end;
     VK_CK:begin
        case mod1 of
        M1:begin IsVowel:=true;MainKey:=RE;Result:=ELEVENTH;end;
        else begin IsVowel:=true;MainKey:=RE;Result:=RABE;end;
        end;
        end;
     VK_CI:begin
           case mod1 of
           M4:begin IsVowel:=true;MainKey:=RE;Result:=SABATH;end;
           else begin IsVowel:=true;MainKey:=RE;Result:=SADES;end
           end;
           end;
       //SE2  AND SHE
    VK_SH:begin
       case mod1 of
       M1:begin
          case mod2 of
          M6:begin IsVowel:=true;MainKey:=SHE;Result:=KAEB; end;
          M12:begin IsVowel:=true;MainKey:=SHE;Result:=SALES;end;
          M3:begin IsVowel:=true;MainKey:=SHE;Result:=RABE;end;
          M10:begin IsVowel:=true;MainKey:=SHE;Result:=HAMES;end;
          M9:begin IsVowel:=true;MainKey:=SHE;Result:=SABATH;end;
          M7:begin IsVowel:=true;MainKey:=SHE;Result:=ELEVENTH;end;
          else begin IsVowel:=false;MainKey:=0;Result:=SHE; end;
          end;//case
          end;//sub sub case
       M6: begin IsVowel:=true;MainKey:=SE2;Result:=KAEB; end;
       M12:begin
           case mod2 of
           M7:begin IsVowel:=true;MainKey:=SE2;Result:=ELEVENTH;end;
           else begin IsVowel:=true;MainKey:=SE2;Result:=SALES;end;
           end;
           end;
       M3:begin IsVowel:=true;MainKey:=SE2;Result:=RABE;end;
       M10:begin IsVowel:=true;MainKey:=SE2;Result:=HAMES;end;
       M9:begin IsVowel:=true;MainKey:=SE2;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=SE2;end;
       end;
       end;//sub case
     VK_CH:begin
           case Mod1 of
           M1:begin IsVowel:=true;MainKey:=SHE;Result:=SADES;end;
           else begin IsVowel:=true;MainKey:=SE2;Result:=SADES;end;
           end;//SUB CASE
           END;//CASE
        //KE  AND KWA
    VK_SN:begin
       case mod1 of
       M1:begin
          case mod2 of
          M6:begin IsVowel:=true;MainKey:=KWA;Result:=KAEB; end;
          M12:begin IsVowel:=true;MainKey:=KWA;Result:=SALES;end;
          M8:begin IsVowel:=true;MainKey:=KWA;Result:=RABE;end;
          M10:begin IsVowel:=true;MainKey:=KWA;Result:=HAMES;end;
          M4:begin IsVowel:=true;MainKey:=KWA;Result:=SABATH;end;
          else begin IsVowel:=false;MainKey:=0;Result:=KWA; end;
          end;//case
          end;//sub sub case
       M6:begin IsVowel:=true;MainKey:=QE;Result:=KAEB; end;
       M12:begin
           case mod2 of
           M7:begin
             if CapsKeyOn then begin IsVowel:=true;MainKey:=KWA;Result:=ELEVENTH;end
             else begin IsVowel:=true;MainKey:=QE;Result:=ELEVENTH;end
             end;
           else begin IsVowel:=true;MainKey:=QE;Result:=SALES;end;
           end;
           end;
       M8:begin IsVowel:=true;MainKey:=QE;Result:=RABE;end;
       M10:begin
           case mod2 of
           M7:begin
             if CapsKeyOn then begin  IsVowel:=true;MainKey:=KWA;Result:=TWELFTH;end
             else begin IsVowel:=true;MainKey:=QE;Result:=TWELFTH;end;
             end;
           else begin IsVowel:=true;MainKey:=QE;Result:=HAMES;end;
           end;
            end;
       M4:begin IsVowel:=true;MainKey:=QE;Result:=SABATH;end;
       M5:begin
          if CapsKeyOn then begin IsVowel:=true;MainKey:=KWA;Result:=EIGTH;end
             else begin IsVowel:=true;MainKey:=QE;Result:=EIGTH;end;
          end;
       M11:begin
             if CapsKeyOn then begin IsVowel:=true;MainKey:=KWA;Result:=NINTH;end
             else begin IsVowel:=true;MainKey:=QE;Result:=NINTH;end;
           end;
       M7:begin
           if CapsKeyOn then begin IsVowel:=true;MainKey:=KWA;Result:=TENTH;end
             else begin IsVowel:=true;MainKey:=QE;Result:=TENTH;end;
          end;
       else begin IsVowel:=false;Result:=QE;end;
       end;
       end;//sub case
     VK_CN:begin
           case Mod1 of
           M1:begin IsVowel:=true;MainKey:=KWA;Result:=SADES;end;
           else begin IsVowel:=true;MainKey:=QE;Result:=SADES;end;
           end;//SUB CASE
           END;//CASE
    //BE AND VE
    VK_SJ:begin
       case mod1 of
       M1:begin
          case mod2 of
          M6:begin IsVowel:=true;MainKey:=VE;Result:=KAEB; end;
          M12:begin IsVowel:=true;MainKey:=VE;Result:=SALES;end;
          M3:begin IsVowel:=true;MainKey:=VE;Result:=RABE;end;
          M10:begin IsVowel:=true;MainKey:=VE;Result:=HAMES;end;
          M9:begin IsVowel:=true;MainKey:=VE;Result:=SABATH;end;
          M7:begin IsVowel:=true;MainKey:=VE;Result:=ELEVENTH;end;
          else begin IsVowel:=false;MainKey:=0;Result:=VE; end;
          end;//case
          end;//sub sub case
       M6:begin IsVowel:=true;MainKey:=BE;Result:=KAEB; end;
       M12:begin
           case mod2 of
           M7:begin IsVowel:=true;MainKey:=BE;Result:=ELEVENTH;end;
           else begin IsVowel:=true;MainKey:=BE;Result:=SALES;end;
           end;
           end;
       M3:begin IsVowel:=true;MainKey:=BE;Result:=RABE;end;
       M10:begin IsVowel:=true;MainKey:=BE;Result:=HAMES;end;
       M9:begin IsVowel:=true;MainKey:=BE;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=BE;end;
       end;
       end;//sub case
     VK_CJ:begin
           case Mod1 of
           M1:begin IsVowel:=true;MainKey:=VE;Result:=SADES;end;
           else begin IsVowel:=true;MainKey:=BE;Result:=SADES;end;
           end;//SUB CASE
           END;//CASE
      //TE AND CHE ( AT SADES SHARE KEYS)
    VK_SU:begin
       case mod1 of
       M6:begin IsVowel:=true;MainKey:=TE;Result:=KAEB; end;
       M12:begin
           case mod2 of
           M7:begin IsVowel:=true;MainKey:=TE;Result:=ELEVENTH;end;
           else begin IsVowel:=true;MainKey:=TE;Result:=SALES;end;
           end;
           end;
       M8:begin IsVowel:=true;MainKey:=TE;Result:=RABE;end;
       M10:begin IsVowel:=true;MainKey:=TE;Result:=HAMES;end;
       M4:begin IsVowel:=true;MainKey:=TE;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=TE;end;
       end;
       end;//sub case
     VK_CU:begin
           case Mod1 of
           M1:begin IsVowel:=true;MainKey:=CHE;Result:=SADES;end;
           else begin IsVowel:=true;MainKey:=TE;Result:=SADES;end;
           end;//SUB CASE
            end;
      //CHE
      VK_CQ:begin
       case mod1 of
       M6:begin IsVowel:=true;MainKey:=CHE;Result:=KAEB; end;
       M12:begin
           case mod2 of
           M7:begin IsVowel:=true;MainKey:=CHE;Result:=ELEVENTH;end;
           else begin IsVowel:=true;MainKey:=CHE;Result:=SALES;end;
           end;
           end;
       M8:begin IsVowel:=true;MainKey:=CHE;Result:=RABE;end;
       M10:begin IsVowel:=true;MainKey:=CHE;Result:=HAMES;end;
       M2:begin IsVowel:=true;MainKey:=CHE;Result:=SADES;end;
       M4:begin IsVowel:=true;MainKey:=CHE;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=CHE;end;
       end;
       end;//sub case
      //HA3
    VK_59:begin
     if capskeyon then begin
      Result:=SEMI_COLON_ETH;
     end
     else begin
       case mod1 of
       M6:begin IsVowel:=true;MainKey:=HA3;Result:=KAEB; end;
       M12:begin
           case mod2 of
           M7:begin IsVowel:=true;MainKey:=HA3;Result:=ELEVENTH;end;
           else begin IsVowel:=true;MainKey:=HA3;Result:=SALES;end;
           end;
           end;
       M8:begin IsVowel:=true;MainKey:=HA3;Result:=RABE;end;
       M10:begin
           case mod2 of
             M7:begin IsVowel:=true;MainKey:=HA3;Result:=TWELFTH;end;
             else begin IsVowel:=true;MainKey:=HA3;Result:=HAMES;end;
             end;
             end;
       M2:begin IsVowel:=true;MainKey:=HA3;Result:=SADES;end;
       M4:begin IsVowel:=true;MainKey:=HA3;Result:=SABATH;end;
       M5:begin IsVowel:=true;MainKey:=HA3;Result:=EIGTH;end;
       M11:begin IsVowel:=true;MainKey:=HA3;Result:=NINTH;end;
       M7:begin IsVowel:=true;MainKey:=HA3;Result:=TENTH;end;
       else begin IsVowel:=false;Result:=HA3;end;
       end;
       end;//sub case
     end;
   //NE AND GNEE
     VK_SL:begin
       case mod1 of
       M1:begin
          case mod2 of
          M6:begin IsVowel:=true;MainKey:=GNEE;Result:=KAEB; end;
          M12:begin IsVowel:=true;MainKey:=GNEE;Result:=SALES;end;
          M3:begin IsVowel:=true;MainKey:=GNEE;Result:=RABE;end;
          M10:begin IsVowel:=true;MainKey:=GNEE;Result:=HAMES;end;
          M4:begin IsVowel:=true;MainKey:=GNEE;Result:=SABATH;end;
          M7:begin IsVowel:=true;MainKey:=GNEE;Result:=ELEVENTH;end;
          else begin IsVowel:=false;MainKey:=0;Result:=GNEE; end;
          end;//case
          end;//sub sub case
       M6:begin IsVowel:=true;MainKey:=NE;Result:=KAEB; end;
       M12:begin
           case mod2 of
           M7:begin IsVowel:=true;MainKey:=NE;Result:=ELEVENTH;end;
           else begin IsVowel:=true;MainKey:=NE;Result:=SALES;end;
           end;
           end;
       M10:begin IsVowel:=true;MainKey:=NE;Result:=HAMES;end;
       M4:begin IsVowel:=true;MainKey:=NE;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=NE;end;
       end;
       end;//sub case
     VK_CL:begin
           case Mod1 of
           M1:begin IsVowel:=true;MainKey:=GNEE;Result:=SADES;end;
           else begin IsVowel:=true;MainKey:=NE;Result:=SADES;end;
           end;//SUB CASE
           END;//CASE
    VK_CP:begin
           case Mod1 of
           M1:begin
                  case mod2 of
                   M4: begin IsVowel:=true;MainKey:=GNEE;Result:=SABATH; end;
                   else begin IsVowel:=true;MainKey:=GNEE;Result:=RABE;end;
                 end;



             end;
           M4:begin IsVowel:=true;MainKey:=NE;Result:=SABATH;end;
           else begin IsVowel:=true;MainKey:=NE;Result:=RABE;end;
           end;//SUB CASE
           END;//CASE
    //AA1
    VK_SR:begin
       case mod1 of
       M6:begin IsVowel:=true;MainKey:=AA1;Result:=KAEB; end;
       M12:begin IsVowel:=true;MainKey:=AA1;Result:=SALES;end;
       M3:begin IsVowel:=true;MainKey:=AA1;Result:=RABE;end;
       M10:begin IsVowel:=true;MainKey:=AA1;Result:=HAMES;end;
       M9:begin IsVowel:=true;MainKey:=AA1;Result:=SABATH;end;
       M5:begin IsVowel:=true;MainKey:=AA1;Result:=EIGTH;end;
       else begin IsVowel:=false;Result:=AA1;end;
       end;
       end;//sub case
     VK_CR:begin IsVowel:=true;MainKey:=AA1;Result:=SADES; end;
     //KE AND HE
     VK_SM:begin
       case mod1 of
       M6:begin IsVowel:=true;MainKey:=KE;Result:=KAEB; end;
       M12:begin
             case mod2 of
               M7: begin IsVowel:=true;MainKey:=KE;Result:=ELEVENTH; end;
              else begin IsVowel:=true;MainKey:=KE;Result:=SALES;end;
             end;
           end;
       M3:begin IsVowel:=true;MainKey:=KE;Result:=RABE;end;
       M10:begin
           case mod2 of
           M7:begin IsVowel:=true;MainKey:=KE;Result:=TWELFTH; end;
           else begin IsVowel:=true;MainKey:=KE;Result:=HAMES;end;
           end;
           end;
       M9:begin IsVowel:=true;MainKey:=KE;Result:=SABATH;end;
       M5:begin IsVowel:=true;MainKey:=KE;Result:=EIGTH; end;
       M11: begin IsVowel:=true;MainKey:=KE;Result:=NINTH; end;
       M7:begin IsVowel:=true;MainKey:=KE;Result:=TENTH; end;
       else begin IsVowel:=false;Result:=KE;end;
       end;
       end;//sub case
     VK_CM:begin IsVowel:=true;MainKey:=KE;Result:=SADES;end;
         //HE
    VK_CZ:begin
       case mod1 of
       M6:begin IsVowel:=true;MainKey:=HE;Result:=KAEB; end;
       M12:begin
             case mod2 of
               M7: begin IsVowel:=true;MainKey:=HE;Result:=ELEVENTH; end;
              else begin IsVowel:=true;MainKey:=HE;Result:=SALES;end;
             end;
           end;
       M3:begin IsVowel:=true;MainKey:=HE;Result:=RABE;end;
       M10:begin
           case mod2 of
           M7:begin IsVowel:=true;MainKey:=HE;Result:=TWELFTH; end;
           else begin IsVowel:=true;MainKey:=HE;Result:=HAMES;end;
           end;
           end;
       M1:begin IsVowel:=true;MainKey:=HE;Result:=SADES;end;
       M9:begin IsVowel:=true;MainKey:=HE;Result:=SABATH;end;
       M5:begin IsVowel:=true;MainKey:=HE;Result:=EIGTH; end;
       M11: begin IsVowel:=true;MainKey:=HE;Result:=NINTH; end;
       M7:begin IsVowel:=true;MainKey:=HE;Result:=TENTH; end;
       else begin IsVowel:=false;Result:=HE;end;
       end;
       end;//sub case
     //WE
    VK_SW:begin
       case mod1 of
       M12:begin IsVowel:=true;MainKey:=WE;Result:=KAEB; end;
       M6:begin IsVowel:=true;MainKey:=WE;Result:=SADES;end;
       else begin IsVowel:=false;Result:=WE;end;
       end;
       end;//sub case
     VK_CW: BEGIN
       case mod1 of
       M12:begin IsVowel:=true;MainKey:=WE;Result:=SALES;end;
       M10:begin IsVowel:=true;MainKey:=WE;Result:=HAMES;end;
       M8:begin IsVowel:=true;MainKey:=WE;Result:=SABATH;end;
       else begin IsVowel:=true;MainKey:=WE;Result:=RABE;end;
       end;
       end;//sub case
     //AA2
    VK_0:begin
       NumPad:=((Getkeystate(VK_NUMPAD0)and $FF00)=$FF00);
       If (NumPad=false) then begin
       case mod1 of
       M6:begin IsVowel:=true;MainKey:=AA2;Result:=KAEB; end;
       M2:begin IsVowel:=true;MainKey:=AA2;Result:=SADES;end;
       M8:begin IsVowel:=true;MainKey:=AA2;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=AA2;end;
       end;
       end;//if
       end;//sub case
     VK_41: BEGIN
      if capskeyon then begin Result:=BRACE_RIGHT; end
      else begin
       case mod1 of
       M12:begin IsVowel:=true;MainKey:=AA2;Result:=SALES;end;
       M10:begin IsVowel:=true;MainKey:=AA2;Result:=HAMES;end;
       else begin IsVowel:=true;MainKey:=AA2;Result:=RABE;end;
       end;
       end;//sub case
      end;
    //ZE  AND GHE(SHARE SADES)
    VK_44:begin
      if capskeyon then begin
        Result:=COMMA_ETH;
      end else begin
       case mod1 of
       M6:begin IsVowel:=true;MainKey:=ZE;Result:=KAEB; end;
       M12:begin
           case mod2 of
             M7:begin IsVowel:=true;MainKey:=ZE;Result:=ELEVENTH;end;
             else begin IsVowel:=true;MainKey:=ZE;Result:=SALES;end;
            end;

           end;
       M3:begin IsVowel:=true;MainKey:=ZE;Result:=RABE;end;
       M10:begin IsVowel:=true;MainKey:=ZE;Result:=HAMES;end;
       M9:begin IsVowel:=true;MainKey:=ZE;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=ZE;end;
       end;
       end;//sub case
      end;
     VK_60:begin
        if capskeyon then begin Result:=LESS_THAN;end
        else begin
           case mod1 of
             M1:begin IsVowel:=true;MainKey:=GHE;Result:=SADES;end;
             else begin IsVowel:=true;MainKey:=ZE;Result:=SADES;end;
            end;
          end;
        end;
    //GHE
    VK_SQ:begin
       case mod1 of
       M6:begin IsVowel:=true;MainKey:=GHE;Result:=KAEB; end;
       M12:begin
           case mod2 of
             M7:begin IsVowel:=true;MainKey:=GHE;Result:=ELEVENTH;end;
             else begin IsVowel:=true;MainKey:=GHE;Result:=SALES;end;
            end;
            end;
       M3:begin IsVowel:=true;MainKey:=GHE;Result:=RABE;end;
       M10:begin IsVowel:=true;MainKey:=GHE;Result:=HAMES;end;
       M9:begin IsVowel:=true;MainKey:=GHE;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=GHE;end;
       end;
       end;//sub case
     //YE
    VK_SV:begin
       case mod1 of
       M6:begin IsVowel:=true;MainKey:=YE;Result:=KAEB; end;
       M11:begin IsVowel:=true;MainKey:=YE;Result:=SALES;end;
       M8:begin IsVowel:=true;MainKey:=YE;Result:=RABE;end;
       M5:begin IsVowel:=true;MainKey:=YE;Result:=HAMES;end;
       M4:begin IsVowel:=true;MainKey:=YE;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=YE;end;
       end;
       end;//sub case
     VK_CV:begin IsVowel:=true;MainKey:=YE;Result:=SADES; end;
    //DE AND JE
     VK_SF:begin
       case mod1 of
       M1:begin
          case mod2 of
          M6:begin IsVowel:=true;MainKey:=JE;Result:=SADES; end;
          M9:begin IsVowel:=true;MainKey:=JE;Result:=SABATH;end;
          else begin IsVowel:=false;MainKey:=0;Result:=JE; end;
          end;//case
          end;//sub sub case
       M6:begin IsVowel:=true;MainKey:=DE;Result:=SADES;end;
       M9:begin IsVowel:=true;MainKey:=DE;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=DE;end;
       end;
       end;//sub case
     VK_CF:begin
       case mod1 of
       M1:begin
          case mod2 of
          M6:begin IsVowel:=true;MainKey:=JE;Result:=KAEB; end;
          M12:begin IsVowel:=true;MainKey:=JE;Result:=SALES;end;
          M0:begin IsVowel:=true;MainKey:=JE;Result:=RABE;end;
          M10:begin IsVowel:=true;MainKey:=JE;Result:=HAMES;end;
          M7:begin IsVowel:=true;MainKey:=JE;Result:=ELEVENTH;end;
          else begin IsVowel:=true;MainKey:=JE;Result:=RABE;end;
          end;//case
          end;//sub sub case
       M6:begin IsVowel:=true;MainKey:=DE;Result:=KAEB; end;
       M12:begin
           case mod2 of
             M7:begin IsVowel:=true;MainKey:=DE;Result:=ELEVENTH;end;
             else begin IsVowel:=true;MainKey:=DE;Result:=SALES;end;
           end;
            end;
       M10:begin IsVowel:=true;MainKey:=DE;Result:=HAMES;end;
       else begin IsVowel:=true;MainKey:=DE;Result:=RABE;


            end;
       end;
       end;//sub case
     //GE
      VK_SO:begin
       case mod1 of
       M1:begin
          case mod2 of
          M6:begin IsVowel:=true;MainKey:=GUA;Result:=KAEB; end;
          M12:begin IsVowel:=true;MainKey:=GUA;Result:=SALES;end;
          M8:begin IsVowel:=true;MainKey:=GUA;Result:=RABE;end;
          M10:begin IsVowel:=true;MainKey:=GUA;Result:=HAMES;end;
          M2:begin IsVowel:=true;MainKey:=GUA;Result:=SABATH;end;
          else begin IsVowel:=false;MainKey:=0;Result:=GUA; end;
          end;//case
          end;//sub sub case
       M6:begin IsVowel:=true;MainKey:=GE;Result:=KAEB; end;
       M12:begin
           case mod2 of
           M7:begin IsVowel:=true;MainKey:=GE;Result:=ELEVENTH;end;
           else begin IsVowel:=true;MainKey:=GE;Result:=SALES;end;
           end;
           end;
       M8:begin IsVowel:=true;MainKey:=GE;Result:=RABE;end;
       M10:begin
           case mod2 of
           M7:begin IsVowel:=true;MainKey:=GE;Result:=TWELFTH;end;
           else begin IsVowel:=true;MainKey:=GE;Result:=HAMES;end;
           end;
           end;
       M2:begin IsVowel:=true;MainKey:=GE;Result:=SABATH;end;
       M5:begin IsVowel:=true;MainKey:=GE;Result:=EIGTH;end;
       M11:begin IsVowel:=true;MainKey:=GE;Result:=NINTH;end;
       M7:begin IsVowel:=true;MainKey:=GE;Result:=TENTH;end;
       else begin IsVowel:=false;Result:=GE;end;
       end;
       end;//sub case
     VK_CO:begin
           case mod1 of
           M1:begin IsVowel:=true;MainKey:=GUA;Result:=SADES;end;
           else begin IsVowel:=true;MainKey:=GE;Result:=SADES;end;
           end;

           end;
    //TEE
     VK_SB:begin
       case mod1 of
       M6:begin IsVowel:=true;MainKey:=TEE;Result:=KAEB; end;
       M12:begin
           case mod2 of
             M7:begin IsVowel:=true;MainKey:=TEE;Result:=ELEVENTH;end;
             else begin IsVowel:=true;MainKey:=TEE;Result:=SALES;end;
           end;
           end;
       M3:begin IsVowel:=true;MainKey:=TEE;Result:=RABE;end;
       M10:begin IsVowel:=true;MainKey:=TEE;Result:=HAMES;end;
       M9:begin IsVowel:=true;MainKey:=TEE;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=TEE;end;
       end;
       end;//sub case
     VK_CB:begin IsVowel:=true;MainKey:=TEE;Result:=SADES; end;
     //CHEE
     VK_SX:begin
       case mod1 of
       M6:begin IsVowel:=true;MainKey:=CHEE;Result:=KAEB; end;
       M12:begin
           case mod2 of
             M7:begin IsVowel:=true;MainKey:=CHEE;Result:=ELEVENTH;end;
             else begin IsVowel:=true;MainKey:=CHEE;Result:=SALES;end;
           end;
           end;
       M3:begin IsVowel:=true;MainKey:=CHEE;Result:=RABE;end;
       M5:begin IsVowel:=true;MainKey:=CHEE;Result:=HAMES;end;
       //M9:begin IsVowel:=true;MainKey:=CHEE;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=CHEE;end;
       end;
       end;//sub case
     VK_CX:begin IsVowel:=true;MainKey:=CHEE;Result:=SADES; end;
     VK_SZ:begin IsVowel:=true;MainKey:=CHEE;Result:=SABATH; end;
     //TEA1 AND PPE
     VK_SY:begin
       case mod1 of
       M2:begin
          case mod2 of
          M6:begin IsVowel:=true;MainKey:=PPE;Result:=KAEB; end;
          M12:begin IsVowel:=true;MainKey:=PPE;Result:=SALES;end;
          M3:begin IsVowel:=true;MainKey:=PPE;Result:=RABE;end;
          M10:begin IsVowel:=true;MainKey:=PPE;Result:=HAMES;end;
          M9:begin IsVowel:=true;MainKey:=PPE;Result:=SABATH;end;
          M1:begin IsVowel:=true;MainKey:=PPE;Result:=ELEVENTH;end;
          else begin IsVowel:=false;MainKey:=0;Result:=PPE; end;
          end;//case
          end;//sub sub case
       M6:begin IsVowel:=true;MainKey:=TEA1;Result:=KAEB; end;
       M12:begin
           case mod2 of
             M7:begin IsVowel:=true;MainKey:=TEA1;Result:=ELEVENTH;end;
             else begin IsVowel:=true;MainKey:=TEA1;Result:=SALES;end;
           end;

           end;
       M3:begin IsVowel:=true;MainKey:=TEA1;Result:=RABE;end;
       M10:begin IsVowel:=true;MainKey:=TEA1;Result:=HAMES;end;
       M9:begin IsVowel:=true;MainKey:=TEA1;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=TEA1;end;
       end;
       end;//sub case
     VK_CY:begin
           case Mod1 of
           M2:begin IsVowel:=true;MainKey:=PPE;Result:=SADES;end;
           else begin IsVowel:=true;MainKey:=TEA1;Result:=SADES;end;
           end;//SUB CASE
           END;//CASE
     //TEA2
      VK_58:begin
       if capskeyon then begin
          Result:=COLON_ETH;
       end
       else begin
       case mod1 of
       M6:begin IsVowel:=true;MainKey:=TEA2;Result:=KAEB; end;
       M12:begin IsVowel:=true;MainKey:=TEA2;Result:=SALES;end;
       M3:begin IsVowel:=true;MainKey:=TEA2;Result:=RABE;end;
       M10:begin IsVowel:=true;MainKey:=TEA2;Result:=HAMES;end;
       M2:begin IsVowel:=true;MainKey:=TEA2;Result:=SADES; end;
       M8:begin IsVowel:=true;MainKey:=TEA2;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=TEA2;end;
       end;
       end;//sub case
      end;
   //FE
    VK_ST:begin
       case mod1 of
       M7:begin IsVowel:=true;MainKey:=FE;Result:=KAEB; end;
       M10:begin IsVowel:=true;MainKey:=FE;Result:=HAMES;end;
      // M2:begin IsVowel:=true;MainKey:=FE;Result:=SADES; end;
       M4:begin IsVowel:=true;MainKey:=FE;Result:=SABATH;end;
       else begin IsVowel:=false;Result:=FE;end;
       end;
       end;//sub case
     VK_SG:begin IsVowel:=true;MainKey:=FE;Result:=SALES; end;
     VK_CT:begin IsVowel:=true;MainKey:=FE;Result:=SADES; end;
     VK_CG:begin
           case mod1 of
           M12:begin
                case Mod2 of
                M7:begin IsVowel:=true;MainKey:=FE;Result:=ELEVENTH;end;
                else begin IsVowel:=true;MainKey:=FE;Result:=RABE;end;
                end;//SUB CASE
               end;
           else begin IsVowel:=true;MainKey:=FE;Result:=RABE; end;
           end;
           end;   
    //P
     VK_42:begin
      if capskeyon then begin Result:=STAR; end
      else begin
       case mod1 of
       M6:begin IsVowel:=true;MainKey:=P;Result:=KAEB; end;
       M12:begin
           case Mod2 of
           M7:begin IsVowel:=true;MainKey:=P;Result:=ELEVENTH;end;
           else begin IsVowel:=true;MainKey:=P;Result:=SALES;end;
           end;//SUB CASE
           end;
       M8:begin IsVowel:=true;MainKey:=P;Result:=RABE;end;
       M10:begin IsVowel:=true;MainKey:=P;Result:=HAMES;end;
       M1:begin IsVowel:=true;MainKey:=P;Result:=SADES;end;
       else begin IsVowel:=false;Result:=P;end;
       end;
       end;//sub case
      end;
     VK_40:begin
           if capskeyon then begin Result:=BRACKET_LEFT;end
           else begin IsVowel:=true;MainKey:=P;Result:=SABATH;end;
           end;
      //control characters
      VK_BACKSPACE:Result:=CTRL_BACKSPACE;
      VK_SPACE:Result:=CTRL_SPACE;
      VK_ENTER:Result:=CTRL_ENTER;
      VK_TAB:result:=ctrl_tab;
  //**********************NUMBERS*************************

      // numbers
  
      VK_1:Begin
        NumPad:=((Getkeystate(VK_NUMPAD1)and $FF00)=$FF00);
        if (capskeyon) and (NumPad=false) then begin
           Result:=NUM_ETH_HUNDRED;
        end
        else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_TEN;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_ONE;
        end
        else begin
          Result:=NUM_ONE;
         end;
       end;


      VK_2: BEGIN
            NumPad:=((Getkeystate(VK_NUMPAD2)and $FF00)=$FF00);
        if (capskeyon) and (NumPad=false) then begin
           Result:=NUM_ETH_THOUSAND;
        end
        else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_TWENTY;
        end
       else if (NumPad) then begin
           Result:=NUM_ETH_TWO;
        end
        else begin
          Result:=NUM_TWO;
         end;
       end;

      VK_3:BEGIN
        NumPad:=((Getkeystate(VK_NUMPAD3)and $FF00)=$FF00);
        if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
         else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_THIRTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_THREE;
        end
        else begin
          Result:=NUM_THREE;
         end;
       end;

      VK_4:Begin
       NumPad:=((Getkeystate(VK_NUMPAD4)and $FF00)=$FF00);
       if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
        else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_FOURTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_FOUR;
        end
        else begin
          Result:=NUM_FOUR;
         end;
       end;
      VK_5:Begin
        NumPad:=((Getkeystate(VK_NUMPAD5)and $FF00)=$FF00);
        if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
         else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_FIFTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_FIVE;
        end
        else begin
          Result:=NUM_FIVE;
         end;
       end;
      VK_6:Begin
      NumPad:=((Getkeystate(VK_NUMPAD6)and $FF00)=$FF00);
      if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
         else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_SIXTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_SIX;
        end
        else begin
         Result:=NUM_SIX;
         end;
       end;
      VK_7:Begin
       NumPad:=((Getkeystate(VK_NUMPAD7)and $FF00)=$FF00);
       if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
         else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_SEVENTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_SEVEN;
        end
        else begin
          Result:=NUM_SEVEN;
         end;
       end;
      VK_8:Begin
      NumPad:=((Getkeystate(VK_NUMPAD8)and $FF00)=$FF00);
       if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
         else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_EIGHTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_EIGHT;
        end
        else begin
          Result:=NUM_EIGHT;
         end;
       end;
      VK_9:Begin
        NumPad:=((Getkeystate(VK_NUMPAD9)and $FF00)=$FF00);
        if (capskeyon) and (NumPad=false) then begin
           Result:=0;
        end
        else if (capsKeyOn)and(NumPad) then begin
           Result:=NUM_ETH_NINTY;
        end
        else if (NumPad) then begin
           Result:=NUM_ETH_NINE;
        end
        else begin
          Result:=NUM_NINE;
         end;
       end;
  //******************punctuation*****************
     // VK_34:Result:=DOUBLE_QUOTE;
      VK_35:Result:=SHARP;
      VK_36:Result:=DOLLAR;
      VK_37:Result:=PERCENT;
      VK_38:Result:=AMPERSAND;
      //VK_39:Result:=SINGLE_QUOTE;
      //VK_40:Result:=BRACKET_LEFT;
     // VK_41:Result:=BRACE_RIGHT;
      //VK_42:Result:=STAR;
     // VK_43:Result:=PLUS;
     // VK_44:Result:=COMMA_ETH;
     // VK_45:Result:=DASH_ETH;
     // VK_46: Result:=FULL_STOP_ETH;
     // VK_47:Result:=SLASH;
     // VK_58:Result:=COLON_ETH;
     // VK_59:Result:=SEMI_COLON_ETH;
      //60:Result:=LESS_THAN;
     // 61:Result:=EQUAL;
    // 62:Result:=GREATER_THAN;
     // 63: Result:=QUESTION_MARK_ETH;
      64:Result:=SBL_AT;
    //  VK_91:Result:=BRACKET_LEFT;
      VK_92:Result:=BACK_SLASH;
    //  VK_93:Result:=BRACKET_RIGHT;
      VK_94:Result:=CAP;
     // VK_95:Result:=UNDER_SCORE;
      VK_96:Result:=DIAGONAL_QUOTE;
     // 123:Result:=PARAGRAPH_SEPARATOR_ETH;
      124: Result:=WORD_SEPARATOR_ETH;
     // 125:Result:=CURLY_BRACKET_RIGHT;
      126:Result:=TILDE;

 //**********************MODIFIER KEYS********************
    //MODIFIER KEYS
    //Jump:=false;
    61:begin
      if capskeyon then begin Result:=EQUAL;end
       else begin Mod1:=M1;Result:=UNKNOWN_KEY;Jump:=false;end;
      end;
    91:begin
     Mod1:=M2;Result:=UNKNOWN_KEY;Jump:=false;end;
    93:begin
     if capskeyon then begin Result:=BRACKET_RIGHT;end
     else begin Mod1:=M3;Result:=UNKNOWN_KEY;Jump:=false;end;
     end;
    39:begin
      if capskeyon then begin Result:=SINGLE_QUOTE;end
       else begin Mod1:=M4;Result:=UNKNOWN_KEY;Jump:=false;end;
      end;
    46:begin
       NumPad:=false;// reset
       NumPad:=((Getkeystate(VK_DECIMAL)and $FF00)=$FF00);
        If NumPad then begin
           Result:=FULL_STOP;
        end
        else if CapsKeyOn then begin
           Result:=FULL_STOP_ETH;
        end
        else begin Mod1:=M5;Result:=UNKNOWN_KEY;Jump:=false;end;
        end;
    47:begin
       if capskeyon then begin Result:=SLASH;end
        else begin Mod1:=M6;Result:=UNKNOWN_KEY;Jump:=false;end;
       end;
    43:begin
      if capskeyon then begin Result:=PLUS;end
      else begin Mod1:=M7;Result:=UNKNOWN_KEY;Jump:=false;end;
      end;
    123:begin
        if CapsKeyOn then begin
          Result:=PARAGRAPH_SEPARATOR_ETH;
        end
        else begin Mod1:=M8;Result:=UNKNOWN_KEY;Jump:=false;end;
        end;
    125:begin
     if capskeyon then begin Result:=CURLY_BRACKET_RIGHT;end
      else begin Mod1:=M9;Result:=UNKNOWN_KEY;Jump:=false;end;
     end;
    34:begin
     if capskeyon then begin Result:=DOUBLE_QUOTE;end
      else begin Mod1:=M10;Result:=UNKNOWN_KEY;Jump:=false;end;
     end;
    62:begin
       if capskeyon then begin Result:=GREATER_THAN;end
       else begin Mod1:=M11;Result:=UNKNOWN_KEY;Jump:=false;end;
       end;
    63:begin
          if CapsKeyOn then begin
          Result:=QUESTION_MARK_ETH; end
        else begin Mod1:=M12;Result:=UNKNOWN_KEY;Jump:=false;end
       // end;
       end;
   else Result:=UNKNOWN_KEY;
   end;// main case for keycode

  end;
//****************************************************
 function GetCharKeyCode(var KbLayout:TKeyBoardMode;KeyCode:LongInt;IsNewkey:Boolean):Longint;
   begin
    capsKeyON:=false;
    ShiftDown:=false;
    NumPad:=False;
    NewKey:=IsNewKey;
    capsKeyON:=((GetkeyState(VK_CAPITAL)and $00FF)=1);
    shiftDown:=((GetkeyState(VK_SHIFT)and $FF00)=$FF00);
    Altdn:=((Getkeystate(VK_MENU)and $FF00)=$FF00);
    //ctrlDn:=(GetKeyState(VK_CONTROL) and (1 shl 15)) <> 0 ;
     if ((GetKeyState(VK_CONTROL) and (1 shl 15)) <> 0) then begin
        ctrlDn := TRUE;
      end else begin
        ctrlDn := FALSE;
      end;

      case kblayout of
       KBProfidel:
        result:=ProcessProfidel(keycode);
       KBPowerGeez:
        result:=6;//Power Geez not implemented);
       KBTypeWritter:
         Result:=ProcessTypeWritter(KeyCode);
       KBEtStandard:
          Result:=ProcessEtStandard(KeyCode);
       else
         result:=16;
      end;
     //  temp:=result;
     //  messagebox(0,pchar(temp),'geez convert',0);
    // result:=16;


   end;
function IsOtherChar:Boolean;
  begin
      result:=OtherChar;
  end;
end.
