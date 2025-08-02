package com.umg.cafe.entities;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

@Entity
@Table(name = "pedidos")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Pedido {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long idPedidos;

    private LocalDateTime fecha;
    private String estado;

    @ManyToOne
    @JoinColumn(name = "id_clientes")
    private Cliente cliente;
}
