<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Clash 全局代理</title>
  <desc>地球仪上横着一枚开关，滑块在右侧、落在高亮色上：全局代理，开着。</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <clipPath id="globe">
      <circle cx="256" cy="256" r="168"/>
    </clipPath>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- 地球；硬投影，同 Hype 的幻灯片。 -->
    <circle cx="256" cy="256" r="168" fill="{{ icon_shadow }}" transform="translate(0 10)"/>
    <circle cx="256" cy="256" r="168" fill="url(#main)"/>
    <g clip-path="url(#globe)" fill="none" stroke="{{ icon_shadow }}" stroke-width="10" opacity=".22">
      <ellipse cx="256" cy="256" rx="72" ry="168"/>
      <path d="M256 88V424M100 176H412M100 336H412"/>
    </g>
    <!-- 开关：轨道压在地球上，滑块已拨到右边。 -->
    <rect x="140" y="212" width="232" height="88" rx="44" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="140" y="212" width="232" height="88" rx="44" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <rect x="178" y="248" width="48" height="16" rx="8" fill="{{ icon_paper }}" opacity=".45"/>
    <circle cx="324" cy="256" r="32" fill="{{ icon_shadow }}" transform="translate(0 6)"/>
    <circle cx="324" cy="256" r="32" fill="{{ icon_mark }}"/>
  </g>
</svg>
