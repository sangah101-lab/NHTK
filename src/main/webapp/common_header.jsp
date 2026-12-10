<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:url var="headerAction" value="/index" />

<header class="site-header">

    <form method="post" action="${headerAction}">
        <button class="brand header-button"
                type="submit"
                name="menu"
                value="home"
                aria-label="NHTK ホーム">
            NHTK <span aria-hidden="true">┄ ✈</span>
        </button>
    </form>

    <nav aria-label="メインメニュー">
        <form class="header-menu" method="post" action="${headerAction}">

            <button class="header-button"
                    type="submit"
                    name="menu"
                    value="home"
                    formaction="${headerAction}#region-map">
                地域ガイド
            </button>

            <button class="header-button"
                    type="submit"
                    name="menu"
                    value="cost">
                生活費
            </button>

            <button class="header-button"
                    type="submit"
                    name="menu"
                    value="community">
                コミュニティー
            </button>

            <button class="header-button login-link"
                    type="submit"
                    name="menu"
                    value="login">
                ログイン
            </button>

        </form>
    </nav>
</header>