using Microsoft.EntityFrameworkCore;
using System.Collections.Generic;
using System.Reflection.Emit;

namespace Proyecto2_RobertSanchez_API.Models
{
    public class BDContext : DbContext
    {
        public BDContext(DbContextOptions<BDContext> options)
            : base(options) { }

        public DbSet<Usuario> Usuarios { get; set; }
        public DbSet<Rol> Roles { get; set; }
        public DbSet<Especie> Especies { get; set; }
        public DbSet<Semilla> Semillas { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            modelBuilder.Entity<Semilla>()
           .HasOne(s => s.Especie);
        }
    }
}
