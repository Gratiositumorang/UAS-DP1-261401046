program Soal2;
var
  nilai : array[1..50] of real;
  n, i  : integer;
  total, rata, min, max : real;

begin
  repeat
    write('Masukkan jumlah mahasiswa (1-50) : ');
    readln(n);
  until (n >= 1) and (n <= 50);


  writeln;
  for i := 1 to n do
  begin
    write('Nilai siswa ke-', i, ' : ');
    readln(nilai[i]);
  end;


  total := 0;
  min := nilai[1];
  max := nilai[1];


  for i := 1 to n do
  begin
    total := total + nilai[i];
    if nilai[i] < min then
      min := nilai[i];
    if nilai[i] > max then
      max := nilai[i];
  end;


  rata := total / n;


  writeln;
  writeln('Nilai Rata-Rata kelas  : ', rata:0:2);
  writeln('Nilai terendah   : ', min:0:2);
  writeln('Nilai tertinggi  : ', max:0:2);

  readln;
end.                        