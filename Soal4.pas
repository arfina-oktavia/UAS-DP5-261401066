program soal4;
uses crt;

type
    Tpasien = record
    IDPasien, nama : string;
    BiayaKonsultasi, BiayaObat, TotalBayar : longint;
    end; 

var
    pasien : array [1..30] of Tpasien;
    i, n : integer;

begin clrscr;
    repeat
        write('masukkan banyak pasien: '); readln(n);
        if (n > 30) or (n <= 0) then
        begin
            writeln('angka yang dimasukan diluar range 1-30');
            writeln('masukkan kembali...');
            writeln;
        end;
    until (n>0) and (n<= 30);
    

    for i := 1 to n do
    begin
        with pasien[i] do
        begin
            writeln('pasien ke-', i);
            write('masukkan ID: '); readln(IDPasien);
            write('masukkan nama: '); readln(nama);
            write('biaya konsultasi: '); readln(BiayaKonsultasi);
            write('biaya obat: '); readln(BiayaObat);
            TotalBayar := BiayaKonsultasi + BiayaObat;
        end;
        writeln;
    end;
    
    clrscr;
    writeln('-------------rekap tagihan-------------');
    for i := 1 to n do
    begin
        with pasien[i] do
        begin
            writeln('ID pasien        : ', IDPasien); 
            writeln('Nama             : ', nama);
            writeln('Biaya Konsulatasi: ', BiayaKonsultasi);
            writeln('Biaya Obat       : ', BiayaObat);
            writeln('Total Bayar      : ', TotalBayar);
        end;
        writeln;
    end;
    
end.