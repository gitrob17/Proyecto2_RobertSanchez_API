using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;
using Proyecto2_RobertSanchez_API.Models;
using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;

namespace Proyecto2_RobertSanchez_API.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class UsuarioController : Controller
    {
        private readonly BDContext _db;
        private readonly IConfiguration _configuration;

        public UsuarioController(BDContext db, IConfiguration configuration)
        {
            _db = db;
            _configuration = configuration;
        }

        [HttpPost("login")]
        public IActionResult Login([FromBody] UsuarioLogin vm)
        {
            if (!ModelState.IsValid)
                return BadRequest(ModelState);

            var usuario = _db.Usuarios.Include(u => u.Rol).FirstOrDefault(u => u.Email == vm.Email);
            if (usuario == null || usuario.PasswordHash != vm.Password)
                return Unauthorized("Credenciales inválidas");

            var claims = new[]
            {
                new Claim(ClaimTypes.NameIdentifier, usuario.Id.ToString()),
                new Claim(ClaimTypes.Name, usuario.Nombre),
                new Claim(ClaimTypes.Email, usuario.Email),
                new Claim(ClaimTypes.Role, usuario.Rol?.Nombre ?? string.Empty)
            };

            var key = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(_configuration["Jwt:Key"]));
            var creds = new SigningCredentials(key, SecurityAlgorithms.HmacSha256);

            var token = new JwtSecurityToken(
                issuer: _configuration["Jwt:Issuer"],
                audience: _configuration["Jwt:Audience"],
                claims: claims,
                expires: DateTime.UtcNow.AddHours(1),
                signingCredentials: creds);

            var tokenString = new JwtSecurityTokenHandler().WriteToken(token);

            return Ok(new { Token = tokenString, Rol = usuario.Rol?.Nombre, Nombre = usuario.Nombre });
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
                // Ojo: Aquí puedes hashear si quieres
                usuario.PasswordHash = usuarioEditar.Password;
            }

            _db.Usuarios.Update(usuario);
            await _db.SaveChangesAsync();

            return Ok(new { mensaje = "Perfil actualizado correctamente." });
        }
    }
}
