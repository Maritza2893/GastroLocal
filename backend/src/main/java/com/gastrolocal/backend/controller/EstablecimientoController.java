package com.gastrolocal.backend.controller;
import com.gastrolocal.backend.dto.*;
import com.gastrolocal.backend.service.*;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import java.util.List;
@RestController @RequestMapping("/api/establecimientos") @RequiredArgsConstructor
public class EstablecimientoController {
 private final EstablecimientoService service;
 @GetMapping public List<EstablecimientoDTO> listar(){return service.listar();}
 @GetMapping("/{id}") public EstablecimientoDTO detalle(@PathVariable Integer id){return service.detalle(id);}
 private final PlatilloService platillos; @GetMapping("/{id}/platillos") public List<PlatilloDTO> menu(@PathVariable Integer id){service.detalle(id);return platillos.negocio(id);}
}
