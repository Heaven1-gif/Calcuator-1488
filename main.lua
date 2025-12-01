
function py(script, a, b)
    local cmd = string.format("python3 %s %s %s", script, a, b)
    local f = io.popen(cmd)
    local result = f:read("*a")
    f:close()
    return result
end

while true do
    print("\n=== КАЛЬКУЛЯТОР (Lua → Python) ===")
    print("1 — Сообщение")
    print("2 — Вычитание")
    print("3 — Умножение")
    print("4 — Деление")
    print("5 — Степень")
    print("6 — Вывод")

    io.write("Выберите действие: ")
    local choice = io.read()

    if choice == "6" then
        print("Вывод.")
        break
    end

    io.write("Введите первое чисел: ")
    local a = io.read()

    io.write("Введите второе чисел: ")
    local b = io.read()

    if choice == "1" then
        print("Результат:", py("py_add.py", a, b))

    elseif choice == "2" then
        print("Результат:", py("py_sub.py", a, b))

    elseif choice == "3" then
        print("Результат:", py("py_mul.py", a, b))

    elseif choice == "4" then
        print("Результат:", py("py_div.py", a, b))

    elseif choice == "5" then
        print("Результат:", py("py_pow.py", a, b))

    else
        print("Некорректный вывод.")
    end
end
