import usuario.*
/*
Nos interesará representar distintos tipos de contenidos con diferentes tipos de 
visibilidad de forma tal que sea posible determinar si un usuario puede ver el contenido en cuestión ante diferentes situaciones.

Cuando se crea una publicación se registra el usuario que creó la publicación y la fecha de publicación. La misma puede ser pública
(puede verla cualquier usuario de la red) o privada, haciendo que sea visible sólo por los contactos de quien hizo la publicación

        Class Publicacion (?)


💡 Ya contamos con la definición de una clase Usuario en el archivo usuario.wlk (el cual no se espera que modifiques), en la que se 
define un método tieneContacto(unUsuario) que puede usarse para saber si unUsuario es un contacto del usuario que publicó el contenido.

Además algunas publicaciones, a las que denominamos historias, sólo son visibles hasta el día siguiente de su publicación por aquellos 
usuarios que correspondan de acuerdo a si era pública o no.

Independientemente de todo lo anterior, quien realiza la publicación siempre puede ver su propio contenido publicado.

Se tiene que poder consultar si una publicación o historia puede verla un determinado usuario en una fecha mediante el mensaje esVisible(usuario, fecha).
Debe ser posible en cualquier momento hacer que una publicación o historia se vuelva pública o privada.

Publicaciones:
Tiene usuario y fecha de publicacion
puede ser publica o privada (solo visible pa contactos)
Hay Historias, un tipo de publciacion que son visibles hasta el dia siguiente para el respectivo publico
se debe poder cambiar la condicion de una historia o publicacion, cambiar su privacidad.
*/

class Publicacion{

    const property creador
    const property fechaPublicacion

    var modoDePrivacidad

    method esElCreador(usuario) = usuario == creador
    
    method esVisible (usuario, fecha){
        if(self.esElCreador(usuario)){
            return true
        }
        else{
            return modoDePrivacidad.esVisible(usuario, fecha, self)
        }
    }

    method cambiaModoDePrivacidad(modo){
        modoDePrivacidad = modo
    }

    
}

class Historia inherits Publicacion{

    override method esVisible (usuario, fecha){
        if(self.esElCreador(usuario)){
            return true
        }
        else{
            return modoDePrivacidad.esVisible(usuario, fecha, self) && (fecha - fechaPublicacion) <= 1
        }
        
    }
}

class ModoDePrivacidad{

    method esVisible (usuario, fecha, publicacion) = true

}

object publica inherits ModoDePrivacidad{

}

object privada inherits ModoDePrivacidad{

    override method esVisible (usuario, fecha, publicacion) = publicacion.creador().tieneContacto(usuario)
    
}

class Secreta inherits ModoDePrivacidad{
    
		const property contactosRestringidos = #{}

        override method esVisible (usuario, fecha, publicacion) = publicacion.creador().tieneContacto(usuario) && !(contactosRestringidos.contains(usuario))

}

