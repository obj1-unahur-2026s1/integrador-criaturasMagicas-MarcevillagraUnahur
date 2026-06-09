import mascotas.*
import criaturas.*

object domador {
  const property mascotas = []
  
  method cantidadMascotasConCuernos() = mascotas.count(
    { m => m.tieneCuernos() }
  )
  
  method poderExtra() = 150 * self.cantidadMascotasConCuernos()
  
  method esExtraOrdinario(unaCriatura) = 
        (unaCriatura.poderMagico() >= 15) && mascotas.all({ m => m.esVeterana() })
  method siguienteRol(unaCriatura) {
    if (mascotas.any({m => m.tieneCuernos()}))
    {unaCriatura.cambioDeRol(hechicero)}
    else {self.error("No cumple con la condicion")}
  } 

}




object hechicero {
  method poderExtra() = 0
  method esExtraOrdinario(unaCriatura) = true
  method siguienteRol(unaCriatura) {unaCriatura.cambioDeRol(guardian)}
}




object guardian {
  method poderExtra() = 100
  method esExtraOrdinario(unaCriatura) = 
        (unaCriatura.poderMagico() > 50)
  method siguienteRol(unaCriatura){
    unaCriatura.cambioDeRol(domador)
    unaCriatura.rolEnElParque().mascotas().add(new Mascota(edad=1, tieneCuernos=false))

  }
}