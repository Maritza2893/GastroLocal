package com.gastrolocal.backend.service;

import com.gastrolocal.backend.dto.CatalogoDto;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class CatalogoService {

    private final CategoriaService categoriaService;

    private final PlatilloService platilloService;

    private final EstablecimientoService
            establecimientoService;

    public CatalogoDto obtenerCatalogo() {

        return new CatalogoDto(
            categoriaService.listar(),
            platilloService.listar(),
            establecimientoService.listar()
        );
    }
}