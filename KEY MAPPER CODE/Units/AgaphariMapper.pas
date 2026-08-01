unit AgaphariMapper;

interface
 function GetMainKey(var MainKey:longint;var OtherChar:Boolean):Longint;
 function GetSecondary(var MainKey :longint;var SecondKey:longint):Longint;
 function DeletePreviousChar:Boolean;
 function HasExtension:LongInt;
 function GetLastMainKey:LongInt;
implementation
 uses
  KeyConstants;
 var
  CurrMainKey:Longint;
  CurrentIndex:LongInt;
  DelPrevChar:Boolean;
  Extension:LongInt;

 function GetSecondary(var MainKey:longint;var SecondKey:longint):Longint;
  begin
    DelPrevChar:=false;
    Extension:=0;
    Result:=0;
     case MainKey of
     0:
        Result:=0;
      HA1:
       begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=250 end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             Extension:=251;
             result:=58; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=58; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=253;
             result:=58; end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=59; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=60; end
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
           result:=250  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=252;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=63; end
         else if  SecondKey=keyconstants.HAMES then  begin
            result:=254;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=64;end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=65;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0  end
         else  begin
           result:=0  end;
        end;
      HA2:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=250 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=252; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=67; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=254; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=68; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=69; end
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
      ME:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=250 end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             Extension:=252;
             result:=71; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=71; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=253;
             result:=71;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=72; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=73;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0 end
         else  begin
           result:=0  end;
        end;
      SE1:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=250 end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             Extension:=252;
             result:=76; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=76; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=253;
             result:=76;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=77; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=78; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0 end
         else begin
           result:=0 end;
        end;
      RE:
         begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then  begin
             DelPrevChar:=true;
             result:=80; end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             result:=81; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=82; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=83; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=84; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=85; end
         else if  SecondKey=keyconstants.EIGTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0 end
         else begin
           result:=0 end;
        end;
      SE2:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=250 end
         else if  SecondKey=keyconstants.SALES then  begin
           result:=252;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=88; end
         else if  SecondKey=keyconstants.HAMES then begin
            result:=254;end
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
           result:=0 end
         else  begin
           result:=0 end;
        end;
      SHE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=250  end
         else if  SecondKey=keyconstants.SALES then begin
             result:=252; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=92;end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=253;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=93; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=94;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0 end
         else  begin
           result:=0 end;
        end;
      QE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=97 end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             result:=98;end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=99;end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=100; end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=101; end
         else if  SecondKey=keyconstants.SABATH then  begin
             DelPrevChar:=true;
             result:=102; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0 end
         else  begin
           result:=0 end;
        end;
      KWA:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then  begin
           DelPrevChar:=true;
           result:=105 end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             result:=106; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=107; end
         else if  SecondKey=keyconstants.HAMES then  begin
             DelPrevChar:=true;
             result:=108; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=109; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=110;end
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
           result:=250 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=252;    end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=112; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=254;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=113; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=114; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then   begin
             result:=0 end
         else  begin
           result:=0 end;
        end;
      VE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=250 end
         else if  SecondKey=keyconstants.SALES then begin
             result:=252;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=116; end
         else if  SecondKey=keyconstants.HAMES then begin
            result:=254;   end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=117; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=118; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0  end
         else begin
           result:=0  end;
        end;
      TE:
       begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then  begin
           DelPrevChar:=true;
           result:=120 end
         else if  SecondKey=keyconstants.SALES then   begin
             DelPrevChar:=true;
             result:=121;end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=122; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=123;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=124;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=125; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
           result:=0  end
         else  begin
           result:=0 end;
        end;
      CHE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=251 end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             result:=130;end
         else if  SecondKey=keyconstants.RABE then   begin
             DelPrevChar:=true;
             result:=131; end
         else if  SecondKey=keyconstants.HAMES then  begin
             DelPrevChar:=true;
             result:=132; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=133; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=134; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0   end
         else    begin
           result:=0  end;
        end;
      HA3:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           result:=250  end
         else if  SecondKey=keyconstants.SALES then  begin
           result:=252; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=137; end
         else if  SecondKey=keyconstants.HAMES then  begin
             result:=253;end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=138; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=139;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then  begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
           result:=0  end
         else   begin
           result:=0  end;
        end;
      NE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=250 end
         else if  SecondKey=keyconstants.SALES then  begin
           result:=252; end
         else if  SecondKey=keyconstants.RABE then  begin
              result:=0;        //NO KEY MAPPING
              end
         else if  SecondKey=keyconstants.HAMES then begin
              result:=254; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=171; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=0;   ////NO KEY MAPPING
           end
         else if  SecondKey=keyconstants.EIGTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0  end
         else  begin
           result:=0 end;
        end;
      GNEE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=146; end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             result:=147; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=148; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=149; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=150; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=151; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0 end
         else  begin
           result:=0  end;
        end;
      AA1:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=250  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=252; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=154;end
         else if  SecondKey=keyconstants.HAMES then  begin
              result:=254;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=155;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=156; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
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
           result:=250 end
         else if  SecondKey=keyconstants.SALES then  begin
           result:=252; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=159; end
         else if  SecondKey=keyconstants.HAMES then  begin
            result:=254;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=161;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=162;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0  end
         else  begin
           result:=0 end;
        end;
      HE:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=250 end
         else if  SecondKey=keyconstants.SALES then begin
             result:=252; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=164;  end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=253;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=165; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=166;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0  end
         else  begin
           result:=0  end;
        end;
      WE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=250  end
         else if  SecondKey=keyconstants.SALES then   begin
             DelPrevChar:=true;
             result:=173;end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=174; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=175;end
         else if  SecondKey=keyconstants.SADES then begin
             result:=250;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=176;end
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
           result:=250 end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             Extension:=252;
             result:=168; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=168;end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=253;
             result:=168;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=169;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=170; end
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
           result:=250 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=252; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=178; end
         else if  SecondKey=keyconstants.HAMES then begin
            result:=254; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=179;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=180;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0   end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0  end
         else  begin
           result:=0 end;
        end;
      GHE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=182;end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             result:=183; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=184; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=185; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=186;  end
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
           result:=0  end
         else begin
           result:=0  end;
        end;
      YE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           DelPrevChar:=true;
           result:=190   end
         else if  SecondKey=keyconstants.SALES then begin
                result:=251;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=191;end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=192; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=193; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=194; end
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
           Extension:=250;
           result:=196; end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             Extension:=252;
             result:=196; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=196; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=197;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=198; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=199;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0 end
         else begin
           result:=0 end;
        end;
      PPE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=250 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=252; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=224; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=253;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=225;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=226;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
           result:=0    end
         else  begin
           result:=0  end;
        end;
      JE:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
             DelPrevChar:=true;
             Extension:=250;
             result:=201; end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             Extension:=252;
             result:=201; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=201; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=202; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=203;end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=204;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0  end
         else  begin
           result:=0  end;
        end;
      GE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=250  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=252;end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=207; end
         else if  SecondKey=keyconstants.HAMES then begin
              result:=254; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=208; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=209; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0  end
         else  begin
           result:=0   end;
        end;
      GUA:
      // CurrMainKey:=0;  // CHARACHTER NOT DEFINED IN FONT
      ;
      TEE:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           result:=250  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=252; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=212; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=254;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=213; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=214;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0  end
         else begin
           result:=0 end;
        end;
      CHEE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           DelPrevChar:=true;
           result:=216  end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             result:=217; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=218;end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=219; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=220;end
         else if  SecondKey=keyconstants.SABATH then  begin
             DelPrevChar:=true;
             result:=221; end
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
      TEA1:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=250 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=252; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=224; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=254; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=225;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=226;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0 end
         else  begin
           result:=0  end;
        end;
      TEA2:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=250 end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             Extension:=252;
             result:=228; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=228; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=254;
             result:=228;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=229;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=230; end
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
           result:=236  end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             result:=237;end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=238;end
         else if  SecondKey=keyconstants.HAMES then  begin
             DelPrevChar:=true;
             result:=239;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=240; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=241;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0 end
         else  begin
           result:=0  end;
        end;
      P:
         begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=244 end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             result:=245; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=246; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=247; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=248; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=249; end
         else if  SecondKey=keyconstants.EIGTH then  begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0 end
         else  begin
           result:=0  end;
        end;
     else
       result:=0;
     end;
    // CurrentIndex:=0;
  end;
 function GetMainKey(var MainKey:longint;var OtherChar:Boolean):Longint;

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
      HA1:CurrMainKey:=47;
      LE:CurrMainKey:=62;
      HA2:CurrMainKey:=66;
      ME:CurrMainKey:=70;
      SE1:CurrMainKey:=75;
      RE:CurrMainKey:=79;
      SE2:CurrMainKey:=87;
      SHE:CurrMainKey:=91;
      QE:CurrMainKey:=96;
      KWA:CurrMainKey:=104;
      BE:CurrMainKey:=111;
      VE:CurrMainKey:=115;
      TE:CurrMainKey:=119;
      CHE:CurrMainKey:=35;
      HA3:CurrMainKey:=136;
      NE: CurrMainKey:=140;
      GNEE:CurrMainKey:=145;
      AA1:CurrMainKey:=153;
      KE:CurrMainKey:=187;
      HE:CurrMainKey:=163;
      WE:CurrMainKey:=172;
      AA2:CurrMainKey:=167;
      ZE:CurrMainKey:=177;
      GHE:CurrMainKey:=181;
      YE:CurrMainKey:=189;
      DE:CurrMainKey:=195;
      PPE:CurrMainKey:=223;
      JE:CurrMainKey:=200;
      GE:CurrMainKey:=206;
      GUA:CurrMainKey:=0;  // CHARACHTER NOT DEFINED IN FONT
      TEE:CurrMainKey:=211;
      CHEE:CurrMainKey:=215;
      TEA1:CurrMainKey:=231;
      TEA2:CurrMainKey:=227;
      FE:CurrMainKey:=235;
      P:CurrMainKey:=243;
      CTRL_BACKSPACE:CurrMainKey :=VK_BACKSPACE;
      CTRL_SPACE: CurrMainKey:=VK_SPACE;
      CTRL_ENTER:CurrMainKey:=VK_ENTER;
       CTRL_TAB:CurrMainkey:=VK_TAB;
      UNKNOWN_KEY:CurrMainKey:=UNKNOWN_KEY;
      //NUMBERS PROCESSOR
      NUM_ZERO:CurrMainKey:=48;

      NUM_ONE:CurrMainKey:=49;
      NUM_ETH_HUNDRED:CurrMainKey:=48;
      NUM_ETH_TEN:CurrMainKey:=37;
      NUM_ETH_ONE:CurrMainKey:=49;

      NUM_TWO:CurrMainKey:=50;
      NUM_ETH_THOUSAND:CurrMainKey:=46;
      NUM_ETH_TWENTY:CurrMainKey:=38;
      NUM_ETH_TWO:CurrMainKey:=50;

      NUM_THREE:CurrMainKey:=51;
      NUM_ETH_THIRTY:CurrMainKey:=39;
      NUM_ETH_THREE:CurrMainKey:=51;

      NUM_FOUR:CurrMainKey:=52;
      NUM_ETH_FOURTY:CurrMainKey:=40;
      NUM_ETH_FOUR:CurrMainKey:=52;

      NUM_FIVE:CurrMainKey:=53;
      NUM_ETH_FIFTY:CurrMainKey:=41;
      NUM_ETH_FIVE:CurrMainKey:=53;

      NUM_SIX:CurrMainKey:=54;
      NUM_ETH_SIXTY:CurrMainKey:=42;
      NUM_ETH_SIX:CurrMainKey:=54;

      NUM_SEVEN:CurrMainKey:=55;
      NUM_ETH_SEVENTY:CurrMainKey:=43;
      NUM_ETH_SEVEN:CurrMainKey:=55;

      NUM_EIGHT:CurrMainKey:=56;
      NUM_ETH_EIGHTY:CurrMainKey:=44;
      NUM_ETH_EIGHT:CurrMainKey:=56;

      NUM_NINE:CurrMainKey:=57;
      NUM_ETH_NINTY:CurrMainKey:=45;
      NUM_ETH_NINE:CurrMainKey:=57;
      //SPECIAL CHARACTERS TRANSLATOR
      FULL_STOP:CurrMainKey:=46;
      FULL_STOP_ETH:CurrMainKey:=36;

      COLON:CurrMainKey:=0;
      COLON_ETH:CurrMainKey:=0;

      COMMA:CurrMainKey:=44;
      COMMA_ETH:CurrMainKey:=34;

      SEMI_COLON:CurrMainKey:=0;
      SEMI_COLON_ETH:CurrMainKey:=33;

      DASH:CurrMainKey:=45;
      DASH_ETH:CurrMainKey:=0;

      EXCLAMATION:CurrMainKey:=0;
      EXCLAMATION_ETH:CurrMainKey:=0;

      QUESTION_MARK_ETH:CurrMainKey:=0;
      PARAGRAPH_SEPARATOR_ETH:CurrMainKey:=0;
      WORD_SEPARATOR_ETH:CurrMainKey:=0;

      SINGLE_QUOTE:CurrMainKey:=39;//'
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
      PERCENT:CurrMainKey:=37;//%
      CAP:CurrMainKey:=0; //^
      AMPERSAND:CurrMainKey:=38; //&
      STAR:CurrMainKey:=0;  //*
      UNDER_SCORE:CurrMainKey:=0; //_
      EQUAL:CurrMainKey:=0;  //=
      PLUS:CurrMainKey:=43; //+
      SLASH:CurrMainKey:=95; //  /
      BACK_SLASH:CurrMainKey:=0; //   \
      LESS_THAN:CurrMainKey:=0;   //<
      GREATER_THAN:CurrMainKey:=0;//>
      QUESTION_MARK:CurrMainKey:=0;//?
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
 function DeletePreviousChar:Boolean;
  begin
     result:=DelPrevChar;
  end;
 function HasExtension:LongInt;
  begin
     result:=Extension;
  end;
 function GetLastMainKey:LongInt;
  begin
      result:=CurrentIndex;
  end;

end.

