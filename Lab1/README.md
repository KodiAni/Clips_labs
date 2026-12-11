# Лабораторна робота 1

Операції з фактами та відбір даних.

## Файли

- `lab1_find_men+.clp`
- `lab1_find_men.clp`
- `lab1_find_name_age.clp`
- `lab1_find_woman+.clp`
- `lab1_find_woman.clp`
- `lab1_task2_deffacts.clp`
- `lab1_task2_facts.txt`
- `lab1_task3_rule.clp`
- `lab1_task4_person.clp`
- `lab1_task4star_person.clp`

## Завантаження

Файли з конструкціями завантажуються через `load`, а `lab1_task2_facts.txt` — через `load-facts`.

```clips
(clear)
(load "Lab1/lab1_task2_deffacts.clp")
(load "Lab1/lab1_task3_rule.clp")
(reset)
(run)
```

Для правил відбору спочатку завантажити `lab1_task4_person.clp`. Варіант `lab1_task4star_person.clp` із багатозначним іменем використовувати з файлами `lab1_find_men+.clp` і `lab1_find_woman+.clp`. Між різними варіантами виконувати `(clear)`.

Шляхи наведено від кореневої папки проєкту. Якщо поточна папка CLIPS інша, у `load` слід указати повний шлях із роздільниками `/`.
