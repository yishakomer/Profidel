//ALHAMDULILAH! PRAISE BE TO ALLAH.ALAHUAKBAR , GOD IS GREAT
//THANK YOU FOR GIVING ME THE STRENGTH,KNOWLEDGE AND PATIENCE TO GO THROUGH THIS PROJECT
//Keyboard driver 6 months, Automatic font detection 12 months

library ProfidelKey;
//***********************Introduction**************************
{

   Description:KeyBoard Hooker DLL to implement keyboard driver for amharhic
               language characters.

               This library contains functions to help implement
               system Wide keyboard hook and Automatic Font Detection(recognition)
               technologies.

              Copyright© 2004 Yishak Ibrahim,Profidel Software
              Copyright© 2005,Yishak Ibrahim,Automatic Font Detection(recognition)
              Technology

  Achnowledement:I like to thank Konstantin Tretyakov (kt_ee@hotmail.com)
          for his sample code on using api's,memory mapping and hooks in delphi

 }



uses
  Windows,
  messages,
  SysUtils,


  //*******language processing sub systems
  EventsPrc in 'KEY MAPPER CODE\Units\EventsPrc.pas',
  KeyConstants in 'KEY MAPPER CODE\Units\KeyConstants.pas',
  KeyMapper in 'KEY MAPPER CODE\Units\KeyMapper.pas',
  KeyBoardLayout in 'KEY MAPPER CODE\Units\KeyBoardLayout.pas',
  EditorExpert in 'KEY MAPPER CODE\Units\EditorExpert.pas',

  //***********font mapping units  ASCII AND UNICODE ***********
  //map a keyboard key to the equivalent font code
  AgaphariMapper in 'KEY MAPPER CODE\Units\AgaphariMapper.pas',
  PowerGeezMapper in 'KEY MAPPER CODE\Units\PowerGeezMapper.pas',
  VisualGeezMapper in 'KEY MAPPER CODE\Units\VisualGeezMapper.pas',
  AlexEthMapper in 'KEY MAPPER CODE\Units\AlexEthMapper.pas',
  AlpasMapper in 'KEY MAPPER CODE\Units\AlpasMapper.pas',
  AlpasNewMapper in 'KEY MAPPER CODE\Units\AlpasNewMapper.pas',
  FedelMapper in 'KEY MAPPER CODE\Units\FedelMapper.pas',
  Nci2000Mapper in 'KEY MAPPER CODE\Units\Nci2000Mapper.pas',
  NciMapper in 'KEY MAPPER CODE\Units\NciMapper.pas',
  SamawarfaMapper in 'KEY MAPPER CODE\Units\SamawarfaMapper.pas',
  VG2000Mapper in 'KEY MAPPER CODE\Units\VG2000Mapper.pas',
  Unicode in 'KEY MAPPER CODE\Units\Unicode.pas',
  GeezMapper in 'KEY MAPPER CODE\Units\GeezMapper.pas',
  Wazema1 in 'KEY MAPPER CODE\Units\Wazema1.pas',
  Wazema2 in 'KEY MAPPER CODE\Units\Wazema2.pas';//,


  {$R *.RES}
      {$WEAKLINKRTTI ON}
       {$RTTI EXPLICIT METHODS([]) PROPERTIES([]) FIELDS([])}
  const
  //for global memory share accors all process's running
  MutexName='ProfidelMutex';
  MemShareName='ProfidelMemoryShare';


