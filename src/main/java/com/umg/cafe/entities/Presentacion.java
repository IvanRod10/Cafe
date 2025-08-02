package com.umg.cafe.entities;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "presentacion")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Presentacion {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long idPresentacion;

    private String nombre;
}
