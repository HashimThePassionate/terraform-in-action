# 1. A Brief Overview Of Terraform

<details>
<summary><h4>📑 Table of Contents</h4></summary>

* [**1. A Brief Overview Of Terraform**](#1-a-brief-overview-of-terraform)
  * [This Chapter Covers](#this-chapter-covers)
* [**1.1 Infrastructure As Code**](#11-infrastructure-as-code)
  * [1.1.1 Software Development Practices With IaC](#111-software-development-practices-with-iac)
  * [1.1.2 Repeatability And Shareability](#112-repeatability-and-shareability)
  * [1.1.3 Continuous Integration And Deployment](#113-continuous-integration-and-deployment)
* [**1.2 Terraform Overview**](#12-terraform-overview)
  * [1.2.1 Terraform Language](#121-terraform-language)
  * [1.2.2 Terraform CLI And Core](#122-terraform-cli-and-core)
  * [1.2.3 Providers](#123-providers)
  * [1.2.4 Vendors](#124-vendors)
  * [1.2.5 Backends](#125-backends)
  * [1.2.6 Workspaces](#126-workspaces)
* [**1.3 Declarative Languages**](#13-declarative-languages)
  * [1.3.1 Declarative Vs. Imperative Languages](#131-declarative-vs-imperative-languages)
  * [1.3.2 Dependency Resolution](#132-dependency-resolution)
  * [1.3.3 Pitfalls Of Declarative Languages](#133-pitfalls-of-declarative-languages)
* [**1.4 Terraform Deployment Flow**](#14-terraform-deployment-flow)
  * [1.4.1 Change Desired](#141-change-desired)
  * [1.4.2 Init](#142-init)
    * [Hissa 1: `terraform { ... }` — Rules aur Zaroori Cheezein](#hissa-1-terraform----rules-aur-zaroori-cheezein)
    * [Hissa 2: `provider "aws" { ... }` — Kis Jagah Kaam Karna Hai?](#hissa-2-provider-aws----kis-jagah-kaam-karna-hai)
    * [Hissa 3: `data "..." "..." { ... }` — Pehle Se Maujood Cheezein Dhondna](#hissa-3-data------pehle-se-maujood-cheezein-dhondna)
      * [3A. Default Network (`aws_vpc`) Dhondna](#3a-default-network-aws_vpc-dhondna)
      * [3B. Us Network Ke Andar Sub-Hisse (`aws_subnets`) Dhondna](#3b-us-network-ke-andar-sub-hisse-aws_subnets-dhondna)
      * [3C. Ubuntu Operating System Ki Image (`aws_ami`) Dhondna](#3c-ubuntu-operating-system-ki-image-aws_ami-dhondna)
    * [Hissa 4: `resource "..." "..." { ... }` — Asal Naya Computer (EC2) Banana](#hissa-4-resource------asal-naya-computer-ec2-banana)
    * [Hissa 5: `output "..." { ... }` — Kaam Hone Ke Baad Natija Dikhana](#hissa-5-output----kaam-hone-ke-baad-natija-dikhana)
  * [1.4.3 Plan](#143-plan)
  * [1.4.4 Apply](#144-apply)
* [**1.5 What Are People Using This For?**](#15-what-are-people-using-this-for)
  * [1.5.1 Machine Learning Training](#151-machine-learning-training)
  * [1.5.2 API And Web Services](#152-api-and-web-services)
  * [1.5.3 Single Sign-On Authentication Structure](#153-single-sign-on-authentication-structure)
  * [1.5.4 Rapid Prototyping](#154-rapid-prototyping)
* [**1.6 Terraform And OpenTofu**](#16-terraform-and-opentofu)
  * [1.6.1 HashiCorp's History With Open Source](#161-hashicorps-history-with-open-source)
  * [1.6.2 HashiCorp License Changes](#162-hashicorp-license-changes)
  * [1.6.3 Community Reactions](#163-community-reactions)
  * [1.6.4 OpenTofu Fork](#164-opentofu-fork)
  * [1.6.5 OpenTofu And Terraform Compatibility](#165-opentofu-and-terraform-compatibility)
  * [1.6.6 Using OpenTofu](#166-using-opentofu)
* [**Summary**](#summary)

</details>


Yeh kitaab ke pehle chapter ka aaghaz hai jahan writer **Robert Hafner** apni zati kahani aur tajurbe se yeh samjhate hain ke **Terraform** kya hai, yeh kyun banaya gaya, aur is ne cloud par kaam karne ka tareeqa hamesha ke liye kaise badal kar rakh diya.

### This Chapter Covers

Is pehle chapter mein aap ko niche diye gaye paanch buniyadi topics sikhaye jayenge:

* **Infrastructure As Code:** Is ka matlab hai ke cloud par servers, networks, aur databases ko haath se click karke banane ke bajaye ek sada computer file mein code ki shakal mein likhna.
* **Basic Terraform Components:** Terraform kin buniyadi hisson aur files se mil kar banta hai aur woh aapas mein kaise kaam karte hain.
* **Declarative Languages And Graphs:** Terraform ki zaban kis tarah sirf aap ki aakhri khwahish (end result) poochti hai aur khud ek naqsha (graph) bana kar samajhti hai ke kaun si cheez pehle banani hai aur kaun si baad mein.
* **The Terraform Deployment Workflow:** Code likhne se lekar cloud par asli resources banane aur tabdeel karne tak ke tamam marahil (steps) kya hote hain.
* **The Relationship Between Terraform And OpenTofu:** Terraform aur us ke open-source naye saathi **OpenTofu** ke darmiyan kya rishta hai aur yeh dono kaise jure hue hain.


Writer apni baat ek haqeeqi tajurbe se shuru karte hain. Woh batate hain ke jab unhon ne pehli baar **Amazon Web Services (AWS)** par ek **Virtual Private Cloud (VPC)** banaya—jo ke AWS ka ek aisa tareeqa (abstraction) hai jis ke zariye aap cloud ke andar apna ek alag, mehfooz, aur private network banate hain taake aap ke servers baqi dunya aur doosre users ke networks se alag-thalag (isolate) rahein—toh unhon ne yeh poora kaam **haath se (manually)** kiya tha. Yani AWS ki website (console) par ja kar ek-ek button khud dabaya aur har setting khud ki. Is ek network ko taiyar karne mein unhein **kai din** lag gaye thay.

Writer aage batate hain ke waqt ke sath jab unhein AWS ke system ka acha khasa tajurba ho gaya aur woh is kaam ke maahir ho gaye, tab bhi ek aisa VPC haath se banane aur set karne mein unhein **kai ghante** lag jate thay jo company ke **suggested best practices** (yani security aur mazbooti ke behtareen usoolon) par poora utarta ho. Haath se kaam karne mein waqt bhi bohat zaya hota tha aur har baar ek jaisi safai aur durustgi rakhna bhi mushkil hota tha.

Phir jab writer ne pehli baar **Terraform** ke baare mein jana, toh unhon ne usi mushkil kaam—yani wahi VPC banane—ko Terraform ke zariye karne ka faisla kiya. Writer ke liye Terraform pehla **Infrastructure as Code (IaC)** tool tha. Bilkul aasan alfaz mein samjhein toh **Infrastructure as Code** ka matlab yeh hai ke jis tarah hum computer ko koi kaam karne ke liye code likh kar dete hain, bilkul usi tarah cloud ke servers aur networks ko haath se banane ke bajaye ek sada si programming language mein likh dena. Terraform ne writer se yeh wada kiya ke aap bas ek aasan zaban mein apna infrastructure (jaise ke VPC) define kar dein, aur phir cloud par ja kar usay khud banane ki sari zimmedari Terraform khud utha lega. Chunanche, haath se ek-ek cheez banane ke bajaye writer ne Terraform ki apni zaban mein code likha aur us mein tafseel se bataya ke unhein kaisa VPC chahiye aur us ke andar kaun-kaun se zaroori hissay (components, jaise subnets, route tables, aur gateways) hone chahiye.

Jab writer ne pehli baar us code ko chalaya (run kiya), toh woh nateeja dekh kar **hairan reh gaye (blown away)**. Terraform ne us ek mazboot aur **highly available VPC structure** (aisa network dhancha jo kisi ek data center mein kharabi aane par bhi band na ho) ko banane ke liye **70 se zyada alag-alag cloud resources** khud-ba-khud launch kar diye, aur yeh poora kaam us ne **sirf taqreeban ek minute** mein mukammal kar diya.

Us din ke baad se jab bhi writer ko kisi naye VPC ki zaroorat parti, toh unhein dubara sar-dard lene ki zaroorat nahi rehti thi—bas wahi likha hua code dubara istemal (reuse) karna hota tha. Jo kaam pehle ghanton ka waqt leta tha, ab woh ek mamooli aur baghair soche samjhe hone wali baat (**afterthought**) ban chuka tha. Aur sab se barh kar yeh ke ab woh mushkil kaam achanak behad **aasan** ho gaya tha.

Is tabdeeli ka company aur team par fauran aur bohat bara faida nazar aaya:
* **Non-Networking Developers Ki Khud-Mukhtari:** Woh software developers jinhein networking ki bareekiyon (jaise IP addresses, routing tables, ya firewall rules) ka bilkul ilm nahi tha, woh bhi ab kisi network specialist ka intezar kiye baghair khud se apna poora VPC bana (**spin up**) sakte thay.
* **Building Blocks Ki Tarah Reuse:** Poora infrastructure ab chote-chote **building blocks** (bilkul bachon ke khelne wale Lego blocks ki tarah) mein badal gaya tha jinhein aap baar-baar jor kar bilkul alag-alag qism ke systems ke liye istemal kar sakte thay.
* **Quality Mein Musalsal Behtari:** Is se systems ka mayar (quality) bhi khud-ba-khud behtar hone laga. Agar kisi ek project ki team ne us VPC ke code block (module) mein koi behtari ki ya security ka koi naya usool shamil kiya, toh woh behtari khud-ba-khud (**cascade out**) baqi tamam projects tak bhi pahunch jati thi jo wahi building block istemal kar rahe thay. Isi tarah agar kisi ek shakhs ko VPC module mein koi naya feature chahiye hota, toh ek baar banne ke baad woh feature poori company ke har project ke liye dastiyab ho jata tha.

Writer batate hain ke Terraform ki wajah se un companies mein jahan unhon ne kaam kiya, kaam karne ke tareeqe aur soch mein ek aur bohat bari tabdeeli (**culture shift**) aayi. Jaise hi kisi company mein Terraform aata hai, wahan ke tamam systems **reproducible** ban jate hain. **Reproducible** hone ka sada matlab yeh hai ke agar aap ne Terraform ke zariye ek poora software platform banaya hai, toh aap jab chahein aur jitni chahein us platform ki bilkul **ek jaisi doosri copy** nihayat aasani se bana sakte hain.

Is ka sab se bara asar testing ke tareeqe par para:
* **Single Test Environment Ka Khatma:** Pehle companies mein poore product ki testing ke liye sirf ek hi mushtarka (**single**) test environment hota tha jahan tamam developers ko apni baari ka intezar karna parta tha ya ek ki tabdeeli se doosre ka kaam kharab hota tha. Lekin Terraform aane ke baad har developer jab chahe apna alag environment khud bana sakta tha.
* **Asli System Jaisa Mahol:** Developers jab naye features par kaam karte thay, toh un ke paas poora asli system (**entire real system**) apni aankhon ke samne aur apne control mein maujood hota tha.
* **Azaadana Tajurbat (Experimentation):** Agar kisi developer ko system mein koi naya tajurba (**experiment**) karna hota, toh woh bina kisi khauf ke apne alag environment par woh tabdeeliyaan lagoo (**apply**) kar sakta tha aur apni marzi se baar-baar un mein behtari la (**iterate on them at will**) sakta tha.

Aakhir mein writer is kitaab ka asal maqsad bayan karte hain. Woh kehte hain ke is kitaab ka maqsad aap ko Terraform istemal karna sikhana hai taake aap bhi yeh tamam faide apne projects mein la sakein. Kitaab ki tarteeb kuch yun hogi ke pehle bilkul buniyadi cheezon (**basics**) se shuru kiya jayega taake aap fauran Terraform ka faida uthana shuru kar sakein, aur phir aahista-aahista is ilm ko barha kar mushkil aur **advanced topics** tak le jaya jayega. Is ke ilawa writer yeh bhi wazeh karte hain ke is kitaab mein **OpenTofu**—jo ke Terraform ka hi ek **open source fork** hai (yani Terraform ke purane open-source code se alag ho kar banaya gaya ek naya muft aur azaad version)—ki mukammal support aur misalein bhi shamil hongi, aur is fork ke banne ki poori tareekh (**history**) isi chapter mein aage chal kar tafseel se samjhayi jayegi.

---

# 1.1 Infrastructure As Code

**Infrastructure as Code (IaC)** technology ki ek khaas qism (category) hai jo developers ko is qabil banati hai ke woh bilkul software coding ke tareeqon aur usoolon ko istemal karte hue cloud infrastructure (jaise servers, networks, aur databases) tayyar (**provision**) kar sakein. Yani ab cloud par cheezein banane ke liye website par ja kar mouse se clicks karne ke bajaye ek file mein code likha jata hai.

Writer wazeh karte hain ke dunya mein **Terraform** akela IaC tool nahi hai, balkay is maidan mein aur bhi tools maujood hain jinhein do bari qismon mein samjha ja sakta hai:

* **Vendor-Agnostic Frameworks:** Aise tools jo kisi ek cloud company ke paband nahi hote. Writer is ki misal **Pulumi** dete hain, jo ek aisa framework hai jo mukhtalif cloud providers ke sath kaam kar sakta hai.
* **Vendor-Specific Solutions:** Aise tools jo sirf ek hi cloud company ke liye banaye gaye hote hain aur kisi doosre cloud par nahi chal sakte. Is ki misalon mein **AWS CloudFormation** (jo sirf Amazon Web Services par chalta hai) aur **GCP Deployment Manager** (jo sirf Google Cloud Platform par chalta hai) shamil hain.

Is sab ke bawajood, jab bhi Infrastructure as Code ki baat aati hai toh **Terraform** ko poori industry mein ek **standard** (yani sab se maana hua aur buniyadi miyaar) samjha jata hai. Writer is ki teen bari wajuhat bayan karte hain:

1. **Pukhtagi Aur Coverage:** Terraform sab se zyada pukhta (**mature**) projects mein se ek hai aur is ki **coverage** sab se zyada hai—yani yeh taqreeban har bade aur chote cloud provider aur service ko support karta hai.
2. **Single Vendor Ki Qaid Se Azaadi:** CloudFormation jaise vendor-specific systems ke bar-aks, Terraform sirf ek hi cloud vendor ke sath kaam karne ka paband nahi hai. Aap ek hi tool seekh kar AWS, Google Cloud, Azure, aur mazeed sainkron services ko chala sakte hain.
3. **Custom Declarative Language:** Terraform apni ek khaas banayi hui **declarative language** istemal karta hai, jis mein aap sirf yeh batate hain ke aap ko aakhri nateeje mein kya chahiye. Yeh khasoosiyat Terraform ko doosre frameworks ke muqable mein istemal karne mein bohat zyada aasan banati hai.

Is ke baad writer samjhate hain ke IaC achanak wajood mein nahi aaya, balkay yeh computer systems ko sambhalne (**manage** karne) ke tareeqon mein aane wali ek qudrati tarraqqi (**natural evolution**) hai. Is safar ke char marahil (stages) kuch yun thay:

* **Daur-e-Awwal (Individual Machines):** Ek waqt aisa tha jab har ek computer machine (server) ko us ke kaam ke mutabiq alag-alag (**individually**) tayyar aur configure kiya jata tha. Us daur mein **System Admins** (jo servers ko sambhalte hain) aapas mein choti-moti scripts ya likhe hue tutorials share kar lete thay, lekin zyada tar waqt woh seedha har machine par ja kar khud kaam karte thay.
* **Cloud Computing Aur Scaling Ka Masla:** Jaise-jaise **cloud computing** maqbool hoti gayi aur 2-4 servers ke bajaye sainkron aur hazaron servers ki zaroorat parne lagi, toh haath se ek-ek machine par ja kar kaam karne ka yeh purana tareeqa bilkul nakam ho gaya—yani yeh **scale** nahi kar saka (bade paimane par kaam karne ke qabil nahi raha).
* **Configuration Management Aur Golden Images:** Is masle ko hal karne ke liye pehle **Configuration Management Tools** jaise ke **Puppet** aur **Chef** banaye gaye, jin ka kaam yeh tha ke pehle se maujood bari tadad mein machines ke andar ja kar un ki settings aur software ko ek sath configure karein. Is ke sath hi **Packer** jaise tools banaye gaye jo ek machine ki mukammal tayyar shuda tasveer ya template (jise **Golden Image** kehte hain) bana lete thay taake usi image ko baar-baar copy karke nayi machines mein istemal kiya ja sake.
* **IaC Frameworks Ka Agla Qadam:** **IaC frameworks** (jaise Terraform) is safar mein ek qadam aur aage barhte hain. Yeh sirf ek machine ke andar ki settings ya image tak mehdood nahi rehte, balkay pooray ke pooray platforms (networks, load balancers, databases, servers, aur security rules sab ko milakar) ko code ki shakal (**codified**) mein likhne aur baar-baar deploy karne ki taqat dete hain.


## 1.1.1 Software Development Practices With IaC

IaC ke itna pasand kiye jane aur is ki kashish (**appeal**) ki ek bohat bari wajah yeh hai ke software banane (**software development**) ke liye guzishta kai saalon mein jo behtareen tools aur kaam karne ke tareeqe (**practices**) ijad hue hain, ab unhein seedha infrastructure par bhi lagoo (**apply**) kiya ja sakta hai. Misal ke taur par:

* **Git Ke Sath Versioning:** Jis tarah software code ka har naya aur purana hissa mehfooz rakha jata hai, usi tarah IaC code ko bhi **Git** ke zariye version kiya ja sakta hai.
* **Linters Se Quality Aur Security Check:** Code chalane se pehle hi **Linters** (aise automated tools jo code mein likhai ki ghaltiyan, bad practices, aur security ke surakh pakarte hain) ke zariye IaC ko scan kiya ja sakta hai taake quality control aur security yaqeeni banayi ja sake.
* **CI/CD Pipelines Se Khudkar Testing:** Khaas taur par banaye gaye **Continuous Integration and Deployment (CI/CD)** pipelines ke zariye is infrastructure code ko khud-ba-khud (**automatically**) test kiya ja sakta hai.

Sirf tools hi nahi, balkay is se bhi barh kar ab teams **software engineering** ke buniyadi usoolon aur tareeqon ko bhi seedha infrastructure banane ke kaam par lagoo kar sakti hain. Is tareeqa-e-kaar ke faide technology ke har hisse (**everywhere in the stack**) mein nazar aate hain.

Jab aap **Git** jaise **Version Control System (VCS)** ko **GitHub** ya **GitLab** jaise modern VCS host ke sath mila kar istemal karte hain, toh beshumar faide haasil hote hain:

* **Audit Trails:** Mukammal record rehta hai ke kis ne, kab, aur kyun infrastructure mein kya tabdeeli ki.
* **Versioning:** Har tabdeeli ek naye version ki tarah mehfooz hoti hai; agar koi ghalti ho jaye toh foran purane version par wapas jaya ja sakta hai.
* **Automated Workflows:** Code save karte hi khudkar tareeqe se checks aur deployments chal parte hain.
* **Bina Takrao Ke Mil Kar Kaam Karna:** Kai log ek hi waqt mein ek hi project par kaam kar sakte hain bina ek doosre ke kaam ko kharab kiye ya rukawat dale (**without stepping on each other's toes**).
* **Branches Aur Pull Requests:** Naye features ko aazmane aur test karne ke liye alag **Branches** banayi ja sakti hain (taake asli system mehfooz rahe), aur jab kaam mukammal ho jaye toh asli code mein shamil karne ke liye **Pull Requests** banayi jati hain jin mein yeh shart lagayi ja sakti hai ke mukhtalif teams pehle code ka jaiza (**reviews**) lein aur tamam automated tests pass hon.

Yeh tamam cheezein mil kar system ki quality ko bohat behtar bana deti hain, khaas taur par un systems ke liye jo bohat paicheeda (**complex**) hote hain. Agar is tareeqe par sahi se amal kiya jaye, toh is ka matlab yeh hai ke jab aap ka system bohat bada aur paicheeda ho raha ho tab bhi aap zyada tezi (**faster**) aur zyada etemad (**higher confidence**) ke sath naye features develop kar sakte hain.


## 1.1.2 Repeatability And Shareability

Software ki sab se badi khubi **repeatability** (baar-baar dohrane ki salahiyat) hai. Agar aap ek baar koi computer program likh lein, toh aap us program ko baghair kisi izafi mehnat ke baar-baar (**over and over again**) chala sakte hain. Jab hum isi repeatability ko infrastructure ki dunya mein late hain, toh developers aise chote-chote **building blocks** bana sakte hain jinhein woh apne poore code (**codebase**) mein aur yahan tak ke bilkul mukhtalif projects mein bhi baar-baar istemal kar sakte hain. Terraform yeh kaam **Modules** ke zariye karta hai (jin par kitaab ke **Chapter 3** mein tafseel se baat ki jayegi).

Aam taur par infrastructure ke kisi bhi ek hisse ko configure karna—chahe woh ek **VPC** ho (jo AWS aur GCP jaise cloud vendors ki taraf se diya jane wala ek aam aur buniyadi network component hai), ek **Autoscaling Group** ho (jo traffic barhne ya ghatne par khud-ba-khud servers ki tadad kam ya zyada karta hai), ya phir **Kubernetes** jaisa ek orchestration system ho—is sab ko sahi tareeqe se set karne mein gehri **research** aur bohat zyada mehnat lagti hai. Aur agar yahi kaam haath se (**manually**) kiya jaye toh is mein bohat zyada waqt bhi zaya hota hai.

Jab aap us saari tehqeeq aur mehnat (**knowledge**) ko ek baar-baar chalaye ja sakne wale software code (module) mein band (**wrap**) kar dete hain, toh doosre log bhi us kaam se faida utha sakte hain aur us ke upar mazeed naye kaam kar sakte hain—bina is ke ke unhein woh saari mehnat dubara shuru se karni pare (**without needing to reproduce that labor**). Is ke ilawa in reusable modules mein waqt ke sath-sath mazeed behtari bhi layi ja sakti hai, jis ki wajah se woh tamam behtariyaan poore system (**across the stack**) mein aasani se pahunchayi ja sakti hain.

Writer is baat ko ek real-world misal se samjhate hain:

* Farz karein ek company apna ek **VPC module** banati hai jise company ki kai mukhtalif teams aapas mein share karti hain.
* Waqt guzarne ke sath, ho sakta hai company us module mein nayi khasoosiyat (**functionality**) shamil kare—jaise ke **VPC endpoints** ka istemal (taake cloud services ke darmiyan traffic internet par gaye baghair private tareeqe se guzre) ya phir **increased security monitoring** (network ki nigrani ko mazeed sakht aur behtar banana).
* Terraform aur doosre IaC frameworks in tamam behtariyon ko poori company (**across the organization**) mein bilkul usi aasan tareeqe se phailane ki ijazat dete hain jis tarah software engineers apne code mein istemal hone wali **software libraries** ko ek click se upgrade kar lete hain.


## 1.1.3 Continuous Integration And Deployment

Software banane ke amal ka ek nihayat ahem hissa yeh hai ke nayi tabdeeliyon ko aapas mein jora (**integrating**) jaye aur phir unhein asli system par lagoo (**deploying**) kiya jaye. IaC ke sath kaam karna bhi is usool se mustasna (**exception**) nahi hai—yani yahan bhi CI/CD utna hi zaroori hai.

Aaj kal aise khaas CI/CD platforms bhi ban chuke hain jo sirf aur sirf Terraform ko chalane ke liye tayyar kiye gaye hain. Yeh Terraform-specific systems itne zyada maqbool ho gaye hain ke ab industry mein in ka apna ek khaas naam par gaya hai: **TACOS**, jis ka poora matlab hai **Terraform Automation and Collaboration Software**.

Is qism ke platforms ki mukhtalif misalein maujood hain:

* **HashiCorp Ke Solutions:** Terraform ko banane wali company **HashiCorp** khud bhi is qism ke do solutions chalati hai. Pehla **HCP Terraform** hai jo ek **Software as a Service (SaaS)** ke taur par kaam karta hai (yani aap ko khud koi server lagane ki zaroorat nahi, HashiCorp ke cloud par hi sab tayyar milta hai), aur doosra isi ka ek **self-hosted version** hai jise **Terraform Enterprise** kehte hain (jise badi companies apne hi servers par install karke chala sakti hain).
* **Third-Party Vendors:** Is ke ilawa kuch doosri companies (**third-party vendors**) jaise ke **Spacelift** aur **Scalr** bhi hain jo apne alag aur behtareen TACOS systems chalate hain.

Yeh tamam platforms **GitHub** aur **GitLab** ke sath mukammal jor (**integration**) faraham karte hain. Is jor ki wajah se yeh platforms teen bade kaam khud-ba-khud kar sakte hain:

1. **Automatic Module Publishing:** Jaise hi aap Git mein kisi code par naya version tag (**Git tag**, maslan kisi naye release ka number) lagate hain, yeh platform khud-ba-khud us module ka naya version publish kar deta hai.
2. **Speculative Plans Chalana:** Jab koi developer pull request mein code tabdeel karta hai, toh yeh platform asli cloud ko chhere baghair ek farzi ya andazan naqsha (**speculative plan**) chala kar dikhata hai ke agar yeh tabdeeli asliyat mein chalayi gayi toh cloud par kya naya banega, kya badlega, aur kya delete hoga.
3. **Merge Par Deployment Manage Karna:** Jaise hi pull request approve ho kar main code mein **merge** hoti hai, yeh platform un tabdeeliyon ko asli cloud par deploy karne ke pooray amal ko khud sambhal (**manage**) leta hai.

Haqeeqi dunya mein yeh baat bohat aam hai ke teams ek khaas Terraform system (jaise ke **Terraform Cloud**, jo ab HCP Terraform kehlata hai) aur ek riwayati ya aam CI/CD system (jaise ke **GitHub Actions**, **CircleCI**, ya **Jenkins**) dono ko ek sath mila kar istemal karti hain. Aam (**general**) CI/CD systems ka sab se bada faida yeh hota hai ke woh is baat mein zyada lachakdar (**flexible**) hote hain ke un se kis-kis qism ke kaam (**jobs**) liye ja sakte hain. Is lachak ki wajah se developers apni pipeline mein code ki testing, safai/tarteeb (**formatting**), ghaltiyan pakarne (**linting**), aur mazeed kai kaamon ke jobs shamil kar sakte hain, aur un ke nataij ko apne platform ke baqi tamam software projects ke nataij ke bilkul sath ek hi jagah dekh sakte hain.

Aakhir mein writer batate hain ke Continuous Integration and Deployment (CI/CD) Terraform ke sab se ahem tareen topics mein se ek hai, aur isi ahmiyat ki wajah se is kitaab ka poora **Chapter 7** isi topic ke liye waqf (**devoted**) kiya gaya hai.

---

# 1.2 Terraform Overview

**Terraform** ka buniyadi maqsad infrastructure ko banana (**create**) aur usay sambhalna (**manage**) hai. Terraform ke itne zyada taqatwar hone ki sab se badi wajah yeh hai ke yeh hazaron mukhtalif cloud companies (**vendors**) aur software systems ke sath kaam karne ke liye aap ko **ek hi mushtarka tareeqa (single unified interface)** faraham karta hai. Is baat se koi farq nahi parta ke aap apne hi computer par choti-moti files bana rahe hain, cloud par bade-bade virtual servers launch kar rahe hain, kisi website ke **Domain Name System (DNS)** records tabdeel kar rahe hain, ya phir ghar baithe **pizza order** kar rahe hain—jab aap Terraform istemal karte hain, toh aap ko sirf **ek hi zaban (language)** seekhne ki zaroorat hoti hai.

Terraform yeh kamal ka kaam is tarah karta hai ke woh har alag system ki paicheeda aur androoni cheezon ko chupa kar (**abstracting**) unhein **Providers** ke andar band kar deta hai.

<div align="center">
  <img src="./images/1.1.png" width="600"/>
</div>

Jaisa ke **Figure 1.1** mein dikhaya gaya hai, har cloud vendor (jaise Cloudflare, AWS, ya GCP) ke apne alag resources aur apne alag APIs hote hain, lekin Terraform un sab ko ek **Provider** ke parde ke peeche chupa deta hai taake developer ko un ki androoni bareekiyon ki bilkul fikar na karni pare. **Figure 1.1** ke poore dhanchay (architecture) ko baayen se daayen (left to right) step-by-step samajhte hain:

* **Deployment Aur Terraform Code (Sab Se Baayen Hissa):** Is box ke andar developer ka likha hua **Terraform Code** hota hai, jis mein mukhtalif modules shamil hote hain—maslan `Cloudflare DNS Module`, `AWS ECS Module`, aur `GCP BigQuery Module`. Isi Deployment box ke nichle hisse mein ek **Backend** hota hai jis ke andar **state** mehfooz hoti hai.
* **Terraform CLI Aur Core (Doosra Hissa):** Yeh Terraform ka asal dimagh ya engine hai jise **Core** kehte hain, jo **Terraform CLI** ke andar rehta hai. Teeno modules se teer (arrows) seedha `Core` ki taraf jate hain, yani `Core` developer ke likhe hue code ko parhta hai aur sath hi `Backend` mein maujood `state` se raabta karke dekhta hai ke pehle se kya bana hua hai aur kya naya banana hai.
* **Providers (Teesra Hissa):** `Core` khud directly AWS ya Google se baat nahi karta, balkay woh apne likhe hue code ka tarjuma karke usay mutalliqa **Providers**—yani `Cloudflare Provider`, `AWS Provider`, aur `GCP Provider`—ke hawale kar deta hai.
* **Public APIs (Chautha Hissa):** Har Provider aage chal kar apne vendor ke **Public API** (jaise `Cloudflare API`, `AWS API`, aur `GCP API`) ke sath do-tarfa (bidirectional) raabta karta hai.
* **Asli Vendor Infrastructure (Sab Se Daayen Hissa):** Aakhir mein yeh Public APIs asli cloud platforms par ja kar resources bana ya badal deti hain—jaise **Cloudflare** ke andar `dns record`, **AWS** ke andar `VPC`, `ECS Cluster`, aur `ECS Service`, aur **GCP** ke andar `BigQuery Table`.

Components ki yeh taqseem (breakdown) Terraform ko behad taqatwar banati hai. Is provider system ki wajah se mukhtalif companies (vendors) aur duniya bhar ke community developers khud se apne Terraform interfaces (providers) bana sakte hain, aur unhein Terraform ke main software se bilkul alag aur azaadana taur par (**independently**) update aur release kar sakte hain. Is waqt **Terraform Provider Registry** ([https://registry.terraform.io/browse/providers](https://registry.terraform.io/browse/providers)) mein **3,280 se bhi zyada providers** maujood hain jinhein koi bhi developer muft mein apne projects ke liye istemal kar sakta hai.

Terraform sirf cloud vendors ko chupane tak mehdood nahi rehta, balkay woh doosre maamlat mein bhi yahi saaf-suthra tareeqa apnata hai:

* **State:** Terraform ke paas **State** ka ek concept hota hai, jo asal mein un tamam resources ke baare mein maloomat (**metadata**) ka ek khazana ya record hota hai jinhein Terraform sambhal raha hota hai. Har ek alag deployment ki apni ek alag state hoti hai.
* **Backends:** Is state ko mehfooz rakhne aur sambhalne ke liye Terraform ke paas **Backends** hote hain, jo Terraform ko yeh batate hain ke state file ko kahan rakhna hai (jaise aap ke apne computer par ya kisi cloud storage mein). Ek hi backend ke andar kai mukhtalif deployments ki states store ki ja sakti hain.
* **Workspaces:** Jab ek backend mein ek se zyada deployments rakhi jati hain, toh Terraform unhein alag-alag hisson mein baant deta hai jinhein **Workspaces** kehte hain.

Is poore nizam ko bilkul bacchon ki tarah aasan misal se samajhne ke liye writer ek rozmarra ki misal dete hain: Farz karein ke Terraform aap ke computer ka ek aam sa **Word Processor** program hai (jaise Microsoft Word). Is misal mein aap ke **Backends** bilkul aap ke computer ke **Filesystem** (hard drive aur folders) ki tarah hain jahan cheezein save hoti hain, aur har **Workspace** bilkul ek **alag file** ki tarah hai jo aap ne us folder ke andar save ki hui hai.


## 1.2.1 Terraform Language

Tamam IaC frameworks ke darmiyan jo ek cheez Terraform ko sab se munfarid aur khaas banati hai, woh hai is ki apni zaban jis ka naam **HashiCorp Configuration Language (HCL)** hai. HCL ko is tarah design kiya gaya hai ke yeh parhne mein behad aasan (**easily readable**) ho—yahan tak ke woh log bhi isay parh kar samajh sakte hain jinhein is zaban mein koi gehri maharat hasil nahi hai.

HCL ki doosri sab se badi khubi yeh hai ke yeh ek **Declarative Language** hai. Declarative hone ka matlab yeh hai ke developer ko computer ko ek-ek qadam (step-by-step) nahi batana parta ke kaam kaise karna hai, balkay developer sirf apni aakhri khwahish ya mukammal nateeja (**ideal end state**) likh kar de deta hai—maslan *"Mujhe 3 servers aur 1 database chahiye"*—aur wahan tak pahunchne ke tamam marahil Terraform khud tay karta hai.

Doosre IaC frameworks aam taur par in do mein se koi ek rasta apnate hain, jin mein nuqsanat hote hain:

* **Imperative Languages Ka Istemal:** Kuch tools pehle se maujood aam programming languages (jaise Python, JavaScript, ya Go) ka istemal karte hain, jahan aap ko step-by-step logic likhni parti hai.
* **YAML Jaisi Data-Only Languages:** Kuch doosre tools **YAML** jaisi sirf data rakhne wali zabano ke upar apna dhancha banate hain. YAML jaisi data-only zaban ki apni bohat si hadain (**limitations**) hoti hain. Un kamiyon ko poora karne ke liye aise frameworks ajeeb aur paicheeda **interpolation schemes** (yani YAML ke andar variables aur logic ghusane ke tareeqe) istemal karte hain, jo code ki parhne ki aasani (**readability**) ko bilkul tabah kar dete hain.

HCL ko **HashiCorp** company ne khud banaya tha aur yeh HashiCorp ke kai mashhoor products mein istemal hoti hai—maslan **Packer**, **Nomad**, aur **Consul** sab ke sab HCL istemal karte hain. HashiCorp ka har woh project jo HCL istemal karta hai, woh is zaban ke andar apne khaas resources aur functions pesh karta hai, aur un ke likhne ke andaz mein thora bohat farq (**subtle differences**) hota hai (jaise resources ka dhancha kaise banaya jata hai). Yeh kitaab khaas taur par **Terraform ke HCL (Terraform flavor of HCL)** par tawajjo deti hai, lekin ek baar jab aap is ke likhne ke usool (**syntax**) samajh lenge, toh aap ke liye kisi doosre HashiCorp tool ke HCL par jana nihayat aasan hoga. Jab tak kahin alag se zikr na kiya jaye, is poori kitaab ki tamam misalon mein Terraform HCL hi istemal hoga.


## 1.2.2 Terraform CLI And Core

**Terraform CLI (Command-Line Interface)** woh buniyadi aur sab se ahem zariya hai jis ke through Terraform projects ko chalaya (**run**) aur sambhala (**manage**) jata hai. Isi CLI ke andar woh asal engine maujood hota hai jo developer ke likhe hue aasan HCL code aur cloud vendor ki paicheeda libraries aur APIs ke darmiyan ek **pul (bridge)** ka kaam karta hai taake zameeni satah par maujood resources ko manage kiya ja sake.

Terraform CLI ke zariye aap kai tarah ke kaam anjam de sakte hain:

* **Buniyadi Infrastructure Operations:** CLI ke zariye hi naya infrastructure banaya (**create**) jata hai, pehle se maujood infrastructure mein tabdeeli (**update**) ki jati hai, usay khatam (**destroy**) kiya jata hai, aur zaroorat parne par haath se ki gayi tabdeeliyon ko lagoo (**apply manual changes**) kiya jata hai.
* **CI/CD Platforms Ke Sath Ham-Aahangi:** CLI mein aisi khaas khasoosiyat rakhi gayi hain jo isay CI/CD pipelines ke andar chalana behad aasan bana deti hain, aur aaj kal kai bade CI/CD platforms isi CLI ke gird banaye gaye hain.
* **Developer Ki Madad Ke Liye Built-In Tools:** CLI mein developers ki sahulat ke liye bhi khas commands maujood hain—jaise ek built-in **code formatting system** (jo aap ke code ki tarteeb aur spaces ko khud-ba-khud saaf-suthra kar deta hai) aur ek aisa system jo aap ke Terraform infrastructure ki tasveeri shakal (**visualizations**) bana kar dikha sakta hai.

CLI aur khud Terraform aapas mein bohat gehrai se jure hue hain (**heavily entwined**). Asal **Terraform Core** isi CLI ke andar bana hua (**built into**) hai aur is tak sirf aur sirf CLI ke zariye hi pahuncha ja sakta hai. Yahan tak ke woh bade CI/CD systems jo Terraform chalate hain (jin par hum **Chapter 8** mein baat karenge), jaise **HCP Terraform** ya **Spacelift**, woh bhi asal mein ya toh Terraform CLI ya phir OpenTofu CLI ke gird banaye gaye hain aur andar se seedha usi CLI ko call karte hain.

Writer is baat ko samjhane ke liye programming languages ki ek behtareen misal dete hain: Yeh tareeqa **Go** ya **C** jaisi languages se bilkul mukhtalif hai jahan aap code likh kar usay **compile** karke ek alag chalne wali file bana lete hain. Is ke bar-aks, Terraform bilkul **Python** ya **Node.js** jaisi **interpreted languages** ki tarah kaam karta hai, jahan aap ke likhe hue code ko parhne aur chalane ke liye har waqt ek khaas tool (yani CLI) ka maujood hona zaroori hota hai.

Zyada tar developers ke liye CLI ka istemal rozmarra ki buniyad par bohat zyada hota hai, chahe un ke paas bade CI/CD systems pehle se hi maujood kyun na hon. Isi wajah se is kitaab mein jaise-jaise naye topics aate jayenge, har jagah CLI ke practical examples shamil kiye jayenge.


## 1.2.3 Providers

**Provider** Terraform ke liye ek **plugin** (ek izafi chota software tukda) hota hai jo kisi khaas cloud vendor ke sath infrastructure manage karne ke liye **data sources**, **resources** (jin dono par hum agle chapter mein tafseel se baat karenge), aur **functions** ka ek mukammal majmua faraham karta hai. Yeh providers aksar kisi vendor ki asal API ke upar ek aasan ghilaf (**wrapper**) ki tarah kaam karte hain. Kuch providers ko khud **HashiCorp** company sambhalti hai, jabke bohat se providers un ke mutalliqa cloud vendors khud bana kar release karte hain.

<div align="center">
  <img src="./images/1.2.png" width="600"/>
</div>

**Figure 1.2** is rishte ko bilkul sada aur seedhe tareeqe se dikhata hai ke kaise ek provider Terraform Core aur asli Vendor ke darmiyan ek translator banta hai:

* **Terraform Core (Baayen Box):** Sab se pehle `Terraform Core` hota hai jo developer ke likhe hue HCL code ko parhta hai aur samajhta hai ke kya karna hai.
* **gRPC Ke Zariye Raabta:** `Terraform Core` aur `Provider` ke darmiyan do-tarfa (dono taraf teer wala) raabta **gRPC** ke zariye hota hai. `gRPC` ek nihayat tez-raftar Remote Procedure Call framework hai jis ke zariye do alag programs aap ke computer par aapas mein tezi se baat karte hain.
* **Provider (Darmiyani Box):** `Provider` Core se gRPC ke zariye paigham wasool karta hai aur usay vendor ki samajh mein aane wali zaban mein badalta hai.
* **API Ke Zariye Raabta:** Phir `Provider` aur `Vendor` ke darmiyan do-tarfa raabta vendor ki apni **API** (jaise internet par chalne wali REST API) ke zariye hota hai.
* **Vendor (Daayen Box):** Sab se aakhir mein `Vendor` (jaise AWS ya Google Cloud) us API request par amal karke asli server ya network bana deta hai.



Providers ki androoni banawat ke baare mein kuch dilchasp technical baatein yeh hain:

* **Go Language Mein Tayyari:** Providers aam taur par **Go** programming language mein likhe jate hain (yahi wahi zaban hai jis mein khud Terraform bhi likha gaya hai) aur yeh Terraform ke sath **gRPC** ke upar baat karte hain.
* **Doosri Languages Ki Gunjaish:** Nazariyati taur par (**in theory**) providers kisi doosri programming language mein bhi likhe ja sakte hain basharteke woh munasib gRPC interfaces ko poora karein, lekin haqeeqat (**in practice**) mein aisi sirf chand hi tajurbati (**experimental**) misalein maujood hain aur un mein se koi bhi asli production kaam ke liye tayyar (**production ready**) nahi hai.
* **gRPC Seekhne Ki Zaroorat Nahi:** Writer tasalli dete hain ke agar aap ne kabhi gRPC istemal nahi kiya toh bilkul pareshan na hon. Terraform ke sath kaam karne ke liye aap ko gRPC janne ki zaroorat nahi hai—jab tak ke aap khud apna koi naya custom provider na bana rahe hon (aur tab bhi aap zyada tar Terraform ki pehle se bani hui libraries hi istemal karenge jo khud gRPC sambhal leti hain). Chunkay zyada tar vendors khud hi apne providers bana kar sambhalte hain, is liye Terraform ke 99% users ko kabhi bhi apna provider khud banane ki zaroorat nahi parti (halanke agar aap ko kabhi zaroorat pare, toh is ka tareeqa kitaab ke **Chapter 12** mein sikhaya jayega).

Providers ka apne vendor ya platform ke sath aam taur par **ek-se-ek (one-to-one)** ka rishta hota hai:

* Agar aap **AWS** ke sath kaam karna chahte hain, toh aap **AWS provider** istemal karte hain.
* Isi tarah **GCP** ka bhi apna ek provider hai, jabke **Azure** ne apni mukhtalif products ko cover karne ke liye ek se zyada (**multiple**) providers release kiye hain.
* Bilkul usi tarah jaise kisi bhi programming language mein jab aap koi **third-party library** istemal karte hain, toh har provider ke apne naam rakhne ke usool (**nomenclature**), apna likhne ka andaz (**style**), aur apni alag **documentation** hoti hai.


## 1.2.4 Vendors

Terraform ka poora maqsad hi infrastructure ko manage karna hai. Khud Terraform mukammal taur par **vendor-agnostic** hai—yani isay is baat se koi garz nahi ke yeh kis qism ka infrastructure chala raha hai, jab tak ke us ke paas ek aisa provider maujood hai jo us system ko Terraform ke samne pesh (**expose**) kar sake. Har vendor ki apni API, apne resources, aur kaam karne ka apna tareeqa-e-kaar (**methodology**) hota hai jisay provider ke parde ke peeche chupana parta hai.

Aaj duniya mein taqreeban har us cheez ke liye vendors aur providers maujood hain jis ka aap tasavvur kar sakte hain:

* **Cloud service providers** (jaise AWS, Azure, Google Cloud)
* **DNS providers** (jaise Cloudflare, Route53)
* **Data analytics** (jaise Snowflake, BigQuery, Datadog)
* **Virtual machine hosts** (jaise VMware, Proxmox)
* **Git repositories** (jaise GitHub, GitLab)
* **Authentication systems** (jaise Okta, Auth0)

Is ke ilawa kuch aise dilchasp aur anokhe providers bhi maujood hain jo dikhate hain ke Terraform ki had kahan tak ja sakti hai: yahan tak ke **pizza delivery** ke liye bhi ek provider maujood hai ([https://mng.bz/BXDq](https://mng.bz/BXDq)), aur ek aur provider aisa hai jo aap ko read-only maloomat deta hai ke is waqt **McDonald's ki kaun-kaun si ice cream machines kharab** pari hain ([https://mng.bz/dXPz](https://mng.bz/dXPz)). Chunkay Terraform ek nihayat maqbool aur har jagah apnaya jane wala platform hai, is liye zyada tar vendors apne providers ko musalsal update aur behtar rakhte hain.


## 1.2.5 Backends

**Backends** ka istemal is baat ko customize karne ke liye kiya jata hai ke koi workspace apni **state files** ko kahan store karega. By default (yani agar aap khud koi setting na badlein), toh har workspace **local backend** istemal karta hai. Is ka matlab yeh hai ke agar aap apne computer par baghair kisi izafi setting ke Terraform chalate hain, toh aap ki state files seedha aap ke **apne computer ki hard drive (local filesystem)** par mehfooz ho jayengi.

Local backend akelay baith kar testing karne ke liye toh bohat zabardast hai, lekin is ka ek bada nuqsan yeh hai ke phir aap ke workspace par koi bhi tabdeeli sirf **aap hi ke computer** se ki ja sakti hai—jo ke kisi **team** ke sath mil kar kaam karne ke liye bilkul nakam (**doesn't scale to teams**) hai.

Backends is masle ko is tarah hal karte hain ke woh aap ko state file ko apne computer ke bajaye kisi doosri mushtarka (**shared**) jagah par store karne ki sahulat dete hain:

* **Cloud Object Storage Systems:** Bade cloud vendors ke storage systems ke liye backends maujood hain, jaise Microsoft ka **AzureRM**, Google ka **GCS (Google Cloud Storage)**, aur Amazon ka **S3**, waghera.
* **Open Source Databases:** Mukhtalif open-source databases (jaise PostgreSQL) mein bhi state save ki ja sakti hai.
* **HTTP Backend:** Ek **HTTP backend** bhi hai jis ke zariye aap apni marzi ki koi sada custom web service bana kar wahan state rakh sakte hain.
* **Remote Aur Cloud Backends:** Kuch khaas backends (jinhein **remote** aur **cloud** backends kehte hain) toh is se bhi ek qadam aage jate hain—yeh sirf file store nahi karte balkay aise APIs bhi faraham karte hain jinhein istemal karke Terraform khaas aur advanced operations chala sakta hai.

Jab aap local ke bajaye koi remote backend istemal karte hain, toh ek team ke taur par mil kar kaam karna behad aasan ho jata hai. Kitaab ke **Chapter 6** mein hum mukhtalif qism ke backends aur un ke faidon par tafseel se baat karenge.


## 1.2.6 Workspaces

Ek **Terraform Workspace** kisi Terraform code ke ek khaas deployment ki numaindagi karta hai, jis ke sath ek makhsoos **backend** aur **input variables** ka ek khaas set jura hota hai. Agar hum Terraform ka muqabla doosre software development projects se karein, toh ek workspace ko bilkul kisi computer program ki ek khaas **installation** se tashbeeh di ja sakti hai—bilkul doosre softwares ki tarah aap ek hi code ki jitni chahein utni installations (workspaces) bana sakte hain, aur har ek installation doosri se mukammal taur par **azaad (independent)** hoti hai, jis ki apni alag configuration aur apna alag saved data hota hai.

Har ek Terraform workspace ke andar teen buniyadi cheezein shamil hoti hain:

1. **Codebase:** Aap ka likha hua asal Terraform code.
2. **Workspace Configuration:** Us khaas workspace ke liye tay ki gayi settings (jaise us environment ke variables).
3. **State (Resources Ki Fehrist):** Us workspace ke andar is waqt jitne bhi resources banaye ja chuke hain un sab ki mukammal list (isi list ko **State** kaha jata hai aur is par **Chapter 4** mein mazeed gehrai se baat hogi).

Ek baar jab aap code likh lete hain, toh us code se ek Terraform workspace ko shuru (**initialized**) kiya ja sakta hai. Aur ek baar jab woh configure aur initialize ho jaye, toh phir us code ke zariye cloud par infrastructure banaya (**created**), tabdeel (**updated**), aur khatam (**destroyed**) kiya ja sakta hai.

Ek hi Terraform codebase se aap la-tadad (**unlimited**) deployments bana sakte hain. Agar yeh tamam deployments ek hi backend istemal kar rahi hon, toh us backend ke andar har deployment ko us ki apni alag jagah (**own location**) de di jati hai taake ek ka data doosre mein ghalat-malat na ho.

Haqeeqi projects mein yeh baat bohat aam hai ke ek hi mushtarka backend ke andar mukhtalif environments chalaye jayein:

* **Long-Lasting Deployments:** Jaise ke **Production** (jahan asli users aate hain) aur **Staging** (jahan release se pehle aakhri testing hoti hai)—yeh deployments hamesha chalti rehti hain.
* **Ephemeral Feature Deployments:** Yeh aisi arzi (**ephemeral**) deployments hoti hain jo sirf tab tak zinda rehti hain jab tak koi developer kisi naye feature par kaam kar raha ho; kaam khatam hote hi inhein mita diya jata hai.
* **Local Workspaces:** Terraform projects par kaam karne wale developers aksar apne computer par ek **local workspace** bhi rakhte hain jis ka backend un ki apni local hard drive hoti hai, taake woh bina kisi ko disturb kiye tezi se tajurbat kar sakein aur apne code ko behtar bana sakein.

---

# 1.3 Declarative Languages

**Terraform** infrastructure ko code ki shakal mein likhne (**codify** karne) ke liye ek **Declarative Language** istemal karta hai. Bilkul aasan alfaz mein samjhein toh declarative languages programming zabano ki ek aisi khaas qism (category) hain jahan developer sirf yeh batata hai ke **code chalne ke baad aakhri nateeja kaisa dikhna chahiye**—yani mukammal manzar (**desired end state**) kya hona chahiye.

Jab aap declarative language mein apni khwahish likh kar de dete hain, toh us zaban ko chalane wala engine (jaise Terraform) khud-ba-khud qadmon ka ek poora naqsha (**plan of actions**) tayyar karta hai taake system ko mojooda halat se utha kar aap ki batayi hui matlooba halat (**desired end state**) tak pahunchaya ja sake.

Yeh declarative languages apne plans banane ke liye computer science ke ek nihayat mashhoor aur buniyadi usool ka istemal karti hain jisay **Directed Acyclic Graphs (DAGs)** kehte hain. Is maamle mein DAG ka sada matlab sirf yeh hai ke kaamon ki ek aisi tarteeb-war fehrist (**list of actions**) jinhein ek khaas tarteeb (**specific order**) mein mukammal karna zaroori ho, aur jis mein koi aisa chakar (loop) na ho jo wapas peeche ghoom kar aaye. Terraform ki zaban mein inhi DAGs ko **Plans** kaha jata hai. Kitaab ke **Chapter 5** mein hum DAGs par mazeed gehrai se baat karenge jab hum yeh seekhenge ke agar Terraform plans mein koi masla ya kharabi aa jaye toh usay debug (theek) kaise kiya jata hai.

Aaj kal configuration management aur IaC frameworks mein declarative languages bohat zyada maqbool hain. Is ki chand mashhoor misalein yeh hain:

* **Terraform HCL** (HashiCorp Configuration Language)
* **Kubernetes YAML** zaban
* **AWS CloudFormation** ka YAML
* **Puppet** ki apni zaban (**DSL** - Domain Specific Language)


## 1.3.1 Declarative Vs. Imperative Languages

Zyada tar software developers **Imperative Languages** se pehle se waqif hote hain. Jab aap **JavaScript** ya **Bash** (Linux shell scripting) jaisi imperative languages istemal karte hain, toh aap ek-ek hukam (**statements**) likh kar system ki halat ko khud tabdeel karte hain.

In dono qism ki zabano ke darmiyan buniyadi farq ko is tarah samjhein:

* **Imperative Languages:** Yeh batati hain ke koi kaam **kaise (how)** karna hai—yani aap ko ek-ek step khud likhna parta hai.
* **Declarative Languages:** Yeh sirf yeh batati hain ke aakhri nateeja **kya (what)** hona chahiye. In ki poori tawajjo aakhri manzil (**outcome**) par hoti hai, na ke wahan tak pahunchne ke raston aur qadmon par. Isi wajah se yeh imperative languages se bilkul mukhtalif hoti hain.

Is farq ko bacchon ki tarah bilkul aasan misal se yaad rakhne ka ek behtareen tareeqa yeh hai:

* **Declarative languages** zyada tar **Isam (Nouns)** aur **Sifat (Adjectives)** istemal karti hain—yani cheezon ke naam aur un ki khasoosiyat (maslan *"Ek neela ghar jis mein teen kamre hon"*).
* **Imperative languages** zyada tar **Fail (Verbs)** istemal karti hain—yani kaam karne ke ahkamat (maslan *"Pehle eentein uthao, phir deewar banao, phir us par neela rang karo"*).

Jab aap Terraform istemal karte hain, toh aap kabhi bhi is tarah ke jumle nahi likhte: *"Pehle check karo ke yeh server machine pehle se maujood hai ya nahi, agar maujood nahi hai toh isay banao, aur phir is ke andar yeh wali setting lagoo karo."* Is ke bajaye, aap sirf us machine ka naqsha aur khasoosiyat likh kar bayan kar dete hain jo aap ko chahiye, aur phir khud Terraform us khwahish ka tarjuma un zaroori actions mein kar leta hai jin ke nateeje mein woh machine ban kar tayyar ho jati hai.

Infrastructure ki dunya mein yeh khoobi behad taqatwar sabit hoti hai:

* **Migrations Likhne Se Nijat:** Is ki wajah se developers ko **migrations** (yani ek purani state se nayi state mein jane ke liye step-by-step tabdeeli ke scripts) likhne ki zaroorat bilkul khatam ho jati hai, aur developer poori tarah is baat par dhyan de sakta hai ke usay aakhri halat kaisi chahiye.
* **Versions Ke Darmiyan Azaadana Aana-Jana:** Jab aap is declarative khoobi ko **versioning** (jaise Git) ke sath milate hain, toh aap kisi bhi waqt code ke mukhtalif versions ke darmiyan aage ya peeche (**back and forth**) ja sakte hain—bina is ke ke aap ko har do versions ke darmiyan tabdeeli ke liye alag-alag rasta (**specific code paths**) likhna pare.


## 1.3.2 Dependency Resolution

Jadeed (modern) software systems ke andar bohat saara infrastructure shamil hota hai. Yahan tak ke ek bilkul buniyadi aur sada si **web application** mein bhi aam taur par yeh paanch cheezein hoti hain:

* Khud **Application** (jo website ya software chalati hai)
* **Filesystem** (jahan files store hoti hain)
* **Database** (jahan data mehfooz rehta hai)
* **Cache** (tez-raftar arzi memory)
* **DNS Record** (jo website ke naam ko server ke address se jorta hai)

In tamam hisson (**components**) ke darmiyan aapas mein gehre rishte (**relationships**) hote hain. Misal ke taur par, application ko database aur cache se data parhna hota hai, jabke DNS record ko yeh pata hona zaroori hota hai ke application kis server (**host**) par chal rahi hai taake woh users ko sahi jagah bhej sake. Declarative languages in components ke darmiyan maujood rishton ko bayan karna nihayat aasan bana deti hain—yahan tak ke yeh aksar **khud-ba-khud andaza (automatically infer)** laga leti hain ke kis cheez ka kis se kya rishta hai, bina is ke ke developer ko alag se likh kar batana pare.

<div align="center">
  <img src="./images/1.3.png" width="300"/>
</div>

**Figure 1.3** ek aam web application ke mukhtalif hisson ke darmiyan isi rishte aur inhisar (dependency) ko step-by-step dikhata hai:

* **Upar Wale Buniyadi Components (`Cache`, `Database`, `Host`):** Tasveer ke upari hisse mein teen alag-alag circles hain: `Cache`, `Database`, aur `Host`. Yeh teeno kisi doosre hisse par munhasir nahi hain, is liye inhein sab se pehle tayyar kiya ja sakta hai.
* **`Application` Ka Inhisar:** `Cache`, `Database`, aur `Host` teeno se ek-ek teer (arrow) nikal kar niche maujood bade circle yani `Application` ki taraf jata hai. Is ka matlab hai ke `Application` ko chalne ke liye in teeno cheezon ki zaroorat hai.
* **`DNS` Ka Inhisar:** Sab se daayen taraf maujood `Host` circle se ek doosra teer nikal kar `DNS` ki taraf bhi jata hai, jo dikhata hai ke `DNS` record ko `Host` ki maloomat chahiye.


Yeh rishta aur tarteeb har hal mein maujood rehti hai, chahe aap infrastructure banane ke liye koi bhi tool istemal kar rahe hon. Misal ke taur par:

* Application ko yeh pata hona zaroori hai ke **Database** kahan hai aur us mein dakhil hone ke liye kaun se username/password (**credentials**) istemal karne hain, warna application database tak pahunch hi nahi sakegi. Is ka seedha matlab yeh hai ke **database ka pehle launch hona laazmi hai**.
* In resources ke darmiyan yeh rishta **configuration** ke zariye jora jata hai: Application ko un credentials ke sath configure kiya jata hai jo database banne ke baad wahan se milte hain, aur DNS record ko us **IP address** ke sath configure kiya jata hai jo host (server) banne ke baad us se milta hai.

Terraform jaisi declarative languages inhi rishton ko samajhne aur jorne ke buniyadi usool par banayi gayi hain. Jab ek developer resources likhta hai aur Terraform ko chalata hai, toh Terraform aap ke code ko un actions mein badal deta hai jo infrastructure ko **bilkul sahi tarteeb (proper order)** mein banane ke liye zaroori hote hain. Terraform khud dekh leta hai ke developer ne kis jagah par ek resource ki values (jaise database ka password ya host ka IP address) utha kar kisi doosre resource ki configuration mein istemal ki hain, aur isi ishare se woh samajh jata hai ke in ke darmiyan kya rishta hai.

Is ka sab se bada faida yeh hai ke web application banane wale developer ko kabhi bhi alag se hukam likh kar yeh nahi kehna parta ke *"Application se pehle database ko deploy karo"*—jaise hi developer code mein yeh likhta hai ke application database ki koi value istemal kar rahi hai, woh rishta khud-ba-khud tay ho jata hai aur Terraform pehle database hi banata hai.


## 1.3.3 Pitfalls Of Declarative Languages

Jahan declarative languages ke itne zyada faide hain, wahin in ki kuch kamzoriyan aur khamiyan (**pitfalls**) bhi hain. Sab se bada masla jis ka samna zyada tar developers ko karna parta hai, woh yeh hai ke declarative languages aise systems ko aasani se bayan nahi kar saktin jin mein resources ke darmiyan **Circular Dependency** (gol chakar wala inhisar) maujood ho.

**Circular Dependency** ek aisi paicheeda halat hoti hai jahan resources ki ek zanjeer (chain) graph ke andar ek band gol chakar (**cycle**) bana leti hai—jo ke DAG (Directed *Acyclic* Graph) ke usool ke bilkul khilaf hai.

<div align="center">
  <img src="./images/1.4.png" width="600"/>
</div>

**Figure 1.4** is circular dependency ki misal ko bilkul wazeh tareeqe se dikhata hai:

* **Shuruat (`Resource 1` se `Resource 2`):** Sab se baayen taraf `Resource 1` hai jis ka teer `Resource 2` ki taraf jata hai (yani `Resource 2` ko banne ke liye `Resource 1` chahiye).
* **Band Gol Chakar (`Resource 2`, `Resource 3`, aur `Resource 4`):** Is ke baad teen resources mil kar ek aisa band chakar bana lete hain jahan se bahar nikalne ka koi rasta nahi bachta:
* `Resource 2` ko launch hone ke liye `Resource 4` ki zaroorat hai.
* `Resource 4` ko launch hone ke liye `Resource 3` ki zaroorat hai.
* `Resource 3` ko launch hone ke liye wapas `Resource 2` ki zaroorat hai.


Nateeja yeh nikalta hai ke yeh teeno resources ek doosre ke banne ka intezar karte reh jate hain (bilkul aise jaise teen log darwaze par khare ho kar kahein ke *"Pehle aap jayein"*), aur is wajah se in mein se **koi bhi launch nahi ho pata**. Terraform jaise systems kisi haath se kiye jane wale jugaad ya tareeqe (**manual workaround**) ke baghair aise resources ko nahi bana sakte jo circular dependency mein phanse hue hon.

Aam taur par **distributed systems** ki duniya mein circular dependencies ko ek bura design samjha jata hai aur in se bachne ki koshish ki jati hai (**frowned upon**), lekin haqeeqi zindagi mein kuch aise halaat aa hi jate hain jahan in se bachna namumkin hota hai. Kitaab ke **Chapter 5** mein hum un khaas tools aur tareeqon par baat karenge jo Terraform ne aise halaat ko suljhane ke liye banaye hain jahan circular dependencies majboori ban jayein.

---

# 1.4 Terraform Deployment Flow

**Terraform** ke zariye kisi bhi cloud infrastructure ko deploy karne ka ek khas, munazzam aur tarteeb-war tareeqa-e-kaar (**flow**) hota hai. Jis tarah ek imarat banane se pehle naqsha banta hai, phir us ki janch hoti hai, aur phir tameer shuru hoti hai, bilkul usi tarah Terraform mein bhi har tabdeeli ek khas chakkar (**lifecycle**) se guzarti hai.

<div align="center">
  <img src="./images/1.5.png" width="700"/>
</div>

**Figure 1.5** is poore Terraform development aur deployment flow ko step-by-step dikhata hai. Aaiye is tasveer ke har marhale ko shuru se aakhir tak samajhte hain:

* **Change Desired (Sab Se Baayen Box):** Sab se pehle system mein kisi tabdeeli ki zaroorat paish aati hai—maslan koi naya server lagana ya purani setting badalna. Developer is tabdeeli ko Terraform code ki shakal mein likhta hai.
* **Init (Upar Pehla Box):** `Change Desired` se ek teer (arrow) upar ja kar `Init` ki taraf jata hai. Yahan Terraform project ko tayyar kiya jata hai aur zaroori plugins download kiye jate hain.
* **Plan (Upar Doosra Box):** `Init` ke baad teer seedha `Plan` ki taraf jata hai, jahan Terraform hisab lagata hai ke asli cloud par kya-kya tabdeeliyaan karni hongi.
* **Review (Darmiyani Box):** `Plan` ke baad teer niche `Review` ki taraf aata hai. Yahan insan ya team baith kar ghaur se dekhti hai ke Terraform jo karne ja raha hai kya woh bilkul theek hai ya koi ghalti hai. Yahan se do raste nikalte hain:
* Agar review mein koi ghalti nikal aaye ya tabdeeli manzoor na ho, toh ek teer wapas baayen taraf mud kar seedha `Change Desired` par chala jata hai taake code ko dubara theek kiya ja sake.
* Agar review kamyab ho jaye aur sab kuch theek ho, toh teer aage barh kar niche `Apply` ki taraf jata hai.
* **Apply (Sab Se Daayen Nichla Box):** Yahan Terraform asliyat mein cloud par ja kar resources bana, badal, ya mita deta hai.
* **Wapas Change Desired Ki Taraf Chakkar:** Jab `Apply` mukammal ho jata hai, toh sab se niche se ek lamba teer wapas baayen taraf ja kar `Change Desired` se mil jata hai—jo is baat ko zahir karta hai ke software aur infrastructure ka kaam kabhi rukta nahi, balkay agli tabdeeli ke liye yahi chakkar dubara shuru ho jata hai.

Is poore flow ke teen buniyadi marahil—yani **init**, **plan**, aur **apply**—teeno ko **Terraform CLI** ke zariye shuru kiya jata hai. Albatta haqeeqi companies mein yeh aam baat hai ke koi insan haath se yeh commands chalane ke bajaye ek **CI/CD system** (jaise GitHub Actions ya HCP Terraform) lagata hai jo khud-ba-khud peeche se Terraform CLI ko call karke yeh tamam commands chalata hai.


## 1.4.1 Change Desired

Kisi na kisi waqt har team ya developer ko apne system mein tabdeeli karne ki zaroorat paish aati hai. Yeh tabdeeli do tarah ki ho sakti hai:

* **Naya Project:** Ho sakta hai aap bilkul naya project shuru kar rahe hon jahan tabdeeli ka matlab bilkul shuru se ibtidai infrastructure (**initial infrastructure**) banana ho.
* **Mojooda Project Mein Behtari:** Ya phir pehle se chalte hue project mein naye features shamil karne hon, purani kharabiyon (**bugs**) ko theek karna ho, ya phir purani libraries aur **dependencies** ko update karna ho.

Tabdeeli chahe choti ho ya badi, sab se pehle usay **code ki shakal mein likhna (programmed)** parta hai. Tabdeeli ke size aur paicheedgi ke mutabiq, is marhale mein developer ko pehle cloud ke androoni nizam par thori **research** karni par sakti hai aur chote-mote tajurbat (**experimentation**) karne par sakte hain. Bilkul kisi bhi aam software project ki tarah, is pehle marhale par kaam karne ka asal tareeqa har company aur har team mein mukhtalif ho sakta hai.

Infrastructure mein tabdeeliyaan teen mukhtalif noiyat ki ho sakti hain:

1. **Naya Resource Shamil Karna (Create):** Ek bilkul sada tabdeeli yeh ho sakti hai ke pehle se maujood mahol (**existing environment**) mein ek naya compute server shamil kiya jaye. Is ka matlab hai ke code mein sirf ek single Terraform **resource** (jis par hum agle chapter mein tafseel se baat karenge) shamil karna jo AWS ke ek **Elastic Cloud Computing (EC2)** instance ki numaindagi karta ho.
2. **Purana Mita Kar Naya Banana (Replace):** Kuch tabdeeliyaan zyada paicheeda hoti hain jin mein cloud vendor ki majboori ki wajah se purane resource ko khatam karke (**removing**) us ki jagah bilkul naya resource lagana (**replacing**) parta hai (maslan kisi server ka buniyadi operating system ya hard drive type badalna).
3. **Apni Jagah Par Tabdeeli (In-Place Update):** Jabke kuch tabdeeliyaan bohat sada hoti hain jin mein resource ko mitaye baghair usay apni jagah par khara rakh kar sirf us ki chand khasoosiyat (**attributes**) tabdeel kar di jati hain (maslan kisi server ka naam ya tag badalna).

Terraform ko jo cheez itna zyada taqatwar banati hai, woh us ki yahi salahiyat hai ke woh in teeno mukhtalif halaton ke darmiyan bilkul sahi farq pehchan leta hai aur har maamle mein durust faisla karta hai.


## 1.4.2 Init

Jaise hi aap apni matlooba tabdeeli ko code ki shakal mein likh lete hain, ab Terraform ko chalane ka waqt aa jata hai. Terraform ko chalane ka sab se pehla hissa **init** (initialization) marhala hota hai. Is `init` marhale ke dauran Terraform aap ke project mein istemal hone wale tamam **modules** aur **providers** ko download karta hai aur aap ke local computer ko kaam karne ke liye tayyar karta hai. Yeh tamam modules aur providers ya toh awami **Public Terraform Registry** se download kiye jate hain, ya phir agar aap ki company ne apni koi khufiya registry set ki hui hai toh wahan se uthaye jate hain.

Jab aap `terraform init` command chalate hain, toh yeh tarteeb-war do buniyadi kaam karta hai:

1. **Backend Ko Initialize Karna:** Sab se pehle `terraform init` aap ke **backend** ko tayyar karta hai. (Hum mukhtalif state backends par aage ke chapter mein tafseel se baat karenge, lekin abhi ke liye sirf itna samajh lein ke hum development ke ek aam usool par chalte hue default **local backend** istemal kar rahe hain jo state ko aap ke apne computer par save karta hai).
2. **Providers Aur Modules Install Karna:** Ek baar jab backend tayyar ho jata hai, toh `init` command project ke liye zaroori **providers** install karta hai. Agar aap ne code mein koi **modules** istemal kiye hon, toh unhein bhi isi waqt download aur install kar liya jata hai.

Hamari is misal mein jahan hum sirf ek naya **EC2 instance** bana rahe hain, humein sirf **AWS provider** download hota hua nazar aayega.

Is pooray amal ko asliyat mein samajhne ke liye pehle dekhte hain ke modern standards ke mutabiq is project ka mukammal HCL code kahan aur kaise banaya jata hai. Aap apne computer par ek naya folder banayein (maslan `~/terraform-ec2-demo`) aur us ke andar `main.tf` ke naam se ek file banayein:

```hcl
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

provider "aws" {
  region = "us-east-2"
}

data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

resource "aws_instance" "hello_world" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  subnet_id     = data.aws_subnets.default.ids[0]

  tags = {
    CreatedBy = "terraform"
  }
}

output "aws_instance_arn" {
  description = "The ARN of the created EC2 instance"
  value       = aws_instance.hello_world.arn
}
```

Is `main.tf` file ke har hisse ko aasan lafzon mein samajhte hain:

#### Hissa 1: `terraform { ... }` — Rules aur Zaroori Cheezein
* `terraform {` : Yahan se Terraform ki apni settings shuru ho rahi hain.
* `required_version = ">= 1.5.0"` : Is ka matlab hai ke aapke computer par jo Terraform ka software install hai, uska version **1.5.0 ya us se naya** (greater than or equal to `1.5.0`) hona chahiye. Agar purana version hoga to Terraform pehle hi rok dega taake ghalti na ho.
* `required_providers {` : Yahan hum bata rahe hain ke is code ko chalane ke liye humein kaunsa **helper/plugin (provider)** chahiye.
* `aws = {` : Hum is helper ka naam `aws` rakh rahe hain kyunki hum Amazon Web Services ke sath kaam kar rahe hain.
* `source = "hashicorp/aws"` : Yeh bata raha hai ke yeh official `aws` plugin kahan se download karna hai (`hashicorp` company ke registry se).
* `version = "~> 4.0"` : Is ka matlab hai **4.x series** ka compatible version use karo (maslan `4.50.0` chalega, lekin `5.0.0` par automatically jump nahi karega jahan bari changes aa sakti hon).
* `}` (pehle wala) : `aws` block band.
* `}` (doosra wala) : `terraform` block band.

#### Hissa 2: `provider "aws" { ... }` — Kis Jagah Kaam Karna Hai?
* `provider "aws" {` : Ab hum `aws` plugin ko bata rahe hain ke uski setting kya hogi.
* `region = "us-east-2"` : AWS ke data centers duniya ke mukhtalif hisson mein hain. `us-east-2` ka matlab **US East (Ohio)** region hai. Yani jo bhi computer hum banayenge, woh is region mein banega.
* `}` : `provider` block band.

#### Hissa 3: `data "..." "..." { ... }` — Pehle Se Maujood Cheezein Dhondna

Terraform mein `data` block ka matlab hota hai: **"Nayi cheez mat banao, balke jo cheez AWS mein pehle se bani hui hai, uski maloomat (read-only info) la kar do."** Bilkul waise hi jaise kisi database se `SELECT` karke information nikalna.

##### 3A. Default Network (`aws_vpc`) Dhondna
* `data "aws_vpc" "default" {` : Hum AWS se ek **VPC** (Virtual Private Cloud—yani aapka apna virtual network/mohalla jahan computers rehte hain) ki maloomat mang rahe hain. Is search ka local naam humne `default` rakha hai.
* `default = true` : Hum keh rahe hain ke woh VPC do jo AWS khud har account mein `default` tor par banata hai.
* `}` : Block band.

##### 3B. Us Network Ke Andar Sub-Hisse (`aws_subnets`) Dhondna
* `data "aws_subnets" "default" {` : Ab hum **subnets** (network ke chote-chote zones/streets) ki list mang rahe hain.
* `filter {` : Hum ek channi (filter) laga rahe hain taake har jagah ke subnets na aayein.
* `name = "vpc-id"` : Filter ka naam hai "VPC ki ID".
* `values = [data.aws_vpc.default.id]` : Yahan hum upar wale `data.aws_vpc.default` block se uski `id` utha kar de rahe hain! Yani: *"Sirf woh subnets do jo is default VPC ke andar aate hain."*
* `}` : `filter` block band.
* `}` : `data "aws_subnets"` block band.

##### 3C. Ubuntu Operating System Ki Image (`aws_ami`) Dhondna
* `data "aws_ami" "ubuntu" {` : Jab aap naya virtual computer banate hain, to usmein koi OS (jaise Windows ya Ubuntu) install hona zaroori hai. AWS mein OS ki ready-made image ko **AMI** (Amazon Machine Image) kehte hain. Hum isko `ubuntu` naam se dhond rahe hain.
* `most_recent = true` : Agar ek jaisi kai purani aur nayi images mil jayein, to **sab se nayi (latest)** wali uthao.
* `owners = ["099720109477"]` : `099720109477` Canonical (Ubuntu banane wali company) ka official AWS account ID hai. Is se yaqeen ho jata hai ke image asli aur trusted hai, kisi random shakhs ki nahi.
* `filter {` : Mazeed channi laga rahe hain.
* `name = "name"` : Image ke naam ke hisaab se filter karo.
* `values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]` : Hum **Ubuntu 22.04 (Jammy)** server ki 64-bit (`amd64`) SSD image chahte hain. Aakhir mein `*` (wildcard) ka matlab hai ke aakhir mein jo date ya build number ho, chalega.
* `}` : `filter` block band.
* `}` : `data "aws_ami"` block band.

#### Hissa 4: `resource "..." "..." { ... }` — Asal Naya Computer (EC2) Banana
* `resource "aws_instance" "hello_world" {` : Hum ek naya **EC2 instance** (AWS ka virtual server/computer) bana rahe hain, aur Terraform ke andar apni aasani ke liye is resource ka naam `hello_world` rakha hai.
* `ami = data.aws_ami.ubuntu.id` : Is computer mein kaunsa OS dalna hai? Jo Ubuntu AMI humne upar `data` block mein dhondi thi, uski `id` yahan laga di.
* `instance_type = "t3.micro"` : Computer ki taaqat (CPU aur RAM ka size). `t3.micro` ek chota, sasta/free-tier friendly size hai jo seekhne aur chote kaam ke liye acha hota hai.
* `subnet_id = data.aws_subnets.default.ids[0]` : Is computer ko kis subnet (gali/zone) mein rakhna hai? Upar jo subnets ki list aayi thi, uske pehle item (`[0]`, kyunki programming mein counting `0` se shuru hoti hai) ki `id` yahan di gayi hai.
* `tags = {` : Tags aise labels/stickers hote hain jo resources ko pehchanne aur organize karne ke liye lagaye jate hain.
* `CreatedBy = "terraform"` : Ek label laga diya ke yeh server Terraform ne banaya hai (taake baad mein pata chale ke yeh haath se nahi bana balke IaC se bana hai).
* `}` : `tags` block band.
* `}` : `resource "aws_instance"` block band.

### Hissa 5: `output "..." { ... }` — Kaam Hone Ke Baad Natija Dikhana
* `output "aws_instance_arn" {` : Jab sab ban jaye to terminal/screen par ek value print kar ke dikhao, aur us output ka naam `aws_instance_arn` rakho.
* `description = "The ARN of the created EC2 instance"` : Insani samajh ke liye choti si wazahat ke yeh output kya hai. **ARN** (Amazon Resource Name) AWS mein har resource ka ek unique poora address/ID hota hai (jaise `arn:aws:ec2:us-east-2:123456789012:instance/i-0abc123...`).
* `value = aws_instance.hello_world.arn` : Jo `hello_world` naam ka instance abhi bana hai, uska `arn` nikal kar dikha do.
* `}` : `output` block band.

Ab jab aap terminal mein is `~/terraform-ec2-demo` folder ke andar ja kar `terraform init` chalate hain, toh aap ko bilkul wahi manzar dikhai deta hai jo **Listing 1.1** mein dikhaya gaya hai:

```text
Listing 1.1 Initializing a Terraform project
$ terraform init #A

Initializing the backend... #B

Initializing provider plugins... #C
- Finding HashiCorp/aws versions matching "~> 4.0"... #D
- Installing HashiCorp/aws v4.41.0... #E
- Installed HashiCorp/aws v4.41.0 (signed by HashiCorp) #F

Terraform has created a lock file .terraform.lock.hcl to record the provider
selections it made above. Include this file in your version control repository
so that Terraform can guarantee to make the same selections by default when
you run "terraform init" in the future.

Terraform has been successfully initialized!

You may now begin working with Terraform. Try running "terraform plan" to see
any changes that are required for your infrastructure. All Terraform commands
should now work.

If you ever set or change modules or backend configuration for Terraform,
rerun this command to reinitialize your working directory. If you forget, other
commands will detect it and remind you to do so if necessary.

#A In our terminal we run the Terraform command with the init subcommand.
#B During init Terraform confirms it can speak with your state backend.
#C This command also downloads any modules or providers used by your project.
#D Terraform resolves the version constraint into a specific version.
#E The specific provider is then installed.
#F Providers are signed cryptographically for security, so you know who published it.
```

**Listing 1.1** ke console output ki har ek line ka matlab tafseel se samajhte hain:

* **`$ terraform init` (`#A`):** Terminal mein hum `terraform` ke sath `init` subcommand chala kar project ki tayyari shuru karte hain.
* **`Initializing the backend...` (`#B`):** Terraform sab se pehle is baat ki tasdeeq karta hai ke woh aap ke state backend (jo filhal local computer hai) ke sath sahi tareeqe se raabta kar sakta hai.
* **`Initializing provider plugins...` (`#C`):** Ab Terraform code mein likhe gaye providers aur modules ko download karne ka kaam shuru karta hai.
* **`- Finding HashiCorp/aws versions matching "~> 4.0"...` (`#D`):** Code mein hum ne shart lagayi thi ke AWS provider ka version `4.0` series ka hona chahiye (`~> 4.0`). Terraform registry mein dhoond kar us shart par poora utarne wala behtareen makhsoos version (`v4.41.0`) muntakhib karta hai.
* **`- Installing HashiCorp/aws v4.41.0...` (`#E`):** Muntakhib shuda version `v4.41.0` ko internet se download karke aap ke folder (`.terraform` directory) mein install kiya jata hai.
* **`- Installed HashiCorp/aws v4.41.0 (signed by HashiCorp)` (`#F`):** Hifazat (**security**) ke liye har provider par **cryptographic signature** hota hai. Terraform yeh tasdeeq karta hai ke yeh plugin waqai asli HashiCorp company ne hi banaya hai aur kisi hacker ne is mein koi tabdeeli nahi ki.
* **`.terraform.lock.hcl` Ka Paigham:** Terraform ek khaas lock file `.terraform.lock.hcl` banata hai jis mein darj hota hai ke aaj kaun sa exact provider version install hua hai. Terraform hidayat karta hai ke is file ko apne Git repository mein zaroor save karein taake aap ki team ka koi doosra fard ya aap khud mustaqbil mein jab bhi `terraform init` chalayein, toh bilkul wahi version install ho aur kisi qism ka farq na aaye.
* **Kamyabi Aur Agla Qadam:** Aakhir mein Terraform khushkhabri sunata hai ke initialization mukammal ho gayi hai, ab aap `terraform plan` chala kar dekh sakte hain ke kya tabdeeliyaan zaroori hain, aur agar aap kabhi backend ya modules ki setting badlein toh is command ko dubara chalana na bhulein.


## 1.4.3 Plan

Terraform **plan** ek hi waqt mein ek amal (**action**) bhi hai aur ek nateeja (**output**) bhi—jab aap `terraform plan` command chalate hain, toh yeh ek mukammal mansooba (**plan**) calculate karke tayyar karta hai jisay baad mein `apply` marhale ke dauran istemal kiya ja sakta hai.

Khud is planning ke amal ke andar **teen zaili marahil (subphases)** hote hain:

1. **Refresh:** Sab se pehle Terraform seedha cloud vendor (jaise AWS) se raabta karke infrastructure ki asli mojooda halat (**real state**) parhta hai, aur sath hi code mein maujood tamam **data sources** ki maloomat bhi taza karta hai taake pata chal sake ke pichli baar Terraform chalane ke baad se ab tak kya kuch tabdeel ho chuka hai.
2. **Compare:** Doosre marhale mein Terraform pichle qadam se hasil shuda mojooda halat (**state**) ka muqabla us halat se karta hai jo aap ke likhe hue code ke mutabiq honi chahiye.
3. **Plan:** Teesre marhale mein Terraform un tamam actions ka ek **DAG (Directed Acyclic Graph)** tayyar karta hai jin par amal karke asli infrastructure ko aap ke code ki tawaqquat ke bilkul mutabiq laya ja sake.

Hamari misal mein jahan hum ek naya EC2 instance shamil kar rahe hain, hum dekhte hain ke hamara code pehle AWS se kuch zaroori maloomat dhoond kar lata hai aur phir tajweez karda tabdeeli (**proposed change**) hamare samne pesh karta hai. Yeh bilkul hamari tawaqqu ke mutabiq hai—hum ek single server shamil karna chahte thay aur plan dikhata hai ke Terraform ne is tabdeeli ko pakar liya hai aur apne mansoobe mein ek `create` action tay kiya hai taake `hello_world` naam ka `aws_instance` banaya ja sake.

**Listing 1.2** mein `terraform plan -out tfplan` chalane ka mukammal output dekhte hain:

```text
Listing 1.2 Using Terraform to plan changes
$ terraform plan -out tfplan #A

data.aws_vpc.default: Reading... #B
data.aws_ami.ubuntu: Reading... #B
data.aws_ami.ubuntu: Read complete after 0s [id=ami-0cb81cb394fc2e305] #B
data.aws_vpc.default: Read complete after 0s [id=vpc-cc5449a4] #B
data.aws_subnets.default: Reading... #B
data.aws_subnets.default: Read complete after 0s [id=us-east-2] #B

Terraform used the selected providers to generate the following execution #C
plan. Resource actions are indicated with the following symbols:
  + create #D

Terraform will perform the following actions:

  # aws_instance.hello_world will be created
  + resource "aws_instance" "hello_world" { #E
  	+ ami                              	= "ami-0cb81cb394fc2e305"
  	+ arn                              	= (known after apply) #F
  	+ get_password_data                	= false
  	+ host_id                          	= (known after apply)
  	+ host_resource_group_arn          	= (known after apply)
  	+ id                               	= (known after apply)
  	+ instance_initiated_shutdown_behavior = (known after apply)
  	+ instance_state                   	= (known after apply)
  	+ instance_type                    	= "t3.micro"
	## “known after apply” attributes truncated ##
  	+ source_dest_check                	= true
  	+ subnet_id                        	= "subnet-b96b6ed1"
	## “known after apply” attributes truncated ##
  	+ tags                             	= {
      	+ "CreatedBy" = "terraform"
    	}
  	+ tags_all                         	= {
      	+ "CreatedBy" = "terraform"
    	}
	}

Plan: 1 to add, 0 to change, 0 to destroy. #G

Changes to Outputs: #H
  + aws_instance_arn = (known after apply) #I

#A Here we're running the plan subcommand and saving the output.
#B The first thing Terraform does is refresh state and look up data sources.
#C The rest of the output describes the changes Terraform will make.
#D This plan only has create actions, but updating, replacing, or deleting are also options.
#E Each resource and the changes to it get displayed for the user to evaluate the plan.
#F Some fields will only be available after they're created.
#G At the end of the plan there's a brief summary.
#H If any outputs are changed they are listed here.
#I The new value of the output will not be known until after the apply.
```

**Listing 1.2** ke console output ki har ek line ko ghaur se samajhte hain:

* **`$ terraform plan -out tfplan` (`#A`):** Hum `plan` command chalate hain aur `-out tfplan` flag ke zariye is mansoobe ko `tfplan` naam ki ek binary file mein mehfooz kar lete hain taake baad mein `apply` karte waqt bilkul yahi mansooba chale.
* **`data.aws_vpc.default: Reading...` aur baqi `data` lines (`#B`):** Sab se pehle Terraform apni state refresh karta hai aur AWS se data sources ki maloomat parhta hai—pehle default VPC aur Ubuntu AMI ki IDs parhi jati hain, aur phir us VPC ke andar maujood default subnets ki list parhi jati hai.
* **`Terraform used the selected providers...` (`#C`):** Ab baqi poora output un tabdeeliyon ki tafseel batata hai jo Terraform cloud par karne ja raha hai.
* **`+ create` (`#D`):** Sabz rang ka `+` nishan dikhata hai ke yeh resource naya banaya jayega. (Is plan mein sirf `create` actions hain, lekin doosre plans mein update ke liye `~`, delete ke liye `-`, aur replace ke liye `-/+` ke nishanat bhi aate hain).
* **`+ resource "aws_instance" "hello_world" { ... }` (`#E`):** Har resource aur us ki tamam settings (`ami`, `instance_type = "t3.micro"`, `subnet_id = "subnet-b96b6ed1"`, aur `tags`) ko khol kar user ke samne rakha jata hai taake woh plan ka achi tarah jaiza le sake.
* **`(known after apply)` (`#F`):** Kuch fields aisi hoti hain—jaise `arn`, `id`, ya `instance_state`—jin ki qeematain abhi maloom nahi ho saktin kyunke woh tabhi paida hongi jab AWS asliyat mein server bana dega. Writer ne is output ko chota rakhne ke liye kuch izafi `(known after apply)` lines ko beech mein se kaat kar `## “known after apply” attributes truncated ##` likh diya hai.
* **`Plan: 1 to add, 0 to change, 0 to destroy.` (`#G`):** Plan ke aakhir mein ek mukhtasar khulasa (**summary**) aata hai jo wazeh batata hai ke 1 cheez shamil hogi, 0 tabdeel hongi, aur 0 khatam ki jayengi.
* **`Changes to Outputs:` (`#H`) aur `+ aws_instance_arn = (known after apply)` (`#I`):** Agar code mein likhe gaye kisi output mein koi tabdeeli aa rahi ho toh woh yahan dikhayi jati hai. Chunkay `aws_instance_arn` server banne ke baad hi milega, is liye abhi us ke samne `(known after apply)` likha hai.

Ek baar jab plan mukammal ho jata hai, toh us ke sath teen mein se koi ek kaam hota hai: ya toh usay ek file mein save kar liya jata hai (jaise hum ne `tfplan` mein kiya), ya usay rad (**discarded**) kar diya jata hai, ya phir agar aap ne seedha `terraform apply` chalaya ho toh woh khud-ba-khud lagoo ho jata hai.

Jaisa ke pehle zikr kiya gaya tha, Terraform plans asal mein **DAGs (Directed Acyclic Graphs)** hote hain—jo is baat ko kehne ka ek technical andaaz hai ke plan ke andar bohat se resources ek doosre par munhasir (**dependent**) hote hain. Agar aap `terraform graph` command istemal karein, toh Terraform ek khas graph file (DOT format mein) nikal kar deta hai jisay **GraphViz** jaise tools ke zariye in resources ki ek khoobsurat tasveeri shakal (**visual representation**) mein badla ja sakta hai.

<div align="center">
  <img src="./images/1.6.png" width="600"/>
</div>

**Figure 1.6** usi project ke plan ka woh graph dikhata hai jo Terraform ne `terraform graph` command se khud banaya hai—yeh bilkul wahi kaam bayan karta hai jo abhi hum ne `terraform plan` ke text mein dekha, bas alfaz ke bajaye tasveer ki shakal mein. (Note: Is tasveer mein EC2 instance ka naam `web` aur purane AWS provider ke mutabiq `data.aws_subnet_ids.main` dikhaya gaya hai, jo ke Listing 1.2 ke `data.aws_subnets.default` ke hi mutaradif hai). Aaiye **Figure 1.6** ko upar se niche tak step-by-step samajhte hain:

* **`[root] root` (Sab Se Upari Oval):** Yeh Terraform ke poore graph ka sab se upari aur markazi nuqta hai jahan se har cheez shuru hoti hai.
* **`[root] provider["registry.terraform.io/hashicorp/aws"] (close)` (Doosra Oval):** `root` se ek teer niche is node ki taraf aata hai, jo is baat ki nishandahi karta hai ke jab tamam kaam mukammal ho jayenge toh aakhir mein AWS provider ke connection ko band (**close**) kiya jayega.
* **`aws_instance.web` (Darmiyani Mustateel / Rectangle):** Is ke baad teer `aws_instance.web` ki taraf aata hai, jo hamara asal EC2 server hai. Chunkay is server ko banne ke liye pehle AMI aur Subnet ki maloomat chahiye, is liye yahan se do teer niche ki taraf nikalte hain:
* Baayen taraf wala teer `data.aws_ami.ubuntu` ki taraf jata hai (taake server ke liye Ubuntu image dhoondi ja sake).
* Daayen taraf wala teer `data.aws_subnet_ids.main` ki taraf jata hai (taake server ke liye subnet dhoonda ja sake).
* **`data.aws_vpc.main` (Daayen Nichla Rectangle):** `data.aws_subnet_ids.main` se ek teer mazeed niche `data.aws_vpc.main` ki taraf jata hai—kyunke subnets ka pata lagane ke liye pehle yeh jan-na zaroori hai ke main VPC kaun sa hai.
* **`provider["registry.terraform.io/hashicorp/aws"]` (Sab Se Nichla Diamond):** Aakhir mein `data.aws_ami.ubuntu` aur `data.aws_vpc.main` dono se teer nikal kar sab se niche maujood AWS provider ke node se mil jate hain, jo dikhata hai ke in tamam data sources aur resources ko chalane ki buniyad yahi AWS provider hai.


## 1.4.4 Apply

**Apply** marhale ke dauran, Terraform engine un tamam actions ko chalata hai jo `plan` marhale mein tay kiye gaye thay—yani bilkul usi sahi tarteeb mein resources ko banana (**creating**), mitana (**deleting**), aur tabdeel karna (**updating**) jis tarteeb ka faisla plan ne kiya tha. Is `apply` marhale mein hum wahi `tfplan` file Terraform ko dete hain jo hum ne pichle marhale mein save ki thi—aur agar koi plan file na di jaye, toh Terraform `apply` shuru karte waqt pehle khud ek naya plan banata hai (aur user se `yes` likh kar ijazat mangta hai).

Chunkay hamari matlooba tabdeeli sirf ek single resource (ek EC2 server) banane ki hai, is liye hamara `apply` marhala bohat mukhtasar hai. Terminal mein `terraform apply tfplan` chalane par niche diya gaya output samne aata hai:

```text
$ terraform apply tfplan #A

aws_instance.hello_world: Creating... #B
aws_instance.hello_world: Still creating... [10s elapsed] #C
aws_instance.hello_world: Creation complete after 12s [id=i-01792587739c8e453] #D

Apply complete! Resources: 1 added, 0 changed, 0 destroyed. #E

Outputs:

aws_instance_arn = "arn:aws:ec2:us-east-2:966612157092:instance/i-01792587739c8e453" #F

#A Here we run the apply subcommand while passing through the plan file we created earlier.
#B While Terraform runs through the apply it will update you on what is doing.
#C Some resources can take awhile to create.
#D Once created resources will have a unique ID associated with them.
#E The apply command also has a summary, just like the plan command.
#F Now that the resource exists the output has been updated.
```

Is `apply` command aur is ke console output ki har line ka matlab samajhte hain:

* **`$ terraform apply tfplan` (`#A`):** Hum `apply` subcommand chalate hain aur sath mein pichle marhale mein banayi gayi `tfplan` file us ke hawale kar dete hain taake Terraform baghair kisi izafi sawal ke foran usi mansoobe par amal shuru kar de.
* **`aws_instance.hello_world: Creating...` (`#B`):** Jaise-jaise Terraform apply ko chalata hai, woh screen par live update deta rehta hai ke is waqt woh kya kar raha hai—yahan us ne AWS ko server banane ka hukam bhej diya hai.
* **`aws_instance.hello_world: Still creating... [10s elapsed]` (`#C`):** Kuch cloud resources ko banne mein thora waqt lagta hai. Har 10 second baad Terraform screen par likh kar batata hai ke kaam abhi jari hai aur kitna waqt guzar chuka hai (`10s elapsed`) taake user ko pata rahe ke program atka nahi hai.
* **`aws_instance.hello_world: Creation complete after 12s [id=i-01792587739c8e453]` (`#D`):** Kul 12 second ke baad server mukammal taur par ban jata hai, aur AWS usay ek munfarid shanakhti number (**unique ID**) de deta hai (`i-01792587739c8e453`), jisay Terraform apni state file mein bhi mehfooz kar leta hai.
* **`Apply complete! Resources: 1 added, 0 changed, 0 destroyed.` (`#E`):** Bilkul `plan` command ki tarah, `apply` ke aakhir mein bhi ek mukammal khulasa (**summary**) aata hai jo tasdeeq karta hai ke 1 resource shamil hua, 0 tabdeel hue, aur 0 khatam kiye gaye.
* **`Outputs:` aur `aws_instance_arn = "arn:aws:ec2:us-east-2:966612157092:instance/i-01792587739c8e453"` (`#F`):** Chunkay ab server asliyat mein wajood mein aa chuka hai, is liye jo ARN plan ke waqt `(known after apply)` dikh raha tha, ab us ki asli qeemat update ho kar screen par aa gayi hai.

Hamara apply kamyab raha aur naya instance launch ho gaya! Aap creation complete ke paigham mein instance ki ID dekh sakte hain, aur chunkay hamare code ne is ke ARN ko ek output ke taur par define kiya tha, is liye aap usay `Outputs:` ke hisse mein bhi dekh sakte hain. Is pooray instance ko banane mein kul **12 second** ka waqt laga.

Yeh amal resources ki noiyat ke hisab se kuch zyada waqt bhi le sakta hai (maslan ek bara database banne mein 5 se 10 minute lag sakte hain). Tezi lane ke liye Terraform koshish karta hai ke jitne zyada kaam ek hi waqt mein mutawazi taur par (**concurrent operations**) chalaye ja sakein, unhein ek sath chalaye—yani woh tamam resources jo ek doosre par munhasir nahi hain, Terraform un sab ko ek hi waqt mein banane ke liye cloud ko bhej deta hai. Is sab ke bawajood, Terraform ke zariye infrastructure launch karna haath se banane ke muqable mein taqreeban hamesha zyada tez hota hai, kyunke Terraform ko jo bhi takheer (**delays**) paish aati hain woh aam taur par **cloud vendor ki taraf se (vendor side)** hoti hain jab cloud ke servers par asli hardware tayyar ho raha hota hai.

Kaam mukammal hone par Terraform ek status message dikhata hai jis se aap ko pata chalta hai ke kitne resources banaye gaye (**created**), kitne update hue, ya kitne khatam (**destroyed**) kiye gaye, aur agar dauran-e-kaam koi kharabi (**errors**) paish aayi ho toh us ki tafseel bhi samne aa jati hai. Agle chapter mein hum is baat par nihayat tafseel se baat karenge ke Terraform ki zaban (HCL) istemal karte hue in resources ko khud kaise likha aur define kiya jata hai.

---

# 1.5 What Are People Using This For?

**Terraform** yaqeenan ek zabardast aur taqatwar tool hai, lekin asli sawal yeh hai ke duniya bhar mein log is ke zariye kar kya rahe hain? Writer kehte hain ke is sawal ka ek makhsoos jawab dena is liye thora mushkil hai kyunke Terraform ko taqreeban har qism ke kaam ke liye istemal kiya ja sakta hai. Phir bhi, guzishta chand saalon mein writer ne apni aankhon se is ke kai hairat-angez aur behtareen haqeeqi istemalat dekhe hain jin mein se char sab se ahem misalein niche tafseel se bayan ki gayi hain.


## 1.5.1 Machine Learning Training

Aaj kal har taraf **Machine Learning (ML)** ki dhoom machi hui hai, lekin kisi bhi ML model ko train karna (yani usay data dikha kar sikhana) behad mehnga kaam hai kyunke is ke liye nihayat taqatwar aur mehngi computer machines (jaise GPUs) chahiye hoti hain. Is bhari kharche ko sambhalne ke liye companies aam taur par ek samajhdari bhara tareeqa apnati hain: woh khud mehngi machines khareedne ke bajaye **Google**, **Azure**, aur **AWS** jaise cloud providers se yeh saaz-o-saman kiraye par leti hain. Is ka sab se bada faida yeh hota hai ke researchers sirf usi waqt machines ko chala kar paise bachate hain jab unhein waqai model train karne ki zaroorat hoti hai, aur kaam khatam hote hi unhein band kar dete hain.

Machine learning models ko train karne ke liye aam taur par ek poora **cluster** (kai taqatwar computers ka ek jhund) banana parta hai. Is ek cluster ko khara karne mein kai paicheeda marahil shamil hote hain:

* **Networking Tayyar Karna:** Tamam machines ko aapas mein jorne aur mehfooz rakhne ke liye network banana.
* **Machines Ke Templates Define Karna:** Yeh tay karna ke har compute machine mein kitni memory, kitne processors, aur kaun sa software hoga.
* **High-Performance Filesystem:** Ek nihayat tez-raftar filesystem faraham karna taake machines bina ruke tezi se bhari data parh sakein.
* **High-Reliability Storage System:** Jab model train ho kar tayyar ho jaye, toh usay mehfooz rakhne ke liye ek bharose-mand storage system dena.
* **Permissions Banana Aur Assign Karna:** Compute nodes (machines) ko is baat ki ijazat dena ke woh us tez filesystem aur storage system tak pahunch sakein.
* **Autoscaling Ka Nizam:** Agar training jobs barh jayein toh machines khud-ba-khud barh jayein aur jobs kam hon toh machines band ho jayein—is **autoscaling** ka faida uthane ke liye chalne wale jobs ki tadad par nazar rakhni parti hai, jis ki wajah se ek **Redis cluster** (jobs ki qatar sambhalne ke liye) aur ek **Lambda function** (jo jobs dekh kar autoscaling ko shuru kare) ki zaroorat bhi shamil ho jati hai.

Yeh sab sun-ne mein bohat zyada paicheeda lagta hai, hai na? Zyada tar teams ke liye yeh ek aisa bada project hota hai jisay haath se mukammal karne mein aasani se **kai hafte** lag sakte hain. Lekin Terraform aise mushkil project ke liye do nihayat wazeh aur bade faide deta hai:

1. **Mil Kar Design Banana Aur Tadreeji Behtari:** Khud Terraform code ko is baat ke liye istemal kiya ja sakta hai ke poori team mil-jul kar cluster ka design tayyar kare. Is se aap shuru mein bilkul sada hisson ke sath kaam shuru karke waqt ke sath-sath us mein behtari la sakte hain. Misal ke taur par, pehle cluster ko baghair autoscaling ke banaya ja sakta hai taake kaam shuru ho jaye, aur phir baad mein usi code mein autoscaling shamil kar di jaye.
2. **Chand Lamhon Mein Clusters Banana Aur Mitana:** Terraform ko istemal karke teams ek hi waqt mein ek se zyada clusters launch kar sakti hain aur zaroorat poori hote hi chand lamhon mein unhein khatam kar sakti hain. Aur agar kisi team ki koi khaas alag zaroorat ho, toh unhein bilkul shuru se kuch naya banane ke bajaye sirf pehle se maujood code mein thori si tabdeeli karni parti hai.


<div align="center">
  <img src="./images/1.7.png" width="600"/>
</div>

**Figure 1.7** ek machine learning training cluster ke isi poore dhanchay ko step-by-step dikhata hai. Aaiye is tasveer ke har hisse aur har teer (arrow) ko samajhte hain:

* **VPC (Sab Se Bahari Box):** Yeh poora cluster ek mehfooz network yani **VPC** ke andar band hai.
* **Autoscaling Group Aur Nodes:** VPC ke andar ek **Autoscaling Group** ka box hai jis ke andar **Nodes** (asl compute machines) chal rahi hain. Yeh group zaroorat ke mutabiq in nodes ki tadad kam ya zyada karta hai.
* **fsx (High-Performance Filesystem):** VPC ke andar baayen taraf `fsx` maujood hai, jis ka `Nodes` ke sath do-tarfa (dono taraf teer wala) raabta hai taake nodes tezi se data parh aur likh sakein.
* **redis Aur lambda (Autoscaling Ka Dimagh):** VPC ke daayen upari hisse mein `redis` maujood hai jahan training jobs ki line lagi hoti hai. `redis` se ek teer seedha `Nodes` ki taraf jata hai taake nodes wahan se apna kaam utha sakein. Doosra teer `redis` se `lambda` ki taraf jata hai, aur phir `lambda` se ek teer `Autoscaling Group` ki deewar par lagta hai—yani Lambda har waqt Redis mein jobs ki tadad dekhta hai aur Autoscaling Group ko ishara deta hai ke mazeed Nodes chalani hain ya band karni hain.
* **s3 (VPC Se Bahar Nichla Box):** VPC ke bahar niche `s3` storage maujood hai, jis ka `Nodes` ke sath do-tarfa raabta hai taake nodes tayyar shuda models ko hamesha ke liye S3 mein mehfooz kar sakein.
* **iam_role (VPC Se Bahar Daayen Nichla Box):** Sab se daayen niche `iam_role` hai jis se ek teer nikal kar seedha `Nodes` par jata hai—yeh un nodes ko `fsx` aur `s3` istemal karne ki qanooni ijazat (permissions) deta hai.


## 1.5.2 API And Web Services

Terraform ka ek aur nihayat aam istemal web applications ya APIs ko host karna hai, khaas taur par jab aap chahte hon ke traffic barhne par aap ki website bina ruke bade paimane par phail (**scale**) sake. Ek aam web application ke peeche zyada tar ek jaise hi buniyadi hissay kaam kar rahe hote hain:

* **Load Balancers:** Jo bahar se aane wale users ke traffic ko alag-alag servers par barabar taqseem karte hain.
* **Web Application Tasks Ya Instances:** Aap ki asal website ya API ke chalte hue chote-chote hissay ya servers.
* **SSL Certificates:** Website ko mehfooz (HTTPS) banane ke liye security certificates.
* **DNS Records:** Aap ki website ko ek aasan aur yaad rehne wala naam (jaise `example.com`) dene ke liye.
* **Caching Layer Aur Database:** Tez-raftar data access ke liye cache aur mustaqil data mehfooz rakhne ke liye database.

Yeh tamam hissay hawa mein nahi bante, balkay yeh sab **network layers** ke upar tameer kiye jate hain—is ka matlab hai ke chote networks (**subnets**) banana, is baat ka intezam karna ke khufiya (**private**) subnets mein rakhe gaye servers bahar se mehfuz rehte hue bhi zaroorat parne par internet tak pahunch sakein, aur isi tarah ke kai aur chote-chote components jorna.

<div align="center">
  <img src="./images/1.8.png" width="600"/>
</div>

**Figure 1.8** kisi bhi web service ko deploy karte waqt istemal hone wale inhi aam components aur un ke darmiyan traffic ke bahao ko step-by-step dikhata hai:

* **internet (Sab Se Upar Bahari Box):** Tasveer ke sab se upar awami **internet** hai jahan se users aap ki website kholte hain.
* **vpc (Main Network Box):** Is ke niche aap ka apna network **vpc** hai jis ke andar do bade hissay banaye gaye hain: **public_subnet** (upar daayen taraf) aur **private_subnet** (niche baayen taraf).
* **public_subnet Ke Andar:** Is hisse mein do cheezein hain: daayen taraf **load_balancer** aur baayen taraf **nat** (NAT Gateway). `internet` se ek teer niche `load_balancer` par aata hai (yani users ki requests yahan aati hain), jabke `nat` se ek teer upar `internet` ki taraf jata hai (taake andar ke servers bahar internet se updates waghera le sakein).
* **private_subnet Ke Andar:** Is khufiya hisse mein **ECS Cluster** hai, us ke andar **ECS Service** hai, aur us ke andar aap ki asal application ka **task** chal raha hai. Isi private subnet mein `task` ke daayen taraf **database** aur **cache** bhi mehfooz rakhe gaye hain.
* **Components Ke Darmiyan Raabte (Arrows):**
* `load_balancer` se ek lamba teer niche se ghoom kar `private_subnet` ke andar maujood `task` tak jata hai—yani bahar se aane wali user request load balancer se hoti hui seedha aap ki application tak pahunchti hai.
* `task` se do teer daayen taraf `database` aur `cache` ki taraf jate hain taake application apna data parh aur likh sake.
* `task` se ek teer upar ja kar public subnet ke `nat` gateway se milta hai taake private subnet mein hone ke bawajood application zaroorat parne par bahar internet se raabta kar sake.


* **certificate Aur dns record (VPC Se Bahar Niche):** VPC ke bahar niche **certificate** aur **dns record** maujood hain, aur in dono se teer upar ja kar `load_balancer` se milte hain—yani domain name aur SSL security dono load balancer ke sath jure hote hain.



Jab aap is pooray paicheeda dhanchay ko ek **Terraform module** ke andar band kar dete hain, toh kisi bhi developer ke liye apni nayi web service launch karna behad aasan ho jata hai—unhein in tamam networking aur subnet ki bareekiyon ke baare mein bilkul sochna nahi parta. Developer ki nazar se unhein sirf apne software code ki fikar karni hoti hai, aur baqi poora infrastructure woh module khud sambhal leta hai. Agarچہ shuru mein aisa ek mukammal module banane mein kuch mehnat lagti hai, lekin ek baar ban jane ke baad usay naye maqasid aur advanced features ke liye mazeed behtar banaya ja sakta hai, aur phir woh tamam behtariyaan ek hi waqt mein un tamam teams tak pahunchayi ja sakti hain jo us module ko istemal kar rahi hain.


## 1.5.3 Single Sign-On Authentication Structure

Cloud servers aur networks se bilkul hat kar ek alag simt mein dekhein, toh writer ne dekha hai ke companies bade **Single Sign-On (SSO)** systems—jaise ke **Okta**—ko chalane aur manage karne ke liye bhi Terraform istemal karti hain. Yeh authentication systems badi companies mein kafi paicheeda ho sakte hain kyunke in ke andar hazaron users, mukhtalif groups, darjanon applications, security policies, aur roles shamil hote hain.

<div align="center">
  <img src="./images/1.9.png" width="700"/>
</div>

**Figure 1.9** ek Single Sign-On (SSO) system ke in buniyadi hisson aur un ke darmiyan rishte ko bilkul seedhi tarteeb mein dikhata hai:

* **Users (Sab Se Baayen Box):** Sab se pehle company ke mulazimeen yani **Users** hote hain.
* **Group Membership Ke Zariye Groups Tak:** `Users` se ek teer nikalta hai jis par **Group Membership** likha hai, aur yeh **Groups** ke box se milta hai—yani har user ko us ke department ya kaam ke mutabiq mukhtalif groups (jaise Developers ya Finance) mein shamil kiya jata hai.
* **Groups Se Policies Tak:** `Groups` se agla teer **Policies** ki taraf jata hai, jo yeh tay karti hain ke kis group ke paas kya ikhtiyarat aur security sharaait hain.
* **Policies Se Applications Tak:** Aakhir mein `Policies` se teer **Applications** ki taraf jata hai, jis ka matlab hai ke inhi policies ki buniyad par users ko mukhtalif softwares aur applications chalane ki ijazat milti hai.



In tamam permissions aur groups ko Terraform ke andar rakhne ke teen bade faide hain:

1. **Wazeh Nazar Aur Aasan Intezam:** Khaas taur par badi tanzeemon mein ek hi jagah code dekh kar pata chal jata hai ke kis group ke paas kis application ki rasai hai.
2. **Sakht Security Controls:** Jab company yeh qanoon bana deti hai ke SSO mein koi bhi tabdeeli haath se nahi balkay sirf Terraform ke zariye hogi, toh is par aisi sakht policies lagana aasan ho jata hai ke kisi bhi tabdeeli ke lagoo hone se pehle ek se zyada zimmedar logon ki manzoori (**multiple sign-offs**) lazmi ho.
3. **Qudrati Audit Trail:** Chunkay saara code source control (jaise Git) mein hota hai, is liye har tabdeeli ka mukammal tareekhi record (**audit trail**) khud-ba-khud mehfooz rehta hai ke kis ne kis ko kab kaun si permission di.


## 1.5.4 Rapid Prototyping

Yeh chautha aur aakhri nuqta kisi ek makhsoos software ya system ke baare mein nahi hai, balkay ek aisi **salahiyat (capability)** ke baare mein hai jo kisi bhi team ki kaam karne ki raftaar ko kai guna barha deti hai. Writer batate hain ke unhon ne startups mein kaam karte hue bohat waqt guzara hai, aur wahan jis ek cheez ne kamyabi aur nakami ke darmiyan sab se bada farq dala, woh thi naye khayalat par foran tajurbat karne aur nayi cheezein ijad karne ki salahiyat. Terraform teams ko yeh azaadi is liye deta hai kyunke yeh infrastructure ki choti-choti bareekiyon ko parde ke peeche chupa deta hai.

Is baat ko **hackathons** ya kisi bhi tez-raftar naye project ke hawale se sochein:

* **Baghair Terraform Ke:** Agar ek developer ko sirf apna testing environment khara karne mein ek poora din lagana pare, phir aadha din is baat ko samajhne mein zaya karna pare ke ek queuing system chalane ke mukhtalif parameters kya hain, aur phir data storage ka tareeqa samajhna pare, toh woh apne asal project par ek line ka code likhne se pehle hi izafi taiyariyon par apna qeemti waqt khatam kar chuka hota hai.
* **Reusable Terraform Modules Ke Sath:** Is ke bar-aks, agar wahi developer un systems ke maahir engineers ke likhe hue reusable Terraform modules se apna kaam shuru kare, toh infrastructure wala hissa us ke liye ek tayyar-shuda tool ban jata hai jisay woh chand minutes mein chala kar apni poori tawajjo apne asal maqasad aur product banane par laga sakta hai.

Aakhir mein writer is pehle chapter ka nichor aur kitaab ka agla safar bayan karte hain. Woh kehte hain ke is poori kitaab mein un ka maqsad aap ko woh tamam tools aur hunar sikhana hai jin ke zariye aap Terraform ko istemal karke in tamam faidon ko apni haqeeqi zindagi mein utar sakein. Kitaab ke agle chand chapters mein pehle Terraform ke bilkul buniyadi hisson par baat ki jayegi, aur us ke baad hum mazeed advanced topics ki taraf barhenge—jaise apne reusable modules banana aur mukammal CI/CD pipelines tayyar karna. Is kitaab ke khatam hone tak aap ko na sirf khud Terraform par mazboot girift hasil ho chuki hogi, balkay aap yeh bhi seekh chuke honge ke apne projects aur teams ki quality aur bharose-mandi ko behtar banane ke liye isay kaise istemal karna hai.

---

# 1.6 Terraform And OpenTofu

Saal **2023** ke aakhir mein, Terraform ko banane wali company **HashiCorp** ne ek aisa bara ailan kiya jis ne poori tech duniya ko hila kar rakh diya. HashiCorp ne ailan kiya ke woh Terraform aur apne kai doosre mashhoor tools ka **license** tabdeel kar rahe hain, jo is se pehle tak **open source** (muft aur azaad) thay. Is tabdeeli ka seedha matlab yeh tha ke **Terraform version 1.6** aur us ke baad aane wale tamam naye versions ab open source nahi rahe, balkay un par ek khaas **proprietary license** (yani company ki apni malkiyat aur sakht sharaait wala license) lagoo ho gaya.

Writer kehte hain ke agar yeh kaha jaye ke is faisle se technology community mein ek halchal (**stir**) mach gayi, toh yeh baat haqeeqat se bohat kam hogi—kyunke asal mein wahan ek toofan aa gaya tha. Is ailan ko abhi zyada waqt nahi guzra tha ke kai badi companies ne aapas mein hath milaya aur Terraform ke purane open-source code ko utha kar us se ek bilkul naya open-source project bana diya, jis ka naam **OpenTofu** rakha gaya.


## 1.6.1 HashiCorp's History With Open Source

Apni shuruat mein **Terraform** ek mukammal open-source project ke taur par shuru hua tha aur isay **Mozilla Public License (MPL)** ke tehat release kiya gaya tha. Jab koi company ya developer apna software kisi open-source license ke tehat jari karta hai, toh woh duniya bhar ke users ko kai buniyadi haqooq (**rights**) deta hai:

* **Code Dekhne Aur Badalne Ka Haq:** Koi bhi shakhs us software ka asal code (**source code**) khol kar parh sakta hai aur apni marzi ke mutabiq us mein tabdeeli (**modify**) kar sakta hai.
* **Apna Version Banane Ka Haq:** Log us code ko behtar bana kar software ke apne naye versions release kar sakte hain.
* **Azaadana Istemal Ka Haq:** Users khud yeh faisla kar sakte hain ke woh is software ko kis computer, server, ya cloud system par chalana chahte hain.

Kisi software ko open source karne ke bohat bade aur door-ras faide hote hain:

* **Bina Qeemat Aazmane Ki Sahulat:** Chunkay open-source projects aam taur par bilkul muft dastiyab hote hain, is liye duniya bhar ke engineers aur companies bina kisi shuruati kharche (**upfront cost**) ke unhein khud download karke aazma sakte hain.
* **Ard-Gird Mazboot Ecosystem Ka Banna:** Open-source developers aur doosri companies kisi band (proprietary) software ke muqable mein open-source projects ke gird naye tools banane mein zyada dilchaspi leti hain. Terraform ke maamle mein is ka nateeja yeh nikla ke developers ki ek bohat badi community ne mil kar Terraform ke liye hazaron **providers**, **documentation tools**, **testing frameworks**, aur **reusable modules** bana dale.
* **Doosri Companies Ki Products Mein Shamil Hona:** Is azaadi ka matlab yeh bhi tha ke kai doosri companies ne Terraform ko apni khud ki commercial products ke andar shamil (**incorporating**) kar liya. HashiCorp mein Terraform akela open-source project nahi tha—HashiCorp ke paas **Vault** (passwords aur secrets sambhalne wala tool) aur **Consul** (service networking tool) jaise products bhi thay jin ke gird doosri companies ne apne mukammal karobar aur products khare kiye thay.

Lekin guzishta chand saalon se HashiCorp ke rawaiye mein ek naya rujhan (**trend**) nazar aane laga tha. Company ne apne open-source projects ki community ko sath lekar chalne ke bajaye apni androoni taraqqi (**internal development**) aur apne naye tijarati products par zyada tawajjo deni shuru kar di thi. Yeh mamla **2021** mein us waqt shiddat ikhtiyar kar gaya jab HashiCorp ne GitHub par apni contributor documentation ([https://mng.bz/rKBE](https://mng.bz/rKBE)) ko update karke bilkul saaf alfaaz mein likh diya ke **company ab Terraform project ke liye bahar ke logon ki taraf se aane wali kisi bhi pull request (code tabdeeli) ka jaiza (review) nahi legi**.

Is ke ilawa, community ki taraf se maange jane wale bohat se ahem features ko bhi nazar-andaz (**ignored**) kiya gaya—yahan tak ke un features ko bhi jo bahar ke developers ne khud mukammal taur par code likh kar aur test karke tayyar kar diye thay. Waqt ke sath-sath is rawaiye ne community ke developers ki himmat tor di (**discouraged**), kyunke zyada tar logon ko yeh mehsoos hone laga ke jin open-source usoolon ke sath Terraform shuru hua tha, ab woh company ki tarjeehat (**priority**) mein shaamil nahi rahe.


## 1.6.2 HashiCorp License Changes

Saal **2023** mein HashiCorp ne ailan kiya ke woh **2024** se apne bohat se mashhoor projects ke open-source versions release karna band kar dega, aur is ke bajaye ab un ka code ek naye license **Business Source License (BSL)** ke tehat jari kiya jayega. Is tabdeeli ki zad mein sirf Terraform hi nahi aaya, balkay **Nomad**, **Consul**, **Vault**, aur HashiCorp ke kai doosre projects bhi shamil thay. Albatta kuch doosre hissay—jaise ke khud **Terraform providers** aur woh beshumar choti-badi **software libraries** jo HashiCorp ne guzishta saalon mein release ki thein—woh pehle ki tarah **MPL license** ke tehat open source hi rahein.

**BSL (Business Source License)** ko technical zaban mein ek **Shared Source License** kaha jata hai. Aaiye samajhte hain ke is ka asal matlab kya hai:

* **Code Nazar Aata Hai, Magar Azaad Nahi:** Shared source ka matlab yeh hai ke software ka source code ab bhi internet par aam logon ke dekhne aur jaanchne (**review and audit**) ke liye maujood rehta hai. Lekin asli open-source software ke bar-aks, BSL software par kuch izafi pabandiyan (**limitations**) hoti hain jin ka maqsad software ke malik (HashiCorp) ko us par mukammal ajara-dari (**monopoly power**) dena hota hai.
* **Aam Istemal Ki Ijazat, Tijarati Muqable Par Pabandi:** BSL ab bhi aam afrad aur yahan tak ke companies ko bhi apne zati ya daptari kaam ke liye Terraform istemal karne ki poori ijazat deta hai, **lekin** yeh is baat par sakht pabandi lagata hai ke koi bhi company HashiCorp se khaas tijarati license liye baghair Terraform ke upar apni koi commercial product nahi bana sakti.

HashiCorp ne apne is faisle ki safai dete hue kaha ke is license tabdeeli se doosri companies un ke products ki buniyad par un ke muqable ki services (**competitive services**) nahi bana sakengi, jis se HashiCorp ko behtar products banane mein madad milegi. Naye license ki ibarat is baare mein bilkul wazeh hai—yeh har ek ko apne asli kaam (**production**) mein Terraform istemal karne ki ijazat deta hai, *"basharteke is istemal mein license shuda software ko kisi teesre fard (third parties) ko hosted (cloud service ke taur par) ya embedded (kisi software ke andar jor kar) buniyad par is tarah pesh karna shamil na ho jo HashiCorp ke products ke sath muqabla (competitive) karta ho."*


## 1.6.3 Community Reactions

Jaise hi HashiCorp ne is tabdeeli ka baqaida ailan kiya, poori technology ki dunya mein is par behas aur mubahise ki ek aag si lag gayi. **Reddit**, **Hacker News**, aur yahan tak ke **LinkedIn** par bhi HashiCorp ke is faisle ke asarat aur is ki akhlaqiyat (**ethics**) par behas aur sakht tanqeed roz ka mamool ban gayi jo aaj bhi jari hai.

Khud open-source community is tabdeeli par bohat zyada khul kar boli. Bohat se logon ne yeh dawa kiya ke Terraform—aur is ke sath HashiCorp ke doosre products—kabhi bhi itni maqbooliyat hasil nahi kar sakte thay agar shuruati dinon mein open-source community ne un ka sath na diya hota. Khaas taur par Terraform toh HashiCorp ke baqi products se bhi zyada is baat par munhasir hai ke bahar ke developers aur companies us ke liye **providers** banayein, kyunke unhi providers ki wajah se Terraform qeemti aur kaam ka banta hai. Is ke ilawa **Gruntworks** jaise groups ne Terraform ke gird testing frameworks aur doosre zaroori tools bana kar is ki kamiyon ko poora kiya tha. Bohat se logon ke liye yeh license tabdeeli ek **"rug pull"** (yani achanak paon ke niche se qaleen kheench lene aur bharosa torne) jaisi mehsoos hui.

Terraform ke mahol mein is faisle se sab se zyada mutasir woh companies huin jinhon ne pehle se maujood open-source Terraform ke upar apne products banaye hue thay—aur un ke sath un companies ke hazaron customers bhi pareshan ho gaye. Aise bohat se third-party products maujood hain jo Terraform program ke sath mil kar kaam karte hain, jin mein **private module registries** se lekar mukammal **continuous deployment platforms** (TACOS) tak shamil hain.

Is saare gham-o-ghusse ka nateeja **August 2023** mein ek mushtarka elan-nama (**manifesto**) ki shakal mein samne aaya, jis mein HashiCorp se mutalba kiya gaya ke woh apne license badalne ke faisle par nazar-e-sani (**reconsider**) kare:

* **Bari Himayat:** Is manifesto par **150 se zyada companies**, **11 software projects**, aur **750 se zyada infiradi software developers** ne dastakhat (**signed**) kiye.
* **Khula Ultimatum:** Yeh manifesto sirf ek aam si darkhwast nahi thi—is mein bilkul saaf likha gaya tha ke agar HashiCorp ne baith kar is masle par baat-cheet (**discussion**) na ki, toh Terraform ke open-source version ko aage barhane ke liye ek bilkul naya software project shuru kar diya jayega.


## 1.6.4 OpenTofu Fork

Open-source software ka sab se bada aur buniyadi faida yeh hota hai ke koi bhi developer kisi open-source software ka code lekar us ka apna ek naya version release kar sakta hai. Technology ki zaban mein is amal ko project ko **Forking** karna kehte hain. Tareekh mein is ki bohat si kamyab misalein maujood hain:

* **MariaDB** ko **MySQL** database se fork karke banaya gaya tha.
* **Jenkins** ko **Hudson** automation tool se fork karke banaya gaya tha.
* **LibreOffice** ko **OpenOffice** se fork karke tayyar kiya gaya tha.

Jab HashiCorp ne August 2023 ke manifesto ka koi jawab nahi diya, toh mutalliqa companies aur developers ne wada poora karte hue **OpenTofu** ko Terraform ke ek open-source fork ke taur par ailan kar diya.

<div align="center">
  <img src="./images/1.10.png" width="600"/>
</div>

**Figure 1.10** Terraform aur OpenTofu ki is alag hone (**forking development**) ki tareekh ko ek timeline ke zariye dikhata hai. Aaiye is tasveer ko baayen se daayen (left to right) step-by-step samajhte hain:

* **Upar Wali Jamni Line (Terraform Ki Tareekh):** Tasveer ke upar ek seedhi jamni (purple) line baayen se daayen chalti hai jo Terraform ke mukhtalif versions dikhati hai: `Terraform v1.0.0`, phir `Terraform v1.1.0`, `Terraform v1.2.0`, `Terraform v1.3.0`, `Terraform v1.4.0`, aur phir `Terraform v1.5.0`. Yahan tak Terraform open source (MPL) tha.
* **Terraform Ka Proprietary Safar:** `Terraform v1.5.0` ke baad yahi jamni line seedhi aage barhti hai aur `Terraform v1.6.0` aur `Terraform v1.7.0` tak jati hai—jo ke ab naye proprietary (BSL) license wale versions hain.
* **Niche Wali Neeli Line (OpenTofu Ka Janam):** Bilkul `Terraform v1.5.0` wale nuqte se ek neeli (blue) line niche ki taraf mud kar alag hoti hai aur upar wali line ke barabar aage chalti hai, jis par `OpenTofu v1.6.0` aur `OpenTofu v1.7.0` likha hai. Yeh is baat ki nishandahi karta hai ke OpenTofu ne Terraform ke aakhri open-source version (`v1.5.x`) se apna safar alag kiya aur us ke baad apne open-source versions khud banana shuru kar diye.



OpenTofu ke is ailan ke peeche bohat mazboot himayat khari thi:

* **Companies Ki Badi Sarmaya-Kari:** Kai mashhoor companies—jin mein **Scalr**, **env0**, **Spacelift**, aur **Harness** shamil hain—ne ailan kiya ke woh agle kam az kam **paanch saalon** tak is naye project par kaam karne ke liye kul **18 mukammal waqti developers (dedicated developers)** ke akhrajat uthayengi.
* **Ecosystem Tools Ki Himayat:** Is ke ilawa Terraform par mabni open-source projects ke hami, jaise ke **Gruntworks** (jinhon ne **Terratest** aur **Terragrunt** jaise mashhoor tools banaye hain jin par hum is kitaab mein aage baat karenge), ne bhi is naye project ko mukammal support karne ka ahad kiya.

OpenTofu ne open source aur shafafiyat (**transparency**) dono ko dil se apnaya hai:

* **Linux Foundation Aur CNCF Mein Shamil Hona:** Is project ko **Linux Foundation** mein qabool kar liya gaya hai aur ab yeh **Cloud Native Computing Foundation (CNCF)** mein shamil hone ki taraf barh raha hai. Project ko ek neutral foundation ke andar rakhne ka sab se bada faida yeh hai ke ab yeh kisi ek company ki marzi aur mizaj (**whims of a single company**) ka ghulam nahi rahega.
* **Awami Request For Comment (RFC) Nizam:** Shafafiyat aur khule-pan ke usoolon ke tehat, OpenTofu project mein ek awami **Request for Comment (RFC)** process rakha gaya hai (jo asal mein naye features tajweez karne ka ek khula nizam hai), jis ke zariye duniya ka koi bhi developer apne khayalat aur naye features ki tajaveez pesh kar sakta hai.


## 1.6.5 OpenTofu And Terraform Compatibility

Yaqeenan kisi bhi project ko fork karne ka har pehlu sirf musbat hi nahi hota, balkay is ke kuch naye sawalat aur masail bhi paida hote hain. Sab se badi fikar jo bohat se logon ko hoti hai, woh yeh hai ke kya un ka likha hua purana code sahi kaam karta rahega? Agar aap Terraform ke liye koi code likhte hain, toh aap ko is baat par kitna dhyan dena parega ke asal mein us code ko kaun sa program chala raha hai (Terraform ya OpenTofu)?

Ab tak ki surat-e-haal yeh hai ke **OpenTofu** ne Terraform mein likhe gaye code ke sath mukammal ham-aahangi (**compatibility**) barqarar rakhi hai. Taham, is ke sath hi OpenTofu ne kuch aise features bhi shamil karne shuru kar diye hain jin ki maang community saalon se Terraform se kar rahi thi (maslan state file ko client-side par encrypt karna waghera). Is wajah se OpenTofu ko ab Terraform language ka ek **Superset** samjha ja sakta hai—yani is ke andar Terraform ki tamam cheezon ke sath-sath upar kuch izafi naye features bhi maujood hain.

Is **superset** hone ke do bade nateejay nikalte hain:

1. **Terraform Se OpenTofu Par Jana Aasan:** Agar aap Terraform se OpenTofu par muntaqil hona chahein, toh yeh kaam nihayat aasan hai kyunke aap ka poora purana code bina kisi tabdeeli ke chal jata hai.
2. **OpenTofu Se Wapas Terraform Par Aana Mushkil:** Lekin agar aap ne OpenTofu ke un naye aur khaas features ko istemal karna shuru kar diya jo HashiCorp Terraform mein maujood nahi hain, toh phir wapas OpenTofu se Terraform ki taraf lautna mushkil ho sakta hai.

Is ke ilawa ek aur ahem trade-off bhi hai: agarche OpenTofu ne Terraform language ke sath apni compatibility barqarar rakhi hai, lekin is ki qeemat usay apni releases mein **thori si takheer (slight delay)** ki shakal mein chukani parti hai. Is ki wajah bilkul sada hai: agar HashiCorp Terraform mein koi naya feature shamil karta hai, toh OpenTofu us ka BSL code seedha copy nahi kar sakta. Is ke bajaye OpenTofu ki team ko pehle us feature ke tasavvur ka jaiza lena parta hai aur phir bilkul shuru se apna khud ka code likh kar usay banana parta hai. Isi wajah se aksar aisa hota hai ke Terraform mein kuch naye features aa jate hain jo foran usi din OpenTofu mein dastiyab nahi hote.


## 1.6.6 Using OpenTofu

Zyada tar maamlat mein **OpenTofu** bilkul Terraform ka ek **drop-in replacement** hai—yani aap Terraform ko hata kar us ki jagah seedha OpenTofu rakh dein toh sab kuch pehle ki tarah chalta rehta hai. Ek baar jab aap apne system par OpenTofu install kar lete hain, toh aap ke computer par **`tofu` CLI** dastiyab ho jata hai. Is `tofu` CLI ke andar bilkul wahi tamam commands maujood hain jo `terraform` CLI mein hoti hain (jaise `init`, `plan`, `apply`, `destroy`), jis ka matlab hai ke aap apne terminal mein `terraform` command ke liye `tofu` ka ek **alias** (mutabadil naam) bhi bana sakte hain aur aap ki tamam purani scripts bina ruke kaam karti rahengi.

Aaiye modern standards ke mutabiq dekhte hain ke aap apne purane project folder (maslan `~/terraform-ec2-demo`, jahan aap ki `main.tf` file pari hai) mein `tofu` CLI ko kaise chala sakte hain aur `terraform` ka alias kaise set kar sakte hain:

```bash
cd ~/terraform-ec2-demo
tofu init
tofu plan
alias terraform="tofu"
terraform version
```

Is chote se terminal example ki har ek line ka matlab samajhte hain:

* `cd ~/terraform-ec2-demo`: Sab se pehle aap apne us project folder ke andar jate hain jahan aap ka Terraform HCL code (`main.tf`) maujood hai.
* `tofu init`: Bilkul `terraform init` ki tarah, yeh command OpenTofu registry se zaroori providers (jaise `hashicorp/aws`) download karta hai aur project ko chalane ke liye tayyar karta hai.
* `tofu plan`: Yeh aap ke likhe hue HCL code ko parh kar cloud resources banane ka mukammal execution plan dikhata hai.
* `alias terraform="tofu"`: Linux ya macOS terminal mein yeh command computer ko batata hai ke jab bhi aap `terraform` likhein, toh asal mein peeche `tofu` program chalaya jaye.
* `terraform version`: Jab aap yeh command chalayenge, toh alias ki wajah se screen par OpenTofu ka version (maslan `OpenTofu v1.6.0` ya us se naya) nazar aayega.

License mein is tabdeeli ka ek bohat hi dilchasp nateeja (**repercussion**) yeh nikla ke duniya ke bohat se mashhoor **package managers** (woh software tools jin ke zariye hum computer par programs install karte hain) ne Terraform ke naye versions ko apni fehrist mein rakhna band kar diya kyunke ab woh open source nahi rahe thay:

* **Homebrew Aur Linux Distributions:** Agar aap **Homebrew** (jo macOS aur Linux par software install karne ke liye bohat zyada istemal hone wala package manager hai) istemal kar rahe hain, toh aap ko wahan Terraform ka **v1.5.7** se aage ka koi bhi version nahi milega (kyunke v1.5.7 hi aakhri MPL open-source version tha). Yahi haal bohat si **Linux distributions** ke official repositories ka bhi hai.
* **OpenTofu Ki Aasan Dastiyabi:** Doosri taraf, chunkay **OpenTofu** mukammal taur par open source hai, is liye taqreeban tamam bade open-source package managers (jaise Homebrew, apt, yum, Chocolatey waghera) isay mukammal support karte hain aur is ke naye versions foran faraham karte hain.

Writer aakhir mein yeh wazahat karte hain ke is poori kitaab mein di gayi **har ek misal (example)**, jab tak ke alag se na bataya jaye, **OpenTofu aur Terraform dono par bilkul ek jaisi chalegi**. Jin jagahon par in dono ke darmiyan koi farq hoga, wahan kitaab mein khaas taur par un ki nishandahi ki jayegi aur unhein tafseel se samjhaya jayega. Khud programming language (HCL) mein in dono versions ke darmiyan bohat hi kam farq hai, lekin jaise-jaise hum kitaab ke aakhri aur advanced chapters ki taraf barhenge (khaas taur par jab **testing** aur **CI/CD** ke chapters aayenge), tab hum in dono versions ke darmiyan paida hone wale asarat aur farq ka gehrai se jaiza lenge.


## Summary

Is pehle chapter ke aakhir mein writer ne ab tak parhe gaye tamam ahem nuqat ka ek mukammal khulasa pesh kiya hai:

* **Infrastructure As Code (IaC) Ke Faide:** IaC is baat ki ijazat deta hai ke software development ke behtareen usoolon aur tareeqon (jaise Git versioning, code reviews, aur automated testing) ko seedha cloud infrastructure banane ke kaam par bhi lagoo kiya ja sake.
* **Declarative Languages Ka Buniyadi Usool:** Declarative languages is baat par tawajjo deti hain ke aakhri nateeja (**end results**) kaisa dikhna chahiye, aur peeche chalne wale engine (jaise Terraform) ko yeh azaadi deti hain ke woh khud tay kare ke wahan tak kaise pahunchna hai.
* **HCL Ki Buniyad:** Terraform ko **HCL (HashiCorp Configuration Language)** ke upar banaya gaya hai, jo parhne mein aasan aur insan-dost zaban hai.
* **Terraform Plans Aur DAGs:** Terraform ke plans asal mein **DAGs (Directed Acyclic Graphs)** hote hain, jis ka matlab hai ke tamam actions ek khaas aur sahi tarteeb mein kiye jate hain aur is mein gol chakar wale rishton (**circular dependencies**) ki ijazat nahi hoti.
* **Terraform Ka Buniyadi Workflow:** Terraform ka ek aam aur mushtarka kaam karne ka tareeqa hai—**init**, **plan**, **apply**—jisay developers apne infrastructure mein koi bhi tabdeeli deploy karte waqt istemal karte hain.
* **Terraform Init Marhala:** `terraform init` woh marhala hai jahan Terraform aap ke project ke liye zaroori tamam **providers** ya **modules** ko internet se download karta hai aur backend tayyar karta hai.
* **Terraform Plan Marhala:** `terraform plan` woh marhala hai jahan Terraform aap ke workspace mein pehle se maujood resources ka muqabla aap ke code mein likhe gaye matlooba resources aur configuration ke sath karta hai, taake dono ko ek jaisa karne ke liye ek mukammal mansooba (**plan**) bana sake.
* **Terraform Apply Marhala:** `terraform apply` marhale ke dauran Terraform pichle marhale mein banaye gaye plan ke tamam actions ko asliyat mein cloud par chalata hai.
* **License Tabdeeli Aur OpenTofu Ka Janam:** HashiCorp ne ab Terraform ko open-source license ke tehat release karna band kar diya hai, jis ke nateeje mein **OpenTofu** ke naam se ek naya open-source fork wajood mein aaya hai.
* **OpenTofu Aur Terraform Ki Yak-Saniyat:** OpenTofu aur Terraform taqreeban har jagah ek doosre ki jagah istemal kiye ja sakte hain (**interchangeable**), aur jahan kahin in dono ke darmiyan koi farq hoga, is kitaab mein us ki khaas taur par nishandahi ki jayegi.

Is ke sath hi kitaab ka pehla chapter mukammal hota hai, jis ne aap ko Terraform aur OpenTofu ki buniyad, un ke kaam karne ke tareeqe, aur un ki tareekh se mukammal taur par waqif kar diya hai.