//**************Data Structures***********************//
type THookData=record
       Handle,Msg,
       hHook,hHook2:integer; //first and second hook address
       Instances:Cardinal;
       EDTR_TYPE:TEditor;
       FONT_TYPE:TfontMode;
       KB_LAYOUT:TKeyBoardMode;
       FONT:TFontType;
       //automatic font detection
       Det_Font:Boolean;  //detect font automatically
       Geez_Detected:Boolean; //
       AUTO_FONT_MODE:TfontMode;
       AUTO_FONT:TFontType;
       AUTO_HANDLE,AUTO_HANDLE_FORGROUND:Cardinal;
       LAST_MSG_SETTEXT:Boolean;
       //key repition info
       NullOut,Ignore:Boolean;
       keyCode:longint;
       LastVowel:Boolean;
      

       //callback
       CMsg:Cardinal;
       lstkey:Boolean;
       geezmode:Integer; // are we in geez mode?
      // FileHandle : Integer;
        FileHandle: TextFile

     end;
     PHookData=^THookData;



    CHARFORMAT = record
       cbSize: UINT;
       dwMask:DWORD;
       dwEffects:DWORD;
       yHeight:LONGINT;
       yOffset:LONGINT;
       crTextColor:COLORREF;
       bCharSet:BYTE;
       bPitchAndFamily:BYTE;
       lfFaceName: array[0..31] of AnsiChar;
   end;
    TagCharFormat=CHARFORMAT;
    PcharFormat=^TagCharFormat;

   var
 //Ostype

  // hook handles and info
  hHookHandle:integer;       // handle to the hook, returned by setwindoeshookex
  hHookHandle2:integer;  //secondary hook handle
  hLibraryHandle:integer;
  hCallBack,      // handle to the callback procedure
  hcallBack2:TFNHookProc;  // handle to the callback procedure 2
  Msg:PMsg;

  InGeezMode:Boolean;

  Dummy:Longint;
  Tempflag,TempFontFlag:Boolean;
  //temporary for auto font detection
  TEMP_FONT_MODE:TfontMode;
  TEMP_FONT_TYPE:TFontType;


  EVNT_TYPE:TMsgEvent;
  Temp_FGnd:Cardinal;

  //font detection
   fontObj:PLogFont;
   fontname:pchar;


   PlatFormOs:Tos;   //platform the software is running
   SaveExit: Pointer;

   //memory mapping
   MyMutex, //Synchronization Mutex Handle
   MemShare:Cardinal;  //Memory-Mapped File handle
   MyData:PHookData;   //Library-Shared Data


  // D5 Fixes this problem;
 // {$IFNDEF COMPILER_5_UP}
 // ControlWord:integer;
 // {$ENDIF}

