package com.gastrolocal.backend.controller;

import com.gastrolocal.backend.dto.*;
import com.gastrolocal.backend.service.*;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/categorias")
@RequiredArgsConstructor
public class CategoriaController {
    private final CategoriaService service;

    @GetMapping
    public List<CategoriaDTO> listar() {
        return service.listar();
    }

    @GetMapping("/{id}")
    public CategoriaDTO detalle(@PathVariable Integer id) {
        return service.detalle(id);
    }

}
