program lab3;
uses System, Crt;

var
  left, right, mid, froot: real;
  a, b, numi, exi, abserr, oerr: real;
  choise, old, prlim, prstep, prexit: integer;
  s: real;
  k: ConsoleKeyInfo;

const
  text: array[1..7] of string =
    ('1. Пределы',
     '2. Кол-во шагов',
     '3. Информация',
     '4. Численный расчёт',
     '5. Точный расчёт',
     '6. Погрешность',
     '7. Выход');

function F(x: real): real;
begin
  F := 2*x*x*x + x*x + 2*x + 14;
end;

function PF(x: real): real;
begin
  PF := (x*x*x*x)/2 + (x*x*x)/3 + x*x + 14*x;
end;

function exint(a, b: real): real;
begin
  exint := PF(b) - PF(a);
end;

function numint(a, b, s: real): real;
var
  x, sum, h: real;
  i: integer;
begin
  sum := 0.0;
  h := (b-a)/s;
  i := 0;

  while i < trunc(s) do
  begin
    x := a + (i + 0.5)*h;
    sum := sum + F(x)*h;
    i := i + 1;
  end;

  numint := sum;
end;

procedure inputLimit(var a, b, froot: real);
begin
  writeln('Нижний предел:');
  readln(a);

  writeln('Верхний предел:');
  readln(b);

  if b <= a then
    writeln('Ошибка: Верхний предел меньше или равен нижнему')
  else if a < froot then
    writeln('Ошибка: Нижний предел меньше корня');
end;

procedure inputStep():real;
begin
  writeln('Целое число больше 0:');
  readln(s);

  if s <= 0 then
    writeln('Ошибка: не может быть меньше или равно 0')
  else if s <> trunc(s) then
    writeln('Ошибка: не целое число');
  inputStep = s;
end;

procedure info(root: real);
begin
  writeln('Функция: f(x) = 2x^3 + x^2 + 2x + 14');
  writeln('Корень: ', root);
end;

procedure menu(select: integer);
var
  i: integer;
begin
  ClrScr;

  for i := 1 to 7 do
  begin
    GotoXY(1, i);

    if i = select then
    begin
      TextBackground(White);
      TextColor(Black);
    end
    else
    begin
      TextBackground(Black);
      TextColor(White);
    end;

    Write(text[i]);
  end;

  TextBackground(Black);
  TextColor(White);
end;

procedure updateMenu(old, new: integer);
begin
  GotoXY(1, old);
  TextBackground(Black);
  TextColor(White);
  Write(text[old]);

  GotoXY(1, new);
  TextBackground(White);
  TextColor(Black);
  Write(text[new]);

  TextBackground(Black);
  TextColor(White);
end;

begin
  left := -2.0;
  right := -1.0;

  while (right-left) > 0.0001 do
  begin
    mid := (left+right)/2;

    if F(left)*F(mid) <= 0 then
      right := mid
    else
      left := mid;
  end;

  froot := (left+right)/2;

  prlim := 0;
  prstep := 0;
  prexit := 0;
  choise := 1;

  menu(choise);

  repeat
    k := Console.ReadKey;

    case k.Key of
      ConsoleKey.UpArrow:
      begin
        old := choise;
        choise := choise - 1;

        if choise < 1 then
          choise := 7;

        updateMenu(old, choise);
      end;
      ConsoleKey.DownArrow:
      begin
        old := choise;
        choise := choise + 1;

        if choise > 7 then
          choise := 1;

        updateMenu(old, choise);
      end;

      ConsoleKey.Enter:
      begin
        ClrScr;

        case choise of

          1:
          begin
            inputLimit(a, b, froot);

            if (b > a) and (a >= froot) then
              prlim := 1
            else
              prlim := 0;
          end;

          2:
          begin
            if prlim = 0 then
              writeln('Пределы не введены')
            else
            begin
              s = inputStep();
        writeln('Сначала введите пределы и шаг')
            else
            begin
              numi := numint(a, b, s);
              writeln(numi);
            end;
          end;

          5:
          begin
            if (prlim = 0) or (prstep = 0) then
              writeln('Сначала введите пределы и шаг')
            else
            begin
              exi := exint(a, b);
              writeln(exi);
            end;
          end;

          6:
          begin
            if (prlim = 0) or (prstep = 0) then
              writeln('Сначала введите пределы и шаг')
            else
            begin
              numi := numint(a, b, s);
              exi := exint(a, b);

              abserr := abs(exi-numi);

              writeln('Абсолютная погрешность: ', abserr);

              if exi <> 0 then
              begin
                oerr := (abserr/abs(exi))*100;
              end
              else
              begin
                oerr:= 0
              end;
              writeln('Относительная погрешность: ', oerr, '%');
            end;
          end;

          7:
            prexit := 1;

        end;
        if prexit = 0 then
        begin
          writeln('Нажмите любую клавишу для продолжения...');
          Console.ReadKey(true);

          menu(choise);
        end;
      end;

    end;

  until prexit = 1;

  ClrScr;
end.