//font detection(recognition) hook callback procedure
function KbdHookFont(hCode,wParam,lParam:LongInt):Longint;stdcall;
var
    FMsg:PCWPRetStruct;
 begin
    try
     // WaitForSingleObject(MyMutex,INFINITE); //Synchronize
       if (hCode<0)  then    // never process , and pass it to the next hook
         begin
            Result:=CallNextHookEx(myData^.hHook2,hCode,wParam,lParam);
            exit;
         end
       else if (hCode=HC_ACTION) then begin
            if (lparam =0)then
                 begin
                    Result:=CallNextHookEx(myData^.hHook2,hCode,wParam,lParam);
                    exit;
                 end;
            Fmsg:=PCWPRetStruct(lparam);
            if (MyData^.geezmode=0)then begin
              Result:=CallNextHookEx(MyData^.hHook2,hCode,wParam,lParam);
              exit;
            end;

           if (Fmsg^.message=WM_SETFOCUS)and (MyData^.Geez_Detected=true) then
            begin
                 MyData^.Geez_Detected:=False;
                 myData^.AUTO_HANDLE_FORGROUND:=Temp_FGnd;
                 MyData^.LastVowel:=false;
                 MyData^.ignore:=true;
                 myData^.NullOut:=false;
                 Result:=CallNextHookEx(MyData^.hHook2,hCode,wParam,lParam);
                 exit;
           end
           else if (Fmsg^.message=WM_SETTEXT)  or(Fmsg^.message=WM_SETFONT) or
            (Fmsg^.message=CB_FINDSTRINGEXACT) or(Fmsg^.message=CB_FINDSTRING) then begin
               Temp_FGnd:=GetForegroundWindow;
                if (IsChild(Temp_FGnd,Fmsg^.hwnd)<>false)or(Temp_FGnd=Fmsg^.hwnd) then begin //optimization for fast code by filtering unnecessary msg
                   dummy:=1;
                   fontname:='No font';
                   if FMSG^.message=WM_SETFONT then begin
                          dummy:=GetObject(HGDIOBJ(Fmsg^.wparam),60,fontObj);
                          if (dummy=0) then begin
                               Result:=CallNextHookEx(MyData^.hHook2,hCode,wParam,lParam);
                               exit;
                          end;
                          if fontobj^.lfFaceName<>nil then begin
                             if Not((MyData^.LAST_MSG_SETTEXT=true) and(MyData^.Geez_Detected=true)) then begin
                               fontname:=fontobj^.lfFaceName;
                             end;
                          end;
                          MyData^.LAST_MSG_SETTEXT:=false;
                   end
                  else begin
                         fontname:=pchar(Fmsg^.lparam);
                          if Fmsg^.message=WM_SETTEXT then begin
                             MyData^.LAST_MSG_SETTEXT:=true;
                          end
                          else if Fmsg^.message=WM_SETFOCUS then begin
                             MyData^.LAST_MSG_SETTEXT:=true;
                          end
                          else begin
                           MyData^.LAST_MSG_SETTEXT:=false;
                          end;
                  end;
                if fontname=nil then begin
                       Result:=CallNextHookEx(MyData^.hHook2,hCode,wParam,lParam);
                       exit;
                 end;
                if EditorExpert.IsGeezFont(fontname,dummy) then begin
                  if (Fmsg^.lResult=CB_ERR)or  //make sure the item is set
                     (Fmsg^.lResult= CB_ERRSPACE)or
                     ((Fmsg^.lResult=0) and (Fmsg^.message=WM_SETTEXT)) then
                   begin
                       MyData^.Geez_Detected:=False;
                       MyData^.LastVowel:=false;
                       MyData^.ignore:=true;
                       myData^.NullOut:=false;
                  end
                  else begin
                      MyData^.Geez_Detected:=true;
                      MyData^.AUTO_HANDLE:=Fmsg^.hwnd;
                      myData^.AUTO_HANDLE_FORGROUND:=Temp_FGnd;
                      MyData^.AUTO_FONT_MODE:=EditorExpert.GetFontMode;
                      MyData^.AUTO_FONT:=EditorExpert.GetFontType;
                  end;
               end
               else if (myData^.AUTO_HANDLE_FORGROUND<>Temp_FGnd) then begin
                 MyData^.Geez_Detected:=False;
                 myData^.AUTO_HANDLE_FORGROUND:=Temp_FGnd;
                 MyData^.LastVowel:=false;
                 MyData^.ignore:=true;
                 myData^.NullOut:=false;
               end
               else if (myData^.AUTO_HANDLE=Fmsg^.hwnd)  then begin
                   MyData^.Geez_Detected:=False;
                   MyData^.LastVowel:=false;
                   MyData^.ignore:=true;
                   myData^.NullOut:=false;

               end;   //editor expert
             end;  //ischild

         end;//else if

       end;
           //result:=0;
     finally

           Result:=CallNextHookEx(myData^.hHook2,hCode,wParam,lParam);

     end;  //try

 end;

//-----------------Keyboard Hook Callback Function---------------//
 //keyboard character translation hook
