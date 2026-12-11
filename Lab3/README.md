# Лабораторна робота 3

База правил експертної системи.

## Файли

- `lab3_task1_family.clp`
- `lab3_task2_fire.clp`

## Приклад запуску

```clips
(clear)
(load "Lab3/lab3_task2_fire.clp")
(reset)
(assert (burning (material paper)))
(run)
```

Файл `lab3_task1_family.clp` запускається окремо через `clear`, `load`, `reset`, `run`.

Шляхи наведено від кореневої папки проєкту. Якщо поточна папка CLIPS інша, у `load` слід указати повний шлях із роздільниками `/`.
