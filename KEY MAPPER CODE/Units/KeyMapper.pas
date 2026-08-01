unit KeyMapper;
   // recives data in global character format and calls the appropriate
   // font file suited to process the message
interface
 uses eventsprc,KeyConstants;
  function DeletePreviousCharacter:LongInt;
  function AddExtension:LongInt;
  function GetKeyCode(var KeyCode:LongInt;var IsVowel:Boolean;var KBLayout:TKeyBoardMode):Integer;
  function GetPrevKey():Integer;
  procedure SetFontFamily(var FontTypeUsed:TFontType);
 //procedure SetFontFamilyVB(FontTypeUsed:Integer);
 //procedure SetKeyBoardMappingModeVb(KeyBoardMappingMode:integer);
  procedure SetKeyBoardMappingMode(KeyBoardMappingMode:TKeyBoardMode);
  function IsKeyVowel:Boolean;
  procedure KeyState(var NewKey:Boolean);
  function TypeWritterMainKey:Integer;//for typewritter mode only
  function IsMainKeyExtension:LongInt;
implementation
uses
  GeezMapper ,//'Units\GeezMapper.pas',
  AgaphariMapper,// in 'Units\AgaphariMapper.pas',
  PowerGeezMapper, VisualGeezMapper,AlpasMapper,NciMapper,
  FedelMapper,VG2000Mapper,Nci2000Mapper,SamawarfaMapper,
  AlpasNewMapper,AlexEthMapper,Wazema1,Wazema2,
  Unicode,//mapps to unicode characters
  KeyBoardLayout;// in 'Units\KeyBoardLayout.pas';
   // SysUtils,
var
 KbMode:TKeyBoardMode;
 FontUsed:TFontType;
 PrevKey:LongInt;
 IsControlChar,VowelKey,IsNewKey,KBStandardVowel:Boolean;
  OverRideDeletePreviousKey:Boolean;//for ethiopian standard layout
 //true if we have to deleter previous character displayed
 procedure KeyState(var NewKey:Boolean);
begin
   IsNewKey:=NewKey;
end;
 function IsKeyVowel:Boolean;
 begin
     Result:=VowelKey;
 end;
 function TypeWritterMainKey:Integer;
var
 temp:Longint;
 temp2:boolean;
begin
  //result:=keyboardlayout.GetMainKey;
  temp:=keyboardlayout.GetMainKey;
  temp2:=false;//keyboardlayout.IsOtherChar;
   result:=0;
  case fontused of
    FAgaphari:result:=agaphariMapper.GetMainKey(temp,temp2);
    FAlpas:result:=AlpasMapper.GetMainKey(temp,temp2);
    FGeez:result:=PowerGeezMapper.GetMainKey(temp,temp2);
    FUnicode:result:=0;//Unicode.HasExtension;  no extension for unicode characters
    FSamaWarfa:result:=SamawarfaMapper.GetMainKey(temp,temp2);
    FFedel:Result:=FedelMapper.GetMainKey(temp,temp2);
    FVisualGeez:Result:=VisualGeezMapper.GetMainKey(temp,temp2);
    FNci:result:=NciMapper.GetMainKey(temp,temp2);
    FNci2000:Result:=Nci2000Mapper.GetMainKey(temp,temp2);
    FAlpasNew:Result:=AlpasNewMapper.GetMainKey(temp,temp2);
    FAlex:Result:=AlexEthMapper.GetMainKey(temp,temp2);
    Fwazema1:Result:=Wazema1.GetMainKey(temp,temp2);
    Fwazema2:Result:=Wazema2.GetMainKey(temp,temp2);
    end;
