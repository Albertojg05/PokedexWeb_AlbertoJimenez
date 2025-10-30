<%-- 
    Document   : pokedex
    Created on : 30 oct 2025, 00:50:01
    Author     : Alberto Jimenez
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Lista de Pokémon</title>
        <link rel="stylesheet" href="css/style.css">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
    </head>
    <body>

        <div class="container">
            <h1>Mi Pokédex</h1>

            <c:if test="${not empty sessionScope.listaPokemon}">

                <table class="pokedex-table">
                    <thead>
                        <tr>
                            <th>Imagen</th>
                            <th>Número</th>
                            <th>Nombre</th>
                            <th>Tipo</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="pokemon" items="${sessionScope.listaPokemon}">
                            <tr>
                                <td>
                                    <img src="<c:url value='${pokemon.urlImagen}'/>" alt="${pokemon.nombre}" class="pokemon-img">
                                </td>
                                <td>#${pokemon.numero}</td>
                                <td>${pokemon.nombre}</td>
                                <td>${pokemon.tipo}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>

            </c:if>

            <c:if test="${empty sessionScope.listaPokemon}">
                <p class="empty-message">Aún no has registrado ningún Pokémon.</p>
            </c:if>

            <a href="index.jsp" class="btn-submit">Registrar otro Pokémon</a>

        </div>

    </body>
</html>