package com.umg.cafe.entities;

import jakarta.persistence.Embeddable;
import lombok.*;

import java.io.Serializable;

@Embeddable
@Data
@NoArgsConstructor
@AllArgsConstructor
public class PedidoProductoId implements Serializable {
    private Long idPedidos;
    private Long idProductos;
}
