<%@ page pageEncoding="UTF-8" %>

<div class="home-scenery" aria-hidden="true">
    <svg xmlns="http://www.w3.org/2000/svg"
         viewBox="0 0 1600 120"
         width="1600"
         height="120"
         preserveAspectRatio="xMidYMax meet"
         focusable="false">

        <!-- 후지산 -->
        <path class="scenery-mountain"
              d="M1080 99 Q1130 86 1167 62 L1206 31
                 Q1210 27 1215 28 L1237 28 Q1242 28 1246 32
                 L1274 56 Q1310 83 1354 99 Z" />

        <!-- 정상의 눈 -->
        <path class="scenery-snow"
              d="M1189 47 L1208 32 Q1211 30 1215 30 L1237 30
                 Q1240 30 1243 33 L1264 51 L1247 45 L1240 50
                 L1229 41 L1220 47 L1213 42 L1203 49 L1203 43 Z" />

        <!-- 도시 건물 -->
        <g class="scenery-buildings">
            <rect x="1028" y="85" width="17" height="17" />
            <rect x="1051" y="72" width="20" height="30" />
            <rect x="1077" y="62" width="19" height="40" />
            <rect x="1305" y="81" width="21" height="21" />
            <rect x="1334" y="88" width="19" height="14" />
            <rect x="1421" y="74" width="19" height="28" />
            <rect x="1447" y="65" width="19" height="37" />
        </g>

        <!-- 창문 -->
        <g class="scenery-windows">
            <path d="M1055 78 h3 v4 h-3 Z M1063 78 h3 v4 h-3 Z
                     M1055 86 h3 v4 h-3 Z M1063 86 h3 v4 h-3 Z" />
            <path d="M1081 68 h3 v4 h-3 Z M1089 68 h3 v4 h-3 Z
                     M1081 76 h3 v4 h-3 Z M1089 76 h3 v4 h-3 Z" />
            <path d="M1451 71 h3 v4 h-3 Z M1459 71 h3 v4 h-3 Z
                     M1451 79 h3 v4 h-3 Z M1459 79 h3 v4 h-3 Z" />
        </g>

        <!-- 도쿄타워 -->
        <g class="scenery-tower">
            <path class="tower-antenna" d="M1386 12 V33" />

            <path class="tower-frame"
                  d="M1386 30 Q1383 69 1367 99
                     M1386 30 Q1389 69 1405 99
                     M1381 46 H1391 M1378 63 H1394
                     M1375 77 H1397 M1370 91 H1402" />

            <path class="tower-braces"
                  d="M1382 49 L1392 62 M1390 49 L1380 62
                     M1380 65 L1396 76 M1392 65 L1376 76
                     M1376 79 L1400 90 M1396 79 L1372 90" />
        </g>

        <!-- 물결 -->
        <path class="scenery-wave-back"
              d="M0 87 C150 64 266 109 430 103
                 S730 61 898 85 S1162 110 1321 91
                 S1514 77 1600 83 V120 H0 Z" />

        <path class="scenery-wave-line"
              d="M0 106 C192 72 306 124 498 113
                 S798 76 968 94 S1230 115 1399 98
                 Q1518 87 1600 96" />

        <path class="scenery-wave-front"
              d="M0 112 C193 82 310 130 500 118
                 S801 83 968 100 S1232 121 1400 104
                 Q1516 95 1600 102 V120 H0 Z" />
    </svg>
</div>