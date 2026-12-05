import UIKit

class ViewController: UIViewController {

    // Đường dẫn cho máy Jailbreak Roothide (iOS 15)
    let tweakDir = "/var/jb/Library/MobileSubstrate/DynamicLibraries/"
    let dylibName = "FFHack.dylib"
    let plistName = "com.dts.freefireth.plist"

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    func setupUI() {
        // 1. ẢNH NỀN
        let bgImage = UIImageView(frame: self.view.bounds)
        bgImage.image = UIImage(named: "bg.jpg")
        bgImage.contentMode = .scaleAspectFill
        bgImage.alpha = 0.4
        bgImage.clipsToBounds = true
        self.view.addSubview(bgImage)
        
        // Lớp phủ đen
        let darkOverlay = UIView(frame: self.view.bounds)
        darkOverlay.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        self.view.addSubview(darkOverlay)

        // 2. TIÊU ĐỀ
        let titleLabel = UILabel(frame: CGRect(x: 0, y: 120, width: view.bounds.width, height: 50))
        titleLabel.text = "OLLIE HACK MENU"
        titleLabel.textColor = .systemRed
        titleLabel.font = .boldSystemFont(ofSize: 28)
        titleLabel.textAlignment = .center
        titleLabel.shadowColor = .black
        titleLabel.shadowOffset = CGSize(width: 2, height: 2)
        view.addSubview(titleLabel)

        // 3. NÚT BẬT HACK
        let startBtn = UIButton(frame: CGRect(x: 40, y: 300, width: view.bounds.width - 80, height: 65))
        startBtn.setTitle("▶ BẬT HACK & VÀO GAME", for: .normal)
        startBtn.backgroundColor = UIColor.systemGreen.withAlphaComponent(0.9)
        startBtn.setTitleColor(.white, for: .normal)
        startBtn.titleLabel?.font = .boldSystemFont(ofSize: 18)
        startBtn.layer.cornerRadius = 15
        startBtn.layer.borderWidth = 2
        startBtn.layer.borderColor = UIColor.white.cgColor
        startBtn.addTarget(self, action: #selector(startHack), for: .touchUpInside)
        view.addSubview(startBtn)

        // 4. NÚT TẮT HACK
        let stopBtn = UIButton(frame: CGRect(x: 40, y: 400, width: view.bounds.width - 80, height: 65))
        stopBtn.setTitle("⏹ TẮT HACK & XÓA DẤU VẾT", for: .normal)
        stopBtn.backgroundColor = UIColor.systemRed.withAlphaComponent(0.9)
        stopBtn.setTitleColor(.white, for: .normal)
        stopBtn.titleLabel?.font = .boldSystemFont(ofSize: 18)
        stopBtn.layer.cornerRadius = 15
        stopBtn.layer.borderWidth = 2
        stopBtn.layer.borderColor = UIColor.white.cgColor
        stopBtn.addTarget(self, action: #selector(stopHack), for: .touchUpInside)
        view.addSubview(stopBtn)
        
        // 5. TEXT TRẠNG THÁI
        let statusLabel = UILabel(frame: CGRect(x: 0, y: 500, width: view.bounds.width, height: 30))
        statusLabel.text = "ANTICHEAT BYPASS: ACTIVE"
        statusLabel.textColor = .systemGreen
        statusLabel.font = .systemFont(ofSize: 14, weight: .bold)
        statusLabel.textAlignment = .center
        view.addSubview(statusLabel)
    }

    @objc func startHack() {
        let bundlePath = Bundle.main.bundlePath
        let srcDylib = "\(bundlePath)/\(dylibName)"
        let srcPlist = "\(bundlePath)/\(plistName)"
        
        let destDylib = "\(tweakDir)\(dylibName)"
        let destPlist = "\(tweakDir)\(plistName)"

        // Copy file và cấp quyền
        runCommand(cmd: "mkdir -p \(tweakDir)")
        runCommand(cmd: "cp \(srcDylib) \(destDylib)")
        runCommand(cmd: "cp \(srcPlist) \(destPlist)")
        runCommand(cmd: "chmod 755 \(destDylib)")
        runCommand(cmd: "chown mobile:mobile \(destDylib)")
        
        // Mở Free Fire
        if let url = URL(string: "freefire://") {
            UIApplication.shared.open(url)
        }
    }

    @objc func stopHack() {
        // Xóa sạch file
        runCommand(cmd: "rm -f \(tweakDir)\(dylibName)")
        runCommand(cmd: "rm -f \(tweakDir)\(plistName)")
        // Kill game nếu đang chạy
        runCommand(cmd: "killall -9 FreeFire")
        
        let alert = UIAlertController(title: "Đã dọn dẹp", message: "Đã xóa toàn bộ dấu vết hack.", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        self.present(alert, animated: true)
    }

    func runCommand(cmd: String) {
        let task = Process()
        task.launchPath = "/bin/sh"
        task.arguments = ["-c", cmd]
        try? task.run()
        task.waitUntilExit()
    }
}
