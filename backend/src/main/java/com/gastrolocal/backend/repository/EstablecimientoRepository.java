package com.gastrolocal.backend.repository;
import com.gastrolocal.backend.entity.Establecimiento;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
public interface EstablecimientoRepository extends JpaRepository<Establecimiento,Integer> {  }

