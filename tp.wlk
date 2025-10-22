import usuario.*

//Concidere hacer una superclase Contenido, con el objetivo de generar algun concepto mas con abstracciones y no repetir logica entre Publicacion e Historia, pero no vale la pena. 
class Publicacion{

    const property creador
    const property fechaPublicacion

    var modoDePrivacidad

    method esElCreador(usuario) = usuario == creador
    
    method esVisible (usuario, fecha) = self.esElCreador(usuario) || modoDePrivacidad.esVisible(usuario, fecha, self)
        
    method cambiaModoDePrivacidad(modo){
        modoDePrivacidad = modo
    }

}

class Historia inherits Publicacion{

    override method esVisible (usuario, fecha) = self.esElCreador(usuario) || (modoDePrivacidad.esVisible(usuario, fecha, self) && (fecha - fechaPublicacion) <= 1)

}

class ModoDePrivacidad{

    method esVisible (usuario, fecha, publicacion) = true

}

/*Para publica y privada, alcanza con tener solo un objeto, ayq eu no tiene atributos propios,solo un metodo de consulta. 
En cambio, como el modo Secreta incluye el atributo de los conactos restringidos, es necesario tener una clase e instanciar 
un objeto de la clase Sexcreta para cada instancia de Publicacion o Historia.
*/
object publica inherits ModoDePrivacidad{

}

object privada inherits ModoDePrivacidad{

    override method esVisible (usuario, fecha, publicacion) = publicacion.creador().tieneContacto(usuario)
    
}

class Secreta inherits ModoDePrivacidad{
    
		const property contactosRestringidos = #{}

        override method esVisible (usuario, fecha, publicacion) = publicacion.creador().tieneContacto(usuario) && !(contactosRestringidos.contains(usuario))

}

