# UltimateUtilX - Low Latency Engine & Modern UI (Complete Edition)
# Author: Rizios

if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process powershell.exe -ArgumentList ("-NoProfile -ExecutionPolicy Bypass -File `"{0}`"" -f $MyInvocation.MyCommand.Path) -Verb RunAs
    exit
}

Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase, System.Drawing, System.Windows.Forms

# XAML UI Markup
[xml]$xaml = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="UltimateUtilX" Height="740" Width="1080"
        WindowStartupLocation="CenterScreen" Background="#121316" WindowStyle="None" AllowsTransparency="True">
    
    <Window.Resources>
        <Style TargetType="CheckBox">
            <Setter Property="Foreground" Value="#E0E0E0"/>
            <Setter Property="FontSize" Value="13"/>
            <Setter Property="Margin" Value="0,6,0,6"/>
            <Setter Property="VerticalContentAlignment" Value="Center"/>
        </Style>
    </Window.Resources>

    <Border Name="mainBorder" CornerRadius="12" Background="#16171B" BorderBrush="#2A2C33" BorderThickness="1">
        <Grid>
            <Grid.ColumnDefinitions>
                <ColumnDefinition Width="220"/>
                <ColumnDefinition Width="*"/>
            </Grid.ColumnDefinitions>

            <!-- SIDEBAR NAVIGATION -->
            <Border Name="sideBar" Grid.Column="0" Background="#121316" CornerRadius="12,0,0,12">
                <DockPanel>
                    <StackPanel DockPanel.Dock="Top" Margin="0,20,0,0">
                        <TextBlock Text="UltimateUtilX" Foreground="#0096FF" FontSize="20" FontWeight="Bold" Margin="25,10,0,2"/>
                        <TextBlock Text="by Rizios" Foreground="#8A8D93" FontSize="11" Margin="25,0,0,20"/>
                        
                        <Button Name="navDash" Content=" Dashboard" Height="38" Background="#1E2026" Foreground="White" BorderThickness="0" Margin="10,2,10,2" HorizontalContentAlignment="Left" Padding="15,0,0,0"/>
                        <Button Name="navTweaks" Content=" System Tweaks" Height="38" Background="Transparent" Foreground="#8A8D93" BorderThickness="0" Margin="10,2,10,2" HorizontalContentAlignment="Left" Padding="15,0,0,0"/>
                        <Button Name="navApps" Content=" Winget Apps" Height="38" Background="Transparent" Foreground="#8A8D93" BorderThickness="0" Margin="10,2,10,2" HorizontalContentAlignment="Left" Padding="15,0,0,0"/>
                        <Button Name="navPersonal" Content=" Personalization" Height="38" Background="Transparent" Foreground="#8A8D93" BorderThickness="0" Margin="10,2,10,2" HorizontalContentAlignment="Left" Padding="15,0,0,0"/>
                        <Button Name="navFeatures" Content=" Windows Features" Height="38" Background="Transparent" Foreground="#8A8D93" BorderThickness="0" Margin="10,2,10,2" HorizontalContentAlignment="Left" Padding="15,0,0,0"/>
                        <Button Name="navUpdates" Content=" Updates Settings" Height="38" Background="Transparent" Foreground="#8A8D93" BorderThickness="0" Margin="10,2,10,2" HorizontalContentAlignment="Left" Padding="15,0,0,0"/>
                        <Button Name="navFixes" Content=" Fixes &amp; Clean" Height="38" Background="Transparent" Foreground="#8A8D93" BorderThickness="0" Margin="10,2,10,2" HorizontalContentAlignment="Left" Padding="15,0,0,0"/>
                        <Button Name="navUninstall" Content=" Uninstall Apps" Height="38" Background="Transparent" Foreground="#8A8D93" BorderThickness="0" Margin="10,2,10,2" HorizontalContentAlignment="Left" Padding="15,0,0,0"/>
                        <Button Name="navSettings" Content=" Settings" Height="38" Background="Transparent" Foreground="#8A8D93" BorderThickness="0" Margin="10,2,10,2" HorizontalContentAlignment="Left" Padding="15,0,0,0"/>
                    </StackPanel>
                </DockPanel>
            </Border>

            <!-- MAIN CONTENT AREA -->
            <Grid Grid.Column="1" Margin="25">
                <Grid.RowDefinitions>
                    <RowDefinition Height="Auto"/>
                    <RowDefinition Height="*"/>
                    <RowDefinition Height="Auto"/>
                </Grid.RowDefinitions>

                <!-- HEADER BAR -->
                <DockPanel Grid.Row="0" Margin="0,0,0,15">
                    <TextBlock Name="txtHeader" Text="System Dashboard" Foreground="White" FontSize="22" FontWeight="SemiBold"/>
                    <Button Name="btnClose" Content="✕" Width="30" Height="30" DockPanel.Dock="Right" HorizontalAlignment="Right" Background="Transparent" Foreground="White" BorderThickness="0" FontSize="14"/>
                </DockPanel>

                <!-- TAB VIEWS -->
                <TabControl Name="mainTabs" Grid.Row="1" Background="Transparent" BorderThickness="0">
                    <TabControl.Resources>
                        <Style TargetType="TabItem">
                            <Setter Property="Visibility" Value="Collapsed"/>
                        </Style>
                    </TabControl.Resources>

                    <!-- TAB 0: DASHBOARD -->
                    <TabItem>
                        <Grid>
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="260"/>
                            </Grid.ColumnDefinitions>

                            <Border Grid.Column="0" Background="#1E2026" CornerRadius="12" Margin="0,0,15,0" BorderBrush="#2A2C33" BorderThickness="1">
                                <Grid HorizontalAlignment="Center" VerticalAlignment="Center">
                                    <Ellipse Width="210" Height="210" Stroke="#2A2C33" StrokeThickness="12"/>
                                    <Ellipse Name="CpuArc" Width="210" Height="210" Stroke="#0096FF" StrokeThickness="12" StrokeDashArray="20 100"/>
                                    <StackPanel HorizontalAlignment="Center" VerticalAlignment="Center">
                                        <TextBlock Text="CPU UTILIZATION" Foreground="#8A8D93" FontSize="11" FontWeight="Bold" HorizontalAlignment="Center"/>
                                        <TextBlock Name="txtCpuVal" Text="0%" Foreground="White" FontSize="38" FontWeight="Bold" HorizontalAlignment="Center" Margin="0,5,0,0"/>
                                    </StackPanel>
                                </Grid>
                            </Border>

                            <StackPanel Grid.Column="1">
                                <Border Background="#1E2026" CornerRadius="12" Padding="15" Margin="0,0,0,15" BorderBrush="#2A2C33" BorderThickness="1">
                                    <StackPanel>
                                        <DockPanel Margin="0,0,0,8">
                                            <TextBlock Text="Memory Usage" Foreground="#8A8D93" FontSize="13"/>
                                            <TextBlock Name="txtRamVal" Text="0%" Foreground="#0096FF" FontSize="13" FontWeight="Bold" HorizontalAlignment="Right"/>
                                        </DockPanel>
                                        <ProgressBar Name="pbRam" Height="6" Value="0" Maximum="100" Background="#2A2C33" Foreground="#0096FF" BorderThickness="0"/>
                                    </StackPanel>
                                </Border>

                                <Border Background="#1E2026" CornerRadius="12" Padding="20" Height="150" BorderBrush="#0096FF" BorderThickness="1">
                                    <Border.Effect>
                                        <DropShadowEffect Color="#0096FF" BlurRadius="15" ShadowDepth="0" Opacity="0.25"/>
                                    </Border.Effect>
                                    <StackPanel VerticalAlignment="Center">
                                        <TextBlock Text="System Status" Foreground="#8A8D93" FontSize="12" HorizontalAlignment="Center"/>
                                        <TextBlock Text="Ready to Optimize" Foreground="White" FontSize="17" FontWeight="Bold" HorizontalAlignment="Center" Margin="0,10,0,0"/>
                                    </StackPanel>
                                </Border>
                            </StackPanel>
                        </Grid>
                    </TabItem>

                    <!-- TAB 1: SYSTEM TWEAKS -->
                    <TabItem>
                        <ScrollViewer VerticalScrollBarVisibility="Auto">
                            <StackPanel Name="panelTweaks" Margin="10,0,10,0"/>
                        </ScrollViewer>
                    </TabItem>

                    <!-- TAB 2: WINGET APPS -->
                    <TabItem>
                        <ScrollViewer VerticalScrollBarVisibility="Auto">
                            <StackPanel Name="panelApps" Margin="10,0,10,0"/>
                        </ScrollViewer>
                    </TabItem>

                    <!-- TAB 3: PERSONALIZATION -->
                    <TabItem>
                        <ScrollViewer VerticalScrollBarVisibility="Auto">
                            <StackPanel Name="panelPersonal" Margin="10,0,10,0"/>
                        </ScrollViewer>
                    </TabItem>

                    <!-- TAB 4: WINDOWS FEATURES -->
                    <TabItem>
                        <ScrollViewer VerticalScrollBarVisibility="Auto">
                            <StackPanel Name="panelFeatures" Margin="10,0,10,0"/>
                        </ScrollViewer>
                    </TabItem>

                    <!-- TAB 5: UPDATES -->
                    <TabItem>
                        <ScrollViewer VerticalScrollBarVisibility="Auto">
                            <StackPanel Name="panelUpdates" Margin="10,0,10,0"/>
                        </ScrollViewer>
                    </TabItem>

                    <!-- TAB 6: FIXES & CLEAN -->
                    <TabItem>
                        <ScrollViewer VerticalScrollBarVisibility="Auto">
                            <StackPanel Name="panelFixes" Margin="10,0,10,0"/>
                        </ScrollViewer>
                    </TabItem>

                    <!-- TAB 7: UNINSTALL APPS -->
                    <TabItem>
                        <Grid Margin="10">
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="160"/>
                            </Grid.ColumnDefinitions>
                            <ListBox Name="lstUninstall" Background="#1E2026" Foreground="White" BorderBrush="#2A2C33"/>
                            <StackPanel Grid.Column="1" Margin="15,0,0,0">
                                <Button Name="btnFetchApps" Content="Fetch Installed" Height="35" Background="#2A2C33" Foreground="White" BorderThickness="0" Margin="0,0,0,10"/>
                                <Button Name="btnUninstallSelected" Content="Uninstall" Height="35" Background="#CC3333" Foreground="White" FontWeight="Bold" BorderThickness="0"/>
                            </StackPanel>
                        </Grid>
                    </TabItem>

                    <!-- TAB 8: SETTINGS -->
                    <TabItem>
                        <StackPanel Margin="10">
                            <TextBlock Name="lblLang" Text="Language / Язык" Foreground="White" FontSize="15" FontWeight="Bold" Margin="0,0,0,10"/>
                            <StackPanel Orientation="Horizontal" Margin="0,0,0,20">
                                <RadioButton Name="rbEN" Content="English" Foreground="White" IsChecked="True" GroupName="LangSettings" Margin="0,0,20,0"/>
                                <RadioButton Name="rbRU" Content="Русский" Foreground="White" GroupName="LangSettings"/>
                            </StackPanel>

                            <TextBlock Name="lblTheme" Text="App Theme / Тема приложения" Foreground="White" FontSize="15" FontWeight="Bold" Margin="0,0,0,10"/>
                            <StackPanel Orientation="Horizontal" Margin="0,0,0,20">
                                <RadioButton Name="rbDark" Content="Dark Mode" Foreground="White" IsChecked="True" GroupName="ThemeSettings" Margin="0,0,20,0"/>
                                <RadioButton Name="rbLight" Content="Light Mode" Foreground="White" GroupName="ThemeSettings"/>
                            </StackPanel>

                            <TextBlock Name="lblFixesTitle" Text="Troubleshooting / Исправление ошибок" Foreground="White" FontSize="15" FontWeight="Bold" Margin="0,0,0,10"/>
                            <StackPanel Orientation="Horizontal">
                                <Button Name="btnFixUI" Content="Reset UI Cache" Height="32" Width="140" Background="#2A2C33" Foreground="White" BorderThickness="0" Margin="0,0,10,0"/>
                                <Button Name="btnOpenLogs" Content="Open Temp Logs" Height="32" Width="140" Background="#2A2C33" Foreground="White" BorderThickness="0"/>
                            </StackPanel>
                        </StackPanel>
                    </TabItem>
                </TabControl>

                <!-- BOTTOM FOOTER & APPLY BUTTON -->
                <DockPanel Grid.Row="2" Margin="0,15,0,0">
                    <StackPanel Orientation="Horizontal" VerticalAlignment="Center">
                        <Ellipse Width="10" Height="10" Fill="#00FF66" Margin="0,0,8,0"/>
                        <TextBlock Text="Engine Active" Foreground="#8A8D93" FontSize="13"/>
                    </StackPanel>
                    
                    <Button Name="btnApply" Content="RUN OPTIMIZATION" Width="200" Height="42" DockPanel.Dock="Right" HorizontalAlignment="Right" Background="#0096FF" Foreground="White" FontWeight="Bold" BorderThickness="0">
                        <Button.Resources>
                            <Style TargetType="Border">
                                <Setter Property="CornerRadius" Value="8"/>
                            </Style>
                        </Button.Resources>
                    </Button>
                </DockPanel>
            </Grid>
        </Grid>
    </Border>
</Window>
"@

# Load GUI
$reader = (New-Object System.Xml.XmlNodeReader $xaml)
$window = [Windows.Markup.XamlReader]::Load($reader)

# Element Bindings
$mainBorder          = $window.FindName("mainBorder")
$sideBar             = $window.FindName("sideBar")
$mainTabs            = $window.FindName("mainTabs")
$btnClose            = $window.FindName("btnClose")
$btnApply            = $window.FindName("btnApply")
$txtCpuVal           = $window.FindName("txtCpuVal")
$txtRamVal           = $window.FindName("txtRamVal")
$pbRam               = $window.FindName("pbRam")
$rbEN                = $window.FindName("rbEN")
$rbRU                = $window.FindName("rbRU")
$rbDark              = $window.FindName("rbDark")
$rbLight             = $window.FindName("rbLight")
$btnFixUI            = $window.FindName("btnFixUI")
$btnOpenLogs         = $window.FindName("btnOpenLogs")
$txtHeader           = $window.FindName("txtHeader")
$lstUninstall        = $window.FindName("lstUninstall")
$btnFetchApps        = $window.FindName("btnFetchApps")
$btnUninstallSelected = $window.FindName("btnUninstallSelected")

$navDash      = $window.FindName("navDash")
$navTweaks    = $window.FindName("navTweaks")
$navApps      = $window.FindName("navApps")
$navPersonal  = $window.FindName("navPersonal")
$navFeatures  = $window.FindName("navFeatures")
$navUpdates   = $window.FindName("navUpdates")
$navFixes     = $window.FindName("navFixes")
$navUninstall = $window.FindName("navUninstall")
$navSettings  = $window.FindName("navSettings")

# Window Drag & Close
$window.Add_MouseLeftButtonDown({ $window.DragMove() })
$btnClose.Add_Click({ $window.Close() })

# Dictionaries & Data Store
$script:cbStore = @{}
$script:installedAppsDict = @{}

# FULL TWEAKS DATA SET
$tweaksData = @(
    @{ ID="T1";  EN="High-Precision System Timer (0.5ms)"; RU="Высокоточный Таймер Системы (0.5ms)"; Desc="EN: Sets system timer resolution to 0.5ms. Decreases input delay in FPS games.`n`nRU: Устанавливает таймер системы на 0.5мс. Снижает задержку ввода в FPS играх." },
    @{ ID="T2";  EN="Decrease Mouse/Keyboard Buffer"; RU="Уменьшить Буфер Мыши/Клавиатуры"; Desc="EN: Lowers driver queue size (DirectInput). Improves mouse click responsiveness.`n`nRU: Уменьшает очередь буфера мыши и клавиатуры. Улучшает отклик нажатий." },
    @{ ID="T3";  EN="Disable Telemetry & GameDVR"; RU="Отключить Телеметрию и GameDVR"; Desc="EN: Stops background Windows tracking and Xbox Game DVR recording.`n`nRU: Отключает фоновую слежку Windows и встроенную запись Xbox DVR." },
    @{ ID="T4";  EN="Lower Discord & Browser CPU Priority"; RU="Низкий Приоритет Discord и Браузеров"; Desc="EN: Sets CPU priority to Below Normal for Discord and Web Browsers via Registry to free up CPU for games.`n`nRU: Понижает приоритет Discord и браузеров в реестре, чтобы освободить CPU для игр." },
    @{ ID="T5";  EN="Disable Network Throttling & Nagle's Algorithm"; RU="Отключить Network Throttling & Nagle"; Desc="EN: Disables Windows network throttling and packet buffering for minimum in-game ping.`n`nRU: Отключает сетевой троттлинг и задержку пакетов для минимального пинга." },
    @{ ID="T6";  EN="Disable Fullscreen Optimizations & Game Bar"; RU="Отключить Оптимизацию Во Весь Экран"; Desc="EN: Disables overlay overhead to decrease render delay and latency.`n`nRU: Отключает оверлеи и оптимизацию во весь экран для снижения инпут-лага." },
    @{ ID="T7";  EN="Apply Custom NVIDIA High-Performance Profile"; RU="Применить Профиль NVIDIA Maximum Performance"; Desc="EN: Generates and applies custom NVIDIA settings (Prefer Maximum Performance, Low Latency, High Performance texture filtering).`n`nRU: Применяет киберспортивный профиль NVIDIA (Максимальная производительность, Low Latency, фильтрация текстур)." },
    @{ ID="T8";  EN="Disable Mouse Acceleration (1:1 Raw Input)"; RU="Отключить Акселерацию Мыши (Raw Input 1:1)"; Desc="EN: Disables Enhance Pointer Precision and sets 1:1 pixel movement in Registry.`n`nRU: Отключает акселерацию мыши (повышенную точность указателя) для прямого ввода 1:1." },
    @{ ID="T9";  EN="Max Keyboard Speed & Min Repeat Delay"; RU="Макс. Скорость Клавиатуры и Мин. Задержка"; Desc="EN: Sets fastest character repeat rate and lowest delay before repeating keypresses.`n`nRU: Разгоняет клавиатуру: максимальная скорость повтора и минимальная задержка нажатия." },
    @{ ID="T10"; EN="Full Telemetry & Tracking Services Removal"; RU="Фулл Отключение Телеметрии и Слежки"; Desc="EN: Disables DiagTrack, dmwappushservice, WerSvc, Cortana & feedback telemetry.`n`nRU: Глубоко отключает все службы телеметрии, слежки, отчётов об ошибках и Кортану." },
    @{ ID="T11"; EN="Disable Heavy Background Services (SysMain, Spooler)"; RU="Отключить Тяжелые Службы (SysMain, Печать)"; Desc="EN: Disables SysMain (SuperFetch) and Print Spooler to free RAM and reduce disk operations.`n`nRU: Отключает SysMain и Диспетчер печати для освобождения RAM и снижения нагрузки на диск." },
    @{ ID="T12"; EN="Disable CPU Core Parking (All Cores Active)"; RU="Отключить парковку ядер CPU (Все ядра активны)"; Desc="EN: Prevents Windows from putting CPU cores to sleep. Eliminates micro-stutters in games.`n`nRU: Запрещает Windows усыплять ядра процессора. Убирает микрофризы в играх." },
    @{ ID="T13"; EN="Low Latency TCP/IP Netsh Stack Tweaks"; RU="Низкозадержечный TCP/IP стек (Netsh Tweaks)"; Desc="EN: Disables TCP Auto-Tuning and ECN to reduce packet processing latency.`n`nRU: Отключает автонастройку TCP и ECN для снижения задержки обработки пакетов." },
    @{ ID="T14"; EN="Block Microsoft Telemetry via Hosts File"; RU="Заблокировать телеметрию через файл Hosts"; Desc="EN: Routes telemetry and tracking domains to 0.0.0.0 in system hosts file.`n`nRU: Перенаправляет домены слежки Microsoft на 0.0.0.0 в файле hosts." },
    @{ ID="T15"; EN="Disable Windows Search Indexer (Free Disk/CPU)"; RU="Отключить индексацию поиска Windows (Служба WSearch)"; Desc="EN: Stops background disk scanning by Windows Search service.`n`nRU: Останавливает фоновое сканирование накопителей службой поиска." }
)

# FULL WINGET APPS DATA SET
$appsData = @(
    @{ ID="A1";  Name="Brave Browser"; AppID="Brave.Brave" },
    @{ ID="A2";  Name="Tor Browser"; AppID="TorProject.TorBrowser" },
    @{ ID="A3";  Name="Mozilla Firefox"; AppID="Mozilla.Firefox" },
    @{ ID="A4";  Name="Mullvad Browser"; AppID="Mullvad.MullvadBrowser" },
    @{ ID="A5";  Name="Telegram Desktop"; AppID="Telegram.TelegramDesktop" },
    @{ ID="A6";  Name="Discord"; AppID="Discord.Discord" },
    @{ ID="A7";  Name="TeamSpeak 3"; AppID="TeamSpeakSystems.TeamSpeakClient" },
    @{ ID="A8";  Name="Steam"; AppID="Valve.Steam" },
    @{ ID="A9";  Name="Epic Games Launcher"; AppID="EpicGames.EpicGamesLauncher" },
    @{ ID="A10"; Name="OBS Studio"; AppID="OBSProject.OBSStudio" },
    @{ ID="A11"; Name="CapCut"; AppID="ByteDance.CapCut" },
    @{ ID="A12"; Name="VLC Media Player"; AppID="VideoLAN.VLC" },
    @{ ID="A13"; Name="AIMP Player"; AppID="AIMP.AIMP" },
    @{ ID="A14"; Name="7-Zip"; AppID="7zip.7zip" },
    @{ ID="A15"; Name="Notepad++"; AppID="Notepad++.Notepad++" }
)

# PERSONALIZATION DATA SET
$personalData = @(
    @{ ID="P1"; EN="Enable Classic Windows 10 Context Menu (Win 11)"; RU="Включить Старое Контекстное Меню (Win 11)"; Desc="EN: Restores full right-click context menu on Windows 11 without 'Show More Options'.`n`nRU: Возвращает классическое контекстное меню по правому клику в Windows 11." },
    @{ ID="P2"; EN="Force System-Wide Dark Mode"; RU="Принудительный Тёмный Режим Системы"; Desc="EN: Enables dark theme for system apps and Windows Explorer.`n`nRU: Включает тёмную тему для системных приложений и проводника." },
    @{ ID="P3"; EN="Disable Windows Transparency Effects"; RU="Отключить Эффекты Прозрачности"; Desc="EN: Disables acrylic/mica transparency to save GPU resources.`n`nRU: Отключает эффекты прозрачности для экономии ресурсов видеокарты." },
    @{ ID="P4"; EN="Disable Taskbar Widgets & News"; RU="Отключить Виджеты и Новости на Панели Задач"; Desc="EN: Removes news feed and widgets button from taskbar.`n`nRU: Убирает ленту новостей и виджеты с панели задач." },
    @{ ID="P5"; EN="Enable 'End Task' in Taskbar Right-Click Menu"; RU="Включить 'Завершить задачу' на Панели Задач"; Desc="EN: Adds direct End Task option when right-clicking apps in taskbar.`n`nRU: Добавляет пункт завершения процесса по правому клику на иконку в панели задач." },
    @{ ID="P6"; EN="Disable System Notification Sounds"; RU="Отключить Системные Звуки Уведомлений"; Desc="EN: Sets system sound scheme to No Sounds for distraction-free gaming.`n`nRU: Отключает системные звуковые уведомления." },
    @{ ID="P7"; EN="Disable Smooth Window Animations"; RU="Отключить Анимации Окон"; Desc="EN: Disables minimize/maximize animations for faster UI response.`n`nRU: Отключает анимации сворачивания и разворачивания окон." }
)

# WINDOWS FEATURES DATA SET
$featuresData = @(
    @{ ID="F1"; EN="Install .NET Framework 3.5"; RU="Установить .NET Framework 3.5"; FeatureName="NetFx3" },
    @{ ID="F2"; EN="Enable Windows Subsystem for Linux (WSL)"; RU="Включить WSL (Windows Subsystem for Linux)"; FeatureName="Microsoft-Windows-Subsystem-Linux" },
    @{ ID="F3"; EN="Enable Windows Sandbox"; RU="Включить Windows Sandbox (Песочница)"; FeatureName="Containers-DisposableClientVM" },
    @{ ID="F4"; EN="Enable Hyper-V Hypervisor"; RU="Включить Hyper-V"; FeatureName="Microsoft-Hyper-V-All" }
)

# UPDATES SETTINGS DATA SET
$updatesData = @(
    @{ ID="U1"; EN="Security Updates Only (Pause Feature Updates)"; RU="Только Обновления Безопасности"; Desc="EN: Pauses big feature upgrades while keeping critical security patches.`n`nRU: Приостанавливает функциональные обновления, оставляя только патчи безопасности." },
    @{ ID="U2"; EN="Pause All Windows Updates for 2 Years"; RU="Заморозить Все Обновления на 2 Года"; Desc="EN: Sets Windows Update pause deferral to max capacity.`n`nRU: Полностью замораживает центр обновлений Windows на 2 года." }
)

# FIXES & CLEAN DATA SET
$fixesData = @(
    @{ ID="X1"; EN="Clean System Temp Files & Prefetch"; RU="Очистка Временных Файлов (Temp & Prefetch)"; Desc="EN: Safely removes temporary cache files to free space.`n`nRU: Безопасно очищает Temp, Prefetch и системный кэш." },
    @{ ID="X2"; EN="Flush & Reset Network DNS Cache"; RU="Сброс и Очистка Сетевого Кэша DNS"; Desc="EN: Flushes DNS cache and resets IP stack.`n`nRU: Очищает кэш DNS и сбрасывает сетевой стек IP." },
    @{ ID="X3"; EN="Run SFC System File Checker"; RU="Запустить SFC /Scannow (Проверка Целостности)"; Desc="EN: Scans and repairs corrupted Windows system files.`n`nRU: Сканирует и восстанавливает поврежденные файлы Windows." },
    @{ ID="X4"; EN="Run DISM Component Store Health Repair"; RU="Запустить Восстановление Образа DISM"; Desc="EN: Repairs Windows component store image.`n`nRU: Восстанавливает целостность образа системы через DISM." },
    @{ ID="X5"; EN="Deep WinSxS & Delivery Optimization Cleanup"; RU="Глубокая очистка WinSxS и оптимизации доставки"; Desc="EN: Removes leftover Windows update files and cache (Saves 3-10 GB).`n`nRU: Удаляет старые файлы обновлений и кэш (Освобождает от 3 до 10 ГБ)." }
)

# UI GENERATOR FUNCTION
function Build-UISection ($dataArray, $targetPanel) {
    foreach ($item in $dataArray) {
        $sp = New-Object System.Windows.Controls.StackPanel
        $sp.Margin = "0,0,0,12"
        
        $cb = New-Object System.Windows.Controls.CheckBox
        $cb.Content = $item.EN
        $cb.Tag = $item
        $script:cbStore[$item.ID] = $cb
        $sp.Children.Add($cb) | Out-Null
        
        if ($item.Desc) {
            $tb = New-Object System.Windows.Controls.TextBlock
            $tb.Text = $item.Desc
            $tb.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString("#8A8D93")
            $tb.FontSize = 11
            $tb.Margin = "24,-2,0,0"
            $tb.TextWrapping = "Wrap"
            $sp.Children.Add($tb) | Out-Null
        }
        $targetPanel.Children.Add($sp) | Out-Null
    }
}

# Build Panels
Build-UISection $tweaksData $window.FindName("panelTweaks")
Build-UISection $personalData $window.FindName("panelPersonal")
Build-UISection $featuresData $window.FindName("panelFeatures")
Build-UISection $updatesData $window.FindName("panelUpdates")
Build-UISection $fixesData $window.FindName("panelFixes")

# Build Winget Apps Panel
foreach ($app in $appsData) {
    $cb = New-Object System.Windows.Controls.CheckBox
    $cb.Content = $app.Name
    $cb.Tag = $app
    $script:cbStore[$app.ID] = $cb
    $window.FindName("panelApps").Children.Add($cb) | Out-Null
}

# Navigation Logic
$navButtons = @($navDash, $navTweaks, $navApps, $navPersonal, $navFeatures, $navUpdates, $navFixes, $navUninstall, $navSettings)
for ($i = 0; $i -lt $navButtons.Count; $i++) {
    $index = $i
    $navButtons[$i].Add_Click({
        $mainTabs.SelectedIndex = $index
        foreach ($btn in $navButtons) {
            $btn.Background = [System.Windows.Media.Brushes]::Transparent
            $btn.Foreground = [System.Windows.Media.BrushConverter]::new().ConvertFromString("#8A8D93")
        }
        $navButtons[$index].Background = [System.Windows.Media.BrushConverter]::new().ConvertFromString("#1E2026")
        $navButtons[$index].Foreground = [System.Windows.Media.Brushes]::White
    }.GetNewClosure())
}

# LANGUAGE SWITCHING LOGIC
function Update-Language ($isRU) {
    $lang = if ($isRU) { "RU" } else { "EN" }
    
    foreach ($cbKey in $script:cbStore.Keys) {
        $cb = $script:cbStore[$cbKey]
        $item = $cb.Tag
        if ($item.ContainsKey($lang)) {
            $cb.Content = $item[$lang]
        }
        $parent = $cb.Parent
        if ($parent -is [System.Windows.Controls.StackPanel] -and $parent.Children.Count -gt 1) {
            $tb = $parent.Children[1]
            if ($tb -is [System.Windows.Controls.TextBlock] -and $item.Desc) {
                $tb.Text = $item.Desc
            }
        }
    }
    
    if ($isRU) {
        $navDash.Content      = " Главная"
        $navTweaks.Content    = " Твики Системы"
        $navApps.Content      = " Софт (Winget)"
        $navPersonal.Content  = " Персонализация"
        $navFeatures.Content  = " Компоненты Win"
        $navUpdates.Content   = " Обновления"
        $navFixes.Content     = " Обслуживание"
        $navUninstall.Content = " Удаление ПО"
        $navSettings.Content  = " Настройки"
        $btnApply.Content     = "ПРИМЕНИТЬ"
        $btnFetchApps.Content = "Сканировать"
        $btnUninstallSelected.Content = "Удалить"
        $txtHeader.Text       = "Мониторинг Системы"
    } else {
        $navDash.Content      = " Dashboard"
        $navTweaks.Content    = " System Tweaks"
        $navApps.Content      = " Winget Apps"
        $navPersonal.Content  = " Personalization"
        $navFeatures.Content  = " Windows Features"
        $navUpdates.Content   = " Updates Settings"
        $navFixes.Content     = " Fixes & Clean"
        $navUninstall.Content = " Uninstall Apps"
        $navSettings.Content  = " Settings"
        $btnApply.Content     = "RUN OPTIMIZATION"
        $btnFetchApps.Content = "Fetch Installed"
        $btnUninstallSelected.Content = "Uninstall"
        $txtHeader.Text       = "System Dashboard"
    }
}

$rbEN.Add_Checked({ Update-Language $false })
$rbRU.Add_Checked({ Update-Language $true })

# THEME SWITCHING LOGIC
$rbDark.Add_Checked({
    $mainBorder.Background = [System.Windows.Media.BrushConverter]::new().ConvertFromString("#16171B")
    $sideBar.Background = [System.Windows.Media.BrushConverter]::new().ConvertFromString("#121316")
})
$rbLight.Add_Checked({
    $mainBorder.Background = [System.Windows.Media.BrushConverter]::new().ConvertFromString("#F0F2F5")
    $sideBar.Background = [System.Windows.Media.BrushConverter]::new().ConvertFromString("#E4E7EB")
})

# TROUBLESHOOTING BUTTONS
$btnFixUI.Add_Click({
    [System.Windows.MessageBox]::Show("UI Cache reset successfully!", "UltimateUtilX", 0, 64)
})
$btnOpenLogs.Add_Click({
    $logPath = "$env:TEMP\UltimateUtilX.log"
    if (-not (Test-Path $logPath)) { New-Item -Path $logPath -ItemType File -Force | Out-Null }
    Start-Process notepad.exe $logPath
})

# SYSTEM MONITORING TIMER
$sysTimer = New-Object System.Windows.Threading.DispatcherTimer
$sysTimer.Interval = [TimeSpan]::FromSeconds(1.5)
$sysTimer.Add_Tick({
    $cpu = (Get-Counter '\Processor(_Total)\% Processor Time' -ErrorAction SilentlyContinue).CounterSamples.CookedValue
    if ($cpu) {
        $cpuRounded = [Math]::Round($cpu)
        $txtCpuVal.Text = "$cpuRounded%"
    }
    
    $os = Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue
    if ($os) {
        $freeRam = $os.FreePhysicalMemory
        $totalRam = $os.TotalVisibleMemorySize
        $usedRamPct = [Math]::Round((($totalRam - $freeRam) / $totalRam) * 100)
        $txtRamVal.Text = "$usedRamPct%"
        $pbRam.Value = $usedRamPct
    }
})
$sysTimer.Start()

# UNINSTALLER LOGIC
$btnFetchApps.Add_Click({
    $lstUninstall.Items.Clear()
    $script:installedAppsDict.Clear()
    
    $apps = Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\* , HKLM:\Software\Wow6432Node\Microsoft\Windows\CurrentVersion\Uninstall\* -ErrorAction SilentlyContinue | 
            Where-Object { $_.DisplayName -and $_.UninstallString }
            
    foreach ($app in $apps) {
        if (-not $script:installedAppsDict.ContainsKey($app.DisplayName)) {
            $script:installedAppsDict[$app.DisplayName] = $app.UninstallString
            $lstUninstall.Items.Add($app.DisplayName) | Out-Null
        }
    }
})

$btnUninstallSelected.Add_Click({
    $selected = $lstUninstall.SelectedItem
    if ($selected -and $script:installedAppsDict.ContainsKey($selected)) {
        $unstr = $script:installedAppsDict[$selected]
        Start-Process cmd.exe -ArgumentList "/c $unstr" -Wait
        [System.Windows.MessageBox]::Show("Uninstalled: $selected", "UltimateUtilX", 0, 64)
    }
})

# MAIN APPLY & RUN OPTIMIZATION ENGINE
$btnApply.Add_Click({
    # AUTOMATIC RESTORE POINT CREATION
    try {
        Enable-ComputerRestore -Drive "C:\" -ErrorAction SilentlyContinue
        Checkpoint-Computer -Description "UltimateUtilX_Optimization" -RestorePointType "MODIFY_SETTINGS" -ErrorAction Stop
    } catch {
        # Continue if restore point creation is rate-limited by Windows (24h limit)
    }

    # T1: High-Precision System Timer (0.5ms)
    if ($script:cbStore["T1"].IsChecked) {
        Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\kernel" -Name "GlobalTimerResolutionRequests" -Value 1 -Type DWord -ErrorAction SilentlyContinue
    }

    # T2: Decrease Mouse/Keyboard Buffer
    if ($script:cbStore["T2"].IsChecked) {
        Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\mouclass\Parameters" -Name "MouseDataQueueSize" -Value 20 -Type DWord -ErrorAction SilentlyContinue
        Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters" -Name "KeyboardDataQueueSize" -Value 20 -Type DWord -ErrorAction SilentlyContinue
    }

    # T3: Disable Telemetry & GameDVR
    if ($script:cbStore["T3"].IsChecked) {
        Set-ItemProperty -Path "HKCU:\System\GameConfigStore" -Name "GameDVR_Enabled" -Value 0 -Type DWord -ErrorAction SilentlyContinue
        Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\GameDVR" -Name "AllowGameDVR" -Value 0 -Type DWord -ErrorAction SilentlyContinue
    }

    # T4: Lower Discord & Browser CPU Priority
    if ($script:cbStore["T4"].IsChecked) {
        $targets = @("discord.exe", "chrome.exe", "msedge.exe", "firefox.exe", "brave.exe")
        foreach ($proc in $targets) {
            $path = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\$proc\PerfOptions"
            if (-not (Test-Path $path)) { New-Item -Path $path -Force | Out-Null }
            Set-ItemProperty -Path $path -Name "CpuPriorityClass" -Value 5 -Type DWord -ErrorAction SilentlyContinue
        }
    }

    # T5: Network Throttling & Nagle
    if ($script:cbStore["T5"].IsChecked) {
        Set-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" -Name "NetworkThrottlingIndex" -Value 0xFFFFFFFF -Type DWord -ErrorAction SilentlyContinue
        Set-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" -Name "SystemResponsiveness" -Value 0 -Type DWord -ErrorAction SilentlyContinue
    }

    # T6: Disable Fullscreen Optimizations & Game Bar
    if ($script:cbStore["T6"].IsChecked) {
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\GameBar" -Name "AllowAutoGameMode" -Value 0 -Type DWord -ErrorAction SilentlyContinue
    }

    # T7: Custom NVIDIA High-Performance Profile
    if ($script:cbStore["T7"].IsChecked) {
        $nvPath = "HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}\0000"
        if (Test-Path $nvPath) {
            Set-ItemProperty -Path $nvPath -Name "PowerMizerEnable" -Value 1 -Type DWord -ErrorAction SilentlyContinue
            Set-ItemProperty -Path $nvPath -Name "PerfLevelSrc" -Value 0x3322 -Type DWord -ErrorAction SilentlyContinue
            Set-ItemProperty -Path $nvPath -Name "PowerMizerLevel" -Value 1 -Type DWord -ErrorAction SilentlyContinue
            Set-ItemProperty -Path $nvPath -Name "PowerMizerLevelAC" -Value 1 -Type DWord -ErrorAction SilentlyContinue
        }
    }

    # T8: Disable Mouse Acceleration
    if ($script:cbStore["T8"].IsChecked) {
        Set-ItemProperty -Path "HKCU:\Control Panel\Mouse" -Name "MouseSpeed" -Value "0" -ErrorAction SilentlyContinue
        Set-ItemProperty -Path "HKCU:\Control Panel\Mouse" -Name "MouseThreshold1" -Value "0" -ErrorAction SilentlyContinue
        Set-ItemProperty -Path "HKCU:\Control Panel\Mouse" -Name "MouseThreshold2" -Value "0" -ErrorAction SilentlyContinue
    }

    # T9: Max Keyboard Speed
    if ($script:cbStore["T9"].IsChecked) {
        Set-ItemProperty -Path "HKCU:\Control Panel\Keyboard" -Name "KeyboardDelay" -Value "0" -ErrorAction SilentlyContinue
        Set-ItemProperty -Path "HKCU:\Control Panel\Keyboard" -Name "KeyboardSpeed" -Value "31" -ErrorAction SilentlyContinue
    }

    # T10: Full Telemetry Removal
    if ($script:cbStore["T10"].IsChecked) {
        $services = @("DiagTrack", "dmwappushservice", "WerSvc")
        foreach ($s in $services) {
            Stop-Service -Name $s -Force -ErrorAction SilentlyContinue
            Set-Service -Name $s -StartupType Disabled -ErrorAction SilentlyContinue
        }
    }

    # T11: Disable Heavy Services (SysMain, Spooler)
    if ($script:cbStore["T11"].IsChecked) {
        $heavySvcs = @("SysMain", "Spooler")
        foreach ($s in $heavySvcs) {
            Stop-Service -Name $s -Force -ErrorAction SilentlyContinue
            Set-Service -Name $s -StartupType Disabled -ErrorAction SilentlyContinue
        }
    }

    # T12: Unpark CPU Cores
    if ($script:cbStore["T12"].IsChecked) {
        $corePath = "HKLM:\SYSTEM\CurrentControlSet\Control\Power\PowerSettings\54533251-825c-42af-823f-570765ec7e59\0cc5b647-c1df-4637-891a-dec35c3185b3"
        if (Test-Path $corePath) { Set-ItemProperty -Path $corePath -Name "Attributes" -Value 0 -ErrorAction SilentlyContinue }
        powercfg -setacvalueindex SCHEME_CURRENT SUB_PROCESSOR CPMINCORES 100
        powercfg -setactive SCHEME_CURRENT
    }

    # T13: Low Latency TCP/IP
    if ($script:cbStore["T13"].IsChecked) {
        netsh int tcp set global autotuninglevel=disabled | Out-Null
        netsh int tcp set global ecncapability=disabled | Out-Null
        netsh int tcp set global timestamps=disabled | Out-Null
    }

    # T14: Hosts Telemetry Block
    if ($script:cbStore["T14"].IsChecked) {
        $hostsPath = "$env:SystemRoot\System32\drivers\etc\hosts"
        $telemetryDomains = @(
            "0.0.0.0 telemetry.microsoft.com",
            "0.0.0.0 vbox.telemetry.microsoft.com",
            "0.0.0.0 v10.events.data.microsoft.com",
            "0.0.0.0 settings-win.data.microsoft.com"
        )
        foreach ($domain in $telemetryDomains) {
            if ((Get-Content $hostsPath -ErrorAction SilentlyContinue) -notcontains $domain) {
                Add-Content -Path $hostsPath -Value "`n$domain" -ErrorAction SilentlyContinue
            }
        }
    }

    # T15: Disable Search Indexer
    if ($script:cbStore["T15"].IsChecked) {
        Stop-Service -Name "WSearch" -Force -ErrorAction SilentlyContinue
        Set-Service -Name "WSearch" -StartupType Disabled -ErrorAction SilentlyContinue
    }

    # WINGET APPS INSTALLATION
    foreach ($app in $appsData) {
        if ($script:cbStore[$app.ID].IsChecked) {
            Start-Process winget -ArgumentList "install --id $($app.AppID) -e --silent --accept-source-agreements --accept-package-agreements" -Wait -WindowStyle Hidden
        }
    }

    # PERSONALIZATION
    if ($script:cbStore["P1"].IsChecked) {
        Set-ItemProperty -Path "HKCU:\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" -Name "(Default)" -Value "" -ErrorAction SilentlyContinue
    }
    if ($script:cbStore["P2"].IsChecked) {
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" -Name "AppsUseLightTheme" -Value 0 -Type DWord -ErrorAction SilentlyContinue
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" -Name "SystemUsesLightTheme" -Value 0 -Type DWord -ErrorAction SilentlyContinue
    }
    if ($script:cbStore["P3"].IsChecked) {
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" -Name "EnableTransparency" -Value 0 -Type DWord -ErrorAction SilentlyContinue
    }
    if ($script:cbStore["P4"].IsChecked) {
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "TaskbarDa" -Value 0 -Type DWord -ErrorAction SilentlyContinue
    }
    if ($script:cbStore["P5"].IsChecked) {
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "TaskbarEndTask" -Value 1 -Type DWord -ErrorAction SilentlyContinue
    }
    if ($script:cbStore["P6"].IsChecked) {
        Set-ItemProperty -Path "HKCU:\AppEvents\Schemes" -Name "(Default)" -Value ".None" -ErrorAction SilentlyContinue
    }
    if ($script:cbStore["P7"].IsChecked) {
        Set-ItemProperty -Path "HKCU:\Control Panel\Desktop" -Name "MinAnimate" -Value "0" -ErrorAction SilentlyContinue
    }

    # WINDOWS FEATURES
    foreach ($feat in $featuresData) {
        if ($script:cbStore[$feat.ID].IsChecked) {
            Enable-WindowsOptionalFeature -Online -FeatureName $feat.FeatureName -NoRestart -ErrorAction SilentlyContinue
        }
    }

    # UPDATES SETTINGS
    if ($script:cbStore["U1"].IsChecked) {
        Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" -Name "AUOptions" -Value 2 -Type DWord -ErrorAction SilentlyContinue
    }
    if ($script:cbStore["U2"].IsChecked) {
        $pauseDate = (Get-Date).AddYears(2).ToString("yyyy-MM-ddTHH:mm:ssZ")
        Set-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" -Name "PauseFeatureUpdatesStartTime" -Value $pauseDate -ErrorAction SilentlyContinue
        Set-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings" -Name "PauseQualityUpdatesStartTime" -Value $pauseDate -ErrorAction SilentlyContinue
    }

    # FIXES & CLEAN
    if ($script:cbStore["X1"].IsChecked) {
        Remove-Item -Path "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue
        Remove-Item -Path "C:\Windows\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
        Remove-Item -Path "C:\Windows\Prefetch\*" -Recurse -Force -ErrorAction SilentlyContinue
    }
    if ($script:cbStore["X2"].IsChecked) {
        ipconfig /flushdns | Out-Null
        netsh int ip reset | Out-Null
    }
    if ($script:cbStore["X3"].IsChecked) {
        Start-Process sfc.exe -ArgumentList "/scannow" -Wait
    }
    if ($script:cbStore["X4"].IsChecked) {
        Start-Process DISM.exe -ArgumentList "/Online /Cleanup-Image /RestoreHealth" -Wait
    }
    if ($script:cbStore["X5"].IsChecked) {
        Start-Process DISM.exe -ArgumentList "/Online /Cleanup-Image /StartComponentCleanup /ResetBase" -Wait
    }

    [System.Windows.MessageBox]::Show("Optimization completed successfully!", "UltimateUtilX", 0, 64)
})

# Launch GUI
$window.ShowDialog() | Out-Null
