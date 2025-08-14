using System;
using System.Collections.Generic;

namespace NotasEstudiantes.Models;

public partial class Materia
{
    public int Id { get; set; }

    public string Nombre { get; set; } = null!;

    public virtual ICollection<Nota> Nota { get; set; } = new List<Nota>();

    public virtual ICollection<NotasIndividuale> NotasIndividuales { get; set; } = new List<NotasIndividuale>();
}
