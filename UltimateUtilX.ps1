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
  
