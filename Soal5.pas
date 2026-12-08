program Soal5;
uses crt;
var 
n : integer;

procedure garis;
begin
    writeln('==============================================');
end;

begin
repeat
    clrscr;
    garis;
    writeln('Program perhitungan dengan menu interaktif');
    garis;
    garis;
    writeln('1. Hitung faktorial N!');
    writeln('2. Cek Bilangan Ganjil/Genap');
    writeln('3. Hitung Rata Rata 3 Nilai');
    writeln('4. Keluar');
    writeln('--------------------------');
    write('Masukkan Pilihan (1-4) : ');
    readln(n);

    case n of
   1 : begin 

   
until n = 4;
end.