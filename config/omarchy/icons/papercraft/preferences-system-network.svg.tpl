<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>高级网络配置</title>
  <desc>一个齿轮，中心是网络节点：一个中心连着三个外围节点，表示网络连接设置。</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- 齿轮；硬投影，同 Hype 的幻灯片。 -->
    <path d="M230.81 126.43 A132.00 132.00 0 0 1 229.68 126.65 L236.76 87.09 L275.24 87.09 L282.32 126.65 A132.00 132.00 0 0 1 328.86 145.93 L361.83 122.96 L389.04 150.17 L366.07 183.14 A132.00 132.00 0 0 1 385.35 229.68 L424.91 236.76 L424.91 275.24 L385.35 282.32 A132.00 132.00 0 0 1 366.07 328.86 L389.04 361.83 L361.83 389.04 L328.86 366.07 A132.00 132.00 0 0 1 282.32 385.35 L275.24 424.91 L236.76 424.91 L229.68 385.35 A132.00 132.00 0 0 1 183.14 366.07 L150.17 389.04 L122.96 361.83 L145.93 328.86 A132.00 132.00 0 0 1 126.65 282.32 L87.09 275.24 L87.09 236.76 L126.65 229.68 A132.00 132.00 0 0 1 145.93 183.14 L122.96 150.17 L150.17 122.96 L183.14 145.93 Z" fill="{{ icon_shadow }}" stroke="{{ icon_shadow }}" stroke-width="16" stroke-linejoin="round" transform="translate(0 8)"/>
    <path d="M230.81 126.43 A132.00 132.00 0 0 1 229.68 126.65 L236.76 87.09 L275.24 87.09 L282.32 126.65 A132.00 132.00 0 0 1 328.86 145.93 L361.83 122.96 L389.04 150.17 L366.07 183.14 A132.00 132.00 0 0 1 385.35 229.68 L424.91 236.76 L424.91 275.24 L385.35 282.32 A132.00 132.00 0 0 1 366.07 328.86 L389.04 361.83 L361.83 389.04 L328.86 366.07 A132.00 132.00 0 0 1 282.32 385.35 L275.24 424.91 L236.76 424.91 L229.68 385.35 A132.00 132.00 0 0 1 183.14 366.07 L150.17 389.04 L122.96 361.83 L145.93 328.86 A132.00 132.00 0 0 1 126.65 282.32 L87.09 275.24 L87.09 236.76 L126.65 229.68 A132.00 132.00 0 0 1 145.93 183.14 L122.96 150.17 L150.17 122.96 L183.14 145.93 Z" fill="url(#main)" stroke="url(#main)" stroke-width="16" stroke-linejoin="round"/>
    <!-- 中心圆盘。 -->
    <circle cx="256" cy="256" r="86" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="4"/>
    <!-- 一个中心节点连着三个外围节点。 -->
    <g>
      <path d="M256 256L256.00 200.00" fill="none" stroke="{{ icon_mark }}" stroke-width="12" stroke-linecap="round"/>
      <path d="M256 256L304.50 284.00" fill="none" stroke="{{ icon_mark }}" stroke-width="12" stroke-linecap="round"/>
      <path d="M256 256L207.50 284.00" fill="none" stroke="{{ icon_mark }}" stroke-width="12" stroke-linecap="round"/>
    </g>
    <g>
      <circle cx="256.00" cy="200.00" r="15" fill="{{ icon_mark }}"/>
      <circle cx="304.50" cy="284.00" r="15" fill="{{ icon_mark }}"/>
      <circle cx="207.50" cy="284.00" r="15" fill="{{ icon_mark }}"/>
    </g>
    <circle cx="256" cy="256" r="18" fill="{{ icon_paper }}"/>
  </g>
</svg>