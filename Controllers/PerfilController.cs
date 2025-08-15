using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Proyecto2_RobertSanchez_API.Models;
using System.Security.Claims;

namespace Proyecto2_RobertSanchez_API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    [Authorize]
    public class PerfilController : Controller
    {
        private readonly BDContext _db;
        private readonly IConfiguration _configuration;

        public PerfilController(BDContext db, IConfiguration configuration)
        {
            _db = db;
            _configuration = configuration;
        }

        [HttpPut("editarPerfil")]
        public async Task<IActionResult> EditarPerfil([FromBody] UsuarioEditar usuarioEditar)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var userIdClaim = User.FindFirst(ClaimTypes.NameIdentifier)?.Value;
            if (string.IsNullOrEmpty(userIdClaim))
                return Unauthorized("No se pudo obtener el usuario del token.");

            var usuario = await _db.Usuarios.FindAsync(int.Parse(userIdClaim));
            if (usuario == null)
                return NotFound("Usuario no encontrado.");

            usuario.Nombre = usuarioEditar.Nombre;
            usuario.Email = usuarioEditar.Email;

            if (!string.IsNullOrEmpty(usuarioEditar.Password))
            {
                usuario.PasswordHash = usuarioEditar.Password;
            }

            _db.Usuarios.Update(usuario);
            await _db.SaveChangesAsync();

            return Ok(new { mensaje = "Perfil actualizado correctamente." });
        }

        [HttpPost("crearUsuario")]
        public IActionResult CrearUsuario([FromBody] Usuario usuario)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            _db.Usuarios.Add(usuario);
            _db.SaveChanges();

            return Ok(new { mensaje = "Colaborador ingresado exitosamente." });
        }
    }
}
