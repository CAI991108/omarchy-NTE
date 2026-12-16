<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Clash 控制面板</title>
  <desc>一扇正视的窗口，标题栏在主色上，窗内三条滑杆，滑块落在高亮色上：控制面板。</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- 窗口；硬投影，同 Hype 的幻灯片。 -->
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
    <rect x="76" y="92" width="360" height="328" rx="22" fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"/>
    <!-- 标题栏，与 Omarchy 的窗口一致。 -->
    <path d="M77.5 114Q77.5 93.5 98 93.5H414Q434.5 93.5 434.5 114V162H77.5Z" fill="{{ icon_shadow }}" transform="translate(0 6)"/>
    <path d="M77.5 114Q77.5 93.5 98 93.5H414Q434.5 93.5 434.5 114V162H77.5Z" fill="url(#main)"/>
    <circle cx="362" cy="128" r="11" fill="{{ icon_body }}" opacity=".75"/>
    <circle cx="398" cy="128" r="11" fill="{{ icon_mark }}"/>
    <!-- 三条滑杆：轨道、已填段、滑块。 -->
    <g fill="{{ icon_edge }}">
      <rect x="112" y="204" width="288" height="18" rx="9"/>
      <rect x="112" y="276" width="288" height="18" rx="9"/>
      <rect x="112" y="348" width="288" height="18" rx="9"/>
    </g>
    <g fill="url(#main)">
      <rect x="112" y="204" width="204" height="18" rx="9"/>
      <rect x="112" y="276" width="126" height="18" rx="9"/>
      <rect x="112" y="348" width="240" height="18" rx="9"/>
    </g>
    <g fill="{{ icon_shadow }}" transform="translate(0 6)">
      <circle cx="316" cy="213" r="26"/>
      <circle cx="238" cy="285" r="26"/>
      <circle cx="352" cy="357" r="26"/>
    </g>
    <g fill="{{ icon_mark }}">
      <circle cx="316" cy="213" r="26"/>
      <circle cx="238" cy="285" r="26"/>
      <circle cx="352" cy="357" r="26"/>
    </g>
  </g>
</svg>
