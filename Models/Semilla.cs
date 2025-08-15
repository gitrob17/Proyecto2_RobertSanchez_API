namespace Proyecto2_RobertSanchez_API.Models
{
    public class Semilla
    {
        public int Id { get; set; }
        public string Nombre { get; set; }
        public int EspecieId { get; set; } 
        public Especie? Especie { get; set; }
        public string Ubicacion { get; set; }
        public int Cantidad { get; set; }
        public DateTime FechaAlmacenamiento { get; set; }
    }
}
