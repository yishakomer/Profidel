     //this routine is added to simplify users life
     //they can choose either type1,2 or 3 editor which works on
     //any editor type.Here simply providing simplisity

     //Additonal code For Hybride ( Automatic Font Detection Technology) is provided

unit EditorExpert;

interface
  uses
    keyconstants,messages;
    function GetEditorType(Caption:Pchar;Size:integer;CurrFont:TfontMode;WinHwnd:longint):TEditor;
    function IsGeezFont(FontName:Pchar;ReturnValue:Longint):Boolean;
    function GetFontType:TFontType;
    function GetFontMode:TFontMode;
    function AdditionalBackSpace:Boolean;
    function  ExceptionalEdtr:longint;
    function AbortAFD(WinHwnd:longint):Boolean;
implementation
   uses
     sysutils,windows;
   var
    ClassName:Pchar;
    Font_Type:TFontType;
    Font_Mode:TFontMode;
    Add_Back:Boolean;
    ExceptCode:longint;

  function  ExceptionalEdtr:longint;
  begin
     ExceptionalEdtr:=ExceptCode;
  end;
  //make an additional backspace that is send it twice
  function AdditionalBackSpace:Boolean;
  begin
    AdditionalBackSpace:=Add_Back;
  end;


 function GetEditorType(Caption:Pchar;Size:integer;CurrFont:TfontMode;WinHwnd:longint):TEditor;
  begin
      Add_Back:=false;
       if (size=0) or (Caption=nil) then begin
       //editor has no caption or title bar

                if CurrFont=Keyconstants.UNICODE then begin
                     GetEditorType:=KEYCONSTANTS.WordW;
                 end
                 else begin
                     GetEditorType:=KEYCONSTANTS.Word;
                 end;


        end
          else begin
             //add code to known editor types
            IF not (strPos(Caption,'Microsoft Excel')= nil) THEN BEGIN

                 if CurrFont=Keyconstants.UNICODE then begin
                      GetEditorType:=KEYCONSTANTS.ExcelW;
                 end
                 else begin
                     GetEditorType:=KEYCONSTANTS.Excel;
                 end;

                EXIT;
             end;
             IF not (strPos(Caption,'Adobe ImageReady')= nil) OR
                not (strPos(Caption,'ImageReady')= nil) THEN BEGIN
                  Add_Back:=true;
                 if CurrFont=Keyconstants.UNICODE then begin
                      GetEditorType:=KEYCONSTANTS.ExcelW;
                 end
                 else begin
                     GetEditorType:=KEYCONSTANTS.Excel;
                 end;

                EXIT;
             end;
               IF not (strPos(Caption,'Edit Text Description')= nil) OR
                  not (strPos(Caption,'Ulead DVD MovieFactory')= nil)OR
                  not (strPos(Caption,'Title Tool')= nil) OR
                  not (strPos(Caption,'Avid Xpress')= nil) OR
                  not (strPos(Caption,'Microsoft Word')= nil) OR
                  not (strPos(Caption,'Microsoft Access')= nil)OR
                  not (strPos(Caption,'Notepad')= nil) OR
                  not (strPos(Caption,'Button Studio')= nil)OR
                  not (strPos(Caption,'Adobe Photoshop')= nil)OR
                  not (strPos(Caption,'Dreamweaver')= nil) OR
                  not (strPos(Caption,'Crystal Reports')= nil) OR
                  not (strPos(Caption,'JewelCase')= nil) OR
                  not (strPos(Caption,'Test Font')= nil)  OR
                  not (strPos(Caption,'Avid')= nil) OR
                  not (strPos(Caption,'Mozilla Firefox')= nil) OR
                  not (strPos(Caption,'Title')= nil)
                THEN BEGIN
                      if CurrFont=Keyconstants.UNICODE then begin
                            GetEditorType:=KEYCONSTANTS.WordW;
                       end
                       else begin
                           GetEditorType:=KEYCONSTANTS.Word;
                       end;

                      EXIT;
                end;

            // special case publisher needs additional backspace for unicode
            // remove in next method by finding better implementation for unicode
            //events processing
             IF not (strPos(Caption,'Microsoft Publisher')= nil)THEN BEGIN
                Add_Back:=true;  //additional backspace required
                 if CurrFont=Keyconstants.UNICODE then begin
                   GetEditorType:=KEYCONSTANTS.WordpadW;
                 end
                else begin
                 GetEditorType:=KEYCONSTANTS.Wordpad;
                end;
                EXIT;
             end;
            //*****TODO:add additional code for known EDITOR TYPES Above


            //THE TIME BUG WAS CAUSED BY A CALL TO GETCLASSNAME
           //MEMORY ALLOCATED TO CLASSNAME WAS NOT ENOUGHT AFTERALL USING NEW() KEYWORD
           //SOLUTION WAS TO ALLOTCATE MEMORY USING ALLOCMEM WITH A SIZE OF 255 BYTES
           // WELL?.... IS THERE A WINDOWS CLASS NAME GREATER THAN 255 ? I HAVE NOT SEEN ONE!!
          GetClassName(WinHwnd,Classname,255);
          if Classname<>nil then begin
            IF (not (strPos(ClassName,'Thunder')= nil)) or (not (strPos(ClassName,'WindowsForms10.EDIT')= nil))THEN BEGIN
                 if CurrFont=Keyconstants.UNICODE then begin
                     GetEditorType:=KEYCONSTANTS.WordW;
                 end
                 else begin
                     GetEditorType:=KEYCONSTANTS.Word;
                 end;
                EXIT;
            end
             else if  not (strPos(ClassName,'VBFocusRT6')= nil) then begin
                if CurrFont=Keyconstants.UNICODE then begin
                     GetEditorType:=KEYCONSTANTS.WordpadW;
                 end
                 else begin
                     GetEditorType:=KEYCONSTANTS.WordPad;
                 end;
                EXIT;
            end
            else if  not (strPos(ClassName,'WindowsForms10.RichEdit20W')= nil) then begin //WindowsForms10.RichEdit20W
                if CurrFont=Keyconstants.UNICODE then begin
                     GetEditorType:=KEYCONSTANTS.WordpadW;
                 end
                 else begin
                     GetEditorType:=KEYCONSTANTS.WordPad;
                 end;
                EXIT;
            end;
           end;//classname
            //no matching found, return default editor type
            if CurrFont=Keyconstants.UNICODE then begin
              GetEditorType:=KEYCONSTANTS.WordpadW;
             end
            else begin
              GetEditorType:=KEYCONSTANTS.Wordpad;
            end;
          end;
    end;

  //Abort Automatic font detection
 function AbortAFD(WinHwnd:longint):Boolean;
 begin
        GetClassName(WinHwnd,Classname,255);
        if  not (strPos(ClassName,'ExploreWClass')= nil) then begin
        result:=true;
        end
        //CabinetWClass
        else if  not (strPos(ClassName,'MMCMainFrame')= nil) then begin
             result:=true;
        end
        else if  not (strPos(ClassName,'CabinetWClass')= nil) then begin
             result:=true;
        end
        else begin
          result:=false;

        end;

 end;
 function IsGeezFont(FontName:Pchar;ReturnValue:Longint):Boolean;

  begin
     if (ReturnValue=0) then begin
       result:=False;
     end
     else if (FontName=nil) and (ReturnValue>0) then begin
       result:=false;
     end     
     else if (not (strPos(FontName,GFONT1)= nil)) then begin
       Font_Type:=FSamaWarfa;Font_Mode:=ASCII;result:=true;
     end
     else if (not (strPos(FontName,GFONT2)= nil)) or
             (not (strPos(FontName,GFONT3)= nil)) or
             (not (strPos(FontName,GFONT4)= nil)) or
             (not (strPos(FontName,GFONT5)= nil)) or
             (not (strPos(FontName,GFONT6)= nil)) then begin
        Font_Type:=FAgaphari;Font_Mode:=ASCII;result:=true;
     end
     else if (not (strPos(FontName,GFONT7)= nil)) then begin
        Font_Type:=FAlex;Font_Mode:=ASCII;result:=true;
     end   
     else if (not (strPos(FontName,GFONT7)= nil)) then begin
        Font_Type:=FAlex;Font_Mode:=ASCII;result:=true;
     end
     else if (not (strPos(FontName,GFONT10)= nil)) or
             (not (strPos(FontName,GFONT12)= nil)) or
             (not (strPos(FontName,GFONT16)= nil)) then begin
         Font_Type:=FNci2000;Font_Mode:=ASCII;result:=true;
     end
     else if (not (strPos(FontName,GFONT9)= nil)) or
             (not (strPos(FontName,GFONT11)= nil)) or
             (not (strPos(FontName,GFONT15)= nil)) then begin
         Font_Type:=FNci;Font_Mode:=ASCII;result:=true;
     end
     else if (not (strPos(FontName,GFONT13)= nil))  then begin
         Font_Type:=FAlpas;Font_Mode:=ASCII;result:=true;
     end
     else if (not (strPos(FontName,GFONT14)= nil))  then begin
         Font_Type:=FAlpasNew;Font_Mode:=ASCII;result:=true;
     end
     else if (not (strPos(FontName,GFONT18)= nil)) or
            (not (strPos(FontName,GFONT19)= nil)) or
             (not (strPos(FontName,GFONT53)= nil)) or
              (not (strPos(FontName,GFONT54)= nil)) or
               (not (strPos(FontName,GFONT55)= nil)) or
                (not (strPos(FontName,GFONT56)= nil)) or
            (not (strPos(FontName,GFONT21)= nil)) then begin
         Font_Type:=FGeez;Font_Mode:=ASCII;result:=true;
     end
     else if (not (strPos(FontName,GFONT23)= nil)) or
            (not (strPos(FontName,GFONT24)= nil)) then begin
         Font_Type:=FFedel;Font_Mode:=ASCII;result:=true;
     end
     else if(not (strPos(FontName,GFONT25)= nil)) or (not (strPos(FontName,GFONT25_A)= nil)) or
            (not (strPos(FontName,GFONT26)= nil)) or
            (not (strPos(FontName,GFONT27)= nil)) or
            (not (strPos(FontName,GFONT35)= nil)) or  (not (strPos(FontName,GFONT35_A)= nil)) or
            (not (strPos(FontName,GFONT36)= nil)) or
            (not (strPos(FontName,GFONT38)= nil)) or
            (not (strPos(FontName,GFONT51)= nil)) or  (not (strPos(FontName,GFONT51_A)= nil)) or
            (not (strPos(FontName,GFONT52)= nil)) or
            (not (strPos(FontName,GFONT37)= nil)) then begin
         Font_Type:=KeyConstants.FUnicode;Font_Mode:=keyconstants.UNICODE;result:=true;
     end
     else if(not (strPos(FontName,GFONT32)= nil)) or
            (not (strPos(FontName,GFONT33)= nil)) or
            (not (strPos(FontName,GFONT34)= nil)) then begin
         Font_Type:=FVG2000;Font_Mode:=ASCII;result:=true;
     end
     else if(not (strPos(FontName,GFONT29)= nil)) or
            (not (strPos(FontName,GFONT30)= nil)) or
            (not (strPos(FontName,GFONT31)= nil)) then begin
         Font_Type:=FVisualGeez;Font_Mode:=ASCII;result:=true;

     end
     else if(not (strPos(FontName,GFONT39)= nil)) or
            (not (strPos(FontName,GFONT40)= nil)) or
            (not (strPos(FontName,GFONT41)= nil)) or
            (not (strPos(FontName,GFONT42)= nil)) or
            (not (strPos(FontName,GFONT43)= nil)) or
            (not (strPos(FontName,GFONT44)= nil)) then begin
         Font_Type:=FWazema1;Font_Mode:=ASCII;result:=true;
     end
     else if(not (strPos(FontName,GFONT45)= nil)) or
            (not (strPos(FontName,GFONT46)= nil)) or
            (not (strPos(FontName,GFONT47)= nil)) or
            (not (strPos(FontName,GFONT48)= nil)) or
            (not (strPos(FontName,GFONT49)= nil)) or
            (not (strPos(FontName,GFONT50)= nil)) then begin
         Font_Type:=FWazema2;Font_Mode:=ASCII;result:=true;
     end
     else begin
       Result:=false;
     end;

  end;
 function GetFontType:TFontType;
  begin
     Result:=Font_Type;
  end;
 function GetFontMode:TFontMode;
  begin
     Result:=Font_Mode;
  end;
 initialization
   ClassName:=AllocMem(255);
 finalization
   freemem(ClassName,255);
end.

