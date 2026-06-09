import roles.*

class Criatura {
    var poderMagico
    const property astusia
    var rolEnElParque 

    method cambioDeRol(nuevoRol) {
      rolEnElParque=nuevoRol
    }
    method rolEnElParque() = rolEnElParque
    method poderOfensivo() = poderMagico * 10 + rolEnElParque.poderExtra()
    method esAstuto()
    method poderMagico() {
      return poderMagico
    }
    method ritualDeCambio()= rolEnElParque.siguienteRol(self)
    method esFormidable() {
      return self.esAstuto() || rolEnElParque.esExtraOrdinario(self)
    }

}

class Duende inherits Criatura{
    override method poderOfensivo() {
      return super() * 1.1
    }
    override method esAstuto() = false
    method esExtraOrdinario() = rolEnElParque.esExtraordinario(self)
}

class Hada inherits Criatura{
    var kilometrosQuePuedeVolar = 2
    method aumetarKilometrosEn(cantidad) {
      kilometrosQuePuedeVolar=(kilometrosQuePuedeVolar+cantidad).min(25)
    }
    override method esAstuto() = astusia > 50
    method esExtraOrdinario() = rolEnElParque.esExtraordinario(self) 
                                && kilometrosQuePuedeVolar > 10
}