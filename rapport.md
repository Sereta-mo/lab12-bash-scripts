# Лабораторная работа №12  
## Программирование в командном процессоре ОС UNIX (bash)

**Студент:** СЕРЕТА Мусса  
**Группа:** НПИбд-02-25  
**Студенческий билет:** 1032254979  
**Дата:** 2026

---

## Цель работы

Освоить основы программирования в командной оболочке bash.

---

## 1. Скрипт резервного копирования самого себя

**Код (backup_self.sh):**

```bash
#!/bin/bash
SCRIPT_NAME="$0"
BACKUP_DIR="$HOME/lab12/backup"
DATE=$(date +%Y%m%d_%H%M%S)
mkdir -p "$BACKUP_DIR"
tar -czf "$BACKUP_DIR/backup_self_$DATE.tar.gz" "$SCRIPT_NAME"
if [ -f "$BACKUP_DIR/backup_self_$DATE.tar.gz" ]; then
    echo "✅ Резервное копирование успешно"
else
    echo "❌ Ошибка"
fi

Результат:

![1](screenshots/1.png)

![2](screenshots/2.png)

![3](screenshots/3.png)

2. Скрипт с произвольным числом аргументов (>10)
Код (show_args.sh):

#!/bin/bash
echo "Общее количество аргументов: $#"
count=1
for arg in "$@"; do
    echo "Аргумент $count : $arg"
    ((count++))
done
Результат:

![4](screenshots/4.png)

![5](screenshots/5.png)

3. Скрипт — аналог команды ls (без ls и dir)
Код (my_ls.sh):

#!/bin/bash
TARGET="${1:-.}"
if [ ! -d "$TARGET" ]; then
    echo "Ошибка: не каталог"
    exit 1
fi
echo "Содержимое $TARGET"
for item in "$TARGET"/*; do
    if [ -e "$item" ]; then
        name=$(basename "$item")
        if [ -d "$item" ]; then
            type_str="КАТАЛОГ"
        else
            type_str="ФАЙЛ"
        fi
        echo "$type_str : $name"
    fi
done
Результат:

![6](screenshots/6.png)

![7](screenshots/7.png)

![8](screenshots/8.png)

4. Скрипт подсчёта файлов по расширению
Код (count_ext.sh):

#!/bin/bash
if [ $# -ne 2 ]; then
    echo "Использование: $0 <расширение> <каталог>"
    exit 1
fi
EXT="$1"
DIR="$2"
if [[ "$EXT" != .* ]]; then
    EXT=".$EXT"
fi
if [ ! -d "$DIR" ]; then
    echo "Ошибка: каталог не существует"
    exit 1
fi
count=$(find "$DIR" -type f -name "*$EXT" | wc -l)
echo "Файлов с расширением $EXT: $count"
Результат:

![9](screenshots/9.png)

![10](screenshots/10.png)

![11](screenshots/11.png)

![12](screenshots/12.png)

Вывод
Все скрипты работают корректно. Навыки закреплены.

Ответы на контрольные вопросы
1. Что такое командная оболочка?
Программа для взаимодействия пользователя с ОС. Примеры: sh, bash, csh, ksh.

2. Что такое POSIX?
Стандарт совместимости Unix-подобных систем.

3. Переменные и массивы в bash?
var=value, $var, arr=(a b c), ${arr[0]}.

4. Назначение let и read?
let — арифметика, read — ввод.

5. Арифметические операции?
+ - * / % ** < > <= >= == != & | ^ << >>

6. Что означает (( ))?
Арифметическое вычисление.

7. Стандартные переменные?
HOME, PATH, USER, PWD, PS1, IFS, MAIL.

8. Что такое метасимволы?
Символы с особым смыслом: * ? [ ] { } | > < & ; $ \ ' "

9. Как экранировать?
\*, '*', "*"

10. Как создать и запустить скрипт?
nano script.sh, chmod +x script.sh, ./script.sh

11. Функции в bash?
function f { ... } или f() { ... }

12. Как проверить, каталог ли файл?
[ -d файл ]

13. Назначение set, typeset, unset?
set — опции/переменные, typeset — атрибуты, unset — удаление.

14. Передача параметров?
$1 ... $9, ${10}, $#, $@

15. Специальные переменные?
$0 — имя скрипта, $# — число параметров, $? — код выхода, $$ — PID, $! — PID фонового процесса.