end;
 function IsMainKeyExtension:LongInt;

 begin
   if fontused= FWazema1 then
   begin
     IsMainKeyExtension:=Wazema1.MainKeyExtStatus;
    end
   else if fontused= FWazema2 then
   begin
     IsMainKeyExtension:=Wazema2.MainKeyExtStatus;
    end
   else begin
    IsMainKeyExtension:=0;
   end;

 end;
 function DeletePreviousCharacter:LongInt;
 var
  Status:Boolean;
 begin
  result:=0;
   case fontused of
    FAgaphari:
     begin
       Status:=agaphariMapper.DeletePreviousChar;
       if status=true then
        begin
         result:=1
        end
       else
        begin
         result:=2
        end;
     end;
    FAlex:
     begin
       Status:=AlexEthMapper.DeletePreviousChar;
       if status=true then
        begin
         result:=1
        end
       else
        begin
         result:=2
        end;
     end;
    FAlpasNew:
      begin
       Status:=AlpasNewMapper.DeletePreviousChar;
       if status=true then
        begin
         result:=1
        end
       else
        begin
         result:=2
        end;
     end;
    FNci2000:
      begin
       Status:=Nci2000Mapper.DeletePreviousChar;
       if status=true then
        begin
         result:=1
        end
       else
        begin
         result:=2
        end;
     end;
    FVG2000:
      begin
       Status:=VG2000Mapper.DeletePreviousChar;
       if status=true then
        begin
         result:=1
        end
       else
        begin
         result:=2
        end;
     end;
    FAlpas:
       begin
       Status:=AlpasMapper.DeletePreviousChar;
       if status=true then
        begin
         result:=1
        end
       else
        begin
         result:=2
        end;
     end;
    FFedel:
      begin
        Status:=FedelMapper.DeletePreviousChar;
       if status=true then
        begin
         result:=1
        end
       else
        begin
         result:=2
        end;

      end;
    FGeez:
      begin
        Status:=powergeezMapper.DeletePreviousChar;
       if status=true then
        begin
         result:=1
        end
       else
        begin
         result:=2
        end;

      end;
    FUnicode:
     begin
      Status:=Unicode.DeletePreviousChar;
       if status=true then  begin
         result:=1
       end
       else  begin
         result:=2
       end;
       
      end;
    FSamaWarfa:
      begin
       Status:=SamawarfaMapper.DeletePreviousChar;
       if status=true then
        begin
         result:=1
        end
       else
        begin
         result:=2
        end;
     end;
    FVisualGeez:
      begin
       Status:=VisualGeezMapper.DeletePreviousChar;
       if status=true then
        begin
         result:=1
        end
       else
        begin
         result:=2
        end;
     end;
     FWazema1:
      begin
       Status:=Wazema1.DeletePreviousChar;
       if status=true then
        begin
         result:=1
        end
       else
        begin
         result:=2
        end;
     end;
     FWazema2:
      begin
       Status:=Wazema2.DeletePreviousChar;
       if status=true then
        begin
         result:=1
        end
       else
        begin
         result:=2
        end;
     end;
    FNci:
       begin
       Status:=NciMapper.DeletePreviousChar;
       if status=true then
        begin
         result:=1
        end
       else
        begin
         result:=2
        end;
     end;
    end;
    if(KbMode=TKeyBoardMode.KBEtStandard)then begin
      if(OverRideDeletePreviousKey) then  result:=3;
    end;

 end;
 //Return 0 if not extension, extension ascii code otherwise
 function AddExtension:LongInt;
 begin
  result:=0;
   case fontused of
    FAgaphari:result:=agaphariMapper.HasExtension;
    FAlpas:result:=AlpasMapper.HasExtension;
    FGeez:result:=PowerGeezMapper.HasExtension;
    FUnicode:result:=0;//Unicode.HasExtension;  no extension for unicode characters
    FSamaWarfa:result:=SamawarfaMapper.HasExtension;
    FFedel:Result:=FedelMapper.HasExtension;
    FVisualGeez:Result:=VisualGeezMapper.HasExtension;
    FNci:result:=NciMapper.HasExtension;
    FVG2000:Result:=VG2000Mapper.HasExtension;
    FNci2000:Result:=Nci2000Mapper.HasExtension;
    FAlpasNew:Result:=AlpasNewMapper.HasExtension;
    FAlex:Result:=AlexEthMapper.HasExtension;
    FWazema1:Result:=Wazema1.HasExtension;
    FWazema2:Result:=Wazema2.HasExtension;
    end;
 end;
 procedure SetKeyBoardMappingMode(KeyBoardMappingMode:TKeyBoardMode);
 begin
   kbmode:=KeyBoardMappingMode;
 end;
 {procedure SetKeyBoardMappingModeVb(KeyBoardMappingMode:integer);
 begin
    case KeyBoardMappingMode of
       0:kbmode:= KBProfidel;
       1:kbmode:= KBVisualGeez;
       2:kbmode:= KBTypeWritter;
     end;
 end; }
 procedure SetFontFamily(var FontTypeUsed:TFontType);
 begin
   FontUsed:=FontTypeUsed;
 end;
{procedure SetFontFamilyVB(FontTypeUsed:Integer);
 begin
   //FontUsed:=FontTypeUsed;
   case FontTypeUsed of
    0:FontUsed:=FAgaphari;
    1:FontUsed:=FAlpas;
    2:FontUsed:=FGeez;
    3:FontUsed:=FUnicode;
    4:FontUsed:=FSamaWarfa;
    5:FontUsed:=FVisualGeez;
    end;
 end; }
