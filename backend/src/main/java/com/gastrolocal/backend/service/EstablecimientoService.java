package com.gastrolocal.backend.service;
import com.gastrolocal.backend.entity.Establecimiento;
import com.gastrolocal.backend.dto.EstablecimientoDTO;
import com.gastrolocal.backend.repository.EstablecimientoRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;
import java.util.List;
@Service @RequiredArgsConstructor @Transactional(readOnly=true)
public class EstablecimientoService {
 private final EstablecimientoRepository repository;
 private String texto(String s){return s==null?"":s;}
 private EstablecimientoDTO dto(Establecimiento e){return new EstablecimientoDTO(e.getId(), e.getNombre(), e.getTipo(), texto(e.getDescripcion()), texto(e.getDireccion()), texto(e.getHorario()), texto(e.getTelefono()), texto(e.getImagen()));}
 public List<EstablecimientoDTO> listar(){return repository.findAll().stream().map(this::dto).toList();}
 public EstablecimientoDTO detalle(Integer id){return repository.findById(id).map(this::dto).orElseThrow(()->new ResponseStatusException(HttpStatus.NOT_FOUND,"Registro no encontrado"));}
 
}
