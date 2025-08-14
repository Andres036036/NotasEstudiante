using System;
using System.Collections.Generic;

namespace NotasEstudiantes.Models;

public partial class NotasIndividuale
{
    public int Id { get; set; }

    public int IdEstudiante { get; set; }

    public int IdMateria { get; set; }

    public decimal Nota { get; set; }

    public virtual Estudiante IdEstudianteNavigation { get; set; } = null!;

    public virtual Materia IdMateriaNavigation { get; set; } = null!;
}
