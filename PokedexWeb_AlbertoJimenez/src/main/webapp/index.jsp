<%-- 
    Document   : index
    Created on : 30 oct 2025, 00:49:31
    Author     : Alberto Jimenez
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Registrar Pokémon</title>
        <link rel="stylesheet" href="css/style.css">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
    </head>
    <body>

        <div class="container">
            <form action="registrarPokemonServlet" method="POST" class="pokedex-form">
                <h2>Registrar Nuevo Pokémon</h2>

                <div class="form-group">
                    <label for="nombre">Nombre:</label>
                    <input type="text" id="nombre" name="nombre" required>
                </div>

                <div class="form-group">
                    <label for="numero">Número:</label>
                    <input type="number" id="numero" name="numero" required>
                </div>

                <div class="form-group">
                    <label for="tipo">Tipo:</label>
                    <input type="text" id="tipo" name="tipo" placeholder="Ej: Fuego, Agua" required>
                </div>

                <div class="form-group">
                    <label for="urlImagen">URL de Imagen:</label>
                    <input type="url" id="urlImagen" name="urlImagen" placeholder="https://ejemplo.com/imagen.png" required>
                </div>

                <button type="submit" class="btn-submit">Registrar</button>
            </form>
        </div>

    </body>
</html>
