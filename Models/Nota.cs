using System;
using System.Collections.Generic;

namespace NotasEstudiantes.Models;

public partial class Nota
{
    public int Id { get; set; }

    public int IdEstudiante { get; set; }

    public int IdMateria { get; set; }

    public decimal N1 { get; set; }

    public decimal N2 { get; set; }

    public decimal N3 { get; set; }

    public virtual Estudiante IdEstudianteNavigation { get; set; } = null!;

    public virtual Materia IdMateriaNavigation { get; set; } = null!;
}
