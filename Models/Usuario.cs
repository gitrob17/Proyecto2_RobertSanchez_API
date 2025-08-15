using System.ComponentModel.DataAnnotations;

namespace Proyecto2_RobertSanchez_API.Models
{
    public class Usuario
    {
        [Key]
        public int Id { get; set; }
        [Required, StringLength(100)]
        public string Nombre { get; set; }
        [Required, StringLength(100), EmailAddress]
        public string Email { get; set; }
        [Required]
        public string PasswordHash { get; set; }
        public int? RolId { get; set; }
        public virtual Rol? Rol { get; set; }
    }

    public class UsuarioLogin
    {
        [Required, StringLength(100), EmailAddress]
        public string Email { get; set; }
        [Required]
        public string Password { get; set; } 
    }

    public class UsuarioEditar
    {
        public string Nombre { get; set; }
        public string Email { get; set; }
        public string Password { get; set; }
    }
}
