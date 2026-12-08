program soal5;
uses crt;
var berat, tinggi, suhu, BMI : real;
pilihan : integer;


begin clrscr;
    repeat
        clrscr;
        writeln('---------------menu----------------');
        writeln('1. Indeks Massa Tubuh / BMI');
        writeln('2. Cek kategori suhu tubuh');
        writeln('3. hitung kebutuhan air minum harian');
        writeln('4. Keluar');

        write('masukkan pilihan menu: '); readln(pilihan);
        case pilihan of
            1 : begin
                    write('masukkan berat dalam kg: '); readln(berat);
                    write('masukkan tinggi dalam meter: '); readln(tinggi);
                    BMI := berat/(tinggi * tinggi);
                    writeln('BMI: ', BMI:0:2);
                    write('tekan ENTER untuk melanjutkan...');
                    readln;
                end;

            2 : begin
                    write('masukkan suhu tubuh: '); readln(suhu);
                    if suhu >= 37.5 then
                    begin
                        writeln('keterangan: Demam ');
                    end

                    else if suhu < 37.5 then
                        writeln('keterangan: normal');
                    write('tekan ENTER untuk melanjutkan...');
                    readln;
                end; 

            3 : begin
                    write('masukkan berat:'); readln(berat);
                    writeln( 'kebutuhan harian: ', berat * 30:0:2 , 'ml');
                    write('tekan ENTER untuk melanjutkan...');
                    readln;
                end; 
        end;
    
    until (pilihan = 4);
end.