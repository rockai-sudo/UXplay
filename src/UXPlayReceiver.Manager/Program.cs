using System.Diagnostics;
using System.Net;
using System.Net.NetworkInformation;
using System.Runtime.Versioning;
using System.Text.RegularExpressions;
using Microsoft.Win32;

namespace UXPlayReceiver.Manager;

[SupportedOSPlatform("windows")]
internal static class Program
{
    [STAThread]
    private static void Main()
    {
        ApplicationConfiguration.Initialize();
        Application.Run(new MainForm());
    }
}

[SupportedOSPlatform("windows")]
public sealed class MainForm : Form
{
    private readonly TableLayoutPanel _checksPanel = new();
    private readonly Label _summaryLabel = new();
    private readonly Label _receiverNameLabel = new();
    private readonly Button _refreshButton = new();
    private readonly Button _startButton = new();
    private readonly Button _stopButton = new();
    private readonly Button _restartButton = new();
    private readonly Button _firewallButton = new();
    private readonly Button _exitButton = new();
    private readonly NotifyIcon _trayIcon = new();
    private bool _allowExit;
    private readonly string _appRoot = AppContext.BaseDirectory;
    private readonly string _logPath;
    private readonly object _logLock = new();

    public MainForm()
    {
        Text = "UXPlay 投影接收器";
        Width = 980;
        Height = 720;
        MinimumSize = new Size(840, 560);
        StartPosition = FormStartPosition.CenterScreen;
        Icon = GetApplicationIcon();

        _logPath = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "UXPlayReceiver", "uxplay.log");

