<table align="center"><tr><td align="center" width="9999">

# MyCloset App

<img src="ResourcesReadme/welcome.png" align="center" width="250" alt="Project icon">

MyCloset App for maciOS 
</td></tr></table>

<strong> MyCloset </strong> es una aplicación iOS que permite a los usuarios organizar y crear outfits directamente desde las imágenes de su galería. Diseñada para quienes desean visualizar combinaciones antes de vestirse o mantener un registro de su ropa de manera digital.

## Características principales

- **Crear Outfits**: Combina prendas y guarda tus looks favoritos.
  - Season: (Summer, Autum, Winter,Spring)
  - Ocassion: (Forma,Cassual,Work,Party,..)
  - Note:  permite añadir una nota a modo recordatorio
  - Favorite: marcar como favorito
- **Subir imágenes**: Subir imágenes desde la galería y categorizarlas.
- **Autenticación con Firebase**: Inicia sesión con autenticación basada en Firebase (email,password)
- **Persistencia de Datos**: Guarda outfits y preferencias localmente para un acceso rápido.
- **Busqueda Personalizada**: Busca tus outfits por season o ocassion

## Requisitos del sistema
- **iOS 16.0 o superior**
- **Xcode 14 o superior**
- **Conexión a internet**: autenticación inicial

# Tecnologías
### Frontend:
- **SwiftUI**: Para construir la interfaz gráfica moderna y dinámica.
- **MVVM**: patrón de diseño

### Backend:
- **Firebase Autentication**: Para gestionar el registro y acceso seguro de usuarios.

# Persistencia de datos 
- **SwiftData**: Para almacenar y gestionar localmente las prendas y outfits creados.

## Estructura del proyecto 

<table border="3" bordercolor="black" align="center">
    <tr>
        <th colspan="2">Diagrama </th> 
    </tr>
    <tr>
        <td><img src="ResourcesReadme/diagrama.png"  width="250" alt="diagrama"></td>
    </tr>
</table>

<table border="3" bordercolor="black" align="center">
    <tr>
        <th colspan="3">UI display in iPhone 15</th> 
    </tr>
    <tr>
        <td><img src="ResourcesReadme/signIn.png"  width="250" alt="SingIn"></td>
        <td><img src="ResourcesReadme/signUp.png"  width="250" alt="Profile"></td>
        <td><img src="ResourcesReadme/profile.png"  width="250" alt="SignUp"></td>      
    </tr>
    <tr>
        <td><img src="ResourcesReadme/create.png"  width="250" alt="Create"></td>
        <td><img src="ResourcesReadme/create2.png"  width="250" alt="Create"></td>
        <td><img src="ResourcesReadme/detail.png"  width="250" alt="Detail"></td>      
    </tr>
    <tr>
        <td><img src="ResourcesReadme/home.png"  width="250" alt="Home"></td>
        <td><img src="ResourcesReadme/search1.png"  width="250" alt="Search"></td>
        <td><img src="ResourcesReadme/search2.png"  width="250" alt="Search"></td>      
    </tr>
      
</table>

## TestUnitarios i TestIntegración
Incluye TestUnitarios i TestIntegración, organizadas de modo modular para facilitar la cobertura de los tests y la escabilidad.
- **Mocks**: Autenticación i Outfits
- **AuthViewModelTests**: Pruebas unitarias del ViewModel de autenticación.
- **OutfitTests**: Pruebas de funcionalidad para outfits.
- **OutfitViewModelIntegrationTests**: Pruebas de integración del ViewModel de outfits.
- **OutfitViewModelTests**: Pruebas unitarias del ViewModel de outfits.

<table align="center"><tr><td align="center" width="9999">
<img src="ResourcesReadme/test.png" align="center" width="250" alt="XCTest">
</td></tr>
</table>

## Futuras mejoras
- Añadir la Clothing(Entity), gestión de cada prenda de ropa, categorizarlas por color y ocassion.
- Vincular con Outfits -> Clothing con una relación de uno a muchos.
- Añadir lógica para Clothing: create, update, remove
- Añadir al Search que se pueda buscar prendas o outfits por colores o favorito


## Licencia
Este proyecto está licenciado bajo la [MIT License](LICENSE).

---

¡Gracias por usar MyCloset! Esperamos que te diviertas creando y organizando tus outfits favoritos.

