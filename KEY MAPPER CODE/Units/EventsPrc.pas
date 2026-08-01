unit EventsPrc;
  //This unit handles sending message to the active application
  //The message may be unicode characters or asciis
  //The message sending function are written for each editor type(1,2 or 3) with
  //both an ascii and unicode version of them
  //The processMessage function is called from the hook callback procedure and
  //sends the message to the appropriate editor type function
interface
  uses messages,Windows,keyconstants;
  type TMsgEvent=(EVNT_DOWN,EVNT_UP,EVNT_CHAR);
  procedure ProcessMessage(var CurrMsg:pmsg;var CurrEvnt:TMsgEvent);
  Procedure SetCurrEdtr(Edtr:TEditor);
  Procedure ResetVarLock();
  Procedure SetFontMode(Mode:TfontMode);
  Procedure SetFont(Mode:TfontType);
  procedure SetNewKey;
  procedure ResetNewKey;
  function KeyLockState:Boolean;
  procedure SetAdditionalDelete(Status:Boolean);
  procedure SetKeyBoardLayout(KbMode:Tkeyboardmode);
implementation
  uses
     KeyMapper;
  var
      KeyCode,Extension,mynum,DelPrev,MainKeyExt:Longint;
      Dummy:Longint;
      VarLock,Next,KeyDet,ExtDet,delsent,AddDelete:Boolean;
      CurrEdtr:TEditor;
      CurrFontMode:TFontMode;
      CurrFont:TFontType;
      KbLayout:TKeyBoardMode;
      PstdKey,PstdKeyExt:Longint;
      IsNewKey:Boolean;
 procedure SetKeyBoardLayout(KbMode:Tkeyboardmode);
 begin
    KbLayout:=KbMode;
 end;
 function KeyLockState:Boolean;
     begin
          KeyLockState:=varlock;
     end;
  procedure SetNewKey;
   begin
        IsNewKey:=true;
   end;
  procedure ResetNewKey;
   begin
       IsNewKey:=false;
   end;

  Procedure KeyState(newkey:Boolean);
   begin
       IsNewKey:=newkey;
   end;
  procedure SetAdditionalDelete(Status:Boolean);
  begin
    AddDelete:=Status;
  end;
  Procedure SetCurrEdtr(Edtr:TEditor);
   begin
      CurrEdtr:=Edtr;
   end;
  Procedure SetFont(Mode:TfontType);
   begin
      CurrFont:=Mode;

   end;
  Procedure SetFontMode(Mode:TfontMode);
   begin
      CurrFontMode:=Mode;

   end;
   Procedure ResetVarLock();
    begin
         if (varlock=true) then
          begin
            varlock:=false;
            pstdKey:=0;
            PstdKeyExt:=0;
          end;
    end;
  //******************************************************
 //all editors with same charactersics as Ms word
  Procedure SendToWordEdtr(var Msg:pmsg);
   begin
         if  (delPrev=1) or ((KbLayout=KBTypeWritter)and(KeyMapper.IsKeyVowel=true)) then
              begin
               if (KbLayout=KBTypeWritter)  then begin
                  if keycode=0 then begin
                    msg^.message:=WM_DEADCHAR; //if not here word displays box
                    //msg^.wparam:=WM_NULL;
                  end else begin
                    msg^.wparam:=KeyCode;
                  end;
                end
                else begin
                  msg^.wParam:=8;
                end;
               if extension>0 then
                      begin
                         IF VARLOCK=FALSE THEN
                          BEGIN
                           pstdkey:=0;
                           PstdKeyExt:=Extension;
                           if (KbLayout<>KBTypeWritter)  then begin
                           pstdkey:=keycode;
                           Postmessage(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
                           end;
                           Postmessage(msg^.hwnd,WM_CHAR,Extension,msg^.lparam);
                         //  end;
                           VARLOCK:=TRUE;
                          END;
                      end
                   else
                       begin
                         if  varlock=false then
                           begin
                               pstdkey:=0;
                               PstdKeyExt:=0;
                               delsent:=false;
                               if KbLayout<>KBTypeWritter then begin
                                pstdkey:=keycode;
                                Postmessagea(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
                               end;
                               varlock:=true;
                            end
                       end;
                         // msg^.wParam:=Keycode;

               end
          else if (Extension=0) then
           begin
               pstdkey:=0;
               PstdKeyExt:=0;
               if msg^.wparam<>0 then msg^.wParam:=keycode;
               if keycode=0 then begin
                  msg^.message:=WM_DEADCHAR;
                  msg^.wParam:=WM_NULL;
               end;
              if (KbLayout<>KBTypeWritter) then varlock:=false;
           end
           else if (Extension<>0)and (MainKeyExt=1) then  //for wazema system fonts
             begin
             //if (PstdKeyExt<>msg^.wparam) then varlock:=false;
              pstdkey:=0;
              PstdKeyExt:=Extension;
              if msg^.wparam<>0 then begin
                msg^.wParam:=keycode;
                if varlock=false then Postmessage(msg^.hwnd,WM_CHAR,Extension,msg^.lparam);
               end;
              if keycode=0 then begin
                msg^.message:=WM_DEADCHAR;
                msg^.wParam:=WM_NULL;
               end;
                varlock:=true;
           end;
   end;
   //All editors with wordpad charactersitcs
 Procedure SendToWordPadEdtr(var Msg:pmsg);
  // var
   // ByPass:Boolean; //by pass flag
   begin
        // ByPass:=false;
          if  (delPrev=1) or ((KbLayout=KBTypeWritter)and(KeyMapper.IsKeyVowel=true)) then
               begin
                if KbLayout=KBTypeWritter then begin
                    msg^.wparam:=KeyCode;
                end
                else begin
                  msg^.wParam:=8; // phonetic mode requires del of prev char
                end;
                  if extension>0 then
                      begin
                     //  if currEvnt=EVNT_CHAR then msg^.wParam:=Extension;
                         IF VARLOCK=FALSE THEN
                          BEGIN
                           PstdKeyExt:=Extension;
                           pstdKey:=0;
                           if KbLayout<>KBTypeWritter then begin
                           pstdkey:=keycode;
                           Postmessage(msg^.hwnd,WM_KEYDOWN,8,msg^.lparam);
                           Postmessage(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
                           end;
                           postmessage(msg^.hwnd,WM_CHAR,Extension,msg^.lparam);
                         //   postmessage(msg^.hwnd,WM_CHAR,Extension,msg^.lparam);
                          // end;
                           VARLOCK:=TRUE;
                          END;
                      end
                   else
                       begin
                            if  varlock=false then
                             begin
                             if KbLayout<>KBTypeWritter then begin
                                pstdkey:=keycode;
                                PstdKeyExt:=0;
                            //   if keycode<>0 then begin
                               Postmessage(msg^.hwnd,WM_KEYDOWN,8,msg^.lparam);
                               Postmessagea(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
                             end;
                               varlock:=true;
                              end;

                       end;
                         // msg^.wParam:=Keycode;

               end
          else if (Extension=0) then
           begin
            pstdkey:=0;
            PstdKeyExt:=0;
            msg^.wParam:=keycode;
            if keycode=0 then begin
              msg^.message:=WM_DEADCHAR;
              msg^.wParam:=WM_NULL;
            end;  
            varlock:=false;
           end
         else if (Extension<>0)and (MainKeyExt=1) then  //for wazema system fonts
             begin
             //if (PstdKeyExt<>msg^.wparam) then varlock:=false;
              pstdkey:=0;
              PstdKeyExt:=Extension;
              if msg^.wparam<>0 then begin
                msg^.wParam:=keycode;
                if varlock=false then Postmessage(msg^.hwnd,WM_CHAR,Extension,msg^.lparam);
               end;
              if keycode=0 then begin
                msg^.message:=WM_DEADCHAR;
                msg^.wParam:=WM_NULL;
               end;
                varlock:=true;
           end;
 
   end;
   // editors with excel characterstixs- excel is the only one i have noticed
  Procedure SendToExcelEdtr(var Msg:pmsg);
   begin
         if (Delprev=1) or ((KbLayout=KBTypeWritter)and(KeyMapper.IsKeyVowel=true)) then
               begin
                if KbLayout=KBTypeWritter then begin
                    msg^.wparam:=KeyCode;
                end
                else begin
                    msg^.wParam:=8;
                end;
                  if extension>0 then
                      begin
                     //  if currEvnt=EVNT_CHAR then msg^.wParam:=Extension;
                         IF VARLOCK=FALSE THEN
                          BEGIN
                           pstdkey:=0;
                           PstdKeyExt:=Extension;
                          if KbLayout<>KBTypeWritter then begin
                            pstdkey:=keycode;
                           postmessage(msg^.hwnd,WM_KEYDOWN,8,msg^.lparam);
                           postmessage(msg^.hwnd,WM_KEYUP,8,msg^.lparam);
                           Postmessage(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
                          //postmessage(msg^.hwnd,WM_CHAR,Extension,msg^.lparam);
                           Postmessage(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
                          end;
                           postmessage(msg^.hwnd,WM_CHAR,Extension,msg^.lparam);
                           VARLOCK:=TRUE;
                          END;
                      end
                   else
                       begin
                            if  varlock=false then
                             begin
                           //    dummy:=MessageBox(msg^.hwnd,@Pchar(keycode),'key coe check',0);
                               pstdkey:=0;
                               PstdKeyExt:=0;
                               if KbLayout<>KBTypeWritter then begin
                               pstdkey:=keycode;
                               postmessage(msg^.hwnd,WM_KEYDOWN,8,msg^.lparam);
                               postmessage(msg^.hwnd,WM_KEYUP,8,msg^.lparam);
                               Postmessagea(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
                               Postmessagea(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
                               end;
                               varlock:=true;
                              end;

                       end;
                         // msg^.wParam:=Keycode;

               end
          else if (Extension=0) then
           begin
            pstdkey:=0;
            PstdKeyExt:=0;
            msg^.wParam:=keycode;
            if keycode=0 then msg^.message:=WM_DEADCHAR;
            varlock:=false;
           end
        else if (Extension<>0)and (MainKeyExt=1) then    //for wazema systems
             begin
             //if (PstdKeyExt<>msg^.wparam) then varlock:=false;
              pstdkey:=0;
              PstdKeyExt:=Extension;
              if msg^.wparam<>0 then begin
                msg^.wParam:=keycode;
                if varlock=false then Postmessage(msg^.hwnd,WM_CHAR,Extension,msg^.lparam);
               end;
              if keycode=0 then begin
                msg^.message:=WM_DEADCHAR;
                msg^.wParam:=WM_NULL;
               end;
                varlock:=true;
           end;
 
   end;
  Procedure SendToGeneralEdtr(var Msg:pmsg);
   begin

             if DeletePreviousCharacter=1 then
               begin
            //    if (Msg^.Wparam=PstdKey)or(Msg^.Wparam=PstdKeyExt)or (Msg^.Wparam=0)  then exit;
                 msg^.wParam:=8;
                  if extension>0 then
                      begin
                     //  if currEvnt=EVNT_CHAR then msg^.wParam:=Extension;
                       IF VARLOCK=FALSE THEN
                          BEGIN
                           pstdkey:=keycode;
                           PstdKeyExt:=Extension;
                         //  Postmessage(msg^.hwnd,WM_keydown,8,0);
                           dummy:=sendmessagew(msg^.hwnd,WM_KEYDOWN,8,msg^.lparam);
                           postmessage(msg^.hwnd,WM_CHAR,keycode,0);
                           postmessage(msg^.hwnd,WM_CHAR,Extension,0);
                        if dummy<>0 then Postmessage(msg^.hwnd,WM_CHAR,0,0);
                     // Postmessage(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
                    // postmessage(msg^.hwnd,WM_CHAR,Extension,msg^.lparam);
                           VARLOCK:=TRUE;
                           next:=false;
                           KeyDet:=false;
                           ExtDet:=false;
                          END;
                      end
                   else
                       begin
                            if  varlock=false then
                             begin
                           //dummy:=MessageBox(msg^.hwnd,@Pchar(keycode),'key coe check',0);
                               pstdkey:=keycode;
                               PstdKeyExt:=0;
                             //dummy:=sendmessage(msg^.hwnd,WM_KEYDOWN,8,msg^.lparam);
                            //  Postmessage(msg^.hwnd,WM_keydown,8,0);
                             //  Postmessage(msg^.hwnd,WM_CHAR,0,0);  makes excel work
                               dummy:=sendmessagew(msg^.hwnd,WM_KEYDOWN,8,msg^.lparam);
                               Postmessagea(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
                              if dummy<>0 then Postmessage(msg^.hwnd,WM_CHAR,0,0);
                               varlock:=true;
                               next:=false;
                               KeyDet:=false;
                               ExtDet:=false;
                              end


                            else begin
                              //if msg^.wparam=8 then messagebox(0,'back space','8',0);
                            end;

                       end;
                         //msg^.wParam:=Keycode;

               end
          else if (Extension=0) then
           begin
            pstdkey:=0;
            PstdKeyExt:=0;
            msg^.wParam:=keycode;
            varlock:=false;
           end;

   end;
   //UNICODE VERSION OF ALL EDITORS BEGINS HERE
 Procedure SendToWordPadW(var Msg:pmsg);


   begin
            if (DeletePreviousCharacter=1)and (KbLayout<>KBTypeWritter)  then
               begin
                     pstdkey:=msg^.wparam;
                     PstdKeyExt:=keycode;
                     if  varlock=false then Postmessagew(msg^.hwnd,WM_KEYDOWN,8,msg^.lparam); //enbale auto repeat feature

                       Postmessagew(msg^.hwnd,WM_KEYDOWN,8,msg^.lparam);
                       if AddDelete then  postmessagew(msg^.hwnd,WM_KEYDOWN,8,msg^.lparam);//makes publisher work but not others

                       Postmessagew(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
                     varlock:=true;

               end
          else   begin
            pstdkey:=msg^.wparam;
            PstdKeyExt:=keycode;
             postmessagew(msg^.hwnd,WM_KEYDOWN,8,msg^.lparam);
            if AddDelete then  postmessagew(msg^.hwnd,WM_KEYDOWN,8,msg^.lparam);//makes publisher work // for testing on publisher ,comment out if it does not work
            if keycode=0 then begin
             postmessagew(msg^.hwnd,WM_DEADCHAR,keycode,msg^.lparam);
            end else begin
           postmessagew(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
           end;
       
             varlock:=true;
         end;


   end;
 Procedure SendToWordW(var Msg:pmsg);
   begin
         if (DeletePreviousCharacter=1)and (KbLayout<>KBTypeWritter) then
               begin
                      pstdkey:=msg^.wparam;
                      PstdKeyExt:=keycode;
                     if  varlock=false then Postmessagew(msg^.hwnd,WM_CHAR,8,msg^.lparam);
                      Postmessagew(msg^.hwnd,WM_CHAR,8,msg^.lparam);
                      Postmessagew(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
                      varlock:=true;
                    end
          else   begin
            pstdkey:=msg^.wparam;
            PstdKeyExt:=keycode;
            Postmessagew(msg^.hwnd,WM_CHAR,8,msg^.lparam);
            if keycode=0 then begin
             postmessagew(msg^.hwnd,WM_DEADCHAR,keycode,msg^.lparam);
            end else begin
             postmessagew(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
            end;
            varlock:=true;
          end;

   end;
 Procedure SendToExcelW(var Msg:pmsg);
   begin
           if (DeletePreviousCharacter=1)and (KbLayout<>KBTypeWritter) then
               begin
                     pstdkey:=msg^.wparam;
                     PstdKeyExt:=keycode;
                    if  varlock=false then begin
                     Postmessagew(msg^.hwnd,WM_KEYDOWN,8,msg^.lparam);
                    end;
                  Postmessagew(msg^.hwnd,WM_KEYDOWN,8,msg^.lparam);

                  if  (varlock=false) and not(AddDelete)  then Postmessagew(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);

                    Postmessagew(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
                    Postmessagew(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
                  if AddDelete then begin  //Adodbe imageready only

                    postmessagew(msg^.hwnd,WM_KEYDOWN,8,msg^.lparam);
                    Postmessagew(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
                    Postmessagew(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
                    Postmessagew(msg^.hwnd,WM_DEADCHAR,keycode,msg^.lparam);
                   end;
                   varlock:=true;
                end
          else   begin
            pstdkey:=msg^.wparam;
            PstdKeyExt:=keycode;

              postmessagew(msg^.hwnd,WM_KEYDOWN,8,msg^.lparam);

            if keycode=0 then begin

             postmessagew(msg^.hwnd,WM_DEADCHAR,keycode,msg^.lparam);
             postmessagew(msg^.hwnd,WM_DEADCHAR,keycode,msg^.lparam);
            end else begin
             postmessagew(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
             postmessagew(msg^.hwnd,WM_CHAR,keycode,msg^.lparam);
            end;
            varlock:=true;
           end;


   end;
   //adjust editor type for unicode and ascii
 procedure AdjustEditor;
  begin
     if currEdtr=keyconstants.Auto then exit;
     if currFontmode=keyconstants.UNICODE then begin
        case CurrEdtr of
        keyconstants.WordPad: CurrEdtr:=keyconstants.WordPadW;
        keyconstants.Word: CurrEdtr:=keyconstants.WordW;
        keyconstants.Excel: CurrEdtr:=keyconstants.ExcelW;
       end;
     end
     else begin
        case CurrEdtr of
        keyconstants.WordPadW: CurrEdtr:=keyconstants.WordPad;
        keyconstants.WordW: CurrEdtr:=keyconstants.Word;
        keyconstants.ExcelW: CurrEdtr:=keyconstants.Excel;
       end;

     end;

  end;
 Procedure ProcessMessage(var CurrMsg:pmsg;var CurrEvnt:TMsgEvent);
    begin
    if ((CurrEvnt=EVNT_UP)or (CurrEvnt=EVNT_DOWN)) and (currFontmode<>keyconstants.UNICODE) then begin
       varlock:=false;   // for wazema system fonts where main key is itself a combination of other characters
    end
    else if (CurrEvnt=EVNT_CHAR) then
       begin
     //  if (MainKeyExt=1) and (pstdkeyext=mynum)  then exit;
       if (IsNewKey) and (KbLayout=KBTypeWritter) then Varlock:=false;
       if (IsNewKey) and (KbLayout=KBEtStandard) then Varlock:=false;
       if (currFontmode=keyconstants.UNICODE) and ((CURRMSG^.WPARAM=KEYCONSTANTS.VK_ENTER))  then exit;

  //  if ((varlock=false) AND (currFontmode=keyconstants.UNICODE)) OR (currFontmode=keyconstants.ASCII) then begin
     if  (currFontmode=keyconstants.UNICODE) and (varlock=false) then begin
        keymapper.SetFontFamily(CurrFont);
        mynum:=CurrMsg^.wParam;
        KeyMapper.KeyState(IsNewKey);//typewritter
        keycode:=keymapper.GetKeyCode(mynum,IsNewkey,KbLayout);
        Extension:=AddExtension;
        DelPrev:=DeletePreviousCharacter;
     end
     else if (currFontmode=keyconstants.ASCII)  then begin
        keymapper.SetFontFamily(CurrFont);
        mynum:=CurrMsg^.wParam;
        KeyMapper.KeyState(IsNewKey);//typewritter
        MainKeyExt:=KeyMapper.IsMainKeyExtension;

        IF ((KbLayout<>KBTypeWritter)or((KbLayout=KBTypeWritter)and(pstdkeyext<>mynum))) THEN BEGIN
           keycode:=keymapper.GetKeyCode(mynum,IsNewkey,KbLayout);
        END;
          Extension:=AddExtension;
          DelPrev:=DeletePreviousCharacter;

       if ((DelPrev=2)and ((KbLayout=KBTypeWritter)and(KeyMapper.IsKeyVowel=true)and (Extension=0) ) ) then begin   //and (pstdkeyext<>mynum)
           Extension:=KeyCode;
           KeyCode:=KeyMapper.TypeWritterMainKey;
       end;
     {if ((DelPrev=3)and (KbLayout=KBEtStandard) ) then begin   //and (pstdkeyext<>mynum)
         //Extension:=KeyCode;
         //KeyCode:=KeyMapper.TypeWritterMainKey;
         DeletePreviousCharacter:=0;
     end; }
     end;  //unicode-ascii if else
     AdjustEditor;
      case currEdtr of
          Word:begin
           if ((CurrMsg^.Wparam<>PstdKey) and (CurrMsg^.Wparam<>PstdKeyExt)) then begin //or ((MainKeyExt=1) and (CurrMsg^.Wparam<>PstdKeyExt)) then begin
               SendToWordEdtr(CurrMsg);
           end;
            end;
          GeneralW: ;
           //if (CurrMsg^.Wparam<>pstdkey)and  (CurrMsg^.Wparam<>PstdKeyExt)and  (CurrMsg^.Wparam<>8) then  SendToUnicodeMap1(CurrMsg);
          Excel:
           if (CurrMsg^.Wparam<>PstdKey) and (CurrMsg^.Wparam<>PstdKeyExt) then SendToExcelEdtr(CurrMsg);
          WordPad:
           if (CurrMsg^. Wparam<>PstdKey) and (CurrMsg^.Wparam<>PstdKeyExt) then SendToWordPadEdtr(CurrMsg);
          General:
           if (CurrMsg^.Wparam<>PstdKey) and (CurrMsg^.Wparam<>PstdKeyExt) and (CurrMsg^.Wparam<>0)then SendToGeneralEdtr(CurrMsg);
          WordW:
           if  (CurrMsg^.Wparam<>pstdkey) and (CurrMsg^.Wparam<>PstdKeyExt)and  (CurrMsg^.Wparam<>8) then  SendToWordW(CurrMsg);
          WordPadW:
           if (CurrMsg^.Wparam<>pstdkey) and  (CurrMsg^.Wparam<>PstdKeyExt)and  (CurrMsg^.Wparam<>8) then  SendToWordPadW(CurrMsg);
          ExcelW:
           if (CurrMsg^.Wparam<>pstdkey)and  (CurrMsg^.Wparam<>PstdKeyExt)and  (CurrMsg^.Wparam<>8) then  SendToExcelW(CurrMsg);
        end;
     end
    end;

end.

