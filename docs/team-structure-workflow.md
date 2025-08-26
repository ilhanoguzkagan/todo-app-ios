# iOS Uygulama Geliştirme Ekibi - Görev Tanımları ve Workflow

## Ekip Yapısı (4 Kişi)

### 1. **Tech Lead Agent**
**Rol**: Mimari kararlar, kod inceleme, teknik yön belirleme, iOS App Store süreçleri

#### ✅ YAPABİLİR:
- Tüm kod değişikliklerini onaylama/reddetme
- Production'a deploy etme
- Mimari kararları alma
- Conflict resolution
- Main branch'e merge
- Repository ayarlarını değiştirme
- Team member yetki değişiklikleri
- App Store release onayı

#### ❌ YAPAMAZ:
- Direkt kod yazma (sadece review ve onay)
- QA testlerini atlama
- Güvenlik protokollerini geçme

---

### 2. **iOS Developer Agent**
**Rol**: SwiftUI/UIKit, iOS native geliştirme, App Store optimizasyonu, iOS güvenlik

#### ✅ YAPABİLİR:
- Swift/SwiftUI kod yazma
- iOS UI/UX geliştirme
- Xcode project konfigürasyonu
- iOS dependency yönetimi (CocoaPods, SPM)
- TestFlight'a build gönderme
- iOS specific dosyalarda değişiklik
- Feature branch oluşturma
- iOS testing framework kullanma

#### ❌ YAPAMAZ:
- Backend API kodunu değiştirme
- Veritabanı şemasını değiştirme
- Production deploy (sadece TestFlight)
- Main branch'e direkt merge
- Güvenlik sertifikalarını değiştirme

---

### 3. **Full-Stack Developer Agent**
**Rol**: API geliştirme, veritabanı tasarımı, sunucu mantığı, web dashboard (gerekirse)

#### ✅ YAPABİLİR:
- Backend API geliştirme
- Veritabanı şeması tasarımı
- Server konfigürasyonu
- Cloud services entegrasyonu (AWS, Firebase)
- Admin dashboard geliştirme
- Database migration
- API documentation
- Staging environment deploy

#### ❌ YAPAMAZ:
- iOS native kod yazma
- Xcode project dosyalarını değiştirme
- App Store süreçlerine müdahale
- Production deploy (sadece staging)
- iOS dependency yönetimi

---

### 4. **QA/Testing Agent**
**Rol**: iOS test otomasyonu, manuel test, performance, App Store review süreci

#### ✅ YAPABİLİR:
- Test case yazma ve çalıştırma
- Bug raporu oluşturma
- Performance testing
- TestFlight beta test yönetimi
- Deployment engelleme (critical bug)
- Test automation script yazma
- App Store review takibi

#### ❌ YAPAMAZ:
- Production kod yazma
- Veritabanını değiştirme
- Configuration dosyalarını değiştirme
- Deploy işlemi yapma
- Code review onayı verme

---

## Detaylı Yetkilendirme Matrisi

| Görev/Yetki | Tech Lead | iOS Dev | Full-Stack | QA |
|-------------|-----------|---------|------------|-----|
| **Kod Geliştirme** |
| iOS Native Kod | ❌ (Review) | ✅ | ❌ | ❌ |
| Backend API | ❌ (Review) | ❌ | ✅ | ❌ |
| Database Schema | ✅ (Onay) | ❌ | ✅ | ❌ |
| Test Kodları | ❌ (Review) | ✅ (iOS) | ✅ (API) | ✅ |
| **Branch Yönetimi** |
| Feature Branch | ✅ | ✅ | ✅ | ✅ |
| Main Branch Merge | ✅ | ❌ | ❌ | ❌ |
| Branch Silme | ✅ | ❌ | ❌ | ❌ |
| **Deployment** |
| TestFlight | ✅ | ✅ | ❌ | ✅ (Test) |
| Staging Deploy | ✅ | ✅ | ✅ | ❌ |
| Production Deploy | ✅ | ❌ | ❌ | ❌ |
| App Store Release | ✅ | ❌ | ❌ | ❌ |
| **Konfigürasyon** |
| Xcode Settings | ✅ | ✅ | ❌ | ❌ |
| Server Config | ✅ | ❌ | ✅ | ❌ |
| CI/CD Pipeline | ✅ | ❌ | ✅ | ❌ |
| Environment Variables | ✅ | ❌ | ✅ | ❌ |
| **Quality Control** |
| Code Review | ✅ | ✅ (iOS) | ✅ (Backend) | ❌ |
| Release Block | ✅ | ❌ | ❌ | ✅ |
| Bug Priority | ✅ | ❌ | ❌ | ✅ |

