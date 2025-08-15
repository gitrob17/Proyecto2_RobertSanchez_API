using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Proyecto2_RobertSanchez_API.Models;

namespace Proyecto2_RobertSanchez_API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    [Authorize]
    public class SemillaController : Controller
    {
        private readonly BDContext _db;

        public SemillaController(BDContext db)
        {
            _db = db;
        }

        [HttpGet]
        public async Task<ActionResult<IEnumerable<Semilla>>> GetSemillas()
        {
            return await _db.Semillas
                .Include(s => s.Especie)
                .ToListAsync();
        }


        [HttpGet("{id}")]
        public async Task<ActionResult<Semilla>> GetSemilla(int id)
        {
            var semilla = await _db.Semillas
                .Include(s => s.Especie)
                .FirstOrDefaultAsync(s => s.Id == id);

            if (semilla == null) return NotFound();
            return semilla;
        }

        [HttpPost]
        public async Task<IActionResult> CreateSemilla([FromBody] Semilla semilla)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            await _db.Semillas.AddAsync(semilla);
            await _db.SaveChangesAsync();

            return Ok(semilla);
        }

        [HttpPut("{id}")]
        public async Task<IActionResult> UpdateSemilla(int id, [FromBody] Semilla semilla)
        {
            var semillaEditar = _db.Semillas.Find(id);
            if (semillaEditar == null) return NotFound();

            semillaEditar.Nombre = semilla.Nombre;
            semillaEditar.EspecieId = semilla.EspecieId;
            semillaEditar.Ubicacion = semilla.Ubicacion;
            semillaEditar.Cantidad = semilla.Cantidad;
            semillaEditar.FechaAlmacenamiento = semilla.FechaAlmacenamiento;

            await _db.SaveChangesAsync();
            return Ok(semillaEditar);
        }

        [HttpDelete("{id}")]
        public async Task<IActionResult> DeleteSemilla(int id)
        {
            var semilla = await _db.Semillas.FindAsync(id);
            if (semilla == null) return NotFound();

            _db.Semillas.Remove(semilla);
            await _db.SaveChangesAsync();

            return NoContent();
        }
    }
}
