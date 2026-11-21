package com.gastrolocal.backend.controller;

import com.gastrolocal.backend.service.CategoriaService;
import com.gastrolocal.backend.service.PlatilloService;
import com.gastrolocal.backend.service.EstablecimientoService;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/catalogo")
@RequiredArgsConstructor
public class CatalogoController {

    private final CategoriaService categorias;
    private final PlatilloService platillos;
    private final EstablecimientoService establecimientos;

    @GetMapping
    public Map<String, Object> catalogo() {
        return Map.of(
                "categorias", categorias.listar(),
                "platillos", platillos.listar(),
                "establecimientos", establecimientos.listar()
        );
    }
}