program Soal1;
uses crt;
var 
n, i: integer;

begin
write('masukkan nilai n: ');
readln(n);
    
    for i := 1 to n do 
    begin 
       if (i mod 2 <> 0) then 
       begin
        for n := 1 to i do 
             write('1');
            
       end

       else
       begin
          for n := 1 to i do 
             write('0');
       end;
       writeln;
    end;
end.