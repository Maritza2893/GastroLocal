package com.gastrolocal.backend.service;

import com.gastrolocal.backend.dto.PlatilloDTO;
import com.gastrolocal.backend.entity.Platillo;
import com.gastrolocal.backend.repository.PlatilloRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class PlatilloService {

    private final PlatilloRepository repository;

    public List<PlatilloDTO> listar() {
        return repository.findAll()
                .stream()
                .map(this::convertir)
                .toList();
    }

    public Optional<PlatilloDTO> buscarPorId(Long id) {
        return repository.findById(id)
                .map(this::convertir);
    }

    public List<PlatilloDTO> listarPorCategoria(Long id) {
        return repository.findByCategoria_Id(id)
                .stream()
                .map(this::convertir)
                .toList();
    }

  private PlatilloDTO convertir(Platillo p) {
    return new PlatilloDTO(
        p.getId(),
        p.getNombre(),
        p.getDescripcion(),
        p.getPrecio(),
        p.getImagen(),
        p.getCategoria().getId(),
        p.getEstablecimiento().getId()
    );
}
}