function KbdHook(hCode,wParam,lParam:LongInt):Longint;stdcall;
 begin
   try  begin
     // WaitForSingleObject(MyMutex,INFINITE); //Synchronize
       if (hCode<0)then    // never process , and pass it to the next hook
         begin
          Result:=CallNextHookEx(MyData^.hHook,hCode,wParam,lParam);
          exit;
         end;
       if (hCode=HC_ACTION) then begin
           if (MyData^.geezmode=0)then begin
             Result:=CallNextHookEx(MyData^.hHook2,hCode,wParam,lParam);
             exit;
           end;
           Msg:=pmsg(lParam);  //get the MSG parameter for lParam
          if  msg^.message=WM_KEYDOWN then
           begin
                      try begin
                          WaitForSingleObject(MyMutex,INFINITE); //Synchronize
                          //all code here is used to avoid key repetition for ascii
                          EVNT_TYPE:=EVNT_DOWN;
                          EventsPrc.ProcessMessage(msg,EVNT_TYPE);
                          if mydata^.FONT_TYPE=keyconstants.ASCII then begin
                             Tempflag:=keyboardlayout.IsVowelKey(LongInt(msg^.wparam));
                             myData^.NullOut:=false;
                             if (tempflag=true) and (mydata^.lastVowel=false) then begin
                                mydata^.Ignore:=true;
                             end;
                             if (tempflag=false)and(myData^.NullOut=false) then mydata^.Ignore:=false;
                             if ((MyData^.LastVowel=true)and(TempFlag=true))and (mydata^.Ignore=false) then mydata^.NullOut:=true;
                             MyData^.LastVowel:=TempFlag;
                         end; //ascii
                      end
                       finally ReleaseMutex(MyMutex);
                      end;//try
           end   //keydown
          else if  msg^.message=WM_CHAR then
           begin
                   try begin
                      WaitForSingleObject(MyMutex,INFINITE); //Synchronize
                      InGeezMode:=true;
                      TempFlag:=false;
                      EVNT_TYPE:=EVNT_CHAR;
                      if mydata^.Det_Font then begin  //automatic font detection mode
                           if MyData^.Geez_Detected then begin
                                //font detected for editors supporting mulit fonts
                                    TempFontFlag:=true;
                                    TEMP_FONT_MODE:=mydata^.FONT_TYPE;
                                    TEMP_FONT_TYPE:=mydata^.FONT;
                                    mydata^.FONT:=MyData^.AUTO_FONT;
                                    mydata^.FONT_TYPE:=MyData^.AUTO_FONT_MODE;
                            end
                            else begin  // find font if it only supports single font
                             //this code is here only for controls in programming lang like textbox
                                dummy:=sendmessage(msg^.hwnd,WM_GETFONT,0,0);
                                dummy:=GetObject(HGDIOBJ(dummy),60,fontObj);
                                if  EditorExpert.IsGeezFont(fontobj^.lfFaceName,dummy) then begin
                                     TempFontFlag:=true;
                                     TEMP_FONT_MODE:=mydata^.FONT_TYPE;
                                     TEMP_FONT_TYPE:=mydata^.FONT;
                                     mydata^.FONT:=EditorExpert.GetFontType;
                                     mydata^.FONT_TYPE:=EditorExpert.GetFontMode;
                                end
                                else begin //Automatic font detection did not detect geez font
                                    ReleaseMutex(MyMutex);
                                    Result:=CallNextHookEx(mydata^.hHook,hCode,wParam,lParam);
                                    Exit;
                                end;
                           end; //Geez Detected
                     end;  //automatic font detection
                  if mydata^.FONT_TYPE=keyconstants.ASCII then mydata^.Ignore:=false;
                  //automatic editor type identification
                  if MyData^.EDTR_TYPE=keyConstants.Auto then begin
                      dummy:=getwindowtext(GetForegroundWindow,fontname,255);
                      if dummy<0 then dummy:=0;
                         //ALHAMDULILAH (PRAISE BE TO ALLAH),FINALLY A BUG WAS FOUND IN MEMORY ALLOCATION CODE IN GETEDITORTYPE FUNCTION
                        //IT TOOK MORE THAN 8 MONTHS TO ISOLATE THE BUG.FOUND AND SOLVED IN  JUNE 03,2006 AT MIDNIGT!
                       //I PERSONALLY NAME IT THE TIME BUG!!!!
                         MyData^.Edtr_Type:= EditorExpert.GetEditorType(fontname,dummy,MyData^.FONT_TYPE,longint(msg^.hwnd));
                         Tempflag:=true;
                      end;

                  // character translation
                     if (myData^.NullOut=true)and(MyData^.KB_LAYOUT<>KBTypeWritter)  then begin
                          msg^.wparam:=WM_NULL;
                          msg^.message:=WM_DEADCHAR; //vowel repeated cancel it out
                     end
                     else
                     begin

                         EventsPrc.SetCurrEdtr(MyData^.EDTR_TYPE);
                         EventsPrc.SetFont(MyData^.FONT);
                         Eventsprc.SetAdditionalDelete(EditorExpert.AdditionalBackSpace);//for ms publisher unicode sake
                         EventsPrc.SetFontMode(MyData^.FONT_TYPE);
                         EventsPrc.SetKeyBoardLayout(MyData^.KB_LAYOUT);
                         EventsPrc.ProcessMessage(msg,EVNT_TYPE);
                         EventsPrc.ResetNewKey;
                     end;       //character translation
                   // temporily set variables reseting and reconfiguration
                    if Tempflag=true then begin
                      myData^.EDTR_TYPE:=keyConstants.Auto;
                      Tempflag:=false;
                    end;
                    if TempFontFlag=true then begin
                       mydata^.FONT:=TEMP_FONT_TYPE;
                       mydata^.FONT_TYPE:=TEMP_FONT_MODE;
                       TempFontFlag:=false;
                    end;
                end; //automatic editor identification

                finally  ReleaseMutex(MyMutex);
                end;
           end
          ELSE if  msg^.message=WM_KEYUP then
          begin
            try
                 WaitForSingleObject(MyMutex,INFINITE); //Synchronize
                 EventsPrc.SetNewKey; //for typewritter mode
                 EVNT_TYPE:=EVNT_UP;
                 EventsPrc.ProcessMessage(msg,EVNT_TYPE);
                if mydata^.Det_Font then begin  //automatic font detection mode
                    if MyData^.Geez_Detected then begin
                     // font detected for editors supporting mulit fonts
                         TEMP_FONT_MODE:=MyData^.AUTO_FONT_MODE;
                     end
                    else begin  // find font if it only supports single font
                        //this code is here only for controls in programming like textbox
                         dummy:=sendmessage(msg^.hwnd,WM_GETFONT,0,0);
                         dummy:=GetObject(HGDIOBJ(dummy),60,fontObj);
                         if  EditorExpert.IsGeezFont(fontobj^.lfFaceName,dummy) then begin
                            // TempFontFlag:=true;
                            TEMP_FONT_MODE:=EditorExpert.GetFontMode;
                         end
                         else begin
                          // font not detected  or non geez font
                            Result:=CallNextHookEx(hHookHandle,hCode,wParam,lParam);
                            Exit;
                         end;
                   end; //automatic univeral detection
                 if TEMP_FONT_MODE=keyconstants.unicode then eventsprc.ResetVarLock;
            end
            else begin
               if mydata^.FONT_TYPE=keyconstants.unicode then eventsprc.ResetVarLock;
            end;

            finally ReleaseMutex(MyMutex);
            end;
          end
      end;
     end
     except
        //exitcode:=0;
       Result:= CallNextHookEx(MyData^.hHook,hCode,wParam,lParam);
       exit;
      end;
     Result:=CallNextHookEx(MyData^.hHook,hCode,wParam,lParam);
 end;
 //**************************************************************
 //------------functions to set working configurations
 //Except for Unicode all are for backward compatibiltiiy. If an application supports
 //unicode use only unicode fonts!!!!!!!!!!
 procedure SetFont(Value:integer); stdcall
  begin
   try
     WaitForSingleObject(MyMutex,INFINITE); //Synchronize
      case value of
      0: myData^.FONT:=keyconstants.FTypeGeez;
      1: myData^.FONT:=keyconstants.FAgaphari;
      2: myData^.FONT:=keyconstants.FAlpas;
      3: myData^.FONT:=keyconstants.FGeez;
      4: myData^.FONT:=keyconstants.FUnicode;
      5: myData^.FONT:=keyconstants.FSamaWarfa;
      6: myData^.FONT:=keyconstants.FVisualGeez;
      7: myData^.FONT:=keyconstants.FAlex;
      8: myData^.FONT:=keyconstants.FCompose;
      9: myData^.FONT:=keyconstants.FEthiopic;
      10: myData^.FONT:=keyconstants.FFedel;
      11: myData^.FONT:=keyconstants.FNci;
      12: myData^.FONT:=keyconstants.FVG2000;
      13: myData^.FONT:=keyconstants.FNci2000;
      14: myData^.FONT:=keyconstants.FAlpasNew;
      15: myData^.FONT:=keyconstants.FWazema1;
      16: myData^.FONT:=keyconstants.FWazema2;
      else;
      end;
      finally ReleaseMutex(MyMutex);
    end;
 end;
 procedure SetFontType(var Value:integer); stdcall
 begin
   try
     WaitForSingleObject(MyMutex,INFINITE); //Synchronize
     case value of
      0: begin
         myData^.FONT_TYPE:=keyconstants.ASCII;
         end ;
      1: begin
         myData^.FONT_TYPE:=keyconstants.UNICODE;
         myData^.Font:=KeyConstants.FUnicode;
         end;
      else;

     end;
    finally ReleaseMutex(MyMutex);
    end;
 end;
 procedure SetKBLayout(var Value:integer); stdcall
 begin
   try
     WaitForSingleObject(MyMutex,INFINITE); //Synchronize
     case value of
      0: begin
         myData^.KB_LAYOUT:=KBProfidel;
         end ;
      1: begin
         myData^.KB_LAYOUT:=KBTypeWritter;
         end;
      2: begin
         myData^.KB_LAYOUT:=KBEtStandard;
         end;
      else;

     end;
    finally ReleaseMutex(MyMutex);
    end;
 end;
 procedure SetHybridMode(var Value:integer); stdcall
 begin
   try
     WaitForSingleObject(MyMutex,INFINITE); //Synchronize
     case value of
      0: begin
         myData^.Det_Font:=False;
         end ;
      1: begin
         myData^.Det_Font:=True;
         end;
      end;
    finally ReleaseMutex(MyMutex);
    end;
 end;
 procedure SetGeezMode(var Value:integer); stdcall
 begin
   try
      WaitForSingleObject(MyMutex,INFINITE); //Synchronize
      myData^.geezmode:=value;

    finally ReleaseMutex(MyMutex);
    end;
 end;


 // Set Editor type, Trial and error has shown that all kind of editors
 //fall into 3 catagories. This enables profidel to work on almost all applications
 //N.B. I have not come accorss an application that profidel does not work
 procedure SetEditorType(var value:integer);stdcall;
  begin
   try
    begin
    WaitForSingleObject(MyMutex,INFINITE); //Synchronize
    case value of

      0: begin
         MyData^.EDTR_TYPE:=keyconstants.wordpad;
         end;
      1: begin
         MyData^.EDTR_TYPE:=keyconstants.Word;
         end;
      2: begin
         MyData^.EDTR_TYPE:=keyconstants.Excel;
         end;
      3:begin
         MyData^.EDTR_TYPE:=keyconstants.Auto;
         end;
      else begin
         messagebox(0,'incorrect value','Invalid Setting',0);
        end;
     end;

     end;
     finally
       if MyMutex<>0 then ReleaseMutex(MyMutex);
     end;   
  end;

