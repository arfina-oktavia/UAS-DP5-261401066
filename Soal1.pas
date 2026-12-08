program soal1;
uses crt;

var n,i, j: integer;

begin clrscr;
    repeat
        write('masukkan sisi: '); readln(n);
        if (n <= 3) or (n mod 2 <> 1) then
        begin
            writeln('nilai yang dimasukkan harus ganjil dan >=3');
        end;
        writeln;
    until (n >= 3) and (n mod 2 = 1);

    //cetak pola
    for i := 1 to n do
    begin
        for j := 1 to n do
        begin
            if i = j then
            begin
                write('x ');
            end

            else
            begin
                write('# ');
            end;
        end;
        writeln;
    end;
end.