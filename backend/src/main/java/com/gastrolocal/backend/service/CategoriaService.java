package com.gastrolocal.backend.service;

import com.gastrolocal.backend.dto.CategoriaDTO;
import com.gastrolocal.backend.entity.Categoria;
import com.gastrolocal.backend.repository.CategoriaRepository;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class CategoriaService {

    private final CategoriaRepository repository;

    public List<CategoriaDTO> listar() {
        return repository.findAll()
                .stream()
                .map(this::convertir)
                .toList();
    }

    public Optional<CategoriaDTO> buscarPorId(Long id) {
        return repository.findById(id)
                .map(this::convertir);
    }

    private CategoriaDTO convertir(Categoria categoria) {
        return new CategoriaDTO(
                categoria.getId(),
                categoria.getNombre(),
                categoria.getImagen()
        );
    }
}