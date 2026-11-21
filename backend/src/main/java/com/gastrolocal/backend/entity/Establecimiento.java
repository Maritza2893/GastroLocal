package com.gastrolocal.backend.entity;
import jakarta.persistence.*;
import lombok.*;
import java.math.BigDecimal;
@Entity @Table(name="establecimientos") @Getter @Setter @NoArgsConstructor @AllArgsConstructor
public class Establecimiento {
 @Id @GeneratedValue(strategy=GenerationType.IDENTITY) @Column(name="id_establecimiento") private Integer id;
 @Column(nullable=false,length=150) private String nombre;
 @Column(nullable=false,length=50) private String tipo;
 @Column(columnDefinition="TEXT") private String descripcion;
 private String direccion;
 private String horario;
 @Column(length=20) private String telefono;
 private String imagen;
}