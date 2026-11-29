package com.gastrolocal.backend.repository;

import com.gastrolocal.backend.entity.Platillo;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface PlatilloRepository
        extends JpaRepository<Platillo, Long> {

    List<Platillo> findByCategoria_Id(Long categoriaId);

    List<Platillo> findByEstablecimiento_Id(
            Long establecimientoId);

    List<Platillo> findByNombreContainingIgnoreCase(
            String nombre);
}