# Лабораторна робота 4

Функції користувача.

## Файли

- `lab4_task1_family.clp`
- `lab4_task2_fire.clp`

## Приклад запуску

```clips
(clear)
(load "Lab4/lab4_task2_fire.clp")
(reset)
(assert (burning (material paper)))
(run)
```

Файл `lab4_task1_family.clp` запускається окремо через `clear`, `load`, `reset`, `run`.

Шляхи наведено від кореневої папки проєкту. Якщо поточна папка CLIPS інша, у `load` слід указати повний шлях із роздільниками `/`.
