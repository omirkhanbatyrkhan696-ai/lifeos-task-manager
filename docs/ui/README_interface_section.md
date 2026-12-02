## Интерфейс

### Навигация және экрандар

- Навигация диаграммасы: [navigation.png](docs/ui/navigation.png) ([navigation.drawio](docs/ui/navigation.drawio))
- [01 Кіру](docs/ui/screens/01-login.png)
- [02 Басты бет](docs/ui/screens/02-home.png)
- [03 Тапсырмалар тізімі](docs/ui/screens/03-tasks.png)
- [04 Жаңа тапсырма формасы](docs/ui/screens/04-task-form.png)
- [04b Форма: қате хабарламалары](docs/ui/screens/04b-task-form-error.png)
- [05 Профиль](docs/ui/screens/05-profile.png)
- [06 Жетістіктер](docs/ui/screens/06-achievements.png)
- [07 Әкімші панелі](docs/ui/screens/07-admin.png)
- [Интерфейсті бағалау](docs/ui/evaluation.md)

### Түстер

| Түс | Код | Қолданылуы |
|---|---|---|
| Көк | `#2D3A8C` | Тақырып жолағы, негізгі батырмалар, XP шкаласы |
| Сары | `#F2B705` | `tasks.status = 'todo'` |
| Жасыл | `#2E9E5B` | `tasks.status = 'done'`, «Сақтау» және «Орындалды» батырмалары |
| Қызыл | `#D64545` | Қате және тексеру хабарламалары |
| Сұр | `#F4F5F7` / `#9AA0A6` | Фон, қосымша батырмалар |

### Сәйкестік кестесі

| Экран | Талап | Кесте | Бағандар |
|---|---|---|---|
| 01 Кіру | Т1 | users | email, password_hash |
| 02 Басты бет | Т4, Т5 | users, levels, tasks | username, total_xp, level_id, xp_required; title, due_date, status, xp_reward |
| 03 Тапсырмалар тізімі | Т2, Т3 | tasks, categories, users, xp_log | task_id, title, difficulty, due_date, status, xp_reward; categories.name; users.username. «Орындалды» батырмасы: status = 'done', completed_at, xp_log жазбасы |
| 04 Жаңа тапсырма формасы | Т2 | tasks, categories | title, category_id, difficulty, due_date, xp_reward (difficulty бойынша автоматты); user_id (кірген пайдаланушы), status = 'todo' (автоматты) |
| 04b Қате хабарламалары | Т2 (Sequence alt: қате) | tasks | title (бос өріс), due_date (қате формат) |
| 05 Профиль | Т7 | users, levels, xp_log | username, email, total_xp, level_id; xp_amount, created_at |
| 06 Жетістіктер | Т6 | achievements, user_achievements | title, description, required_xp, unlocked_at |
| 07 Әкімші панелі | Т8 | levels, achievements | level_number, xp_required; title, description, required_xp |
