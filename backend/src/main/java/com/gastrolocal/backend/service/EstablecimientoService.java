package com.gastrolocal.backend.service;

import com.gastrolocal.backend.dto.EstablecimientoDTO;
import com.gastrolocal.backend.entity.Establecimiento;
import com.gastrolocal.backend.repository.EstablecimientoRepository;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class EstablecimientoService {

    private final EstablecimientoRepository repository;

    public List<EstablecimientoDTO> listar() {
        return repository.findAll()
                .stream()
                .map(this::convertir)
                .toList();
    }

    public Optional<EstablecimientoDTO> buscarPorId(Long id) {
        return repository.findById(id)
                .map(this::convertir);
    }

    private EstablecimientoDTO convertir(Establecimiento e) {
        return new EstablecimientoDTO(
                e.getId(),
                e.getNombre(),
                e.getTipo(),
                e.getDescripcion(),
                e.getDireccion(),
                e.getHorario(),
                e.getWhatsapp(),
                e.getImagen()
        );
    }
}
