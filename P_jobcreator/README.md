# P_JobCreator Enterprise Version v2.0.0

## Descripción
**P_JobCreator** es la solución definitiva para la gestión de trabajos y productividad en servidores FiveM (ESX Legacy). Diseñado para CEOs y Administradores que buscan profesionalidad, seguridad y facilidad de uso.

## Características Principales
- **Sistema Modular Enterprise**: Estructura de código limpia, segura y escalable.
- **Panel Web NUI**: Interfaz visual moderna (Dark Glass) para crear trabajos y rangos sin tocar código.
- **Gestión de Puntos In-Game**: Coloca garajes, stashes, puntos de servicio y menús de jefe dinámicamente.
- **Menú Radial Inteligente**: Reemplaza los menús F6 obsoletos con un sistema radial (Tecla Z por defecto) que se adapta al trabajo y rango del jugador.
- **Seguridad Server-Side**: Todas las acciones son validadas en el servidor para evitar exploits.
- **Integración Nativa**: Funciona con `ox_lib`, `ox_inventory`, `oxmysql` y `es_extended`.

---

## Instalación

### Requisitos Previos
Asegúrate de tener instaladas las últimas versiones de:
- `es_extended` (Legacy)
- `ox_lib`
- `oxmysql`
- `ox_inventory`

### Pasos
1. **Descarga y Colocación**: Descomprime el archivo y coloca la carpeta `P_jobcreator` en tu directorio `resources`.
2. **Base de Datos**: Importa el archivo `p_jobcreator.sql` en tu base de datos MySQL.
   - *Nota: El script intenta crear las tablas automáticamente si no existen, pero se recomienda la importación manual.*
3. **Configuración**:
   - Edita `shared/config.lua` para añadir tus grupos de administración (por defecto `admin` y `superadmin`).
   - Edita `server/license.lua` (si aplica) con tu clave de licencia.
4. **Arranque**: Añade `ensure P_jobcreator` en tu `server.cfg`. Asegúrate de iniciarlo DESPUÉS de las dependencias (`ox_lib`, `es_extended`).

---

## Uso

### Para Administradores (Creación)
1. Usa el comando `/jobcreator` para abrir el Panel NUI.
2. Crea un nuevo trabajo definiendo su ID, Etiqueta y si es Whitelisted (crea cuentas de sociedad automáticamente).
3. Añade los rangos necesarios (Job Grades) desde la misma interfaz.
4. Una vez creado el trabajo, usa el menú para gestionar puntos (Garajes, Stashes, etc) o usa los comandos internos si prefieres.

### Para Jugadores (Radial Menu)
- Presiona la tecla **Z** (o la configurada en `ox_lib`) para abrir el menú radial.
- Si tienes un trabajo configurado, verás la opción "Trabajo" con submenús dinámicos.
- Acércate a puntos marcados (Garaje, Vestuario) y pulsa **[E]** para interactuar.

---

## Licencia
Este proyecto está bajo la licencia **MIT**. Eres libre de usarlo, modificarlo y distribuirlo, siempre que se mantenga el aviso de copyright original.

## Contribuciones
¡Las Pull Requests son bienvenidas! Si tienes ideas para mejorar el sistema, siéntete libre de hacer un fork del repositorio y enviar tus cambios.

---
*Desarrollado con ❤️ para la comunidad FiveM Open Source.By: pulsezhn (Pulse Development, https://discord.gg/AGrfJrckmT)*
