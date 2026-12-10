<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:url var="indexUrl" value="/index" />

<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>
        <c:out value="${selectedRegion.name}" default="地域ガイド" /> | NHTK
    </title>

    <link rel="stylesheet" href="<c:url value='/css/index.css' />">
    <link rel="stylesheet" href="<c:url value='/css/common_header.css' />">
    <link rel="stylesheet" href="<c:url value='/css/common_footer.css' />">
</head>

<body class="region-page">

    <jsp:include page="/common_header.jsp" />

    <main class="region-detail">
        <form method="post" action="${indexUrl}#region-map">
            <button class="back-to-map"
                    type="submit"
                    name="menu"
                    value="home">
                ← 地図に戻る
            </button>
        </form>

        <c:choose>
            <c:when test="${not empty selectedRegion}">
                <h1><c:out value="${selectedRegion.name}" />の暮らし</h1>

                <p class="region-cities">
                    主な都市　<c:out value="${selectedRegion.cities}" />
                </p>

                <p class="region-description">
                    <c:out value="${selectedRegion.description}" />
                </p>
            </c:when>

            <c:otherwise>
                <h1>地域ガイド</h1>
                <p>地図から、暮らしの情報を見たい地域を選んでください。</p>
            </c:otherwise>
        </c:choose>
    </main>

    <jsp:include page="/common_footer.jsp" />

</body>
</html>