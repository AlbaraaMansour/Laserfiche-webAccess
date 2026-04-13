<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BrowserUnsupported.aspx.cs" Inherits="Laserfiche.WebAccess.BrowserUnsupported" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <title><%= Laserfiche.WebAccess.Resources.StringTable.GetString("BROWSER_UNSUPPORTED_TITLE")%></title>
    <link rel="SHORTCUT ICON" href="./favicon16.ico" />
    <link type="text/css" rel="stylesheet" href="./Assets/OpenSans.css" />
</head>
<body>
    <div class="header has-bottom-stripe">
        <div class="brand">
            <div style="opacity: 0; user-select: none; font-size: 18px">Laserfiche</div>
        </div>
        <span class="product-name">
            <%= Laserfiche.WebAccess.Resources.StringTable.GetString("_REPOSITORY_WEB_CLIENT_PRODUCT_NAME")%>
        </span>
    </div>
    <div class='content'>
        <div class='notice'>
            <p class='title'><%= Laserfiche.WebAccess.Resources.StringTable.GetString("BROWSER_UNSUPPORTED")%></p>
            <p class='subtitle'><%= Laserfiche.WebAccess.Resources.StringTable.GetString("USE_MODERN_BROWSER")%></p>
            <P class='content'>
                <%= Laserfiche.WebAccess.Resources.StringTable.GetString("MODERN_BROWSER_EXPLANATION")%>
            </P>
            <ul class='browsers'>
                <li class='browser chrome-logo'>Google Chrome</li>
                <li class='browser firefox-logo'>Mozilla Firefox</li>
                <li class='browser edge-logo'>Microsoft Edge</li>
            </ul>
        </div>
    </div>
    <style>
        body {
            font-family: 'Open Sans', Helvetica, Arial, Sans-Serif;
            margin: 0;
        }

        .header {
            background-color: #01426a;
            color: white;
            height: 40px;
        }

        .header.has-bottom-stripe {
            box-sizing: border-box;
            border-bottom: 4px solid #52A8E2;
        }

        .brand {
            float: left;
            width: 92px;
            background-image: url(./Assets/images/laserfiche-web-access-tm-logo.svg);
            background-repeat: no-repeat;
            background-size: 92px;
            position: relative;
            right: 10px;
            top: 6px;
            margin-left: 20px;
            aspect-ratio: 300 / 91;
        }

        .has-bottom-stripe .brand {
            top: 4px;
        }

        .product-name {
            user-select: none;
            display: inline-block;
            font-weight: 400;
            font-size: 14px;
            color: #FFFFFF;
            cursor: default;
            top: 11px;
            position: absolute;
        }

        .has-bottom-stripe .product-name {
            top: 9px;
        }

        @media (max-width: 1023px) {
            .product-name {
                display: none;
            }
        }

        .notice {
            border: solid;
            border-width: 1px;
            border-radius: 3px;
            border-color: #D4D4D4;
            box-shadow: 0 2px 3px 1px rgba(0, 0, 0, 0.2);
            height: 400px;
            width: 890px;
            margin: 48px auto;
            padding: 40px 60px 50px 60px;
            box-sizing: border-box;
        }

        .notice > p {
            text-align: center;
            color: #333333;
        }

        .notice > .title {
            font-size: 30px;
            font-weight: bold;
            line-height: 41px;
            margin: 0;
        }

        .notice > .subtitle {
            font-size: 20px;
            line-height: 27px;
            margin: 0;
        }

        .notice > .content {
            width: 765px;
            font-size: 16px;
            line-height: 22px;
            padding-top: 48px;
            margin: 0;
        }

        .browsers {
            color: #333333;
            display: flex;
            flex-direction: row;
            padding: 50px 0 0 0;
            width: 500px;
            justify-content: center;
            margin: 0 auto;
            font-size: 14px;
            text-align: center;
        }

        .browsers > li {
            display: inline-block;
            margin: 0 10px;
        }

        .browsers > .browser {
            flex: 1 1 auto;
            background-repeat: no-repeat;
            background-position: center;
            background-size: auto;
            text-align: center;
        }

        .browsers > li {
            list-style-type: none;
            height: 80px;
            line-height: 200px;
        }

        .chrome-logo {
            background-image: url(data:image/png;base64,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);
        }

        .firefox-logo {
            background-image: url(data:image/png;base64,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);
        }

        .edge-logo {
            background-image: url(data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAD8AAAA/CAYAAABXXxDfAAAAAXNSR0IArs4c6QAAAERlWElmTU0AKgAAAAgAAYdpAAQAAAABAAAAGgAAAAAAA6ABAAMAAAABAAEAAKACAAQAAAABAAAAP6ADAAQAAAABAAAAPwAAAACf5cgIAAAW1ElEQVRoBcVbCZBdxXXtfu/9bf6MVrMZWy4IGBE5MmDFBkOBMEswBKpkgqpCWLwkJFTFNk7YHExQKi7HyGBjkipsXNghwSagOLGTAoMkkBKMsUBCLBECBBJCSINGGs36t7d1zrn9+s/7mhlphAVuqd/rve+59/bt2/3+aPUehg88+KvKjFnetFBFVe3pgi4UjIlqGs84KiWNZDgefe3884ffK5L0uziR/r2VLxyVFoofMSo8RRkzTwfe4SqNZyuV9iAWlUowPaJOIq2TmjLpkFbpLqPSN5RJnjdJc33aMq9vPO/i3neDzoMO/vjlLx3rl4oXaRWfb5Q5URWCmZCyUogmjRUewJ0oI8CRxlszaoM2qdI+3gYMMTH+h2gXbdVpsh4Fv4i99NGNp1689WAx4uCAN8abv2Lzmark/RmQ/IEuBjNIoBAvQAFIESjKNN8uzzelzzIwRhiBtCYzbLn20CYwSpNxUbgbK2SFjsJ7492bVm1YvCREp3ccfmPwH1mxZaFX9K7TWgN0yTdxC8Il4QTmIlOpRCnDrFbyrp7g2cdGaoKkdQxeujqkoRU6gAa16ugYPaGT8Lsf3ln9+bLFi9nhgMM7Bv/Rx7YdqX3vFs/3LleFQjmNWkBEgA4QaWGOeQKw5ZYJWVq0YKzOgacWWNCQttMCLgVqBhjCeq8AJsQNtIt/YRr1Jc+fdfXTqDig8I7Af3T1jkW+Fyz1isVj0hCSFsIASCRqwVrQlpZOBlgGkQnCEKx1m2aewap/BwM8gM7AQ+JtBpARQQmTRs1hlYa397R2LF195pKmHWf/zwMC/7Hvry2kx33oZkj7Ru37BZG2zOGkSga4NKE5qVodmFADMhvQuQwsAyBVjM4xxiQuTNFgALWDywJp30+VB7tgovoj6Wj8l+vO+tLr+4cusppKM6U+tuL16aow806vVLoijWBnMmlbqRIwg5MimWBznQxwzLBSTgUY0h3S51isdxoA4LQBGWALnssiwgZiwZMJvgcmlD2lwubLKmxd+dQn/2q/ywCt9x/mrnxrtirNvM8rV64wApwEUmk8PG20eY7FckGOJ/9xCpYxZHVSxly+Lds5clza9cXbIGpXjp56bEyXMq1Q+UVvrt/l//zUX996pky5jwdH22f4xMP906qFrnv9UtcfmlYT6xsWV/65rhkAGcXWWJC2Pt+W6TEGWPDjmePG5Zvt935jFBYjkAGZCyFv8RViaECgDi9Wg3877Zm/XygNJ3m4mSasnrfBFJMu/U9+qXpB2mxIGwKwqk7SHGEWoiXWpdHcgEpZEaQ2ozgbZUzKLHDtsnS7je0nQ6AMfM+GIQMsJQTsIhkh6QTLIDCHliv+v5y1bsl8GW6Cxz7Bl/v6b9al8uVpywJ3/TltZ7BE2nJb106TIDR2fdzb9Wfe9hhr43qMf7tefBM0WriIvAfj6YEZjCqJVKHsfdCv6HtO+dWSWfmeLj0p+JMe3/kZHRRvwJFDJnId+HaSt2VOLq7c5tuGsF3dTuSHkvTkNZ1NBaioUr4HmQC3GJ4gpU4GMO8jwiNUpYq3YOb0+BsYyfG4PeiE4Oc//NYHtF+4HU5MQaXWMrMHAfGfyIpDoTf9dnFBObmkUSHlrEP0KRr2taHNlKzE5vN1TLP1viMXH0G6di7PMk8co+ydhKpYVl+4cON1F3DkfCCEceGk1bvv8cvVz6cwcGzQCRjTJImKGk3E0ISj8oaPEWkYQyNrLvBgdX1VqAQqqBaVXwq03xWAWPhtXLg83IgLa8d2e7yhurrtr2O749aG6IUAxu0NVh1bn4e3J2WRCvCW7c4PkebeDwcIkZpQKGO2ZrQ+jtUZ/zV36YgDHLiEe5+wonchHJjLTEhHycpFthUQFtaaqrZ7xNR2jahWLdRplFDs+O+i8AoP7MuGywUqiOgXcDapeKr8vi5TntWlgyoKWAOtcn4AbSPns+CZdlLlGCgHCHm3y9mWWmg1wBo9q/JW+jbt0zuME1Xq0if6jfgydLqLozN0SH7hKhMM676HsK2dS7cVLBbVDUcaamDbgBndOazjEJNhL/ECH+pNvYbNp7rLgrR6MjYwiUb77BirYD+0n6jy7KKqzplugmoAbQFIaIM97Y0B7nRy4PCIpOnaUuKQLN+QMCXvQwMobaYDSt6HJkiE9D1qQKKCInSnlb48PNT85EPz7xogjR2SH1J9Cz3POyuJcGAArjRO1eDmPWrgzUHQbbQHEeqSL5IGBZZ3YIBBmnLQ4oQQMNOUCgPy9A3gguLmBhqfqvquUDV29+nqkWVTndOjcaeDyRxwjsRDDPOZtEXquXqOx6NuVs+5hMmcU6KQIGkP7XxEDx5pqSuY26NLi9Dxh4iyUfNNAiG+6GpcPvhUmxbW8lvPbld9mwZUnPrKg9UwAYj3AmUgeaOhukgrDxqg+caapvqjTrMN+Gqycnod1H3j4fImgA2oVNClW9W2RXrg+d0qGoFtAbOFUXl/XhhARlhmiJYQMOizaTKW6TFGyCjMkwks5rKQCBLIBKWv+PSmL5ZYI1MyMX/Vlg+nWp1rDNb1QE29ubZX1fbAhy+AYBp9AiUwRk2VzyLTovI+wDJyKSCi3jCCATaiHZlAxmA8BUZ6lW4YzZIafGFYhXvq6OaA0sBlaVpupwm84CBYMIDgJQqDoBUALFgJBiniZ94AVAq5Mh+HZJz+RJfvHcdWbfAoXORVCt21/pra/hyk0URrABdCCRhAKFF2EYDkpwAFQAVgwl8O5/hMpbeMoEYIM4RRGdNEE2A7StAoVVVDG5sqHORycwcZEIr16m50KH0ywRpTXoNxGZBBAhFPvDMtEOAZYAJPUk/FCWIMmgp+WRv/U+howc/bsKFofPXpqB6q3hcGVNTCChCJW9AiOQDkoKAID0qbb7uqkRAS7NOCJmOocI4ZVDhpx35cMtwCsAcZv6R0EUzWVTX8Ks55DRg1AY3dAvd4ErkUsMVZqRMwJWiBixYQOojjNmrSTOpIJ+BPCsljZxbwCRjAfJqa00iLpaivNAdNT9j5Yj+2MJAcUDUJkFK1IAVMDjD5IIiFIzbNpF1/TLCBe2UM4ZovVEhkCCLfUkm8Ae13QHNCXaniXrNbjW5lLwcaVBM09/b2ZQYlno8E65ZBxgAQAoCI0A2JsPTIS0xQrsxRF669qkvAF0rxiaP98bSh3hB4acisZK1aj0kQVDhMgsqCbSPMlRG5ZYBtA/AwdHCOepNW43aThKcnRs8LStM/Hjfqv5tEyekmjr+FPent1vB01erHTJA+tze5uWkDR5kYRNzsZmt/7F4BKDGZaACSwCoRWMEAK/0EhQl2MDDlENPjzeQiVs16fPLAVnQUC01+YH07lYW0ac8YOLBsCjCj3NttmTxtexZZzJKQftQeuFbpzs2PxPXhL498+4JX2WOvsAb5NbNvW/tD+IZ31vumn1OatQNjEiyQSHTr3157Sx2YInIkc0CT+5eCMaSD6EUTYeXFJgtxqUqM6WkavypiHd0VHt/A5wLPB6FisWkdrbojYQHxLQwhEzAuWZsFyeMhE8kEtg01Jx3co1rPPP7wwNdvXDwJcDeM6r92wctJsfVHrSH/0aiO7VAkTwbQuRmTumUKpc8IBiDSW0x5TQ46uPaZlzUPMp26W9VHeZwUuX15C3etqo70qiN425yKMaL4snVOfIgCyr0zUgWw4yzLpN6CliYYK9m+VYVPP74tfWXt1Uo92fapsyEmfO350snDYW/X1dGQ2k7HSMF7I3gbuQVawNbSkyEWPNWfWpAACCXv7EACDogbDYITYRAlD7OXJsZ7bXVpejiqZjnLTOlStQV3BohUdjCAlWhBBtgoBSyyeehYsm2TSl56Fmw3P2isu/tN9phqGLpt7hYQfQ/VmHd11ACCZrrNCPn6Q+CWGalIn3kAF6lT+tQCgMXCj2HyCV5iktbDetj0ht+odMWxj29nkDiIFiYAEUExCDguOwHGB8v2qnd17ABjmb693SSv/B/Hanhe8O8sPtCADedBFdUbckObB50xAZ+xMD6AIzotgGxBGzXAMiUBg7gUyBgndYgc+bivZRr9XnMkKZvU6yJxdp0LPmb4X4IwgOk2cFsh2oBCxwwyzowMmvSV5+AzwYPzCjuqUXxAUrczKtXV8+IbUPlesfoZeNECScPZcTYg8wXawJFPc6AFvNgCywi7NNJX1pz842HYQdz3yokks96UMoLAG8cAord1dCaknby4VFAO1UpffREaCuKwtUELajtL02xDaT31Rz0pxVq3djvJ51U+bwi59VEL6AzJEkCeku5cDhlD0IbakETRclIS4IwamaCEDR6iwpoQ1ecLNo9U48yJt2UMcmPUMykN8EIb3AGodMdWowf7NYELP01aUjMquU5j3feXmn7oHj9tlmfA20JTrntKBVa5vfUxn5VxnSNNr49qz7a0+DzJSRuImLaA3/rSVtLXGmk9ggoVhKa76ZuoiX29il5AYpFnrzYDWEfpMjjcgh5l9N0Nz/87Nms5/IiThFbaP6R792DXqFI123PqzzTxjoWE53BS58rmwfOSxOUJXNIkmhQDNG9weEcgTCFwHpAooEb4wLpzlslSDFQ5qoOhI5hithwBReRERD6AJTkNIOltLSAn4OiQX/Lo7zO6Pqq9Ak6L7MQKrXp0ucQT1C72PZCA25dLdckrm5AWnqAAYALJW42w4Cl1SyEkTZsAEuVDJ8Dj7AL7Gb2d1NI7UCrBUzsaw9D2fhJMBRcjJhqAegAkM4mT4zBKmSSgCa4Oa93s2g5Nt+eBNni/WEh9/1R2O5Aw/3+uPQr3dFeqhF9hW4hYlXi7bY53eC5C5UATo90O+Taoh0UHvfxyzDyXA7a5WnTLM2f/dLOjxVN3L6ijZgf3dhfaDGBBhpwvycqDTLLC5cHH1GvKqw0DM7xlkbgbS5zk89QlD4IrUwvzVi3pDormDl1IDlMJAdPJIViuewtaynhHKIAJmnXIu5gxxG57kBC+6ce18K5ndhfuyVNBa4LO6iWKkZKUPAC0GSBaAKT8LwxAHRsh0/ZwR4ex00DNqO4cjX34hmWFOpxSCfsWsMtUQqW050qvkF6kYlxutCVMJlCKVspaQFuGiAeIdsIg0RAuE6v+QgqBD4f3Bm/v/Gu1eBkr2kHAQ0WeFrCAZVWZKztjAJvmGEDQtg7l4t4iVxtCmVvnGXBhANr4hZLvl6/hMFMJaRruUrhN0riQHAMMyXYAppQJ2C0JSp/ODqUnosGVAegBsHgk+UZ9Z+GqpxY/1fnZCS0FPLaT51QaDVrJZQxAZQcDkCdwSt9qRTYNuKVbdTg1lDiHI/hcgPRxefaZ6sV3n50rnTT5Ozv6f5o2GjdByoN+CVa7QO0BUNzMjgEm6PGAOTV+IgMfA0sxStfAwF20duF/3rRh8TJyalywlF6yoaiPMY/qQnmhXWdsB+iZNSdYAUfk0gN1fPMB76mwaa3yG9jN5C4gY4CTPPvAEOKz1/PYET81vOxP94yjYoKC3191yQk4339OB+YcLLBjcFtb4E9R7PzoYAXczgMs5jC8fFsD3/5fzUBy/7oL/7s+wdDtIoEiuRtfuEEXKt/El4is0o5uJWqLJJ2flczBXXzhtXXK51dcuaCkxR8bVlSFfXBpaaLWj0f97Z9Xy5ZMKIk2VbnEvFWXdHep6BhcMZyA+Y+Bz3MYqrvBBN59YWAANmaXp7wNcWKe1C+/+dq6P1/nQORGGp8co/L6Z45TXnktHIHusULLAIIRjUbWMgADiUQhZfxWrvj6s8rHpy0Bz4YTgefccrHRumN0T+91avUSLtLfaqCO2rB0wavwjJbL/TqBScjYgDwNIYFbw4hKApRCDsGIPMvywGWM3ANLRPvFa6bNOuLOw879VjVX81tJjoGXeyDzPRNFvPYaA+kWGRjA83GbAcIfgOW1NNxG9LDa0GbcRHjQhicsv3h1vXvGg9Mv+M7RE7V6r8py4DFl1+AqlYSPO+m3pZxnAFiDRQCogt4as2LFbgNTopoMgMYHhfOTUvfqnkXf+5y66vu4NX3vA0S3V7hx/ULsF4+iFAbFStqtc2v12Z73fdkSgCUP+t40xd5NONTw5pf8zKm/aELGKKbzmkF3GL41fnq9Mo3ib9dH+lccRFugZ1xw68I0DRbhV6EPjKz4mydJeT6MB8/aG9b/SBW7P4vPmu22ZIBjAihGOfZTwQk7Wxsypc3rUY0C8e+nCJ6jky/CBO5V6ZOwO/fBM3+s9bOp/ZaOQ+TDjPNv+xCurs4AMZej/HQdlItJY8+tIytuuTHfjumJwX/5l3NUefoT+Fw1h79tcWFiBmAIqHFp83PY7rjX078HE5zh25fkOXC7HuOQCTSiadSHvXq9Z/RTaLEGZ/NtqTYDpVKxNjA0jMmmmZmNgUIL39JxnJiBXkcqL1mgU+80nDRPhFV9v4wL+5LGjW260Thj6H+/vsXhcO+JwbP2uvWX4EPDTwAioJEiGCd5vkmzfBoG//DzFVXY+YYp7OR5fi/Vb4PDmExL3k2flTn7wWKC55iiVlQLmBN8M8eOvgsXKzg9yUmHNgZnZ9ON9oeAgKoIhq2FeaBXpsKBI2r+ydDKv30QVePC5ODZ9Pr131DF6ldhBDs6Og1oMwCE6rCuKpvX4/iMiWn9RfJueIJAmCp4tKNJ7QxgiJTlxuTNE8/wAOxKpY8wGFfnrdFbR1bePE7d3bhctZOHRvffqbBxvwrwo5ZcoOHLGz9Oborww2YcTjFZkLn2v3FSmMblgLG5U0i0oIWhe03Ao3UaNR4YiV9fsldVR3bf4P/xWJwg8IOFVv0R/Ly5o6NjgC0k33GJPPtInRYrlkjhvlXbjo7vdoa/JYjqy70w/Au1+p/hdk4e9g2e/W5dMAS1v1y1GhMygF9DJFAw+OQcHna0VViRkiy8g68JdsbxT9gb/MHS8qQ2fNng6iWD4xt0luwfPNvfvmC38oYuxRL4CXwAFHSsMFkCLOJNbzztUBXN/mAmfa7JbELRhCx9sF+yxeKzelS/3wzu/OPRJ/5hSneGsExTDL/8UVOddOFDSpfxiwX/FGxpODRnUs+GcLtBWp2B1dLEMRef59yWxzb59KTTWm51stc2Hm8EUU6nin/XkjSXDr26/SutF76Ly+KphYnm2H/PG9Ytxq+Kvolt7SjZCTKpul1ANAOGD16fKgz0IgsCuYdPFNq2IaskQ1HWAdSNn2c2GYlTooqbW5Kw/tXR5V97YKLh91U2CUX76oK6J+/eoD5+6c9wTTQTwObBGOJCHNY3C3aXw1bTMwuXRPjiXsc1F22Dk7x7uw4d7/1JHqB5N8AfBYet+8Jm47P1lV8b57p2DDlJ5p1JPj/Ytc+ejSVwPZhwtirgD17oEUJCTgvwe1Tl1wZMEQ6QX8/+WJISm2zmySSPccTxSSJcysaPwe9ZWlt+04o8KQeanoyEAxtnyapA1aadDdW+Cqp4DjSBNy2QNs7vsHhkgIazFQz1mWAPPrs3YQsoYJkdS6JNBRPWSLbVntfhZEgSj2Jpr9BJ8wfDjeZBOQC1pz0wtPtofc2641WpuAim/zxICvdwxR75KZplA6698HPR+qAKhncpD5qgQ3yYoFdISsSlpSfHQEcqHYFD8xz+EvNR8OQ/Rh/6ykapOkiPgw/eEUZtGO46WhWDEz1VPAXSnwtUR2DCWfjpSw+OxBX8lSQ+xDTxZanV8EJsDUnUDwm/7Zl0IzyVp9Jma31rx/u3qNVnvitXXu8eeMeE/PuLv56mKpVp+MBQhctcKvhFHRWCVIX4q4Ce7pp6X2lIfeGQKf18JT/sO03/P9Qw0yLSjm8xAAAAAElFTkSuQmCC);
        }
    </style>
</body>
</html>