//-------------Functions to set and unset hook----------------//
 //------------------Function to remove global keyboard Hooks----------------//
function UnhookKeyboard:integer;stdcall;
var
 Ret:Boolean;

begin
      try
      WaitForSingleObject(MyMutex,INFINITE);
      result:=1;
      if MyData^.hHook=0 then begin
         ReleaseMutex(MyMutex);Exit;
      end;

      Ret:=UnhookWindowsHookEx(MyData^.hHook); // unhook keyboard detection
      if(PlatFormOs<>Win)then Ret:=UnHookWindowsHookEx(myData^.hHook2);// unhook font detection
     FreeLibrary(hLibraryHandle);
      if Ret=True then begin
         MyData^.hHook:=0; MyData^.Msg:=0; MyData^.Handle:=0; MyData^.hHook2:=0;
         Result:=1
         end
      else begin
         Result:=0;
      end;
     finally ReleaseMutex(MyMutex);
     end;
end;

//--------------Interface Function to Install Global Keyboard Hook--------------------
function InstallKeyboardHook(var OsType:integer):LongInt;stdcall;

  begin

     try
     WaitForSingleObject(MyMutex,INFINITE); //Synchronize
     if MyData^.hHook<>0 then begin
        Result:=-1; //already hooked
        try
          UnhookKeyboard();   //attempt to unhook

        except
           ReleaseMutex(MyMutex);
           Result:=-2; //fatal error
           Exit;
        end;

     end;
     case OsType Of
      0:PlatFormOs:=Win32;
      1:PlatFormOs:=Win;
      2:PlatFormOs:=WinNt;
      else begin
        PlatFormOs:=Win32;
      end;
      end;
   // if( MyData^.hHook<>0) then exit;
    hLibraryHandle:= LoadLibrary('ProfidelKey.dll');

   hCallBack:=TFNHookProc(GetProcAddress(hLibraryHandle, 'KbdHook'));
   hCallBack2:=TFNHookProc(GetProcAddress(hLibraryHandle, 'KbdHookFont')) ;
   Result:=SetWindowsHookEx(WH_GETMESSAGE,hCallBack,hLibraryHandle,0);

   if Result<>0 then begin
        MyData^.hHook:=Result;
        MyData^.Msg:=0;
        MyData^.Handle:=0;
        hHookHandle:=MyData^.hHook;
        if (PlatFormOs<>Win) then  begin
          MyData^.hHook2:=SetWindowsHookEx(WH_CALLWNDPROCRET,hCallBack2,hLibraryHandle,0);
         hHookHandle2:=MyData^.hHook2;
        end;

    end;
     finally
        ReleaseMutex(MyMutex);

     end;
  end;

