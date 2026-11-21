package com.gastrolocal.backend.dto;

import java.math.BigDecimal;

public record PlatilloDTO(
    Long id,
    String nombre,
    String descripcion,
    BigDecimal precio,
    String imagen,
    Long categoriaId,
    Long establecimientoId
) {}
