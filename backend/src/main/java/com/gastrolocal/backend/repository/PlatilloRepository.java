package com.gastrolocal.backend.repository;

import com.gastrolocal.backend.entity.Platillo;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface PlatilloRepository extends JpaRepository<Platillo, Integer> {
    List<Platillo> findByCategoria_Id(Integer id);

    List<Platillo> findByEstablecimiento_Id(Integer id);

    List<Platillo> findByNombreContainingIgnoreCase(String nombre);
}
