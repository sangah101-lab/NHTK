<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:url var="indexUrl" value="/index" />
<c:url var="designImage" value="/images/nhtk_index_design.png" />

<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>NHTK | 日本で暮らすための道しるべ</title>

    <link rel="stylesheet"
          href="https://fonts.googleapis.com/css2?family=Zen+Maru+Gothic:wght@500&amp;display=swap">

    <link rel="stylesheet" href="<c:url value='/css/index.css' />">
    <link rel="stylesheet" href="<c:url value='/css/common_header.css' />">
    <link rel="stylesheet" href="<c:url value='/css/common_footer.css' />">
</head>

<body>
    <div class="home-screen">

        <jsp:include page="/common_header.jsp" />

        <main class="home">

            <!-- 왼쪽 소개와 시안 버튼 -->
            <section class="intro" aria-labelledby="home-title">
                <p class="main-logo" aria-hidden="true">NHTK</p>

                <h1 id="home-title">日本で暮らすための道しるべ。</h1>

                <p class="intro-text">
                    住まい、生活費、地域情報。<br>
                    日本での暮らしに必要な情報を、ひとつに。
                </p>

                <form class="illustrated-menu"
                      method="post"
                      action="${indexUrl}"
                      aria-label="サービス一覧">

                    <c:forEach var="menu" items="${applicationScope.nhtkMenus}">
                        <c:choose>
                            <c:when test="${menu[0] eq 'map'}">
                                <!-- 같은 페이지의 지도 위치로 이동 -->
                                <a class="illustrated-menu-link"
                                   href="#region-map"
                                   aria-label="${menu[1]}">
                                    <svg viewBox="${menu[2]}"
                                         aria-hidden="true"
                                         focusable="false">
                                        <image href="${designImage}"
                                               width="1592"
                                               height="988" />
                                    </svg>
                                </a>
                            </c:when>

                            <c:otherwise>
                                <button class="illustrated-menu-link"
                                        type="submit"
                                        name="menu"
                                        value="${menu[0]}"
                                        aria-label="${menu[1]}">

                                    <svg viewBox="${menu[2]}"
                                         aria-hidden="true"
                                         focusable="false">
                                        <image href="${designImage}"
                                               width="1592"
                                               height="988" />

                                        <c:if test="${menu[0] eq 'community'}">
                                            <path class="menu-long-vowel"
                                                  d="M 405 870 L 422 870" />
                                        </c:if>
                                    </svg>
                                </button>
                            </c:otherwise>
                        </c:choose>
                    </c:forEach>
                </form>
            </section>

            <!-- 오른쪽 일본 지도 -->
            <section class="map-section"
                     id="region-map"
                     tabindex="-1"
                     aria-labelledby="map-heading">

                <h2 class="map-heading" id="map-heading">
                    気になる地域を<br>
                    選んでみよう！
                </h2>

                <!-- 각 지역의 실제 그림 모양을 클릭 영역으로 정의 -->
                <svg class="map-clip-definitions"
                     width="0"
                     height="0"
                     aria-hidden="true"
                     focusable="false">
                    <defs>
                        <c:forEach var="region" items="${applicationScope.nhtkRegions}">
                            <c:if test="${not empty region.shape}">
                                <clipPath id="hit-${region.id}"
                                          clipPathUnits="objectBoundingBox">
                                    <path transform="scale(0.00065104166667 0.0009765625)"
                                          d="${region.shape}" />
                                </clipPath>
                            </c:if>
                        </c:forEach>
                    </defs>
                </svg>

                <form class="region-map-form"
                      method="post"
                      action="${indexUrl}"
                      aria-label="日本の地域を選択">

                    <input type="hidden" name="menu" value="region">

                    <div class="region-map-layers">
                        <c:forEach var="region" items="${applicationScope.nhtkRegions}">
                            <c:if test="${not empty region.shape}">
                                <c:url var="regionImage" value="/images/${region.file}" />

                                <button class="region-hit"
                                        type="submit"
                                        name="area"
                                        value="${region.id}"
                                        aria-label="${region.name}の地域ガイド"
                                        style="--hit-shape: url(#hit-${region.id});">
                                </button>

                                <img class="region-picture"
                                     src="${regionImage}"
                                     alt=""
                                     width="1536"
                                     height="1024"
                                     style="--center-x: ${region.centerX}%; --center-y: ${region.centerY}%;">
                            </c:if>
                        </c:forEach>
                    </div>
                </form>

                <!-- 지역 이름으로도 같은 서블릿에 POST -->
                <details class="region-list">
                    <summary>地域名から選ぶ</summary>

                    <form class="region-name-form"
                          method="post"
                          action="${indexUrl}">
                        <input type="hidden" name="menu" value="region">

                        <c:forEach var="region" items="${applicationScope.nhtkRegions}">
                            <button type="submit" name="area" value="${region.id}">
                                <c:out value="${region.name}" />
                            </button>
                        </c:forEach>
                    </form>
                </details>

            </section>
        </main>

        <!-- 인덱스 하단 장식 -->
        <jsp:include page="/home_scenery.jsp" />

    </div>

    <!-- 첫 화면 아래 공통 푸터 -->
    <jsp:include page="/common_footer.jsp" />
</body>
</html>