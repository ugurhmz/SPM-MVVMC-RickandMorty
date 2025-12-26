# 🚀 iOS Modular Architecture (Rick & Morty App)

Bu proje, **Swift Package Manager (SPM)** kullanılarak kurumsal ölçeklenebilir (Enterprise Level) bir iOS mimarisinin nasıl kurulacağını gösterir. **Monolitik** yapıdan **Modüler** yapıya geçiş için canlı bir örnektir.

### 📚 Medium Makalesi
Bu projenin adım adım yapım rehberi için Medium makalemi okuyabilirsiniz:
**https://ugurhamzaoglu.medium.com/iosta-swift-package-manager-spm-ile-modüler-mimari-kurulumu-monolitten-kurumsal-yapıya-uikit-5671ae7cd0da**

### 🛠 Kullanılan Teknolojiler
* **Dil:** Swift 6
* **UI:** UIKit (Programmatic - Storyboard Yok)
* **Mimari:** Modüler Mimari (Modular Architecture)
* **Paket Yöneticisi:** SPM (Local Packages)
* **Network:** Alamofire
* **Layout:** SnapKit
* **Görsel İndirme:** Kingfisher


### 🏗 Modüler Yapı (Folder Structure)
Proje fiziksel olarak 3 ana pakete ayrılmıştır:
* 📦 **RMCore:** Network katmanı, Modeller ve Yardımcı araçlar.
* 🎨 **RMUI:** Tasarım sistemi, Renkler, Fontlar ve Reusable View'lar.
* 📱 **RMFeatures:** Ana uygulama ekranları (Home, Detail vb.) ve iş mantığı.

### 📸 Ekran Görüntüsü
*<img width="1076" height="828" alt="Screenshot 2025-12-26 at 23 06 40" src="https://github.com/user-attachments/assets/9d0da578-23f4-4ad4-bd4d-8f9ecbd7af83" />*
<br>
<img width="319" height="870" alt="Screenshot 2025-12-26 at 23 17 07" src="https://github.com/user-attachments/assets/0c32c498-26a6-4100-af2a-1f1cce703d19" />