Function GetPrevKey():Integer;
 begin
     result:=PrevKey;
 end;
Function GetKeyCode(var KeyCode:LongInt;var IsVowel:Boolean;var KBLayout:TKeyBoardMode):Integer;
 var
  Index:Longint;
  KeyVowel,PerviousKeyDead:Boolean;
  temp:LongInt;
  EthStandardPreviouskey:LongInt;
 begin
    temp:=0;
    Result:=0;
    PerviousKeyDead:=KeyBoardLayout.IsMainKeyDead;
    EthStandardPreviouskey:=KeyBoardLayout.GetMainKey;

    Index:=keyboardlayout.GetCharKeyCode(KBLayout,integer(keyCode),IsNewKey);
    KeyVowel:=keyboardlayout.IsKeyVowel;

    //**** supportcode for ethiopian keyboard layout only
   // OverRideDeletePreviousKey:=false;
    if(KBLayout=KBEtStandard) and (KeyBoardLayout.IsMainKeyDead=true)then begin
       //OverRideDeletePreviousKey:=true;
       result:=0;        //for ethiopian standard layout, kill dead key

       index:=0;
       KeyVowel:=false;
       KBStandardVowel:=true;
       exit;
       // IsControlChar:=true;
    end
    else if(KBLayout=KBEtStandard)  and (KBStandardVowel) then begin
       KeyVowel:=true;
       temp:=Index;  //set main key
       Index:=SADES;
       OverRideDeletePreviousKey:=true;
        KBStandardVowel:=false;
    end
    else if(KBLayout=KBEtStandard) and (EthStandardPreviouskey=ETHIOPIA_STANDARD_MODIFIER_C_COMMA) then begin
       //KeyVowel:=false;
       //OverRideDeletePreviousKey:=true;
    end;


    // ****END support Code for ethiopian keyboard layout******
    if (KbLayOut=KBTypeWritter)and(KeyVowel=true) then temp:=KeyBoardlayout.GetMainKey;
    VowelKey:=keyVowel;

    case fontused of
    FAgaphari:
     begin
       if (keyvowel=true) then begin
        if temp=0 then temp:= AgaphariMapper.GetLastMainKey;
         result:=AgaphariMapper.GetSecondary(temp,Index);
        end
       else  begin
        PrevKey:= index;
        IsControlChar:=keyboardlayout.IsOtherChar;
        if index=UNKNOWN_KEY then begin
            index:=0;  temp:=0;
            result:=AgaphariMapper.GetSecondary(temp,Index);
        end
        else begin
             result:=AgaphariMapper.GetMainKey(index,IsControlChar);
         end;

        end;
     end;
    FAlpas:
       begin
       if (keyvowel=true) then begin
        if temp=0 then temp:= AlpasMapper.GetLastMainKey;
        result:=AlpasMapper.GetSecondary(temp,Index);
        end
       else  begin
        PrevKey:= index;
        IsControlChar:=keyboardlayout.IsOtherChar;
        if index=UNKNOWN_KEY then begin
            index:=0;  temp:=0;
            result:=AlpasMapper.GetSecondary(temp,Index);
        end
        else begin
             result:=AlpasMapper.GetMainKey(index,IsControlChar);
         end;

        end;
     end;
    FAlpasNew:
      begin
       if (keyvowel=true) then begin
        if temp=0 then temp:= AlpasNewMapper.GetLastMainKey;
        result:=AlpasNewMapper.GetSecondary(temp,Index);
        end
       else  begin
        PrevKey:= index;
        IsControlChar:=keyboardlayout.IsOtherChar;
        if index=UNKNOWN_KEY then begin
            index:=0;  temp:=0;
            result:=AlpasNewMapper.GetSecondary(temp,Index);
        end
        else begin
             result:=AlpasNewMapper.GetMainKey(index,IsControlChar);
         end;
        
        end;
     end;
    FAlex:

       begin
       if (keyvowel=true) then begin
        if temp=0 then temp:= AlexEthMapper.GetLastMainKey;
        result:=AlexEthMapper.GetSecondary(temp,Index);
        end
       else  begin
        PrevKey:= index;
        IsControlChar:=keyboardlayout.IsOtherChar;
        if index=UNKNOWN_KEY then begin
            index:=0;  temp:=0;
            result:=AlexEthMapper.GetSecondary(temp,Index);
        end
        else begin
             result:=AlexEthMapper.GetMainKey(index,IsControlChar);
         end;

        end;
     end;

    FNci2000:
      begin
       if (keyvowel=true) then begin
        if temp=0 then temp:= Nci2000Mapper.GetLastMainKey;
        result:=Nci2000Mapper.GetSecondary(temp,Index);
        end
       else  begin
        PrevKey:= index;
        IsControlChar:=keyboardlayout.IsOtherChar;
        if index=UNKNOWN_KEY then begin
            index:=0;  temp:=0;
            result:=Nci2000Mapper.GetSecondary(temp,Index);
        end
        else begin
             result:=Nci2000Mapper.GetMainKey(index,IsControlChar);
         end;
      
        end;
     end;
    FVG2000:
      begin
       if (keyvowel=true) then begin
        if temp=0 then temp:= VG2000Mapper.GetLastMainKey;
        result:=VG2000Mapper.GetSecondary(temp,Index);
        end
       else  begin
        PrevKey:= index;
        IsControlChar:=keyboardlayout.IsOtherChar;
         if index=UNKNOWN_KEY then begin
            index:=0;  temp:=0;
            result:=VG2000Mapper.GetSecondary(temp,Index);
        end
        else begin
             result:=VG2000Mapper.GetMainKey(index,IsControlChar);
         end;
        
        end;
     end;
    FFedel:
      begin
       if (keyvowel=true) then begin
        if temp=0 then temp:= FedelMapper.GetLastMainKey;
        result:=FedelMapper.GetSecondary(temp,Index);
       // prevKey:=0;
       end
       else  begin
        PrevKey:= index;
        IsControlChar:=keyboardlayout.IsOtherChar;
        if index=UNKNOWN_KEY then begin
            index:=0;  temp:=0;
            result:=FedelMapper.GetSecondary(temp,Index);
        end
        else begin
             result:=FedelMapper.GetMainKey(index,IsControlChar);
         end;

        end;
     end;
    FGeez:
       begin
     if (keyvowel=true) then begin
       if (KbLayOut<>KBTypeWritter) then temp:= PowerGeezMapper.GetLastMainKey;
       // index:=kaeb;
        //temp:=ve;
        result:=PowerGeezMapper.GetSecondary(temp,Index);
       end
       else  begin
        PrevKey:= index;
        IsControlChar:=keyboardlayout.IsOtherChar;
        //KeyError:=false;
          if index=UNKNOWN_KEY then begin
            index:=0;temp:=0;
            result:=PowerGeezMapper.GetSecondary(temp,Index);
           end
           else begin
          //   index:=se1;
             result:=PowerGeezMapper.GetMainKey(index,IsControlChar);
            // ExpSec:=true;vowelLock:=false;
            //end;
           end;
        end;
     end;
    FNci:
      begin
       if (keyvowel=true) then begin
        if temp=0 then temp:= NciMapper.GetLastMainKey;
        result:=NciMapper.GetSecondary(temp,Index);
       // prevKey:=0;
       end
       else  begin
        PrevKey:= index;
        IsControlChar:=keyboardlayout.IsOtherChar;
         if index=UNKNOWN_KEY then begin
            index:=0;  temp:=0;
            result:=NciMapper.GetSecondary(temp,Index);
        end
        else begin
            result:=NciMapper.GetMainKey(index,IsControlChar);
         end;

        end;
     end;
    FUnicode:
     begin
       if (keyvowel=true) then begin
        if temp=0 then temp:= Unicode.GetLastMainKey;
        //temp:=4;
        result:=Unicode.GetSecondary(temp,Index)
        end
       else begin
        PrevKey:= index;
        IsControlChar:=keyboardlayout.IsOtherChar;
         if index=UNKNOWN_KEY then begin
          index:=0;
          result:=Unicode.GetMainKey(index,IsControlChar);
         end
         else begin
            result:=Unicode.GetMainKey(index,IsControlChar);
         end;
        end;
     end;
    FSamaWarfa:
      begin
       if (keyvowel=true) then begin
        if temp=0 then temp:= SamaWarfaMapper.GetLastMainKey;
        result:=SamaWarfaMapper.GetSecondary(temp,Index);
        end
       else  begin
        PrevKey:= index;
        IsControlChar:=keyboardlayout.IsOtherChar;
        if index=UNKNOWN_KEY then begin
            index:=0;  temp:=0;
            result:=SamaWarfaMapper.GetSecondary(temp,Index);
        end
        else begin
             result:=SamaWarfaMapper.GetMainKey(index,IsControlChar);
         end;
        
        end;
     end;
     FWazema1:
      begin
       if (keyvowel=true) then begin
        if temp=0 then temp:= Wazema1.GetLastMainKey;
        result:=Wazema1.GetSecondary(temp,Index);
        end
       else  begin
        PrevKey:= index;
        IsControlChar:=keyboardlayout.IsOtherChar;
        if index=UNKNOWN_KEY then begin
            index:=0;  temp:=0;
            result:=Wazema1.GetSecondary(temp,Index);
        end
        else begin
             result:=Wazema1.GetMainKey(index,IsControlChar);
         end;

        end;
     end;
     FWazema2:
      begin
       if (keyvowel=true) then begin
        if temp=0 then temp:= Wazema2.GetLastMainKey;
        result:=Wazema2.GetSecondary(temp,Index);
        end
       else  begin
        PrevKey:= index;
        IsControlChar:=keyboardlayout.IsOtherChar;
        if index=UNKNOWN_KEY then begin
            index:=0;  temp:=0;
            result:=Wazema2.GetSecondary(temp,Index);
        end
        else begin
             result:=Wazema2.GetMainKey(index,IsControlChar);
         end;

        end;
     end;
    FVisualGeez:
       begin
       if (keyvowel=true) then begin
          if temp=0 then temp:= VisualGeezMapper.GetLastMainKey;
          result:=VisualGeezMapper.GetSecondary(temp,index);
        end
       else  begin
        PrevKey:= index;
        IsControlChar:=keyboardlayout.IsOtherChar;
        if index=UNKNOWN_KEY then begin
            index:=0;  temp:=0;
            result:=VisualGeezMapper.GetSecondary(temp,Index);
        end
        else begin
             result:=VisualGeezMapper.GetMainKey(index,IsControlChar);
         end;

        end;
     end;
    end;

 end;
end.












 