library Pgdrv;

{ Important note about DLL memory management: ShareMem must be the
  first unit in your library's USES clause AND your project's (select
  Project-View Source) USES clause if your DLL exports any procedures or
  functions that pass strings as parameters or function results. This
  applies to all strings passed to and from your DLL--even those that
  are nested in records and classes. ShareMem is the interface unit to
  the BORLNDMM.DLL shared memory manager, which must be deployed along
  with your DLL. To avoid using BORLNDMM.DLL, pass string information
  using PChar or ShortString parameters. }

uses
  SysUtils,
  Classes,
  KeyConstants in 'KeyConstants.pas';
 var
  CurrMainKey:Longint;
  CurrentIndex:LongInt;
  DelPrevChar:Boolean;
  Extension:LongInt;

 function GetSecondary(var MainKey:longint;var SecondKey:longint):Longint; stdcall;
  begin
    DelPrevChar:=false;
    Extension:=0;
     case MainKey of
      0:
        Result:=0;
      HA1:
       begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
            result:=60  end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             Extension:=62;
             result:=72; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=72; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=64;
             result:=72; end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=73; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=74; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0  end
         else  begin
           result:=0 end;
        end;
      LE:
         begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=60  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=61;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=76; end
         else if  SecondKey=keyconstants.HAMES then  begin
            result:=63;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=77;end
         else if  SecondKey=keyconstants.SABATH then begin
             result:=65;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=68;
            result:=76; end
         else  begin
           result:=0  end;
        end;
      HA2:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=79 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=61; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=80; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=63; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=81; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=82; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           Extension:=68;
           result:=80; end
         else  begin
           result:=0  end;
        end;
      ME:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=60 end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             Extension:=62;
             result:=84; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=84; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=64;
             result:=84;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=85; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=86;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=69;
            result:=84; end
         else  begin
           result:=0  end;
        end;
      SE1:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=60 end
         else if  SecondKey=keyconstants.SALES then  begin
            DelPrevChar:=true;
            Extension:=62;
            result:=88;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
            // Extension:=64;
             result:=88; end
         else if  SecondKey=keyconstants.HAMES then begin
            DelPrevChar:=true;
            Extension:=64;
            result:=88;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=89;end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=90;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
            Extension:=69;
            result:=88; end
         else  begin
           result:=0 end;

           end;
      RE:
         begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then  begin
             DelPrevChar:=true;
             result:=92; end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             result:=93; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=94; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=95; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=96; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=97; end
         else if  SecondKey=keyconstants.EIGTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
           result:=98 end
         else begin
           result:=0 end;
        end;
      SE2:
        begin
          If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=60 end
         else if  SecondKey=keyconstants.SALES then begin
             result:=61; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=100; end
         else if  SecondKey=keyconstants.HAMES then begin
              result:=63;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=101; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=102; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=68;
            result:=100; end
         else begin
           result:=0 end;
        end;
      SHE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=60  end
         else if  SecondKey=keyconstants.SALES then begin
             result:=61; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=104;end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=63;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=105; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=106;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=68;
            result:=104; end
         else  begin
           result:=0 end;
        end;
      QE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=108 end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             result:=109;end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=110;end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=111; end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=112; end
         else if  SecondKey=keyconstants.SABATH then  begin
             DelPrevChar:=true;
             result:=113; end
         else if  SecondKey=keyconstants.EIGTH then begin
           DelPrevChar:=true;
           result:=114 end
         else if  SecondKey=keyconstants.NINTH then begin
            DelPrevChar:=true;
            Extension:=66;
            result:=107;end
         else if  SecondKey=keyconstants.TENTH then begin
           DelPrevChar:=true;
            Extension:=67;
            result:=107; end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=115 end
         else  begin
           DelPrevChar:=true;
           result:=116 end;
        end;
      KWA:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then  begin

           result:=0 end
         else if  SecondKey=keyconstants.SALES then  begin
              result:=0; end
         else if  SecondKey=keyconstants.RABE then  begin
             result:=0; end
         else if  SecondKey=keyconstants.HAMES then  begin
              result:=0; end
         else if  SecondKey=keyconstants.SADES then begin
              result:=0; end
         else if  SecondKey=keyconstants.SABATH then begin
              result:=0;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0 end
         else  begin
           result:=0  end;
        end;
      BE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=60 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=61;    end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=118; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=63;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=119; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=120; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then   begin
             DelPrevChar:=true;
             Extension:=68;
             result:=118; end
         else  begin
           result:=0 end;
        end;
      VE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=60 end
         else if  SecondKey=keyconstants.SALES then begin
             result:=61;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=122; end
         else if  SecondKey=keyconstants.HAMES then begin
            result:=63;   end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=123; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=124; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=69;
            result:=122;  end
         else begin
           result:=0  end;
        end;
      TE:
       begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then  begin
           DelPrevChar:=true;
           result:=126 end
         else if  SecondKey=keyconstants.SALES then   begin
             DelPrevChar:=true;
             result:=43;end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=129; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=130;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=131;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=132; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
           DelPrevChar:=true;
           result:=133  end
         else  begin
           result:=0 end;
        end;
      CHE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=135 end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             result:=136;end
         else if  SecondKey=keyconstants.RABE then   begin
             DelPrevChar:=true;
             result:=137; end
         else if  SecondKey=keyconstants.HAMES then  begin
             DelPrevChar:=true;
             result:=138; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=139; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=140; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=141   end
         else    begin
           result:=0  end;
        end;
      HA3:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           result:=60  end
         else if  SecondKey=keyconstants.SALES then  begin
           result:=61; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=143; end
         else if  SecondKey=keyconstants.HAMES then  begin
             result:=63;end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=144; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=145;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=65  end
         else if  SecondKey=keyconstants.NINTH then  begin
            result:=66  end
         else if  SecondKey=keyconstants.TENTH then  begin
           result:=67 end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
            DelPrevChar:=true;
            Extension:=69;
            result:=37;  end
         else   begin
           result:=70  end;
        end;
      NE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=60 end
         else if  SecondKey=keyconstants.SALES then  begin
           result:=61; end
         else if  SecondKey=keyconstants.RABE then  begin
            DelPrevChar:=true;
             result:=147;
              end
         else if  SecondKey=keyconstants.HAMES then begin
              result:=63; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=148; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=149;
           end
         else if  SecondKey=keyconstants.EIGTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
            Extension:=69;
            result:=147; end
         else  begin
           result:=0 end;
        end;
      GNEE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
               result:=60; end
         else if  SecondKey=keyconstants.SALES then  begin
             result:=61; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=151; end
         else if  SecondKey=keyconstants.HAMES then begin
            //DelPrevChar:=true;
             result:=63; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=152; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=153; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=154 end
         else  begin
           result:=0  end;
        end;
      AA1:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=60  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=61; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=156;end
         else if  SecondKey=keyconstants.HAMES then  begin
              result:=63;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=157;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=42; end
         else if  SecondKey=keyconstants.EIGTH then begin
           DelPrevChar:=true;
           result:=183 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0 end
         else  begin
           result:=0 end;
        end;
      KE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0   end
         else if  SecondKey=keyconstants.KAEB then  begin
           result:=60 end
         else if  SecondKey=keyconstants.SALES then  begin
           result:=61; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=160; end
         else if  SecondKey=keyconstants.HAMES then  begin
            result:=63;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=161;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=162;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=65 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=66 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=67 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=68;
            result:=160;  end
         else  begin
           DelPrevChar:=true;
           result:=163 end;
        end;
      HE:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=60 end
         else if  SecondKey=keyconstants.SALES then begin
             result:=61; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=165;  end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=63;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=166; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=167;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=65 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=66 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=67 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=68;
            result:=165; end
         else  begin
           result:=70  end;
        end;
      WE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
              DelPrevChar:=true;
             result:=172;end
         else if  SecondKey=keyconstants.SALES then   begin
             DelPrevChar:=true;
             result:=169;end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=170; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=171;end
         else if  SecondKey=keyconstants.SADES then begin
             result:=60  end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=173;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0  end
         else  begin
           result:=0 end;
        end;
      AA2:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=60 end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             Extension:=62;
             result:=175; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=175;end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=64;
             result:=175;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=176;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=177; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0  end
         else begin
           result:=0 end;
        end;
      ZE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=60 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=61; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=179; end
         else if  SecondKey=keyconstants.HAMES then begin
            result:=63; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=180;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=181;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0   end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=68;
            result:=179;  end
         else  begin
           result:=0 end;
        end;
      GHE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
              DelPrevChar:=true;
              result:=255;end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             result:=184; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=185; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=186; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=187;  end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=188; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
           DelPrevChar:=true;
           result:=189  end
         else begin
           result:=0  end;
        end;
      YE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           DelPrevChar:=true;
           result:=191   end
         else if  SecondKey=keyconstants.SALES then begin
           DelPrevChar:=true;
           result:=192;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=193;end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=194; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=195; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=196; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0   end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0   end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0     end
         else   begin
           result:=0  end;
        end;
      DE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=198; end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             Extension:=61;
             result:=199; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=199; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=200;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=201; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=202;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=68;
            result:=199; end
         else begin
           result:=0 end;
        end;
      PPE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=227 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=61; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=228; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=63;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=229;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=230;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
            DelPrevChar:=true;
            Extension:=68;
            result:=228;    end
         else  begin
           result:=0  end;
        end;
      JE:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
             DelPrevChar:=true;
             result:=204; end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             Extension:=61;
             result:=205; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=205; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=206; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=207;end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=208;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=68;
            result:=205;  end
         else  begin
           result:=0  end;
        end;
      GE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=60  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=61;end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=210; end
         else if  SecondKey=keyconstants.HAMES then begin
             // DelPrevChar:=true;
              result:=63; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=211; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=212; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=65 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=66 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=67 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=213  end
         else  begin
           result:=70   end;
        end;
      GUA:
      // CurrMainKey:=0;  // CHARACHTER NOT DEFINED IN FONT
      ;
      TEE:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           result:=60  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=61; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=215; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=63;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=216; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=217;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=68;
            result:=215; end
         else begin
           result:=0 end;
        end;
      CHEE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           DelPrevChar:=true;
           result:=219  end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             result:=220; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=221;end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=222; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=223;end
         else if  SecondKey=keyconstants.SABATH then  begin
             DelPrevChar:=true;
             result:=224; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=225 end
         else  begin
           result:=0  end;
        end;
      TEA1:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=232 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=61; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=233; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=63; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=234;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=235;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
            Extension:=68;
            result:=233;end
         else  begin
           result:=0  end;
        end;
      TEA2:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=60 end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             Extension:=61;
             result:=237; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=237; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=63;
             result:=237;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=238;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=239; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0    end
         else   begin
           result:=0  end;
        end;
      FE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=241  end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             result:=242;end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=243;end
         else if  SecondKey=keyconstants.HAMES then  begin
             DelPrevChar:=true;
             result:=244;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=245; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=246;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=247 end
         else  begin
           result:=0  end;
        end;
      P:
         begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
             DelPrevChar:=true;
             result:=249 end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             result:=250; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=251; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=252; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=253; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=254; end
         else if  SecondKey=keyconstants.EIGTH then  begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            result:=69; end
         else  begin
           result:=0  end;
        end;
     else
       result:=0;
     end;
    // CurrentIndex:=0;
  end;
 function GetMainKey(var MainKey:longint;var OtherChar:Boolean):Longint;  stdcall;

  begin
   DelPrevChar:=false;
   Extension:=0;
   if (otherChar=true) then
    begin
     Result:=MainKey
    end
   else
    begin
     case MainKey of
      HA1:
       CurrMainKey:=71;
      LE:
       CurrMainKey:=75;
      HA2:
       CurrMainKey:=78;
      ME:
       CurrMainKey:=83;
      SE1:
       CurrMainKey:=87;
      RE:
       CurrMainKey:=91;
      SE2:
       CurrMainKey:=99;
      SHE:
       CurrMainKey:=103;
      QE:
       CurrMainKey:=107;
      KWA:
       CurrMainKey:=0;
      BE:
       CurrMainKey:=117;
      VE:
       CurrMainKey:=121;
      TE:
       CurrMainKey:=125;
      CHE:
       CurrMainKey:=134;
      HA3:
       CurrMainKey:=37;
      NE:
       CurrMainKey:=146;
      GNEE:
       CurrMainKey:=150;
      AA1:
       CurrMainKey:=155;
      KE:
       CurrMainKey:=159;
      HE:
       CurrMainKey:=164;
      WE:
       CurrMainKey:=168;
      AA2:
       CurrMainKey:=174;
      ZE:
       CurrMainKey:=178;
      GHE:
       CurrMainKey:=182;
      YE:
       CurrMainKey:=190;
      DE:
       CurrMainKey:=197;
      PPE:
       CurrMainKey:=226;
      JE:
       CurrMainKey:=203;
      GE:
       CurrMainKey:=209;
      GUA:
       CurrMainKey:=0;  // CHARACHTER NOT DEFINED IN FONT  
      TEE:
       CurrMainKey:=214;
      CHEE:
       CurrMainKey:=218;
      TEA1:
       CurrMainKey:=231;
      TEA2:
       CurrMainKey:=236;
      FE:
       CurrMainKey:=240;
      P:
       CurrMainKey:=248;
      CTRL_BACKSPACE:
          CurrMainKey:=VK_BACKSPACE;
      CTRL_SPACE:
          CurrMainKey:=VK_SPACE;
      CTRL_ENTER:
          CurrMainKey:=VK_ENTER;
      CTRL_TAB:
            CurrMainkey:=VK_TAB;

        //NUMBERS PROCESSOR
      NUM_ZERO:CurrMainKey:=48;

      NUM_ONE:CurrMainKey:=49;
      NUM_ETH_HUNDRED:CurrMainKey:=41;
      NUM_ETH_TEN:CurrMainKey:=48;
      NUM_ETH_ONE:CurrMainKey:=49;

      NUM_TWO:CurrMainKey:=50;
      NUM_ETH_THOUSAND:CurrMainKey:=42;
      NUM_ETH_TWENTY:CurrMainKey:=33;
      NUM_ETH_TWO:CurrMainKey:=50;

      NUM_THREE:CurrMainKey:=51;
      NUM_ETH_THIRTY:CurrMainKey:=34;
      NUM_ETH_THREE:CurrMainKey:=51;

      NUM_FOUR:CurrMainKey:=52;
      NUM_ETH_FOURTY:CurrMainKey:=35;
      NUM_ETH_FOUR:CurrMainKey:=52;

      NUM_FIVE:CurrMainKey:=53;
      NUM_ETH_FIFTY:CurrMainKey:=36;
      NUM_ETH_FIVE:CurrMainKey:=53;

      NUM_SIX:CurrMainKey:=54;
      NUM_ETH_SIXTY:CurrMainKey:=37;
      NUM_ETH_SIX:CurrMainKey:=54;

      NUM_SEVEN:CurrMainKey:=55;
      NUM_ETH_SEVENTY:CurrMainKey:=38;
      NUM_ETH_SEVEN:CurrMainKey:=55;

      NUM_EIGHT:CurrMainKey:=56;
      NUM_ETH_EIGHTY:CurrMainKey:=39;
      NUM_ETH_EIGHT:CurrMainKey:=56;

      NUM_NINE:CurrMainKey:=57;
      NUM_ETH_NINTY:CurrMainKey:=40;
      NUM_ETH_NINE:CurrMainKey:=57;
         //SPECIAL CHARACTERS TRANSLATOR
      FULL_STOP:CurrMainKey:=0;
      FULL_STOP_ETH:CurrMainKey:=58;  //to make pg users feel same ,remove on next  version

      COLON:CurrMainKey:=0;
      COLON_ETH:CurrMainKey:=0;

      COMMA:CurrMainKey:=0;
      COMMA_ETH:CurrMainKey:=0;

      SEMI_COLON:CurrMainKey:=0;
      SEMI_COLON_ETH:CurrMainKey:=38;

      DASH:CurrMainKey:=45;
      DASH_ETH:CurrMainKey:=0;

      EXCLAMATION:CurrMainKey:=33;
      EXCLAMATION_ETH:CurrMainKey:=0;

      QUESTION_MARK_ETH:CurrMainKey:=0;
      PARAGRAPH_SEPARATOR_ETH:CurrMainKey:=0;
      WORD_SEPARATOR_ETH:CurrMainKey:=58;

      SINGLE_QUOTE:CurrMainKey:=0;//'
      DOUBLE_QUOTE:CurrMainKey:=0;//"
      CURLY_BRACKET_LEFT:CurrMainKey:=0;//{
      CURLY_BRACKET_RIGHT:CurrMainKey:=0;//}
      BRACKET_LEFT:CurrMainKey:=0;   //[
      BRACKET_RIGHT:CurrMainKey:=0;  //]
      BRACE_LEFT:CurrMainKey:=40;    //(
      BRACE_RIGHT:CurrMainKey:=41;//)
      TILDE:CurrMainKey:=0; //~
      SBL_AT:CurrMainKey:=0; // @
      SHARP:CurrMainKey:=0; //#
      DOLLAR:CurrMainKey:=0;//$
      PERCENT:CurrMainKey:=0;//%
      CAP:CurrMainKey:=0; //^
      AMPERSAND:CurrMainKey:=0; //&
      STAR:CurrMainKey:=0;  //*
      UNDER_SCORE:CurrMainKey:=0; //_
      EQUAL:CurrMainKey:=44;  //=
      PLUS:CurrMainKey:=0; //+
      SLASH:CurrMainKey:=47; //  /
      BACK_SLASH:CurrMainKey:=0; //   \
      LESS_THAN:CurrMainKey:=0;   //<
      GREATER_THAN:CurrMainKey:=0;//>
      QUESTION_MARK:CurrMainKey:=59;//?
      DIAGONAL_QUOTE:CurrMainKey:=0;//`
      BAR:CurrMainKey:=0;//|
   
     else
       begin
        CurrMainKey:=0;
        //OtherChar:=true;
       end

     end;
    end;
     CurrentIndex:=MainKey;

     result:=CurrMainKey;

  end;
 function DeletePreviousChar:Boolean;  stdcall;
  begin
     result:=DelPrevChar;
  end;
 function HasExtension:LongInt;stdcall;
  begin
     result:=Extension;
  end;
 function GetLastMainKey:LongInt; stdcall;
  begin
      result:=CurrentIndex;
  end;

end.

 exports
   GetMainKey,GetSecondary,DeletePreviousChar,HasExtension,GetLastMainKey;
begin
end.
 