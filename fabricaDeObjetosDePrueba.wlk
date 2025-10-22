import usuario.*
import tp.*

// Para facilitar la creación de objetos de prueba
object fabrica {
	const property creador = new Usuario(nombre = "Tito")
	
	method fechaPublicacion() = new Date()
	
	/*
	 * TODO crear y retornar el contenido correspondiente
	 * usando self.creador() como usuario creador del contenido y 
	 * self.fechaPublicacion() como fecha de publicación del mismo
	 */ 
	method crearPublicacionPublica() {
		return  new Publicacion(modoDePrivacidad = publica, creador = self.creador(), fechaPublicacion = self.fechaPublicacion())

	}
	method crearPublicacionPrivada() {
		return new Publicacion(modoDePrivacidad = privada, creador = self.creador(), fechaPublicacion = self.fechaPublicacion())
	}
	method crearHistoriaPublica() {
		return new Historia(modoDePrivacidad = publica, creador = self.creador(), fechaPublicacion = self.fechaPublicacion())
	}
	method crearHistoriaPrivada() {
		return new Historia(modoDePrivacidad = privada, creador = self.creador(), fechaPublicacion = self.fechaPublicacion())
	}
	method crearPublicacionSecreta(usuariosRestringidos) {
		return new Publicacion(modoDePrivacidad = new Secreta(contactosRestringidos = usuariosRestringidos), creador = self.creador(), fechaPublicacion = self.fechaPublicacion())
	}
	method crearHistoriaSecreta(usuariosRestringidos) {
		return new Historia(modoDePrivacidad = new Secreta(contactosRestringidos = usuariosRestringidos), creador = self.creador(), fechaPublicacion = self.fechaPublicacion())
	}
	
	// Otros métodos convenientes que se usan desde las pruebas
	// No se espera que los cambies
	
	method fechaLejanaAPublicacion() = self.fechaPublicacion().plusDays(10)
	method diaSiguienteAPublicacion() = self.fechaPublicacion().plusDays(1)
	
	method configurarContactos(){
		creador.agregarContacto(new Usuario(nombre = "Ana"))
		creador.agregarContacto(new Usuario(nombre = "Fito"))
	}
	
	method desconocido() = new Usuario(nombre = "Anónimo")
	method contactoDelCreador() = self.creador().contactos().anyOne()
	
	method usuariosDePrueba() 
		= #{creador, self.desconocido()} + creador.contactos()
}