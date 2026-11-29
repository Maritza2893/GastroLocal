package com.gastrolocal.backend.service;

import com.gastrolocal.backend.dto.EstablecimientoDto;
import com.gastrolocal.backend.entity.Establecimiento;
import com.gastrolocal.backend.repository.EstablecimientoRepository;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class EstablecimientoService {

    private final EstablecimientoRepository repository;

    public List<EstablecimientoDto> listar() {
        return repository.findAll()
                .stream()
                .map(this::convertir)
                .toList();
    }

    public Optional<EstablecimientoDto> buscarPorId(
            Long id) {

        return repository.findById(id)
                .map(this::convertir);
    }

    private EstablecimientoDto convertir(
            Establecimiento e) {

        return new EstablecimientoDto(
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
