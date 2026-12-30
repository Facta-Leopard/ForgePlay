/* Home page: the ForgePlay 3.0.0 app on a drawn Mac screen. It looks and moves like the app, but starts nothing. */
(() => {
  'use strict';
  const mac = document.getElementById('mac');
  if (!mac) return;
  const LOCALES = ['ko', 'en', 'de', 'es', 'fr', 'ja', 'zh-Hans', 'zh-Hant'];
  // The app's own words, in the order of LOCALES. One entry = the same in every language.
  const TEXT = {
    mac: ["Mac"],
    vr: ["VR"],
    vm: ["VM"],
    console: ["콘솔", "Console", "Konsole", "Consola", "Console", "コンソール", "控制台", "主控台"],
    catalog: ["호환 DB", "Compatibility DB", "Kompatibilitäts-DB", "BD de compatibilidad", "Base de compatibilité", "互換性DB", "兼容性数据库", "相容性資料庫"],
    lupain: ["루팡", "Lupain", "Lupain", "Lupain", "Lupain", "Lupain", "Lupain", "Lupain"],
    like: ["좋아요", "Like", "Gefällt mir", "Me gusta", "J’aime", "応援する", "点赞", "按讚"],
    sponsor: ["후원하기", "Sponsor", "Unterstützen", "Patrocinar", "Soutenir", "支援する", "赞助", "贊助"],
    apps: ["다른 앱", "Other apps", "Andere Apps", "Otras apps", "Autres apps", "その他のアプリ", "其他应用", "其他 App"],
    why: ["만든 이유", "Why I Built It", "Warum ForgePlay entstand", "Por qué lo creé", "Pourquoi je l’ai créé", "つくった理由", "创作缘由", "創作緣由"],
    license: ["라이센스", "Licenses", "Lizenzen", "Licencias", "Licences", "ライセンス", "许可证", "授權條款"],
    talk: ["포플과 대화", "Talk to Fopl", "Mit Fopl sprechen", "Hablar con Fopl", "Parler avec Fopl", "Foplと話す", "与 Fopl 聊天", "與 Fopl 聊天"],
    profiles: ["호환성 실행", "Compatibility Launch", "Kompatibilitätsstart", "Inicio de compatibilidad", "Lancement de compatibilité", "互換性起動", "兼容性启动", "相容性啟動"],
    setup: ["설치·실행 준비", "Setup and launch preparation", "Installation und Start vorbereiten", "Preparación e inicio", "Préparation de l’installation et du lancement", "インストール・起動の準備", "安装与启动准备", "安裝與啟動準備"],
    dashboard: ["대시보드", "Dashboard", "Übersicht", "Panel", "Tableau de bord", "ダッシュボード", "仪表盘", "儀表板"],
    run: ["실행", "Launch", "Starten", "Iniciar", "Lancer", "起動", "启动", "啟動"],
    viewSettings: ["설정 보기", "Options", "Optionen", "Opciones", "Options", "設定を表示", "查看设置", "查看設定"],
    save: ["설정 저장", "Save Settings", "Einstellungen speichern", "Guardar ajustes", "Enregistrer les réglages", "設定を保存", "保存设置", "儲存設定"],
    stopWine: ["Wine 강제 종료", "Force Quit Wine", "Wine sofort beenden", "Forzar cierre de Wine", "Forcer l’arrêt de Wine", "Wineを強制終了", "强制结束 Wine", "強制結束 Wine"],
    collapse: ["접기", "Collapse", "Einklappen", "Contraer", "Replier", "折りたたむ", "收起", "收合"],
    expand: ["펼치기", "Expand", "Ausklappen", "Expandir", "Déployer", "展開する", "展开", "展開"],
    collapseAll: ["완전히 접기", "Collapse to the notch", "In die Notch einklappen", "Contraer en la muesca", "Replier dans l’encoche", "ノッチに折りたたむ", "收起到刘海", "收合到瀏海"],
    board: ["FLEO 게시판", "FLEO Board", "FLEO-Board", "Tablón de FLEO", "Forum FLEO", "FLEO掲示板", "FLEO 留言板", "FLEO 留言板"],
    boardLine: ["문의할 점을 자유롭게 남겨주세요.", "Leave your questions here.", "Schreib deine Fragen hier.", "Deja aquí tus preguntas.", "Laissez vos questions ici.", "ご質問をお気軽にどうぞ。", "欢迎在此留言提问。", "歡迎在此留言提問。"],
    bNo: ["번호", "No.", "Nr.", "N.º", "N°", "番号", "编号", "編號"],
    bTitle: ["제목", "Title", "Titel", "Título", "Titre", "件名", "标题", "標題"],
    bBy: ["글쓴이", "Author", "Autor", "Autor", "Auteur", "投稿者", "作者", "作者"],
    bDate: ["날짜", "Date", "Datum", "Fecha", "Date", "日付", "日期", "日期"],
    bNotice: ["공지", "Notice", "Info", "Aviso", "Avis", "告知", "公告", "公告"],
    notices: ["공지사항", "Announcements", "Ankündigungen", "Anuncios", "Annonces", "お知らせ", "公告", "公告"],
    tabLaunch: ["실행 및 그래픽", "Launch & Graphics", "Start & Grafik", "Inicio y gráficos", "Lancement et graphismes", "起動とグラフィックス", "启动与图形", "啟動與圖形"],
    tabStorage: ["저장공간", "Storage", "Speicher", "Almacenamiento", "Stockage", "ストレージ", "存储", "儲存空間"],
    retina: ["고해상도 Retina", "High-resolution Retina", "Retina-Hochauflösung", "Retina de alta resolución", "Retina haute résolution", "高解像度 Retina", "高分辨率 Retina", "高解析度 Retina"],
    on: ["켬", "On", "Ein", "Sí", "Activé", "オン", "开", "開"],
    off: ["끔", "Off", "Aus", "Desactivado", "Désactivé", "オフ", "关闭", "關閉"],
    guide: ["사용법", "Guide", "Anleitung", "Guía", "Comment utiliser", "使い方", "使用指南", "使用指南"],
    backend: ["그래픽 백엔드", "Graphics backend", "Grafik-Backend", "Backend gráfico", "Backend graphique", "グラフィックスバックエンド", "图形后端", "圖形後端"],
    foplaApi: ["DirectX 9, 10, 11, 12, OpenGL, 64/32비트", "DirectX 9, 10, 11, 12, OpenGL, 64/32-bit", "DirectX 9, 10, 11, 12, OpenGL, 64/32 Bit", "DirectX 9, 10, 11, 12, OpenGL, 64/32 bits", "DirectX 9, 10, 11, 12, OpenGL, 64/32 bits", "DirectX 9, 10, 11, 12, OpenGL, 64/32ビット", "DirectX 9, 10, 11, 12, OpenGL, 64/32 位", "DirectX 9, 10, 11, 12, OpenGL, 64/32 位元"],
    d3dmetalApi: ["DirectX 11/12 · 64비트", "DirectX 11/12 · 64-bit", "DirectX 11/12 · 64 Bit", "DirectX 11/12 · 64 bits", "DirectX 11/12 · 64 bits", "DirectX 11/12 · 64ビット", "DirectX 11/12 · 64 位", "DirectX 11/12 · 64 位元"],
    wined3dApi: ["Direct3D 9 · 32-bit · OpenGL"],
    network: ["네트워크", "Network", "Netzwerk", "Red", "Réseau", "ネットワーク", "网络", "網路"],
    audio: ["오디오 입력", "Audio Input", "Audioeingabe", "Entrada de audio", "Entrée audio", "オーディオ入力", "音频输入", "音訊輸入"],
    memory: ["게임 비디오 메모리", "Game Video Memory", "Spiel-Videospeicher", "Memoria de vídeo del juego", "Mémoire vidéo du jeu", "ゲームビデオメモリ", "游戏显存", "遊戲顯示記憶體"],
    standard: ["표준", "Standard", "Standard", "Estándar", "Standard", "標準", "标准", "標準"],
    auto: ["자동", "Automatic", "Automatisch", "Automático", "Automatique", "自動", "自动", "自動"],
    keyboard: ["키보드 입력", "Keyboard Input", "Tastatureingabe", "Entrada de teclado", "Entrée clavier", "キーボード入力", "键盘输入", "鍵盤輸入"],
    systemDefault: ["시스템 기본값", "System Default", "Systemstandard", "Valor predeterminado del sistema", "Réglage système par défaut", "システムデフォルト", "系统默认", "系統預設"],
    keymap: ["키 매핑", "Key mapping", "Tastenbelegung", "Asignación de teclas", "Affectation des touches", "キー割り当て", "按键映射", "按鍵對應"],
    controller: ["컨트롤러", "Controller", "Controller", "Mando", "Manette", "コントローラー", "控制器", "控制器"],
    checkPad: ["점검", "Check", "Prüfen", "Comprobar", "Vérifier", "確認", "检查", "檢查"],
    saved: ["다음 실행 초안 · 저장됨", "Next-Launch Draft · Saved", "Entwurf für nächsten Start · Gespeichert", "Borrador del próximo inicio · Guardado", "Brouillon du prochain lancement · Enregistré", "次回起動の下書き・保存済み", "下次启动草稿 · 已保存", "下次啟動草稿 · 已儲存"],
    unsaved: ["저장하지 않은 변경 있음", "Unsaved changes", "Nicht gespeicherte Änderungen", "Cambios sin guardar", "Modifications non enregistrées", "未保存の変更あり", "有未保存的更改", "有未儲存的變更"],
    ready: ["실행 준비됨", "Ready to run", "Startbereit", "Listo para ejecutar", "Prêt à lancer", "実行準備完了", "可以运行", "準備好執行"],
    mFile: ["파일", "File", "Ablage", "Archivo", "Fichier", "ファイル", "文件", "檔案"],
    mEdit: ["편집", "Edit", "Bearbeiten", "Edición", "Édition", "編集", "编辑", "編輯"],
    mView: ["보기", "View", "Darstellung", "Visualización", "Présentation", "表示", "显示", "顯示方式"],
    mWindow: ["윈도우", "Window", "Fenster", "Ventana", "Fenêtre", "ウインドウ", "窗口", "視窗"],
    mHelp: ["도움말", "Help", "Hilfe", "Ayuda", "Aide", "ヘルプ", "帮助", "輔助說明"],
    advanced: ["고급 정보", "Advanced Information", "Erweitert", "Avanzado", "Avancé", "詳細情報", "高级信息", "進階資訊"],
    retinaOff: ["꺼짐", "Off", "Aus", "Desactivado", "Désactivé", "オフ", "关闭", "關閉"],
    retinaOn: ["켜짐", "On", "Ein", "Activado", "Activé", "オン", "开启", "開啟"],
    check: ["Frame Check"],
    fg: ["Frame Generation", "Frame Generation", "Frame-Generierung", "Generación de fotogramas", "Génération d’images", "フレーム生成", "帧生成", "畫格生成"],
    coordinator: ["AI Coordinator"],
    noCoordinator: ["선택한 그래픽 백엔드에서는 AI Coordinator를 사용할 수 없습니다.", "AI Coordinator is not available with the selected graphics backend.", "AI Coordinator ist mit dem ausgewählten Grafik-Backend nicht verfügbar.", "AI Coordinator no está disponible con el backend gráfico seleccionado.", "AI Coordinator n’est pas disponible avec le backend graphique sélectionné.", "選択したグラフィックバックエンドではAI Coordinatorを利用できません。", "所选图形后端不支持 AI Coordinator。", "所選圖形後端不支援 AI Coordinator。"],
    gameList: ["사용 제한 게임 목록", "Restricted games", "Eingeschränkte Spiele", "Juegos restringidos", "Jeux avec restriction", "使用制限ゲーム", "受限游戏列表", "受限遊戲清單"],
    details: ["세부 설정", "Details", "Weitere Einstellungen", "Ajustes detallados", "Réglages détaillés", "詳細設定", "详细设置", "詳細設定"],
    neural: ["DLSS5 Emulation (Beta)", "DLSS5 Emulation (Beta)", "DLSS5-Emulation (Beta)", "Emulación DLSS5 (Beta)", "Émulation DLSS5 (bêta)", "DLSS5 エミュレーション（ベータ）", "DLSS5 模拟（测试版）", "DLSS5 模擬（測試版）"],
    noNeural: ["선택한 그래픽 백엔드에서는 DLSS5 Emulation을 사용할 수 없습니다.", "DLSS5 Emulation is not available with the selected graphics backend.", "DLSS5-Emulation ist mit dem ausgewählten Grafik-Backend nicht verfügbar.", "La emulación DLSS5 no está disponible con el backend gráfico seleccionado.", "L’émulation DLSS5 n’est pas disponible avec le backend graphique sélectionné.", "選択したグラフィックバックエンドではDLSS5エミュレーションを利用できません。", "所选图形后端不支持 DLSS5 模拟。", "所選圖形後端不支援 DLSS5 模擬。"],
    game: ["Game Mode"],
    stMac: ["Mac 상태", "Mac Status", "Mac-Status", "Estado de Mac", "Statut Mac", "Macのステータス", "Mac 状态", "Mac 狀態"],
    stPrefix: ["Steam 프리픽스", "Steam Prefix", "Steam-Präfix", "prefijo de Steam", "préfixe Steam", "Steam プレフィックス", "Steam 前缀", "Steam 前綴"],
    stSteam: ["Windows용 Steam", "Windows Steam", "Steam für Windows", "Steam para Windows", "Steam pour Windows", "Windows 版 Steam", "Windows 版 Steam", "Windows 版 Steam"],
    storageText: ["외장 드라이브/폴더 연결은 게임 파일을 복사하지 않습니다. ForgePlay가 선택 위치에서 실제 steamapps 폴더를 찾아 전용 Windows 하위 경로로 연결합니다.", "Connect External Drive/Folder does not copy game files. ForgePlay finds the actual steamapps folder in the selection and maps it through a dedicated Windows subpath.", "„Externes Laufwerk/Ordner verbinden“ kopiert keine Spieldateien. ForgePlay findet den tatsächlichen steamapps-Ordner in der Auswahl und bindet ihn über einen eigenen Windows-Unterpfad ein.", "Conectar unidad/carpeta externa no copia archivos de juegos. ForgePlay localiza la carpeta steamapps real en la selección y la asigna mediante una subruta exclusiva de Windows.", "Connecter un disque/dossier externe ne copie pas les fichiers de jeu. ForgePlay trouve le véritable dossier steamapps dans la sélection et l’associe au moyen d’un sous-chemin Windows dédié.", "外部ドライブ／フォルダの接続ではゲームファイルをコピーしません。ForgePlayが選択した場所から実際のsteamappsフォルダを見つけ、専用のWindowsサブパスへ接続します。", "“连接外部驱动器/文件夹”不会复制游戏文件。ForgePlay 会在所选位置找到实际的 steamapps 文件夹，并通过专用的 Windows 子路径进行映射。", "「連接外部磁碟／資料夾」不會複製遊戲檔案。ForgePlay 會在所選位置找到實際的 steamapps 資料夾，並連接至專用的 Windows 子路徑。"]
  };
  const site = () => window.ForgePlaySite;
  const lang = () => (site() && site().getLocale && site().getLocale()) || document.documentElement.lang || 'en';
  const T = (key) => { const v = TEXT[key] || [key]; return v.length === 1 ? v[0] : v[Math.max(0, LOCALES.indexOf(lang()))]; };
  const M = (key, fallback) => (site() && site().message(key)) || fallback || '';
  const esc = (s) => String(s).replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
  const withLang = (href) => {
    if (/^(https?:|#)/.test(href)) return href;
    const [p, h] = href.split('#');
    return p + '?lang=' + encodeURIComponent(lang()) + (h ? '#' + h : '');
  };
  const GUIDE = 'site-assets/guide.html#app';

  // [id, text, link]
  const TILES = [['mac', 'mac'], ['vr', 'vr', 'site-assets/guide.html#app-vr'], ['vm', 'vm'], ['console', 'console'],
    ['catalog', 'catalog', 'compatibility.html'], ['lupain', 'lupain', GUIDE], ['like', 'like', 'https://github.com/Facta-Leopard/ForgePlay'], ['sponsor', 'sponsor', 'https://github.com/sponsors/facta-leopard'],
    ['apps', 'apps', '#apps'], ['why', 'why', 'why.html'], ['license', 'license', 'license.html'], ['talk', 'talk', GUIDE]];
  // [id, text, has launch settings]
  const VIEWS = [['steam', 'Steam', true], ['battlenet', 'Battle.net', true], ['epic', 'Epic Games', true], ['stove', 'STOVE', true], ['exe', '.EXE', true],
    ['profiles', 'profiles', false], ['setup', 'setup', false], ['dashboard', 'dashboard', false], ['advanced', 'advanced', false]];
  const BACKENDS = [['Fopla', 'foplaApi'], ['D3DMetal - NVIDIA', 'd3dmetalApi'], ['WineD3D', 'wined3dApi']];

  const s = { surface: 'home', view: 'steam', tab: 'launch', open: false, fold: false, paused: false, key: false, message: '',
    backend: 0, check: true, fg: false, coordinator: false, neural: false, game: true, retina: false, network: 0, audio: 0, memory: 0, saved: false };
  let notices = [], names = [], timer = 0;

  const svg = (d, n = 14, w = 1.7) => '<svg width="' + n + '" height="' + n + '" viewBox="0 0 14 14" aria-hidden="true"><path d="' + d + '" fill="none" stroke="currentColor" stroke-width="' + w + '" stroke-linecap="round" stroke-linejoin="round"/></svg>';
  const DOWN = 'M3 5.2l4 4 4-4', UP = 'M3 8.8l4-4 4 4', PICK = 'M4.4 5.4L7 2.8l2.6 2.6M4.4 8.6L7 11.2l2.6-2.6';
  const link = (cls, text, href) => '<a class="' + cls + '" href="' + esc(withLang(href)) + '"' + (/^https?:/.test(href) ? ' target="_blank" rel="noopener noreferrer"' : '') + '><span>' + esc(text) + '</span></a>';
  // The app explains each item behind this button; here it leads to the guide.
  const info = () => '<a class="k disc info" href="' + esc(withLang(GUIDE)) + '" tabindex="-1" aria-hidden="true">i</a>';
  const button = (cls, act, text, more = '') => '<button type="button" class="' + cls + '" data-act="' + act + '"' + more + '>' + text + '</button>';
  const toggle = (key, label, off) => '<div class="a-line"' + (off ? ' data-off="true"' : '') + '><span id="d-' + key + '">' + esc(label) + '</span><span class="m-sp"></span><button type="button" class="sw" role="switch" data-sw="' + key + '" aria-labelledby="d-' + key + '" aria-checked="' + s[key] + '"' + (off ? ' disabled' : '') + '></button>' + info() + '</div>';
  const choice = (key, label, values) => '<div class="a-line"><span>' + esc(label) + '</span><span class="m-sp"></span><span class="a-sel"><select class="k" data-pick="' + key + '" aria-label="' + esc(label) + '">' + values.map((v, i) => '<option value="' + i + '"' + (s[key] === i ? ' selected' : '') + '>' + esc(v) + '</option>').join('') + '</select>' + svg(PICK, 12, 1.4) + '</span>' + info() + '</div>';

  const viewName = (v) => (v[2] ? v[1] : T(v[1]));
  const launchName = () => { const v = VIEWS.find((x) => x[0] === s.view); return M('glass.launchApp', 'Launch {name}').replace('{name}', s.view === 'exe' ? 'EXE' : v[1]); };

  const head = () => {
    const left = '<div class="a-left">' + button('k disc red', 'fold', '', ' aria-label="' + esc(T('collapseAll')) + '"') + button('k disc yel', 'fold', '', ' aria-label="' + esc(T('collapseAll')) + '" tabindex="-1"')
      + button('k disc', 'open', svg(s.open ? UP : DOWN), ' id="d-open" aria-expanded="' + s.open + '" aria-label="' + esc(T(s.open ? 'collapse' : 'expand')) + '"')
      + button('k mark', 'home', '<img class="logo-l" src="site-assets/glass/img/logo-light.webp" alt=""><img class="logo-d" src="site-assets/glass/img/logo-dark.webp" alt="">', ' aria-label="' + esc(M('glass.backToLauncher', 'Back to the launcher')) + '"') + '</div>';
    if (s.surface === 'home') {
      return left + '<div class="i-grid" id="i-grid">' + TILES.map((t, i) => {
        const cls = 'k' + (i < 4 ? ' fill' : '');
        return t[2] ? link(cls, T(t[1]), t[2]) : button(cls, 'tile-' + t[0], '<span>' + esc(T(t[1])) + '</span>');
      }).join('') + '</div>';
    }
    const v = VIEWS.find((x) => x[0] === s.view);
    return left + '<div class="a-right"><p class="a-title">ForgePlay Mac</p><nav class="i-nav" aria-label="' + esc(M('glass.macScreens', 'Mac app screens')) + '">'
      + VIEWS.map((x) => button('k', 'view-' + x[0], esc(viewName(x)), ' aria-pressed="' + (x[0] === s.view) + '"')).join('') + '</nav>'
      + '<div class="a-row"><div class="a-row-t"><strong>' + esc(v[2] ? launchName() : viewName(v)) + '</strong><p><span>' + esc(v[0] === 'profiles' ? M('glass.viewProfilesDesc', '') : T('ready')) + '</span></p></div>'
      + (v[2] ? button('k fill', 'launch', esc(T('run'))) : '') + button('k', 'open', esc(T('viewSettings')), ' aria-expanded="' + s.open + '"')
      + (v[2] ? button('k', 'save', esc(T('save')), s.saved ? ' disabled' : '') : '') + button('k', 'stop', esc(T('stopWine'))) + '</div></div>';
  };

  const homeSheet = () => '<div class="a-home">'
    + '<a class="a-bbs" href="#board"><span class="a-bbs-bar"><span>' + esc(T('board')) + '</span></span><span class="a-bbs-t"><span class="a-bbs-r"><span>' + ['bNo', 'bTitle', 'bBy', 'bDate'].map((k) => esc(T(k))).join('</span><span>') + '</span></span><span class="a-bbs-r"><i>' + esc(T('bNotice')) + '</i><b>' + esc(T('boardLine')) + '</b></span></span><span class="a-bbs-in">&gt;</span></a>'
    + '<div class="a-news"><h3>' + esc(T('notices')) + '</h3>' + notices.map((n) => '<a class="a-card" href="' + esc('updates.html?lang=' + encodeURIComponent(lang()) + '#update-' + n.id) + '"><time>' + esc(n.publishedAt) + '</time><strong>' + esc(n.titles[lang()] || n.titles.en) + '</strong></a>').join('') + '</div></div>';

  const track = () => '<div class="a-card a-track-card"><div class="a-track-h"><span id="d-backend">' + esc(T('backend')) + '</span>' + info() + '</div>'
    + '<div class="a-track" id="d-track">' + BACKENDS.map((b, i) => '<span class="a-stop" style="left:' + (22 + 0) + 'px;left:calc(22px + (100% - 44px) * ' + i + ' / 2)"></span>').join('') + '<span class="a-thumb"></span></div>'
    + '<div class="a-names" role="radiogroup" aria-labelledby="d-backend">' + BACKENDS.map((b, i) => '<button type="button" role="radio" data-backend="' + i + '" aria-checked="' + (s.backend === i) + '" tabindex="' + (s.backend === i ? 0 : -1) + '">' + esc(b[0]) + '<small>' + esc(T(b[1])) + '</small></button>').join('') + '</div></div>';

  const macSheet = () => {
    const v = VIEWS.find((x) => x[0] === s.view);
    if (s.view === 'profiles') return '<div class="a-card a-text"><p>' + esc(M('glass.viewProfilesDesc', '')) + '</p>' + link('k', T('guide'), GUIDE) + '</div>';
    if (!v[2]) return '<div class="a-ready">' + ['stMac', 'ForgePlay Runtime', 'stPrefix', 'stSteam'].map((k) => '<div class="a-card">' + esc(T(k)) + '<small>' + esc(T('ready')) + '</small></div>').join('') + '</div>';
    const tabs = '<div class="a-tabs">' + button('k', 'tab-launch', esc(T('tabLaunch')), ' aria-pressed="' + (s.tab === 'launch') + '"') + button('k', 'tab-storage', esc(T('tabStorage')), ' aria-pressed="' + (s.tab === 'storage') + '"')
      + '<span class="m-sp"></span><span class="a-retina"><span id="d-retina">' + esc(T('retina')) + '</span><button type="button" class="sw" role="switch" data-sw="retina" aria-labelledby="d-retina" aria-checked="' + s.retina + '"></button><small>' + esc(T(s.retina ? 'retinaOn' : 'retinaOff')) + '</small>' + info() + '</span>' + link('k', T('guide'), GUIDE) + '</div>';
    if (s.tab === 'storage') return tabs + '<div class="a-card a-text"><p>' + esc(T('storageText')) + '</p>' + link('k', T('guide'), GUIDE) + '</div>';
    // Fopla has no AI Coordinator and no DLSS5 Emulation, WineD3D has no AI Coordinator, and the two never run together.
    return tabs + track() + '<div class="a-set"><div class="a-col"><div class="a-card">' + toggle('check', T('check')) + toggle('fg', T('fg'))
      + toggle('coordinator', T('coordinator'), s.backend !== 1 || s.neural) + (s.backend !== 1 ? '<p class="a-note">' + esc(T('noCoordinator')) + '</p>' : '')
      + '<div class="a-more">' + link('k', T('gameList'), GUIDE) + '</div><a class="a-more a-fold" href="' + esc(withLang(GUIDE)) + '"><span>' + esc(T('details')) + '</span>' + svg(DOWN) + '</a>'
      + toggle('neural', T('neural'), s.backend === 0 || s.coordinator) + (s.backend === 0 ? '<p class="a-note">' + esc(T('noNeural')) + '</p>' : '') + '</div></div>'
      + '<div class="a-col"><div class="a-card">' + toggle('game', T('game')) + '</div><div class="a-card">'
      + choice('network', T('network'), [T('standard'), 'Ethernet', 'Wi-Fi']) + choice('audio', T('audio'), [T('off'), T('on')]) + choice('memory', T('memory'), [T('auto'), '2 GB', '4 GB', '8 GB', '12 GB', '16 GB']) + '</div>'
      + '<div class="a-card"><div class="a-line"><span>' + esc(T('keyboard')) + '</span><span class="m-sp"></span><small>' + esc(T('systemDefault')) + '</small>' + link('k', T('keymap'), GUIDE) + info() + '</div></div></div>'
      + '<div class="a-col"><div class="a-card"><div class="a-line"><span>' + esc(T('controller')) + '</span><span class="m-sp"></span>' + link('k', T('checkPad'), GUIDE) + info() + '</div></div>'
      + '<div class="a-card"><p class="a-saved">' + esc(T(s.saved ? 'saved' : 'unsaved')) + '</p>' + button('a-more a-fold a-link', 'view-advanced', '<span>' + esc(T('advanced')) + '</span>' + svg(DOWN)) + '</div></div></div>';
  };

  const $ = (sel) => mac.querySelector(sel);
  const placeThumb = () => { const t = $('.a-thumb'); if (t) t.style.left = 'calc(22px + (100% - 44px) * ' + s.backend / 2 + ')'; };
  // The app never shortens these buttons, so a long word gets smaller letters here.
  const fit = () => mac.querySelectorAll('.i-grid .k span').forEach((x) => { for (let n = 12; n >= 9.5 && x.scrollWidth > x.clientWidth; n -= .5) x.style.fontSize = n + 'px'; });
  let shown = '';
  const render = () => {
    const keep = document.activeElement && mac.contains(document.activeElement) ? document.activeElement : null;
    const same = keep && ['data-act', 'data-sw', 'data-pick', 'data-backend'].map((a) => (keep.hasAttribute(a) ? '[' + a + '="' + keep.getAttribute(a) + '"]' : '')).join('');
    const nav = $('.i-nav'), at = nav ? nav.scrollLeft : 0;
    $('.a-head').innerHTML = head();
    if ($('.i-nav')) $('.i-nav').scrollLeft = at;
    // Closing keeps the last page in the sheet, so that it slides away whole.
    const sheet = s.surface === 'home' ? homeSheet() : macSheet();
    if (sheet !== shown) { $('.a-body').innerHTML = sheet; shown = sheet; }
    placeThumb(); fit();
    mac.dataset.open = s.open; mac.dataset.fold = s.fold; mac.dataset.key = s.key;
    $('.island').dataset.paused = s.paused;
    $('[data-act="pause"]').innerHTML = svg(s.paused ? 'M5 3.4v7.2L10.6 7z' : 'M5 3.6v6.8M9 3.6v6.8', 14, 1.9);
    $('[data-act="pause"]').setAttribute('aria-pressed', s.paused);
    $('[data-act="fold"].a-dot').setAttribute('aria-label', T('collapseAll'));
    $('.a-open').setAttribute('aria-label', T('expand'));
    $('.a-key span').textContent = launchName();
    $('.i-sheet').hidden = !s.message; $('.i-sheet').setAttribute('aria-label', s.message); $('.i-sheet strong').textContent = s.message;
    if (same) { const el = Array.from(mac.querySelectorAll(same)).find((x) => x.className.split(' ')[1] === keep.className.split(' ')[1]) || $(same); if (el && el !== document.activeElement) el.focus({ preventScroll: true }); }
  };
  const ticker = () => {
    const line = M('glass.tickerThanks', '') + ' ' + (names.length ? names.join('\u2002·\u2002') : $('.a-led').dataset.names);
    $('.a-belt').innerHTML = '<span>' + esc(line) + '</span><span aria-hidden="true">' + esc(line) + '</span>';
  };
  // Enough room under the menu bar that the page does not jump when the app folds into the notch.
  const room = () => { if (!s.fold && !s.open) mac.style.setProperty('--stage', ($('.a-band').offsetHeight + $('.a-in').offsetHeight + 20 + 46) + 'px'); };
  const touched = () => { s.saved = false; };
  const setBackend = (i) => {
    if (i !== s.backend) touched();
    s.backend = i;
    if (i !== 1) s.coordinator = false;
    if (i === 0) s.neural = false;
    render();
  };

  mac.addEventListener('click', (e) => {
    const b = e.target.closest('button'); if (!b || b.disabled) return;
    if (b.dataset.sw) { s[b.dataset.sw] = !s[b.dataset.sw]; touched(); render(); return; }
    if (b.dataset.backend) { setBackend(Number(b.dataset.backend)); return; }
    const [act, id] = (b.dataset.act || '').split('-');
    clearTimeout(timer);
    if (act === 'open') s.open = !s.open;
    else if (act === 'fold') s.fold = true;
    else if (act === 'unfold') { s.fold = false; s.key = false; }
    else if (act === 'home') { s.surface = 'home'; }
    else if (act === 'pause') s.paused = !s.paused;
    else if (act === 'view') s.view = id;
    else if (act === 'tab') s.tab = id;
    else if (act === 'save') s.saved = true;
    else if (act === 'ok') s.message = '';
    else if (act === 'tile') { if (id === 'mac') s.surface = 'mac'; else s.message = T(id); }
    else if (act === 'launch') {
      // The app folds into the notch while a launcher starts, and Fopl's keyring comes out. Here it comes back by itself.
      s.fold = true; s.key = true;
      timer = setTimeout(() => { s.key = false; s.fold = false; render(); }, 4200);
    }
    render();
    if (act === 'fold') $('.a-open').focus({ preventScroll: true });
    if (act === 'unfold') $('#d-open').focus({ preventScroll: true });
    if (s.message) $('.i-sheet button').focus({ preventScroll: true });
    requestAnimationFrame(room);
  });
  mac.addEventListener('change', (e) => { const p = e.target.dataset.pick; if (p) { s[p] = Number(e.target.value); touched(); render(); } });
  mac.addEventListener('keydown', (e) => {
    if (e.key === 'Escape' && s.message) { s.message = ''; render(); return; }
    const step = { ArrowRight: 1, ArrowDown: 1, ArrowLeft: -1, ArrowUp: -1 }[e.key];
    if (step && e.target.dataset.backend) {
      e.preventDefault(); setBackend(Math.max(0, Math.min(2, s.backend + step)));
      $('[data-backend="' + s.backend + '"]').focus({ preventScroll: true });
    }
  });
  // The backend track: press a stop or drag the handle; it snaps to the nearest stop.
  mac.addEventListener('pointerdown', (e) => {
    const t = e.target.closest('.a-track'); if (!t || e.button !== 0) return;
    const box = t.getBoundingClientRect(), thumb = t.querySelector('.a-thumb');
    const at = (x) => Math.max(0, Math.min(1, (x - box.left - 22) / (box.width - 44)));
    let p = at(e.clientX), moved = false;
    const move = (ev) => {
      if (!moved && Math.abs(ev.clientX - e.clientX) < 4) return;
      moved = true; p = at(ev.clientX); t.classList.add('drag');
      const near = Math.round(p * 2) / 2, pull = Math.abs(near - p) < 0.07 ? near : p;
      thumb.style.left = 'calc(22px + (100% - 44px) * ' + pull + ')';
    };
    const end = (ev) => {
      removeEventListener('pointermove', move); removeEventListener('pointerup', end); removeEventListener('pointercancel', end);
      t.classList.remove('drag');
      if (ev.type === 'pointercancel') placeThumb(); else setBackend(Math.round(p * 2));
    };
    addEventListener('pointermove', move); addEventListener('pointerup', end); addEventListener('pointercancel', end);
  });

  const clock = () => {
    const now = new Date();
    const put = (sel, options, plain) => { try { $(sel).textContent = new Intl.DateTimeFormat(lang(), options).format(now); } catch { $(sel).textContent = plain; } };
    put('.m-date', { month: 'short', day: 'numeric', weekday: 'short' }, '');
    put('.m-clock', { hour: 'numeric', minute: '2-digit' }, now.toTimeString().slice(0, 5));
  };
  const menus = () => { $('.m-menus').innerHTML = ['mFile', 'mEdit', 'mView', 'mWindow', 'mHelp'].map((k) => '<span>' + esc(T(k)) + '</span>').join(''); };
  const all = () => { menus(); clock(); ticker(); render(); requestAnimationFrame(room); };
  all();
  setInterval(clock, 20000);
  if (window.ResizeObserver) new ResizeObserver(room).observe(mac);
  const json = (path) => fetch(new URL(path, document.baseURI)).then((r) => r.json());
  json('site-data/supporters.json').then((d) => { if (d.schemaVersion === 1 && Array.isArray(d.names) && d.names.length) { names = d.names; ticker(); } }).catch(() => { /* The names written in the page stay. */ });
  json('site-data/announcements.json').then((d) => { notices = d.announcements.slice().sort((a, b) => (a.publishedAt < b.publishedAt ? 1 : -1)).slice(0, 4); render(); }).catch(() => { /* The list stays empty. */ });
  document.addEventListener('forgeplay:localechange', () => { s.message = ''; all(); });
})();
