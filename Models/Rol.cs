using System.ComponentModel.DataAnnotations;

namespace Proyecto2_RobertSanchez_API.Models
{
    public class Rol
    {
        [Key]
        public int Id { get; set; }
        [Required, StringLength(100)]
        public string Nombre { get; set; }

    }
}
