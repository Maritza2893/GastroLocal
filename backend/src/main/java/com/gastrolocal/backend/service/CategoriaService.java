package com.gastrolocal.backend.service;

import com.gastrolocal.backend.entity.Categoria;
import com.gastrolocal.backend.dto.CategoriaDTO;
import com.gastrolocal.backend.repository.CategoriaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;
import java.util.List;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class CategoriaService {
    private final CategoriaRepository repository;

    private String texto(String s) {
        return s == null ? "" : s;
    }

    private CategoriaDTO dto(Categoria e) {
        return new CategoriaDTO(e.getId(), e.getNombre(), texto(e.getImagen()));
    }

    public List<CategoriaDTO> listar() {
        return repository.findAll().stream().map(this::dto).toList();
    }

    public CategoriaDTO detalle(Integer id) {
        return repository.findById(id).map(this::dto)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Registro no encontrado"));
    }

}