//-----------Function to determine, whether we are already hooked-----------//
function Hooked:Integer;stdcall;
var
 temp:Boolean;
begin
     WaitForSingleObject(MyMutex,INFINITE);
     temp:=(MyData^.hHook<>0);
     if temp=true then  begin
       Result:=1;
     end
     else begin
        Result:=0;
     end;
     ReleaseMutex(MyMutex);
end;

//=========================DLL Mechanics======================//
//--------------Initialization Code--------------//
procedure EnterDLL;stdcall;
var FirstInstance:Boolean;
begin
   new(fontobj);

 //  new(fontname);THIS IS A DANGEROUS MEMORY ALLOCATION FOR USE WITH WIN32 API
 //WITH MY EXPERINCE, DO NOT USE IT WITH PCHAR, POINTER TO CHARACTERS OR STRINGS!!!!
   fontname:=AllocMem(255); // No font name greater than 255, infact windows standard is 32
 // but its good to reserve more memory, maybe we are not reading a font name in a combo!!!
  //  new(RichEdtObj);
   EVNT_TYPE:=EVNT_CHAR;

//Get a Mutex for synchronization
     MyMutex:=CreateMutex(nil,True,MutexName);
//Open Memory Share
     MemShare:=OpenFileMapping(FILE_MAP_ALL_ACCESS,False,PChar(MemShareName));
     FirstInstance:=(MemShare=0);
