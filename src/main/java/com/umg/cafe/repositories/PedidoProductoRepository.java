package com.umg.cafe.repositories;

import com.umg.cafe.entities.PedidoProducto;
import com.umg.cafe.entities.PedidoProductoId;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PedidoProductoRepository extends JpaRepository<PedidoProducto, PedidoProductoId> {
}
