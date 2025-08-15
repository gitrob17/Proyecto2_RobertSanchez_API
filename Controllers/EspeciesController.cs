using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Proyecto2_RobertSanchez_API.Models;

namespace Proyecto2_RobertSanchez_API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    [Authorize]
    public class EspeciesController : Controller
    {
        private readonly BDContext _db;

        public EspeciesController(BDContext db)
        {
            _db = db;
        }

        [HttpGet]
        public IActionResult GetAll()
        {
            return Ok(_db.Especies.ToList());
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            var especie = _db.Especies.Find(id);
            if (especie == null) return NotFound();
            return Ok(especie);
        }

        [HttpPost]
        public IActionResult Create([FromBody] Especie especie)
        {
            if (!ModelState.IsValid) return BadRequest(ModelState);

            _db.Especies.Add(especie);
            _db.SaveChanges();
            return Ok(especie);
        }

        [HttpPut("{id}")]
        public IActionResult Update(int id, [FromBody] Especie especie)
        {
            var existing = _db.Especies.Find(id);
            if (existing == null) return NotFound();

            existing.NombreCientifico = especie.NombreCientifico;
            existing.NombreComun = especie.NombreComun;
            existing.Familia = especie.Familia;
            existing.Descripcion = especie.Descripcion;

            _db.SaveChanges();
            return Ok(existing);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var especie = _db.Especies.Find(id);
            if (especie == null) return NotFound();

            _db.Especies.Remove(especie);
            _db.SaveChanges();
            return NoContent();
        }
    }
}
