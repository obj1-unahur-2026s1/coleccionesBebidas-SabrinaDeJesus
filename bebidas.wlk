object whisky {
  method rendimientoQueOtorga(dosisConsumida) = (0.9 ** (dosisConsumida)).max(1)
  //Agregue max para que no anule el calculo del coctel. Al elevarlo me da un 0 muy pequeño
}

object terere {
  method rendimientoQueOtorga(dosisConsumida) = 1.max(0.1 * dosisConsumida)
}

object cianuro {
  method rendimientoQueOtorga(dosisConsumida) = 0
}

object licuadoDeFrutas {
  const nutrientes = []

  method agregarNutriente(cantidad) {
    nutrientes.add(cantidad)
  }
  method rendimientoQueOtorga(dosisConsumida) = (dosisConsumida / 1000.00) * nutrientes.sum()
  //Otro metodo de resolucion: (0.001 * nutrientes.sum()).truncate(1)
}

object aguaSaborizada {
  var otraBebida = whisky
    
  method agua() = 1
  method saborizante(bebida) {
    otraBebida = bebida
  } 
  method rendimientoQueOtorga(dosisConsumida) = self.agua() + otraBebida.rendimientoQueOtorga(dosisConsumida * 0.25)  
}
object coctel {
  const bebidas = []

  method agregarBebida(bebida) {
    bebidas.add(bebida)
  }
  method rendimientoQueOtorga(dosisConsumida) = bebidas.fold(1, {acum, b => b.rendimientoQueOtorga(dosisConsumida/bebidas.size()) * acum})  
}