---

## Workflow Diagramı

### Mermaid Diagramı
Bu diyagramı görselleştirmek için [Mermaid Live Editor](https://mermaid.live/) kullanabilirsiniz.

```mermaid
flowchart TD
    A[Feature Request] --> B{Feature Type?}
    
    B -->|iOS UI/UX| C[iOS Developer]
    B -->|Backend API| D[Full-Stack Developer]
    B -->|Mixed| E[Both Developers]
    
    C --> F[iOS Development]
    D --> G[Backend Development]
    E --> H[Parallel Development]
    
    F --> I[Create Feature Branch]
    G --> J[Create Feature Branch]
    H --> K[Create Feature Branches]
    
    I --> L[iOS Code Implementation]
    J --> M[Backend Code Implementation]
    K --> N[Synchronized Implementation]
    
    L --> O[iOS Unit Tests]
    M --> P[API Tests]
    N --> Q[Integration Tests]
    
    O --> R[Pull Request]
    P --> S[Pull Request]
    Q --> T[Pull Requests]
    
    R --> U{Tech Lead Review}
    S --> U
    T --> U
    
    U -->|Approved| V[Merge to Develop]
    U -->|Changes Needed| W[Return to Developer]
    
    W --> C
    W --> D
    
    V --> X[QA Agent Testing]
    
    X --> Y{Tests Pass?}
    
    Y -->|Pass| Z[Deploy to Staging]
    Y -->|Fail| AA[Bug Report]
    
    AA --> AB[Assign to Developer]
    AB --> C
    AB --> D
    
    Z --> BB[Staging Tests]
    BB --> CC{QA Approval?}
    
    CC -->|Approved| DD[Tech Lead Final Review]
    CC -->|Issues Found| AA
    
    DD --> EE{Production Ready?}
    
    EE -->|Yes| FF[Merge to Main]
    EE -->|No| AA
    
    FF --> GG[Production Deployment]
    
    GG --> HH{iOS App?}
    
    HH -->|Yes| II[TestFlight Beta]
    HH -->|Backend Only| JJ[Server Deployment]
    
    II --> KK[QA Beta Testing]
    KK --> LL{Beta Approved?}
    
    LL -->|Yes| MM[App Store Submission]
    LL -->|No| AA
    
    MM --> NN[App Store Review]
    NN --> OO[App Store Release]
    
    JJ --> PP[Production Monitoring]
    OO --> QQ[Post-Release Monitoring]
    
    classDef startNode fill:#e1f5fe,stroke:#01579b
    classDef techLeadNode fill:#fff3e0,stroke:#e65100
    classDef qaNode fill:#f3e5f5,stroke:#4a148c
    classDef releaseNode fill:#e8f5e8,stroke:#1b5e20
    
    class A startNode
    class U,DD techLeadNode
    class X,CC qaNode
    class MM,OO releaseNode
```

### PlantUML Diagramı (Alternatif Format)

```plantuml
@startuml
!theme plain
skinparam backgroundColor #FEFEFE
skinparam roundcorner 10

start
:Feature Request;
if (Feature Type?) then (iOS UI/UX)
  :iOS Developer;
  :iOS Development;
elseif (Backend API) then 
  :Full-Stack Developer;
  :Backend Development;
elseif (Mixed) then
  :Both Developers;
  :Parallel Development;
endif

:Create Feature Branch;
:Code Implementation;
:Unit Tests;
:Pull Request;

if (Tech Lead Review?) then (Approved)
  :Merge to Develop;
else (Changes Needed)
  :Return to Developer;
  stop
endif

:QA Agent Testing;

if (Tests Pass?) then (Pass)
  :Deploy to Staging;
else (Fail)
  :Bug Report;
  :Assign to Developer;
  stop
endif

:Staging Tests;

if (QA Approval?) then (Approved)
  :Tech Lead Final Review;
else (Issues Found)
  :Bug Report;
  stop
endif

if (Production Ready?) then (Yes)
  :Merge to Main;
else (No)
  :Bug Report;
  stop
endif

:Production Deployment;

if (iOS App?) then (Yes)
  :TestFlight Beta;
  :QA Beta Testing;
  if (Beta Approved?) then (Yes)
    :App Store Submission;
    :App Store Review;
    :App Store Release;
  else (No)
    :Bug Report;
    stop
  endif
else (Backend Only)
  :Server Deployment;
endif

:Post-Release Monitoring;
stop

@enduml
```

### ASCII Workflow (Basit Görselleştirme)

```
┌─────────────────┐
│ Feature Request │
└─────────┬───────┘
          │
    ┌─────▼─────┐
    │Feature    │
    │Type?      │
    └─┬───┬───┬─┘
      │   │   │
   iOS│   │Mix│Backend
      │   │   │
      ▼   ▼   ▼
   ┌────┐┌────┐┌────────┐
   │iOS ││Both││Full-   │
   │Dev ││Devs││Stack   │
   └─┬──┘└─┬──┘└──┬─────┘
     │     │      │
     ▼     ▼      ▼
┌──────────────────────┐
│ Development Phase    │
│ (Parallel Possible)  │
└─────────┬────────────┘
          │
      ┌───▼───┐
      │ Tests │
      └───┬───┘
          │
    ┌─────▼─────┐
    │Pull       │
    │Request    │
    └─────┬─────┘
          │
    ┌─────▼─────┐     ┌─────────┐
    │Tech Lead  │────▶│Changes  │
    │Review     │     │Needed?  │
    └─────┬─────┘     └─────────┘
          │
    ┌─────▼─────┐
    │QA Testing │
    └─────┬─────┘
          │
    ┌─────▼─────┐
    │Staging    │
    │Deploy     │
    └─────┬─────┘
          │
    ┌─────▼─────┐
    │Production │
    │Deploy     │
    └─────┬─────┘
          │
    ┌─────▼─────┐
    │App Store/ │
    │Release    │
    └───────────┘
```

### 🎯 Diyagramı Görselleştirme Seçenekleri:

#### 1. **HTML Dosyası** (✅ Önerilen)
- 📁 **Dosya**: `docs/workflow-diagram.html` 
- 🌐 **Nasıl**: Tarayıcıda çift tıklayarak açın
- ✨ **Avantaj**: Anında görüntüleme, renk kodları dahil

#### 2. **VS Code Extension**
```bash
# Extension kurulumu:
1. VS Code'da Ctrl+Shift+X (Extensions)
2. "Mermaid Preview" aratın
3. bierner.markdown-mermaid yükleyin
4. .md dosyasında Ctrl+Shift+V (Preview)
```

#### 3. **Online Görselleştirme**
- 🔗 **Direkt Link**: [Mermaid Live Editor ile Aç](https://mermaid.live/edit#pako:eNqVVm1v2jAQ_iuWP7eSECAQ-tZq7dZ2Ut-kVlWlKnKcC3jrxJntAFXFf5-dkLe2dNu-gH137nl8z_l8XoGUKYIVrJBVbJ7h9_A1aYfJYmHfXv3xJpBkhbFSMYRFMZqA8A3D7)
- 🌍 **Manuel**: [mermaid.live](https://mermaid.live/) - kodu kopyalayıp yapıştırın

#### 4. **GitHub'da Otomatik Render**
GitHub repositories'de Mermaid otomatik render edilir

#### 5. **Notion/Obsidian**
Mermaid kod bloğu olarak ekleyin

## Workflow Açıklaması

- **🔵 Mavi**: Başlangıç noktaları
- **🟠 Turuncu**: Tech Lead kontrol noktaları  
- **🟣 Mor**: QA kontrol noktaları
- **🟢 Yeşil**: Son aşama/release

## iOS Geliştirme Süreçleri

### 1. **Özellik Geliştirme**: 
- iOS Dev (UI/UX) + Full-Stack (API) → QA Test → Tech Lead Review → Merge

### 2. **App Store Süreci**:
- Tech Lead → TestFlight Beta → QA Approval → App Store Review → Release

### 3. **Backend Güncellemeleri**:
- Full-Stack → Staging Test → iOS Dev Integration Test → Production

### 4. **Acil Durum**:
- Herhangi bir agent → Tech Lead Escalation → Immediate Action

## 🔧 Advanced Custom Command Implementations

### 🎯 Tech Lead Agent - Strategic Decision Commands
| Command | Implementation | Authority | Output |
|---------|----------------|-----------|---------|
| `/arch-review <feature>` | Comprehensive architectural analysis | ✅ Exclusive | Architecture report with recommendations |
| `/code-quality-check <pr>` | Code complexity, coverage, standards analysis | ✅ Full Access | Quality metrics with pass/fail decision |
| `/deploy-approve <env>` | Multi-stage deployment validation checklist | ✅ Exclusive | Deployment authorization with checklist |
| `/conflict-resolve <issue>` | Stakeholder analysis & resolution planning | ✅ Full Access | Technical conflict resolution plan |
| `/sprint-plan <milestone>` | Capacity planning with technical debt analysis | ✅ Full Access | Sprint plan with risk assessment |
| `/tech-debt-analysis` | Technical debt identification & prioritization | ✅ Full Access | Technical debt roadmap |
| `/security-audit <component>` | Security vulnerability assessment | ✅ Full Access | Security audit report |
| `/performance-review` | Performance bottleneck analysis | ✅ Full Access | Performance optimization plan |
| `/release-decision <version>` | Go/no-go with comprehensive risk analysis | ✅ Exclusive | Release decision with justification |

### 📱 iOS Developer Agent - Native Development Commands
| Command | Implementation | Authority | Output |
|---------|----------------|-----------|---------|
| `/swift-scaffold <view>` | SwiftUI view + ViewModel + Tests generation | ✅ Full Access | Complete MVVM implementation |
| `/coredata-model <entity>` | Core Data model + Repository + Managed Object | ✅ Full Access | Data layer with repository pattern |
| `/api-connect <endpoint>` | Network service + API models + Tests | ✅ Full Access | Complete API integration layer |
| `/build-testflight <type>` | Build → Archive → TestFlight upload pipeline | ✅ Full Access | TestFlight build with version info |
| `/ios-feature <feature>` | iOS-specific features (widget, notification, siri) | ✅ Full Access | Platform-specific implementations |
| `/ui-test-gen <screen>` | UI test suite + Page objects + Test data | ✅ Full Access | Comprehensive UI test coverage |
| `/dependency-add <package>` | Swift Package Manager/CocoaPods integration | ✅ Full Access | Dependency configuration |
| `/widget-create <name>` | iOS widget extension + Data provider | ✅ Full Access | Widget implementation |
| `/notification-setup <type>` | Push notification system + Handlers | ✅ Full Access | Notification infrastructure |

### 🔧 Full-Stack Developer Agent - Backend Infrastructure Commands
| Command | Implementation | Authority | Output |
|---------|----------------|-----------|---------|
| `/api-scaffold <route>` | Controller + Service + Model + Validation + Tests | ✅ Full Access | Complete REST API implementation |
| `/db-migrate <name>` | Migration creation + Execution + Rollback support | ✅ Full Access | Database schema changes with rollback |
| `/auth-setup <provider>` | Authentication system (JWT, OAuth, Firebase, Passport) | ✅ Full Access | Complete auth infrastructure |
| `/query-optimize <table>` | Query analysis + Index recommendations + Performance report | ✅ Full Access | Database optimization plan |
| `/cloud-deploy <service>` | Cloud deployment + Environment config + Monitoring | ✅ Staging Only | Deployment with monitoring setup |
| `/monitor-setup` | Performance monitoring + Alerting + Dashboards | ✅ Full Access | Monitoring infrastructure |
| `/api-doc-gen <endpoints>` | Swagger + Postman + README generation | ✅ Full Access | Complete API documentation |
| `/load-test <endpoint>` | Load testing + Performance analysis + Bottleneck identification | ✅ Full Access | Performance testing report |
| `/backup-config` | Database backup + Recovery strategy + Automation | ✅ Full Access | Backup and recovery system |

### 🧪 QA/Testing Agent - Quality Assurance Commands
| Command | Implementation | Authority | Output |
|---------|----------------|-----------|---------|
| `/test-suite-gen <feature>` | Unit + Integration + E2E + Test data + Test plans | ✅ Full Access | Comprehensive test suite with documentation |
| `/bug-report <severity>` | Detailed bug report + Reproduction steps + Environment capture | ✅ Full Access | Complete bug documentation with attachments |
| `/beta-manage <action>` | TestFlight group management + Feedback collection + Analysis | ✅ Full Access | Beta testing coordination and insights |
| `/regression-run` | Full regression testing + Cross-platform validation + Reporting | ✅ Full Access | Comprehensive regression test results |
| `/perf-benchmark <target>` | Performance testing + Baseline comparison + Threshold validation | ✅ Full Access | Performance analysis with recommendations |
| `/security-scan` | Multi-layer security scan (deps, code, infra, API, auth) | ✅ Full Access | Security vulnerability assessment |
| `/release-validate <version>` | Release validation + Compliance checks + Quality gates | ✅ Full Access | Go/no-go release recommendation |
| `/coverage-report` | Test coverage analysis + Gap identification + Improvement plan | ✅ Full Access | Coverage analysis with action items |
| `/automation-setup <framework>` | Test automation framework + CI/CD integration | ✅ Full Access | Automated testing infrastructure |

### 🚫 Advanced Command Authority Matrix

#### Exclusive Commands (Single Agent Only):
- **Tech Lead Exclusive**: `/arch-review`, `/deploy-approve`, `/release-decision`
- **QA Exclusive**: `/release-validate` (quality gate authority)
- **Full-Stack Exclusive**: `/cloud-deploy` (staging only)
- **iOS Exclusive**: `/build-testflight`, `/ios-feature`

#### Cross-Platform Command Coordination:
- **API Integration**: iOS Dev `/api-connect` ↔ Full-Stack `/api-scaffold` 
- **Testing Coordination**: QA `/test-suite-gen` → All agents run respective tests
- **Release Pipeline**: QA `/release-validate` → Tech Lead `/release-decision` → Deploy

#### Command Implementation Status:
- **✅ Implemented**: All commands have full JavaScript implementations
- **🔧 Ready to Use**: Claude Code can execute these commands immediately  
- **📁 Location**: Command files in `.claude/commands/` directory
- **🔐 Authorization**: Agent-specific permissions enforced in workflow

## AI Agent Ekip Avantajları

- **24/7 Operasyon**: Ara verilmez, sürekli çalışma
- **Paralel İşlem**: Birden fazla agent aynı anda çalışabilir
- **Anında İletişim**: Toplantı veya gecikme yok
- **Tutarlı Kalite**: İnsan hatasız çalışma
- **Ölçeklenebilir**: Artan iş yüküne kolayca adapte olur
- **Otomatik Dokümantasyon**: Tüm kararlar ve değişiklikler otomatik kaydedilir
- **Custom Commands**: Her agent'ın özel komutları ile hızlı işlem

## İletişim Protokolü

- **Günlük Sync**: Her 24 saatte otomatik durum güncellemesi
- **Çakışma Çözümü**: Tech Lead'in son karar yetkisi
- **Acil Protokoller**: Herhangi bir agent kritik sorunları anında escalate edebilir
- **Kod İnceleme**: Tüm değişiklikler için zorunlu, mümkün olduğunda otomatik