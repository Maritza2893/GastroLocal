package com.gastrolocal.backend.controller;

import com.gastrolocal.backend.dto.PlatilloDTO;
import com.gastrolocal.backend.service.PlatilloService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/platillos")
@RequiredArgsConstructor
public class PlatilloController {

    private final PlatilloService service;

    @GetMapping
    public List<PlatilloDTO> listar() {
        return service.listar();
    }

    @GetMapping("/{id}")
    public ResponseEntity<PlatilloDTO> buscarPorId(
            @PathVariable Long id) {

        return service.buscarPorId(id)
                .map(ResponseEntity::ok)
                .orElseGet(() ->
                    ResponseEntity.notFound().build());
    }

    @GetMapping("/categoria/{id}")
    public List<PlatilloDTO> listarPorCategoria(
            @PathVariable Long id) {

        return service.listarPorCategoria(id);
    }
}