        BuildLayout();
        BuildTrayIcon();
        Shown += (_, _) =>
        {
            StartUxPlay();
        };
        ResizeEnd += (_, _) => RefreshDiagnostics();
        FormClosing += HandleFormClosing;
    }

    private string UxPlayPath => Path.Combine(_appRoot, "bin", "uxplay.exe");

    private void BuildLayout()
    {
        var root = new TableLayoutPanel
        {
            Dock = DockStyle.Fill,
            ColumnCount = 1,
            RowCount = 3,
            Padding = new Padding(24),
        };
        root.RowStyles.Add(new RowStyle(SizeType.Absolute, 96));
        root.RowStyles.Add(new RowStyle(SizeType.Absolute, 64));
        root.RowStyles.Add(new RowStyle(SizeType.Percent, 100));
        Controls.Add(root);

        var header = new TableLayoutPanel
        {
            Dock = DockStyle.Fill,
            ColumnCount = 1,
            RowCount = 2,
        };
        header.RowStyles.Add(new RowStyle(SizeType.Percent, 55));
        header.RowStyles.Add(new RowStyle(SizeType.Percent, 45));
        root.Controls.Add(header, 0, 0);

        var title = new Label
        {
            Text = "AirPlay 投影環境檢測",
            Dock = DockStyle.Fill,
            Font = new Font("Microsoft JhengHei UI", 22, FontStyle.Bold),
            AutoSize = false,
        };
        header.Controls.Add(title, 0, 0);

        _summaryLabel.Dock = DockStyle.Fill;
        _summaryLabel.Font = new Font("Microsoft JhengHei UI", 10.5f);
        _summaryLabel.ForeColor = Color.FromArgb(76, 82, 94);
        header.Controls.Add(_summaryLabel, 0, 1);

        var controls = new FlowLayoutPanel
        {
            Dock = DockStyle.Fill,
            FlowDirection = FlowDirection.LeftToRight,
            WrapContents = false,
            Padding = new Padding(0, 8, 0, 8),
        };
        root.Controls.Add(controls, 0, 1);

        ConfigureButton(_refreshButton, "重新檢測", (_, _) => RefreshDiagnostics());
        ConfigureButton(_startButton, "啟動投影", (_, _) => StartUxPlay());
        ConfigureButton(_stopButton, "停止投影", (_, _) => StopUxPlay());
        ConfigureButton(_restartButton, "重啟投影", (_, _) => RestartUxPlay());
        ConfigureButton(_firewallButton, "修復防火牆", (_, _) => RepairFirewall());
        ConfigureButton(_exitButton, "結束程式", (_, _) => ExitApplication());

        foreach (var button in new[] { _refreshButton, _startButton, _stopButton, _restartButton, _firewallButton, _exitButton })
        {
            controls.Controls.Add(button);
        }

        _receiverNameLabel.AutoSize = false;
        _receiverNameLabel.Width = 190;
        _receiverNameLabel.Height = 40;
        _receiverNameLabel.TextAlign = ContentAlignment.MiddleRight;
        _receiverNameLabel.Font = new Font("Microsoft JhengHei UI", 9.5f);
        _receiverNameLabel.ForeColor = Color.FromArgb(76, 82, 94);
        controls.Controls.Add(_receiverNameLabel);

        _checksPanel.Dock = DockStyle.Fill;
        _checksPanel.ColumnCount = 1;
        _checksPanel.RowCount = 0;
        _checksPanel.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        _checksPanel.AutoScroll = true;
        _checksPanel.BackColor = Color.FromArgb(247, 248, 250);
        root.Controls.Add(_checksPanel, 0, 2);
    }

    private static void ConfigureButton(Button button, string text, EventHandler handler)
    {
        button.Text = text;
        button.Width = 88;
        button.Height = 40;
        button.Margin = new Padding(0, 0, 6, 0);
        button.Font = new Font("Microsoft JhengHei UI", 9.5f, FontStyle.Regular);
        button.Click += handler;
    }

    private void BuildTrayIcon()
    {
        var menu = new ContextMenuStrip();
        menu.Items.Add("顯示主畫面", null, (_, _) => ShowMainWindow());
        menu.Items.Add("重啟投影", null, (_, _) => RestartUxPlay());
        menu.Items.Add(new ToolStripSeparator());
        menu.Items.Add("結束程式", null, (_, _) => ExitApplication());

        _trayIcon.Text = "UXPlay 投影接收器";
        _trayIcon.Icon = Icon ?? SystemIcons.Application;
        _trayIcon.ContextMenuStrip = menu;
        _trayIcon.Visible = true;
        _trayIcon.DoubleClick += (_, _) => ShowMainWindow();
    }

    private void HandleFormClosing(object? sender, FormClosingEventArgs e)
    {
        if (_allowExit)
        {
            _trayIcon.Visible = false;
            return;
        }

        e.Cancel = true;
        Hide();
        _trayIcon.ShowBalloonTip(2500, "UXPlay 投影接收器仍在執行", "程式已最小化到系統匣。若要結束，請在圖示上按右鍵選擇「結束程式」。", ToolTipIcon.Info);
    }

    private static Icon GetApplicationIcon()
    {
        return Icon.ExtractAssociatedIcon(Application.ExecutablePath) ?? SystemIcons.Application;
    }

    private void ShowMainWindow()
    {
        Show();
        WindowState = FormWindowState.Normal;
        Activate();
        RefreshDiagnostics();
    }

    private void ExitApplication()
    {
        _allowExit = true;
        StopUxPlay();
        _trayIcon.Visible = false;
        Application.Exit();
    }

    private void RefreshDiagnostics()
    {
        _checksPanel.SuspendLayout();
        _checksPanel.Controls.Clear();
        _checksPanel.RowStyles.Clear();
        var steps = RunFlowSteps();
        _checksPanel.RowCount = steps.Count;
        for (var i = 0; i < steps.Count; i++)
        {
            _checksPanel.RowStyles.Add(new RowStyle(SizeType.Absolute, 124));
            _checksPanel.Controls.Add(CreateCheckRow(steps[i]), 0, i);
        }
        _checksPanel.ResumeLayout();

        var blocked = steps.Count(c => c.Status == CheckStatus.Blocked);
        var ok = steps.Count(c => c.Status == CheckStatus.Ok);
        var firstBlocked = steps.FirstOrDefault(c => c.Status == CheckStatus.Blocked);

        _summaryLabel.Text = blocked > 0
            ? $"投影流程：{ok} 步正常、{blocked} 步需要處理。請先處理第 {firstBlocked!.StepNumber} 步：{firstBlocked.Title}。"
            : "投影接收器正常。若 iPhone 已連上，畫面可直接投影；尚未連上時，請在控制中心選擇此接收器。";

        var connection = ReadConnectionSnapshot();
        Text = connection.IsStreaming && !string.IsNullOrWhiteSpace(connection.DeviceName)
            ? $"{connection.DeviceName} - UXPlay 投影接收器"
            : "UXPlay 投影接收器";
        _receiverNameLabel.Text = connection.IsStreaming && !string.IsNullOrWhiteSpace(connection.DeviceName)
            ? $"連接設備：{connection.DeviceName}"
            : $"接收器名稱：{GetReceiverName()}";
    }

    private List<DiagnosticCheck> RunFlowSteps()
    {
        var windows = CheckWindows();
        var files = CheckUxPlayFiles();
        var process = CheckUxPlayProcess();
        var connection = ReadConnectionSnapshot();
        var bonjour = CheckBonjour(connection.IsStreaming);
        var network = CheckNetworkProfile();
        var firewall = CheckFirewall(connection.IsStreaming);
        var ports = CheckPorts();
        var running = process.Status == CheckStatus.Ok;

        return new List<DiagnosticCheck>
        {
            MergeStep(1, "安裝環境", new[] { windows, files }, "確認 Windows 版本與 UxPlay 核心檔案已就緒。"),
            MergeStep(2, "Bonjour / mDNS", new[] { bonjour }, "Bonjour/mDNS 已就緒，iPhone 可以探索這台接收器。"),
            MergeStep(3, "網路類型", new[] { network }, "目前網路設定適合區網投影。"),
            MergeStep(4, "防火牆放行", new[] { firewall }, "確認 mDNS、AirPlay 控制與媒體串流連接埠已放行。"),
            new(
                5,
                process.Status,
                "啟動接收器",
                process.Status == CheckStatus.Ok ? "UxPlay 接收核心正在執行。" : "UxPlay 尚未啟動。",
                process.Status == CheckStatus.Ok ? "管理介面開啟時會自動啟動接收器。" : "請按「啟動投影」或「重啟投影」啟動接收器。"),
            MergeStep(6, "AirPlay 連接埠", new[] { ports }, "AirPlay TCP listener 已就緒。"),
            new(
                7,
                running ? CheckStatus.Ok : CheckStatus.Blocked,
                "建立 AirPlay 連線",
                connection.IsStreaming
                    ? $"已連上：{connection.DeviceName}"
                    : "接收器正在等待 iPhone 連線。",
                connection.IsStreaming
                    ? "投影串流已開始，狀態正常。"
                    : "這不是異常；請在 iPhone 控制中心選擇此接收器。"),
        };
    }

    private static DiagnosticCheck MergeStep(int stepNumber, string title, IReadOnlyList<DiagnosticCheck> checks, string fallbackDetails)
    {
        var status = checks.Any(c => c.Status == CheckStatus.Blocked)
            ? CheckStatus.Blocked
            : checks.Any(c => c.Status == CheckStatus.Warning)
                ? CheckStatus.Warning
                : CheckStatus.Ok;
        var focus = checks.FirstOrDefault(c => c.Status == CheckStatus.Blocked)
            ?? checks.FirstOrDefault(c => c.Status == CheckStatus.Warning)
            ?? checks[0];
        var details = status == CheckStatus.Ok
            ? fallbackDetails
            : focus.Details;
        var action = status == CheckStatus.Ok
            ? "此步驟已完成，請繼續下一步。"
            : focus.Action;

        return new DiagnosticCheck(stepNumber, status, title, details, action);
    }

    private DiagnosticCheck CheckWindows()
    {
        var is64 = Environment.Is64BitOperatingSystem;
        var version = Environment.OSVersion.Version;
        if (!is64)
        {
            return Blocked("Windows 系統", "需要 64-bit Windows", "請改用 Windows 10/11 64-bit 裝置。");
        }

        if (version.Major < 10)
        {
            return Blocked("Windows 系統", $"偵測到 Windows {version}", "請改用 Windows 10/11 64-bit 裝置。");
        }

        return Ok("Windows 系統", $"Windows {version}，64-bit", "系統版本符合基本需求。");
    }

    private DiagnosticCheck CheckUxPlayFiles()
    {
        if (!File.Exists(UxPlayPath))
        {
            return Blocked("UxPlay 核心檔案", $"找不到 {UxPlayPath}", "請重新安裝，或確認安裝器已把 uxplay.exe 放到 bin 目錄。");
        }

        var dllCount = Directory.Exists(Path.GetDirectoryName(UxPlayPath))
            ? Directory.GetFiles(Path.GetDirectoryName(UxPlayPath)!, "*.dll").Length
            : 0;

        return Ok("UxPlay 核心檔案", $"已找到 uxplay.exe，DLL 數量：{dllCount}", "核心檔案已安裝。");
    }

    private DiagnosticCheck CheckBonjour(bool isStreaming)
    {
        if (isStreaming)
        {
            return Ok("Bonjour / mDNS", "iPhone 已經找到並連上接收器", "探索流程已完成。");
        }

        var service = ServiceStatus("Bonjour Service") ?? ServiceStatus("mDNSResponder");
        if (service is null)
        {
            return Blocked("Bonjour / mDNS", "未偵測到 Bonjour Service", "請重新安裝新版安裝包，安裝器會一併安裝 Bonjour/mDNS。");
        }

        if (!service.Contains("Running", StringComparison.OrdinalIgnoreCase))
        {
            return Blocked("Bonjour / mDNS", $"服務存在但狀態為 {service}", "請重新開機，或在服務管理員啟動 Bonjour Service。");
        }

        return Ok("Bonjour / mDNS", "Bonjour Service 正在執行", "iPhone 應可透過區網探索接收器。");
    }

    private DiagnosticCheck CheckNetworkProfile()
    {
        var result = RunPowerShell("(Get-NetConnectionProfile | Select-Object -First 1 -ExpandProperty NetworkCategory)");
        if (!result.Success)
        {
            return Warning("網路類型", "無法讀取網路設定", "若目前是公用網路，Windows 防火牆可能會擋住 AirPlay。");
        }

        var category = result.Output.Trim();
        return category.Equals("Public", StringComparison.OrdinalIgnoreCase)
            ? Warning("網路類型", "目前是公用網路", "建議切換成私人網路，讓區網裝置能找到這台電腦。")
            : Ok("網路類型", $"目前是 {category}", "網路類型適合區網投影。");
    }

    private DiagnosticCheck CheckFirewall(bool isStreaming)
    {
        if (isStreaming)
        {
            return Ok("Windows 防火牆", "iPhone 已建立投影連線", "防火牆沒有阻擋目前連線。");
        }

        var result = RunPowerShell("Get-NetFirewallRule -Group 'UXPlay 投影接收器' -ErrorAction SilentlyContinue | Measure-Object | Select-Object -ExpandProperty Count");
        if (!result.Success)
        {
            return Blocked("Windows 防火牆", "無法讀取防火牆規則", "請以系統管理員身分執行修復防火牆。");
        }

        if (!int.TryParse(result.Output.Trim(), out var count) || count < 7)
        {
            return Blocked("Windows 防火牆", "缺少 UXPlay 投影接收器防火牆規則", "按「修復防火牆」加入 mDNS 與 AirPlay 所需連接埠。");
        }

        return Ok("Windows 防火牆", $"已找到 {count} 條 UXPlay 投影接收器規則", "必要連接埠已放行。");
    }

    private DiagnosticCheck CheckUxPlayProcess()
    {
        var running = GetInstalledUxPlayProcesses().Any();
        return running
            ? Ok("UxPlay 執行狀態", "uxplay.exe 正在執行", "可以從 iPhone 控制中心尋找投影裝置。")
            : Blocked("UxPlay 執行狀態", "uxplay.exe 尚未執行", "請按「重啟投影」啟動接收器。");
    }

    private DiagnosticCheck CheckPorts()
    {
        var listeners = IPGlobalProperties.GetIPGlobalProperties().GetActiveTcpListeners();
        var tcpPorts = listeners.Select(p => p.Port).ToHashSet();
        var expected = new[] { 7000, 7001, 7100 };
        var missing = expected.Where(p => !tcpPorts.Contains(p)).ToArray();

        if (missing.Length == expected.Length)
        {
            return Warning("AirPlay TCP 連接埠", "尚未看到 7000/7001/7100 正在監聽", "若 UxPlay 尚未啟動，這是正常的。啟動後再重新檢測。");
        }

        if (missing.Length > 0)
        {
            return Warning("AirPlay TCP 連接埠", $"缺少：{string.Join(", ", missing)}", "可能已有其他程式佔用，或 UxPlay 尚未完整啟動。");
        }

        return Ok("AirPlay TCP 連接埠", "7000/7001/7100 已在監聽", "AirPlay 控制連線已就緒。");
    }

    private void StartUxPlay()
    {
        if (GetInstalledUxPlayProcesses().Any())
        {
            RefreshDiagnostics();
            return;
        }

        if (!File.Exists(UxPlayPath))
        {
            MessageBox.Show("找不到 bin\\uxplay.exe，請先重新安裝或放入 runtime 檔案。", "無法啟動", MessageBoxButtons.OK, MessageBoxIcon.Warning);
            RefreshDiagnostics();
            return;
        }

        Directory.CreateDirectory(Path.GetDirectoryName(_logPath)!);
        var startInfo = new ProcessStartInfo
        {
            FileName = UxPlayPath,
            Arguments = $"-n \"{GetReceiverName()}\" -nh -p -vs d3d11videosink",
            WorkingDirectory = Path.GetDirectoryName(UxPlayPath)!,
            UseShellExecute = false,
            CreateNoWindow = true,
            RedirectStandardOutput = true,
            RedirectStandardError = true,
        };
        var binDir = Path.GetDirectoryName(UxPlayPath)!;
        var pluginDir = Path.Combine(_appRoot, "lib", "gstreamer-1.0");
        var existingPath = Environment.GetEnvironmentVariable("PATH") ?? string.Empty;
        startInfo.Environment["PATH"] = $"{binDir};{_appRoot};{existingPath}";
        if (Directory.Exists(pluginDir))
        {
            startInfo.Environment["GST_PLUGIN_PATH"] = pluginDir;
            startInfo.Environment["GST_PLUGIN_SYSTEM_PATH"] = pluginDir;
        }

        var process = new Process { StartInfo = startInfo, EnableRaisingEvents = true };
        process.OutputDataReceived += (_, e) => AppendLog(e.Data);
        process.ErrorDataReceived += (_, e) => AppendLog(e.Data);
        process.Start();
        process.BeginOutputReadLine();
        process.BeginErrorReadLine();

        Thread.Sleep(800);
        RefreshDiagnostics();
    }

    private void StopUxPlay()
    {
        foreach (var process in GetInstalledUxPlayProcesses())
        {
            try
            {
                process.Kill(entireProcessTree: true);
                process.WaitForExit(3000);
            }
            catch
            {
                // 盡力停止；若仍有殘留狀態，檢測頁會顯示。
            }
        }

        RefreshDiagnostics();
    }

    private void RestartUxPlay()
    {
        StopUxPlay();
        StartUxPlay();
    }

    private ConnectionSnapshot ReadConnectionSnapshot()
    {
        if (!File.Exists(_logPath))
        {
            return new ConnectionSnapshot(false, null);
        }

        try
        {
            var lines = File.ReadLines(_logPath).TakeLast(300).ToArray();
            var lastStart = Array.FindLastIndex(lines, line => line.Contains("Initialized server socket", StringComparison.OrdinalIgnoreCase));
            var startIndex = Math.Max(0, lastStart);
            var recent = lines.Skip(startIndex).ToArray();
            var closeIndex = Array.FindLastIndex(recent, line =>
                line.Contains("Connection closed", StringComparison.OrdinalIgnoreCase)
                || line.Contains("running is no longer true", StringComparison.OrdinalIgnoreCase));
            var streamIndex = Array.FindLastIndex(recent, line =>
                line.Contains("Begin streaming", StringComparison.OrdinalIgnoreCase)
                || line.Contains("starting mirroring", StringComparison.OrdinalIgnoreCase));

            if (streamIndex < 0 || closeIndex > streamIndex)
            {
                return new ConnectionSnapshot(false, null);
            }

            var requestLine = recent.Take(streamIndex + 1)
                .LastOrDefault(line => line.Contains("connection request from", StringComparison.OrdinalIgnoreCase));
            var deviceName = ExtractDeviceName(requestLine);
            return new ConnectionSnapshot(true, deviceName);
        }
        catch
        {
            return new ConnectionSnapshot(false, null);
        }
    }

    private static string? ExtractDeviceName(string? requestLine)
    {
        if (string.IsNullOrWhiteSpace(requestLine))
        {
            return null;
        }

        var match = Regex.Match(requestLine, "connection request from (?<name>.+?) \\(");
        if (!match.Success)
        {
            return null;
        }

        return match.Groups["name"].Value.Trim();
    }

    private void RepairFirewall()
    {
        var script = string.Join("; ", new[]
        {
            "Get-NetFirewallRule -Group 'UXPlay 投影接收器' -ErrorAction SilentlyContinue | Remove-NetFirewallRule",
            "New-NetFirewallRule -Group 'UXPlay 投影接收器' -DisplayName 'UXPlay mDNS UDP 5353' -Direction Inbound -Action Allow -Protocol UDP -LocalPort 5353 -Profile Any -ErrorAction SilentlyContinue",
            "New-NetFirewallRule -Group 'UXPlay 投影接收器' -DisplayName 'UXPlay AirPlay TCP 7000' -Direction Inbound -Action Allow -Protocol TCP -LocalPort 7000 -Profile Any -ErrorAction SilentlyContinue",
            "New-NetFirewallRule -Group 'UXPlay 投影接收器' -DisplayName 'UXPlay AirPlay TCP 7001' -Direction Inbound -Action Allow -Protocol TCP -LocalPort 7001 -Profile Any -ErrorAction SilentlyContinue",
            "New-NetFirewallRule -Group 'UXPlay 投影接收器' -DisplayName 'UXPlay AirPlay TCP 7100' -Direction Inbound -Action Allow -Protocol TCP -LocalPort 7100 -Profile Any -ErrorAction SilentlyContinue",
            "New-NetFirewallRule -Group 'UXPlay 投影接收器' -DisplayName 'UXPlay AirPlay UDP 6000' -Direction Inbound -Action Allow -Protocol UDP -LocalPort 6000 -Profile Any -ErrorAction SilentlyContinue",
            "New-NetFirewallRule -Group 'UXPlay 投影接收器' -DisplayName 'UXPlay AirPlay UDP 6001' -Direction Inbound -Action Allow -Protocol UDP -LocalPort 6001 -Profile Any -ErrorAction SilentlyContinue",
            "New-NetFirewallRule -Group 'UXPlay 投影接收器' -DisplayName 'UXPlay AirPlay UDP 7011' -Direction Inbound -Action Allow -Protocol UDP -LocalPort 7011 -Profile Any -ErrorAction SilentlyContinue"
        });

        Process.Start(new ProcessStartInfo
        {
            FileName = "powershell.exe",
            Arguments = $"-NoProfile -ExecutionPolicy Bypass -Command \"{script}\"",
            Verb = "runas",
            UseShellExecute = true,
        });

        MessageBox.Show("已送出防火牆修復指令。若跳出 UAC，請按允許，完成後再按重新檢測。", "防火牆修復", MessageBoxButtons.OK, MessageBoxIcon.Information);
    }

    private Control CreateCheckRow(DiagnosticCheck check)
    {
        var contentWidth = GetCheckRowWidth();
        var borderColor = check.Status switch
        {
            CheckStatus.Ok => Color.FromArgb(38, 142, 91),
            CheckStatus.Warning => Color.FromArgb(176, 116, 21),
            _ => Color.FromArgb(196, 54, 54),
        };

        var row = new Panel
        {
            Dock = DockStyle.Fill,
            Height = 112,
            Margin = new Padding(0, 0, 12, 12),
            BackColor = Color.White,
        };

        row.Paint += (_, e) =>
        {
            using var pen = new Pen(Color.FromArgb(225, 228, 233));
            e.Graphics.DrawRectangle(pen, 0, 0, row.Width - 1, row.Height - 1);
            using var accent = new SolidBrush(borderColor);
            e.Graphics.FillRectangle(accent, 0, 0, 6, row.Height);
        };

        var stepBadge = new Label
        {
            Text = check.StepNumber > 0 ? check.StepNumber.ToString() : "",
            BackColor = borderColor,
            ForeColor = Color.White,
            Font = new Font("Microsoft JhengHei UI", 13, FontStyle.Bold),
            Location = new Point(22, 20),
            Size = new Size(42, 42),
            TextAlign = ContentAlignment.MiddleCenter,
        };
        row.Controls.Add(stepBadge);

        var status = new Label
        {
            Text = check.Status switch
            {
                CheckStatus.Ok => "成功",
                CheckStatus.Warning => "需留意",
                _ => "阻塞",
            },
            ForeColor = borderColor,
            Font = new Font("Microsoft JhengHei UI", 10, FontStyle.Bold),
            Location = new Point(22, 68),
            Size = new Size(66, 24),
            TextAlign = ContentAlignment.MiddleCenter,
        };
        row.Controls.Add(status);

        var title = new Label
        {
            Text = check.Title,
            Font = new Font("Microsoft JhengHei UI", 13, FontStyle.Bold),
            Location = new Point(104, 14),
            Size = new Size(230, 30),
        };
        row.Controls.Add(title);

        var details = new Label
        {
            Text = check.Details,
            Font = new Font("Microsoft JhengHei UI", 9.5f),
            ForeColor = Color.FromArgb(48, 54, 65),
            Location = new Point(104, 44),
            Size = new Size(contentWidth - 132, 25),
            Anchor = AnchorStyles.Left | AnchorStyles.Top | AnchorStyles.Right,
        };
        row.Controls.Add(details);

        var action = new Label
        {
            Text = check.Action,
            Font = new Font("Microsoft JhengHei UI", 9.25f),
            ForeColor = Color.FromArgb(94, 102, 116),
            Location = new Point(104, 72),
            Size = new Size(contentWidth - 132, 30),
            Anchor = AnchorStyles.Left | AnchorStyles.Top | AnchorStyles.Right,
        };
        row.Controls.Add(action);

        return row;
    }

    private int GetCheckRowWidth()
    {
        var availableWidth = _checksPanel.ClientSize.Width - SystemInformation.VerticalScrollBarWidth - 24;
        return Math.Max(720, availableWidth);
    }

    private static string GetReceiverName()
    {
        return Environment.GetEnvironmentVariable("UXPLAY_RECEIVER_NAME")
            ?? $"{Environment.MachineName}-AirPlay";
    }

    private static string? ServiceStatus(string name)
    {
        var result = RunPowerShell($"Get-Service -Name '{name}' -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Status");
        return result.Success && !string.IsNullOrWhiteSpace(result.Output) ? result.Output.Trim() : null;
    }

    private IEnumerable<Process> GetInstalledUxPlayProcesses()
    {
        var expectedPath = Path.GetFullPath(UxPlayPath);
        foreach (var process in Process.GetProcessesByName("uxplay"))
        {
            string? processPath = null;
            try
            {
                processPath = process.MainModule?.FileName;
            }
            catch
            {
                process.Dispose();
            }

            if (processPath is not null && Path.GetFullPath(processPath).Equals(expectedPath, StringComparison.OrdinalIgnoreCase))
            {
                yield return process;
            }
        }
    }

    private static CommandResult RunPowerShell(string command)
    {
        try
        {
            var psi = new ProcessStartInfo
            {
                FileName = "powershell.exe",
                Arguments = $"-NoProfile -ExecutionPolicy Bypass -Command \"{command}\"",
                UseShellExecute = false,
                RedirectStandardOutput = true,
                RedirectStandardError = true,
                CreateNoWindow = true,
            };

            using var process = Process.Start(psi);
            if (process is null)
            {
                return new CommandResult(false, string.Empty, "無法啟動 PowerShell");
            }

            var output = process.StandardOutput.ReadToEnd();
            var error = process.StandardError.ReadToEnd();
            if (!process.WaitForExit(7000))
            {
                process.Kill(entireProcessTree: true);
                return new CommandResult(false, output, "PowerShell 指令逾時。");
            }
            return new CommandResult(process.ExitCode == 0, output, error);
        }
        catch (Exception ex)
        {
            return new CommandResult(false, string.Empty, ex.Message);
        }
    }

    private void AppendLog(string? line)
    {
        if (string.IsNullOrWhiteSpace(line))
        {
            return;
        }

        lock (_logLock)
        {
            Directory.CreateDirectory(Path.GetDirectoryName(_logPath)!);
            File.AppendAllText(_logPath, $"[{DateTime.Now:yyyy-MM-dd HH:mm:ss}] {line}{Environment.NewLine}");
        }
    }

    private static DiagnosticCheck Ok(string title, string details, string action) => new(0, CheckStatus.Ok, title, details, action);
    private static DiagnosticCheck Warning(string title, string details, string action) => new(0, CheckStatus.Warning, title, details, action);
    private static DiagnosticCheck Blocked(string title, string details, string action) => new(0, CheckStatus.Blocked, title, details, action);
}

public enum CheckStatus
{
    Ok,
    Warning,
    Blocked,
}

public sealed record DiagnosticCheck(int StepNumber, CheckStatus Status, string Title, string Details, string Action);
public sealed record CommandResult(bool Success, string Output, string Error);
public sealed record ConnectionSnapshot(bool IsStreaming, string? DeviceName);
