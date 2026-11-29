package com.gastrolocal.backend.controller;

import com.gastrolocal.backend.dto.CatalogoDto;
import com.gastrolocal.backend.service.CatalogoService;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/catalogo")
@RequiredArgsConstructor
public class CatalogoController {

    private final CatalogoService service;

    @GetMapping
    public CatalogoDto obtenerCatalogo() {
        return service.obtenerCatalogo();
    }
}