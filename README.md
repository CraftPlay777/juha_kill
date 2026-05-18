# juha_kill

[English](#english) | [Español](#español)

---

## English

Overrides the built-in kill command. Adds multiple targeting modes: yourself, a specific player, multiple players, or all entities at once.

### Command

```
/kill <all | me | player | player1, player2, ...>
```

### Usage

| Parameter | Requires `kill` priv | Description |
|---|---|---|
| `me` | No | Kills yourself |
| `all` | Yes | Kills all players (except you) and all entities |
| `<player>` | Yes | Kills a specific online player |
| `<player1, player2, ...>` | Yes | Kills each listed player |

- The `kill` privilege must be granted manually by an admin.
- Players are killed via `set_hp(0)`, triggering normal death and respawn.
- Entities (mobs, dropped items, etc.) are removed instantly via `remove()`.

### Modes

#### /kill me
Kills the command executor. No privilege required — any player can use it.

#### /kill all
Kills all connected players except the executor, and removes all non-player entities in the world.

#### /kill \<player\>
Kills a single online player by name. Requires the `kill` privilege.

#### /kill \<player1, player2, ...\>
Kills multiple players listed separated by commas. Requires the `kill` privilege.

### Notes

- This mod overrides the built-in `/kill` command provided by Luanti.
- Offline players cannot be targeted and will appear in the "not found" list.
- `/kill all` uses a large bounding box (30,000 units) to cover the entire world.
- To grant the privilege: `/grant <player> kill`

---

## Español

Reemplaza el comando kill incorporado. Añade múltiples modos de objetivo: vos mismo, un jugador específico, varios jugadores, o todas las entidades a la vez.

### Comando

```
/kill <all | me | jugador | jugador1, jugador2, ...>
```

### Uso

| Parámetro | Requiere priv `kill` | Descripción |
|---|---|---|
| `me` | No | Te mata a vos mismo |
| `all` | Sí | Mata a todos los jugadores (menos vos) y todas las entidades |
| `<jugador>` | Sí | Mata a un jugador conectado específico |
| `<jugador1, jugador2, ...>` | Sí | Mata a cada jugador listado |

- El privilegio `kill` debe ser otorgado manualmente por un admin.
- Los jugadores mueren con `set_hp(0)`, activando la muerte y reaparición normales.
- Las entidades (mobs, ítems, etc.) se eliminan al instante con `remove()`.

### Modos

#### /kill me
Mata al ejecutor del comando. No requiere privilegio — cualquier jugador puede usarlo.

#### /kill all
Mata a todos los jugadores conectados excepto al ejecutor, y elimina todas las entidades no-jugador del mundo.

#### /kill \<jugador\>
Mata a un jugador conectado por nombre. Requiere el privilegio `kill`.

#### /kill \<jugador1, jugador2, ...\>
Mata a varios jugadores listados separados por comas. Requiere el privilegio `kill`.

### Notas

- Este mod reemplaza el comando `/kill` incorporado de Luanti.
- Los jugadores desconectados no pueden ser objetivo y aparecerán en la lista de "no encontrados".
- `/kill all` usa una bounding box grande (30.000 unidades) para cubrir todo el mundo.
- Para otorgar el privilegio: `/grant <jugador> kill`

---

**Author:** Juha (CraftPlay777)  
**License:** MIT
