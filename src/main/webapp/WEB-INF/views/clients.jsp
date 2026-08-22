<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="layout.jsp" %>
<div class="container"><h2>Clients</h2><form class="row mb-3">
    <div class="col"><input name="search" value="${param.search}" class="form-control" placeholder="Nom, prénom, téléphone ou pièce">
    </div>
    <div class="col-auto"><button class="btn btn-outline-primary">Rechercher</button></div>
</form>
    <form class="card card-body mb-4" method="post">
        <h5>Ajouter un client</h5>
        <div class="row g-2">
            <input class="col form-control" name="nom" placeholder="Nom" required>
            <input class="col form-control" name="prenom" placeholder="Prénom" required>
            <input class="col form-control" name="telephone" placeholder="Téléphone" required>
            <input class="col form-control" name="email" type="email" placeholder="Email">
            <input class="col form-control" name="numeroPiece" placeholder="N° pièce">
            <button class="col-auto btn btn-success">Ajouter</button>
        </div>
    </form>
    <table class="table table-striped">
        <tr>
            <th>Nom</th>
            <th>Prénom</th>
            <th>Téléphone</th>
            <th>Email</th>
        </tr>
        <c:forEach var="c" items="${clients}">
            <tr>
                <td>${c.nom}</td>
                <td>${c.prenom}</td>
                <td>${c.telephone}</td>
                <td>${c.email}</td>
            </tr>
        </c:forEach>
    </table>
    <c:if test="${pages > 0}">
    <div>
        <c:forEach begin="0" end="${pages - 1}" var="i">
            <a class="btn btn-sm btn-outline-secondary me-1"
               href="${pageContext.request.contextPath}/clients?page=${i}&search=${param.search}">
                    ${i + 1}
            </a>
        </c:forEach>
    </div>
    </c:if>
