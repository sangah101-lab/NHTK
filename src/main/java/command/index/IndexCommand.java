package command.index;

import java.awt.image.BufferedImage;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import javax.imageio.ImageIO;
import javax.servlet.ServletContext;
import javax.servlet.http.HttpServletRequest;

import common.CommonExecute;

public class IndexCommand implements CommonExecute {

    private static final int MAP_WIDTH = 1536;
    private static final int MAP_HEIGHT = 1024;

    // 지역 코드, 일본어 이름, 이미지 파일명, 주요 도시, 소개 문구
    private static final String[][] REGION_DATA = {
        {
            "hokkaido", "北海道", "北海道.png",
            "札幌・旭川・函館",
            "住む街によって移動手段や冬の暮らし方が変わります。住まいを選ぶときは、暖房設備や雪の日の通勤経路も確認してみましょう。"
        },
        {
            "tohoku", "東北", "tohoku.png",
            "仙台・盛岡・青森",
            "本州の北部に位置する地域です。住みたい街の駅やバス停、冬の移動手段を調べてみましょう。"
        },
        {
            "kanto", "関東", "kanto.png",
            "東京・横浜・さいたま",
            "東京を中心に多くの街が鉄道でつながっています。家賃とあわせて通勤時間や乗り換え回数も確認してみましょう。"
        },
        {
            "chubu", "中部", "chubu.png",
            "新潟・金沢・長野",
            "日本海側の街や山に囲まれた街など、さまざまな生活環境があります。冬の気候や買い物先への行き方を比べてみましょう。"
        },
        {
            "tokai", "東海", "tokai.png",
            "名古屋・静岡・浜松",
            "名古屋や静岡、浜松などを含む地域です。職場へのアクセスと普段利用するお店の場所を確認してみましょう。"
        },
        {
            "kansai", "近畿", "kansai.png",
            "大阪・京都・神戸",
            "大阪・京都・神戸など、特色の異なる街が集まっています。最寄り駅や利用できる路線から通勤・通学の経路を確認してみましょう。"
        },
        {
            "chugoku", "中国", "chugoku.png",
            "広島・岡山・松江",
            "本州の西部に位置し、瀬戸内海側と日本海側に街が広がっています。住みたい街の気候と交通手段を確認してみましょう。"
        },
        {
            "shikoku", "四国", "shikoku.png",
            "高松・松山・徳島・高知",
            "香川・愛媛・徳島・高知の四県からなる地域です。住まいから通勤先や買い物先への行き方を調べてみましょう。"
        },
        {
            "kyushu", "九州", "kyushu.png",
            "福岡・熊本・鹿児島",
            "福岡や熊本、鹿児島などの街がある地域です。転居先の候補ごとに公共交通の路線と運行時間を比べてみましょう。"
        },
        {
            "okinawa", "沖縄", "okinawa.png",
            "那覇・浦添・石垣",
            "多くの島々からなる地域です。住みたい島や街を決めてから、交通手段と周辺施設を確認してみましょう。"
        }
    };

    @Override
    public void execute(HttpServletRequest request) {
        ServletContext context = request.getServletContext();

        // 여러 사람이 동시에 처음 접속해도 지도 데이터는 한 번만 만든다.
        synchronized (context) {
            if (context.getAttribute("nhtkRegions") == null) {
                prepareData(context);
            }
        }

        request.setAttribute("indexReady", Boolean.TRUE);
    }

    private void prepareData(ServletContext context) {
        List<Map<String, String>> regions = new ArrayList<>();
        Map<String, Map<String, String>> byId = new LinkedHashMap<>();

        for (String[] row : REGION_DATA) {
            Map<String, String> region = new LinkedHashMap<>();

            region.put("id", row[0]);
            region.put("name", row[1]);
            region.put("file", row[2]);
            region.put("cities", row[3]);
            region.put("description", row[4]);

            try {
                addShape(context, region);
            } catch (IOException e) {
                context.log("지도 이미지 확인: " + row[2], e);
            }

            regions.add(region);
            byId.put(row[0], region);
        }

        // 메뉴 코드, 일본어 표시명, 원본 시안의 SVG viewBox
        List<String[]> menus = Arrays.asList(
            new String[] {"map", "地域から探す", "65 474 513 112"},
            new String[] {"cost", "生活費シミュレーション", "65 589 513 112"},
            new String[] {"checklist", "定着チェックリスト", "65 705 513 112"},
            new String[] {"community", "コミュニティー", "65 819 513 104"}
        );

        context.setAttribute("nhtkMenus", menus);
        context.setAttribute("nhtkRegionsById", byId);
        context.setAttribute("nhtkRegions", regions);
    }

    /*
     * 각 지역 PNG에서 투명한 여백을 제외하고
     * 실제 그림 부분만 클릭 영역으로 만든다.
     */
    private void addShape(ServletContext context,
                          Map<String, String> region) throws IOException {

        String path = "/images/" + region.get("file");
        BufferedImage image;

        try (InputStream in = context.getResourceAsStream(path)) {
            if (in == null) {
                throw new IOException("이미지 파일을 찾을 수 없습니다: " + path);
            }

            image = ImageIO.read(in);
        }

        if (image == null
                || image.getWidth() != MAP_WIDTH
                || image.getHeight() != MAP_HEIGHT) {
            throw new IOException("1536 × 1024 PNG 확인: " + path);
        }

        StringBuilder shape = new StringBuilder();
        int[] pixels = new int[MAP_WIDTH];

        int left = MAP_WIDTH;
        int top = MAP_HEIGHT;
        int right = 0;
        int bottom = 0;

        for (int y = 0; y < MAP_HEIGHT; y++) {
            image.getRGB(0, y, MAP_WIDTH, 1, pixels, 0, MAP_WIDTH);
            int start = -1;

            for (int x = 0; x <= MAP_WIDTH; x++) {
                boolean solid = x < MAP_WIDTH && (pixels[x] >>> 24) >= 128;

                if (solid && start < 0) {
                    start = x;
                }

                if (!solid && start >= 0) {
                    shape.append('M').append(start).append(' ').append(y)
                         .append('h').append(x - start)
                         .append("v1H").append(start).append('Z');

                    left = Math.min(left, start);
                    right = Math.max(right, x);
                    top = Math.min(top, y);
                    bottom = y + 1;

                    start = -1;
                }
            }
        }

        if (shape.length() == 0) {
            throw new IOException("투명한 이미지: " + path);
        }

        region.put("shape", shape.toString());
        region.put("centerX", String.valueOf((left + right) * 50.0 / MAP_WIDTH));
        region.put("centerY", String.valueOf((top + bottom) * 50.0 / MAP_HEIGHT));
    }
}