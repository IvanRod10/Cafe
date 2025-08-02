package com.umg.cafe.entities;

import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;

@Entity
@Table(name = "pedido_producto")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class PedidoProducto {

    @EmbeddedId
    private PedidoProductoId id;

    @ManyToOne
    @MapsId("idPedidos")
    @JoinColumn(name = "id_pedidos")
    private Pedido pedido;

    @ManyToOne
    @MapsId("idProductos")
    @JoinColumn(name = "id_productos")
    private Producto producto;

    @Column(name = "cantidad")
    private Integer cantidad;

    @Column(name = "precio_venta")
    private BigDecimal precioVenta;
}
