unit GeezMapper;

interface
 function GetMainKey(MainKey:longint):Longint;
 function GetSecondary(MainKey,SecondKey:longint):Longint;
implementation
 uses
  KeyConstants;
 var
  CurrMainKey:Longint;

 function GetSecondary(MainKey,SecondKey:longint):Longint;
  begin
       Result:=0;

  end;
 function GetMainKey(MainKey:longint):Longint;

  begin
     case MainKey of
      VK_SA:
        CurrMainKey:=65;
      VK_SB:
        CurrMainKey:=65;
     end;
     result:=CurrMainKey;
  end;
end.
