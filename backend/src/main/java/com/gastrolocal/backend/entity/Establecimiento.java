package com.gastrolocal.backend.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "establecimientos")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Establecimiento {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 150)
    private String nombre;

    @Column(nullable = false, length = 100)
    private String tipo;

    @Column(length = 1000)
    private String descripcion;

    private String direccion;

    private String horario;

    private String whatsapp;

    private String imagen;
}