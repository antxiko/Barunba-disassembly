# El final de Barunba en openMSX, para ver si sale igual con 64 KB de VRAM que con 128 KB (tools/omsx_final.py).
# Como tools/graba_gif.py final: la partida empieza en la fase 5 (0x6362/0x6363 = 5 donde SF las lee al cargarla,
# 0x1276/0x1B96/0x1AAD) desde 200 cuadros despues de la carga que sigue al espacio (pasado el cuadro 1400: el titulo tarda en salir) se pone 0x6540 = 1 (el final) cada 50 cuadros, hasta que SF entra en final (0x049B). Desde ahi, cada 25 cuadros,
# vuelca la VRAM, los registros 0-23 del VDP, la paleta y MODE (0xFAFC) en work/omsx/final_$TAG/NNNN.bin.
# TAG sale de la variable de entorno BARUNBA_TAG. Sin ventana.
set renderer none
set throttle off
set mute on
set tag $::env(BARUNBA_TAG)
set dir work/omsx/final_$tag
file mkdir $dir
set cuadros 0
set cargada -1
set volcados 0
set espacio -1000
set traza [open $dir.txt w]
proc fuerza {} {
    global cuadros cargada espacio traza
    if {$cuadros < 200} return
    debug write memory 0x6362 5
    debug write memory 0x6363 5
    puts $traza "carga en $cuadros pc [reg pc] espacio $espacio"; flush $traza
    if {$cargada < 0 && $cuadros > 1400 && $cuadros - $espacio < 400} { set cargada $cuadros }
}
foreach d {0x1276 0x1B96 0x1AAD} { debug set_bp $d {} fuerza }
# cuando SF entra en final (0x049B) se deja de poner 0x6540
set en_final -1
proc al_final {} {
    global cargada en_final cuadros traza
    if {$cargada < 0 || $en_final >= 0} return
    set en_final $cuadros
    puts $traza "final (0x049B) en $cuadros"; flush $traza
}
debug set_bp 0x049B {} al_final
proc vuelca {} {
    global dir cuadros volcados
    set f [open [format "%s/%05d.bin" $dir $cuadros] w]
    fconfigure $f -translation binary
    set r ""
    for {set k 0} {$k < 24} {incr k} { append r [binary format c [vdpreg $k]] }
    puts -nonewline $f $r
    puts -nonewline $f [debug read_block "VDP palette" 0 32]
    puts -nonewline $f [debug read_block memory 0xFAFC 1]
    puts -nonewline $f [debug read_block VRAM 0 [debug size VRAM]]
    close $f
    incr volcados
}
proc cada {} {
    global cuadros cargada volcados espacio en_final
    incr cuadros
    if {$cargada < 0} {
        if {$cuadros > 1400 && $cuadros % 200 < 6} {
            keymatrixdown 8 0x01
            set espacio $cuadros
        } else { keymatrixup 8 0x01 }
    } else {
        keymatrixup 8 0x01
        set t [expr {$cuadros - $cargada}]
        if {$en_final < 0 && $t >= 200 && $t % 50 == 0} { debug write memory 0x6540 1 }
        if {$en_final >= 0 && $t % 25 == 0} { vuelca }
    }
    if {$volcados >= 200 || $cuadros > 40000} { exit }
    after time 0.02 cada
}
after time 0.02 cada