//If cannot open, then create
     if MemShare=0 then MemShare:=CreateFileMapping($FFFFFFFF,nil,PAGE_READWRITE,0,SizeOf(THookData),MemShareName);
     if MemShare<>0 then begin
        //we are opened for the first time...
        MyData:=MapViewOfFile(MemShare,FILE_MAP_ALL_ACCESS,0,0,0);

        if Firstinstance then with MyData^ do begin
           Handle:=0;Msg:=0;hHook:=0;Instances:=0;
           MyData^.FONT_TYPE:=keyconstants.Ascii;
           MyData^.EDTR_TYPE:=keyconstants.Auto;
           MyData^.FONT:= keyconstants.FAgaphari;
           MyData^.KB_LAYOUT:=KBProfidel;
           MyData^.CMsg:=$102;

        end;

          MyData^.Instances:=MyData^.Instances+1;

     end;
     ReleaseMutex(MyMutex);
end;
//--------------DeInitialization Code---------------//
procedure ExitDLL;stdcall;
begin
    try

      dispose(fontobj);
      freemem(fontname,255);

      WaitForSingleObject(MyMutex,INFINITE);
      MyData^.Instances:=MyData^.Instances-1;
      if (MyData^.Instances=0) then begin
         //Close shared memory file and synchronization mutex
         UnmapViewOfFile(MyData);
         CloseHandle(MemShare);
         CloseHandle(MyMutex);
      end;
        ReleaseMutex(MyMutex);
     except
        ReleaseMutex(MyMutex);
        ErrorAddr:=nil;
        exitcode:=0;
     end;

       ExitProc:=SaveExit;// restore exit procedure chain


