program soal2;
uses crt;

var 
suhu : array [1..50] of real;
demam, i, n : integer;
totalSuhu, MAX : real;

begin clrscr;
    //input data
    repeat
        write('masukkan banyak pasien: '); readln(n);
        if (n > 50) or (n <= 0) then
        begin
            writeln('angka yang dimasukan diluar range 1-30');
            writeln('masukkan kembali...');
            writeln;
        end;
    until (n>0) and (n<= 50);
    
    
    demam := 0;
    totalSuhu := 0;
    for i := 1 to n do
    begin
        writeln('pasien ke-', i); 
        write('masukkan suhu: '); readln(suhu[i]);
        totalSuhu := totalSuhu + suhu[i];
        if suhu[i] >= 37.5 then
        begin
            demam := demam + 1;
        end;
        writeln;
    end;

    MAX := suhu[1];
    for i := 2 to n do
    begin
        if suhu[i] >= MAX then
        begin
            MAX := suhu[i];
        end;
    end;

    clrscr;
    writeln('--------rekap data----------');
    writeln('rata-rata suhu pasien: ', totalSuhu/n :0:2);
    writeln('suhu tertinggi: ', MAX:0:2);
    writeln('jumlah yang demam: ', demam);

end.