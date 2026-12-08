program Soal4;
type
  TMahasiswa = record                           
    nama, nim: string[30];
    tugas, uas: integer;
    nilai: integer;                        
  end;
var
  data: array[1..30] of TMahasiswa;             
  tmp: TMahasiswa;                              
  n, i, j: integer;
  ada: boolean;                            
begin
  write('Masukkan jumlah siswa: ');        
  readln(n);                               
  for i := 1 to n do
  begin
    writeln('Siswa ke-', i, ':');          
    write('  Nama (satu kata): ');
    readln(data[i].nama);
    write('  Nim: ');
    readln(data[i].nim);                      
    write('  Nilai UTS: ');
    readln(data[i].tugas);                   
    write('  Nilai UAS: ');
    readln(data[i].uas);                   
    data[i].nilai := 4 * data[i].tugas + 6 * data[i].uas;  
  end;

  
  for i := 1 to n - 1 do
    for j := 1 to n - i do
      if data[j].nilai < data[j + 1].nilai then
      begin
        tmp := data[j];                    
        data[j] := data[j + 1];
        data[j + 1] := tmp;
      end;

  writeln;                                 
  writeln('Peringkat:');
  for i := 1 to n do
    writeln(i, '. ', data[i].nama, ' ', data[i].nilai div 10, '.', data[i].nilai mod 10);
    { div 10 = bagian bulat, mod 10 = 1 angka desimal }

  write('Naik >= 20 poin: ');
  ada := false;                            
  for i := 1 to n do
    if data[i].uas - data[i].uts >= 20 then
    begin
      if ada then write(', ');             
      write(data[i].nama);
      ada := true;
    end;
  if not ada then write('-');              
  writeln;

  write('Lulus: ');
  ada := false;
  for i := 1 to n do
    if data[i].nilai >= 700 then           
    begin
      if ada then write(', ');
      write(data[i].nama);
      ada := true;
    end;
  if not ada then write('-');              
  writeln;
end.