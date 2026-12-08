program Soal3;
var 

murnitugas, murniuas: real;
function HitungNilaiAkhir(tugas,uas:real):real;
begin
    murnitugas   := tugas * 0.4;
    murniuas     := uas * 0.6;

    HitungNilaiAkhir := murnitugas + murniuas;

    writeln;
    writeln('Nilai Akhir : ', HitungNilaiAkhir:0:2);
end;

procedure CekKelulusan(nama:string;nilai:real);
    begin
        if HitungNilaiAkhir >= 65 then
        writeln('LULUS');
        else
        begin
            writeln('TIDAK LULUS');
        end;
    end;

begin
   write('masukkan nilai tugas: ');
   readln(tugas);
   write('masukkan nilai uas: ');
   readln(uas);
   HitungNilaiAkhir;
   writeln;
   writeln('anda, ', CekKelulusan);
   readln;
end.