end;


//GOOD GOD, DLL INSTABLITY HAS BEEN SOLVED THANKS TO THOSE BRAVE SOLES
//********DLL ERROR WAS DUE TO DELPHI,HOW COULD I SUSPECT! BORLAND PROGRAMMERS FORGOT TO CONSIDER
//A CASE IN MEMORY CLEANING UP CODE. Anyways the code below fixes their error
procedure madPatch_ExitThreadTLS;
var
  p: Pointer;
begin
  if @TlsLast = nil then
  Exit;
  if TlsIndex <> -1 then
  begin
  p := TlsGetValue(TlsIndex);
  if p <> nil then
  begin
  // The RTL will check the TLS value fo nil so if we Free it first then
  // set it to nil when the RTL tries to free it will find it set to nil and
  // skip it
  {$IFNDEF COMPILER_5_UP}
  // D5 and lower have already freed the TLS slot before calling this function
  // In these compilers we can't free the memory but we can nil it.
  LocalFree(Cardinal(p));
  {$ENDIF COMPILER_5_UP}
  TlsSetValue(TlsIndex, nil); // <- this fixes case, the RTL does not nil the value
  end;
  end;
end;

//-----------------DllEntryPoint----------//
procedure LibraryProc(Reason:Integer);
begin
 case Reason of
   DLL_PROCESS_DETACH:begin
        // D5 Fixes this problem;
           {$IFNDEF COMPILER_5_UP}
         //   Set8087CW(ControlWord);
          {$ENDIF}

   end;//ExitDLL;
   DLL_PROCESS_ATTACH:begin
         // D5 Fixes this problem;
           {$IFNDEF COMPILER_5_UP}
             // Set8087CW($133f);     //fixes dotnet,yahoo messenger crash
            {$ENDIF}
           end;//EnterDll;
  DLL_THREAD_DETACH:
         begin

          end;
  end; //case
end;


//-----------------Exports procedures from dll-----------------//
exports InstallKeyboardHook,UnhookKeyboard,Hooked,
        SetFont,SetEditorType,SetFontType,SetHybridMode,
        SetKBLayout,KbdHookFont,KbdHook,SetGeezMode;
//--------------------------------------------------------//
begin
  DisableThreadLibraryCalls(hinstance); //fixes problem with avid,explorer crash
  EnterDLL;
  DllProc:=@LibraryProc;
  LibraryProc(DLL_PROCESS_ATTACH);
  SaveExit :=ExitProc;  // save exit procedure chain
  ExitProc:=@ExitDll;

 end.

//bug fix history
//version 1.2 (March 17,2008) fixed problems on Microsoft VISTA , error when IE launches, error dialog
//for rundll32 etc...
//version 1.1   fixed the instability problem of delphi with applications having multiple threads
// I hope delphi programmers at BORLAND has fixed the bug that bothered me for nearly 18 months.
//October 1,2006
//  On Delphi 7 All Problems are solved , but I dont have Compiler- I Got a french Version
// and used it to Just Compile and it works. If Anybody has the compiler, I am Happly to
//have it ,Delphi 2005 Cost $3000 US Dollars   ,OR A FRENCH SPEAKER IS WELCOME
