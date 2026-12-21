
; base de conocimiento
; definicion conjunto difuso
(deftemplate indice_cromatico
    0 10
    (
        (poco (4 1) (6 0.5) (7 0))
        (medio (3 0) (5 1) (6 1) (8 0))
        (dorada (5 0) (7 1) (10 1))
    )
)

(deftemplate temperatura
    0 250
    (
        (baja (150 0) (160 1) (180 1) (190 1))
        (media (170 0) (190 1) (210 1) (230 1))
        (alta (210 0) (220 1) (240 1) (250 0))
    )
)

; reglas
(defrule regla_1
    (indice_cromatico poco)
    =>
    (assert (temperatura media))
)

(defrule regla_2
    (indice_cromatico medio)
    =>
    (assert (temperatura alta))
)

(defrule regla_3
    (indice_cromatico dorada)
    =>
    (assert (temperatura baja))
)

