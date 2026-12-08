program soal3;
uses crt;
var 
    k, o, total : longint;
    BpjsAtauTidak : char;
    n : string;

function HitungTotalBiaya(konsultasi, obat : longint):longint;
begin
    HitungTotalBiaya := konsultasi + obat;
end;


procedure CetakTagihan(nama : string; total: longint; isBPJS: char);
begin
    total := HitungTotalBiaya(k,o);
    if (isBPJS = 'Y') or (isBPJS = 'y') then
    begin
        total := 0;
    end;
    
    clrscr;
    writeln('-------tagihan--------');
    writeln('nama       : ', nama);
    writeln('total Biaya: ',total );


end;

begin clrscr;
    write('masukkan nama: '); readln(n);
    write('masukan biaya konsultasi: '); readln(k);
    write('masukkan biaya obat: '); readln(o);
    write('Apakah memakai bpjs? (y/t) : '); readln(BpjsAtauTidak);
    CetakTagihan(n, total, BpjsAtauTidak)
end.