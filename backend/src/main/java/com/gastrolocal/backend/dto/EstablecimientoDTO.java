package com.gastrolocal.backend.dto;

public record EstablecimientoDTO(
    Long id,
    String nombre,
    String tipo,
    String descripcion,
    String direccion,
    String horario,
    String whatsapp,
    String imagen
) {}