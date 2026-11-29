package com.gastrolocal.backend.dto;

import com.gastrolocal.backend.entity.Categoria;
import java.util.List;

public record CatalogoDto(
    List<Categoria> categorias,
    List<PlatilloDto> platillos,
    List<EstablecimientoDto> establecimientos
) {}