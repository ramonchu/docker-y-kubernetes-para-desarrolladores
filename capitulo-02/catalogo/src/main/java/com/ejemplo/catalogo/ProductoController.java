package com.ejemplo.catalogo;

import java.util.List;
import java.util.Map;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class ProductoController {

    private final List<Producto> productos = List.of(
        new Producto(1, "Teclado mecánico", 89.90),
        new Producto(2, "Monitor 27 pulgadas", 249.00),
        new Producto(3, "Ratón inalámbrico", 39.50));

    @GetMapping("/productos")
    public List<Producto> listar() {
        return productos;
    }

    @GetMapping("/productos/{id}")
    public ResponseEntity<Producto> porId(@PathVariable long id) {
        return productos.stream()
            .filter(p -> p.id() == id)
            .findFirst()
            .map(ResponseEntity::ok)
            .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/info")
    public Map<String, String> info() {
        return Map.of(
            "host", System.getenv().getOrDefault("HOSTNAME", "?"),
            "java", System.getProperty("java.version"),
            "arquitectura", System.getProperty("os.arch"));
    }
}
