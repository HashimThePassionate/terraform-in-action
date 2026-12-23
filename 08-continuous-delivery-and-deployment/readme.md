# 8. Continous Delivery And Deployment

(Chhota sa note: kitaab ke asli unwaan aur Figure 8.1 mein lafz "Continous" likha hai, jabke durust spelling "Continuous" hoti hai; hum ne kitaab ke exact unwaan ko barkarar rakha hai.)

**Is chapter mein hum kya seekhenge ("This chapter covers"):**

* Private registries mein Terraform modules publish karna
* Semantic versioning ke zariye maintenance ka bojh kam karna
* Infrastructure ko environments mein deploy karna
* Continuous delivery platforms ko samajhna aur dekhna
* GitOps ka tareeqa aur us ke faiday
* Terragrunt ka istemal
* Secret management (passwords, keys aur tokens ko mehfooz rakhna)

Ab aate hain chapter ke shuruati introduction par. Waqt ke sath sath software industry badli hai, aur us ke sath woh tools bhi badal gaye hain jo hum rozmarrah istemal karte hain.

**CI aur CD ka purana tasawur:**
Pehle zamane mein Continuous Integration (**CI**) aur Continuous Delivery (**CD**) ko itna aapas mein mila kar dekha jata tha ke zyada tar log dono ko ikatha **CI/CD** keh dete thay. Hal hi tak yeh aam baat thi ke log CI walay tools (maslan wahi system jo sirf code check karne ke liye bane thay) ko hi deployment aur delivery ke liye istemal karte thay. Writer ke mutabiq, agar yeh kitaab aaj se **10 saal pehle** likhi jati, toh bohat mumkin tha ke CI aur CD dono ko sirf ek hi chapter mein khatam kar diya jata.

**Industry ka naya aur durust samajh-boojh (Figure 8.1):**
Ab industry itni samajhdar aur taraqqi-yafta ho chuki hai ke woh yeh tasleem karti hai ke **CI aur CD do bilkul alag cheezein hain**.

Aaiye **Figure 8.1 — CI and CD boundaries** ko step-by-step aur bilkul aasan misaal se samajhte hain:

<div align="center">
  <img src="./images/8.1.png" width="500"/>
</div>

* Is diagram mein do alag baray boxes (boundaries ya hudood) dikhaye gaye hain:


* **Baayein taraf (Left Box) — `Continous Integration`:** Is ke andar upar se neeche ek seedhi katar (sequence) mein 6 marahil (steps) arrows ke zariye jure hue hain:


1. **`Develop Feature`:** Developer apna naya code ya naya feature likhta hai.


2. **Neeche arrow → `Pull Request`:** Woh code review ke liye team ke saamne rakhta hai.


3. **Neeche arrow → `Run Tests`:** Automated tests aur checks chalte hain taake tasdeeq ho ke code kharab nahi hai.


4. **Neeche arrow → `Merge to Main`:** Sab tests pass hone ke baad code main branch mein shamil kar diya jata hai.


5. **Neeche arrow → `Tag Release`:** Release ke liye ek khaas version tag lagaya jata hai.


6. **Neeche arrow → `Publish Artifact`:** Tayar shuda package ya module registry/storage mein publish kar diya jata hai.




* **Darmiyani Seedha Arrow (Left Box se Right Box ki taraf):** Jab CI wala box apna kaam poora karke tayar copy aur artifact de deta hai, tab control doosre box mein jata hai.


* **Daayein taraf (Right Box) — `Continuous Delivery`:** Is ke andar sab se upar ek box hai **`Trigger Deployment`**, aur us se neeche do shakhain (branches) nikalti hain:


* Baayi taraf arrow → **`Push to Staging`** (pehla testing environment jahan asli jaisa mahol hota hai).


* Daayi taraf arrow → **`Push to Production`** (asli live environment jo users istemal kar rahe hote hain).







Aasan alfaaz mein bacha samajhne ke liye yun sochein: **CI ek bawarchi-khana (kitchen)** hai jo recipe check karta hai aur mehfooz khana tayar karke counter par rakh deta hai; **CD woh waiter** hai jo us khane ko theek waqt par sahi table (staging ya production) par pohnchata hai.

**CI asal mein kya karta hai?**

* CI systems ka poora dhiyan (focus) sirf **source code** par hota hai aur yeh yaqeeni banane par hota hai ke program ki ek **kaam karne wali (workable) copy** hamesha tayar rahe.
* Yehi wajah hai ke bohat se Source Control Management (**SCM**) tools (maslan GitHub, GitLab) apne andar hi CI features fit (built-in) rakhte hain.
* Pichle chapter (Chapter 7) mein hum ne dekha tha ke yeh kyun zaroori hai:
* Is se **security** barhti hai.
* Code mein **galtiyan (errors)** kam hoti hain.
* Naye features banana aur shamil karna **aasan** ho jata hai.


* Lekin ek badi haqeeqat yeh hai ke yeh sab CI ko mumkin toh bana deta hai, magar **is se hamara asli infrastructure khud-ba-khud build ya deploy nahi hota**.

**CD aur DORA ki report:**

* **CD** ka poora maqsad tabdeeliyon (changes) ko **baqaidgi (regularly)** ke sath mukhtalif environments mein deploy karna hai.
* Jo teams CD ke usoolon (principles) par amal karti hain, woh naye features aur bug fixes **bohat tezi se (rapidly)** deploy kar sakti hain.
* **DORA** (DevOps Research Agency — ek idara jo har saal report banata hai ke software industry kaise kaam kar rahi hai) ke mutabiq, **sab se behtareen (high-performing) teams**:
* Din mein **kai dafa (multiple times a day)** deployment karti hain.
* Un ka **failure rate** (deployment tootne ya fail hone ki sharah) bohat **kam** hota hai.
* Agar kuch kharab ho bhi jaye, toh un ka **recovery time** (wapas theek karne ka waqt) bohat **tez** hota hai.


* CD ke tools aur usool apna kar teams apni **raftaar aur karkardagi (performance)** dono behtar banati hain, aur saath hi deployments ke ird-gird **hifazat (safety)** ka jaal bhi bana leti hain.

**Dedicated CD platforms ka urooj (rise):**

* Pichle das saal mein aise **khaas (dedicated) CD platforms** ki tadaad aur maqbooliyat mein bohat izafa hua hai jo sirf CD ke liye hi banaye gaye hain, aur log CI wale tools ko CD ke taur par istemal karne se peeche hat rahe hain.
* Halan ke mumkin hai ke aap CI system ko CD ki tarah chala lein, lekin kyunke CI system is kaam ke liye design nahi hua tha, is liye wahan bohat si **be-kaariyan aur inefficiencies** (waqt aur mehnat ka ziyaa, mushkil configuration, safety ki kami) paida ho jati hain.
* **Terraform aur Kubernetes** do aise tools hain jinhon ne shuru hi se **GitOps aur CD methodology** ko dil se apnaya hai. Isi liye in dono ke paas is maidan mein dher saare tools maujood hain.
* Writer wazeh karta hai ke agarche is kitaab ka focus Terraform hai, lekin is chapter ke bohat se tools aur usool sirf Terraform tak mehdood nahi hain, balkay us se bohat aage (doosre systems aur software mein bhi) kaam aate hain.

**Is chapter mein delivery ke do pehlu (perspectives):**

1. **Pehla aur zyada aasan pehlu:** Apne banaye hue **modules** ko doosri teams tak pohnchana taake woh unhein apne code mein istemal kar sakein.
2. **Doosra aur zyada mushkil/pecheeda pehlu:** Apne **infrastructure ki tabdeeliyon** ko un ke asli **production environments** tak pohnchana (is mein unchay darjay ke concepts aur mashhoor delivery tools ka jaiza shamil hai).

---

# 8.1 Delivering Modules

Reusable modules banana (aise code ke tukray jo bar bar kaam aayein) kisi bhi idaray ke liye Terraform apnane ka sab se bada faida hai. Lekin ek module tabhi mufeed hai jab usay **aasaani se istemal (easily usable)** kiya ja sake.

Yeh baat sirf quality control (jo pichle chapter ka mozoo tha — maslan linting aur testing) tak mehdood nahi rehti, balkay is mein do aur zaroori cheezein shamil hoti hain:

* **Versioning** (module ke mukhtalif versions ko number dena)
* **Registries ka istemal** (module ko ek markazi store mein rakhna jahan se sab aasaani se utha sakein)

Bilkul CI ke tareeqon ki tarah, yahan bhi hum doosri programming languages se bohat kuch seekh sakte hain ke woh **dependency management** (doosron ke banaye code/libraries ko sambhalna) aur **software delivery** kaise karti hain.

## 8.1.1 Semantic Versioning And Constraints

Is chapter mein module deliver karne ke jitne bhi tareeqay hum parhne wale hain, un sab mein ek baat mushtarik (common) hai:

* Yeh sab ke sab **Git tags** ke zariye trigger (shuru) hote hain.
* Aur us tag ka format bilkul khaas hona zaroori hai: **`vX.Y.Z`** (jahan `X`, `Y`, aur `Z` numbers/adad hote hain, jaise `v1.0.0`).
* Yeh shart seedha **Terraform Module Registry Protocol** ke andar fit (baked in) ki gayi hai.
* Is ki wajah yeh hai ke Terraform pehle se maan kar chalta hai ke publish hone wale modules **Semantic Versioning 2.0** (`[https://semver.org/](https://semver.org/)`) ke qawaneen ko follow kar rahe hain.

**Semantic Versioning ki zaroorat kyun pari?**
Software ki dependencies ko sambhalna thora ukta dene wala (chore) kaam hai. Sochiye agar aap ke project mein 20 modules hon aur har update par aap ko har ek module khud manually ja kar check aur upgrade karna pare — yeh bohat jaldi azaab (obnoxious) ban jayega, aur teams majboor ho kar modules istemal karna hi kam kar dengi.

Lekin har update ko barabar jaanch-partal (inspection) ki zaroorat nahi hoti. Koi change chhota sa spelling fix hota hai aur koi change poora structure badal deta hai. Semantic versioning developers ko ijazat deta hai ke woh apne software ko is tarah number dein ke dekhne walay ko foran pata chal jaye ke is update mein kis qisam aur kis darjay ki tabdeeli aayi hai.

Aaiye **Figure 8.2 — Semantic version fields to change level** ko step-by-step dekhte hain:

<div align="center">
  <img src="./images/8.2.png" width="600"/>
</div>

* Is tasveer mein do boxes hain:


* Baayi taraf ka box hai **`Version Change`** jis mein 3 chhotay boxes hain:


* Sab se upar: **`Major`** → seedha arrow daayein taraf box **`Breaks Backward Compatibility`** (purana code toot jayega / pehle jaisa kaam nahi karega).


* Darmiyan mein: **`Minor`** → seedha arrow daayein taraf box **`Introduces New Features`** (naye features aaye hain).


* Sab se neeche: **`Path`** *(chhota sa note: kitaab ki is image mein galti se "Patch" ki jagah "Path" chhapa hai; asli lafz **Patch** hota hai)* → seedha arrow daayein taraf box **`Fixes Bugs`** (sirf chhotay maslay/bugs durust kiye gaye hain).







**Semantic Versioning ki teen qismein (categories):**

* **Patch changes (teesra number — `Z`):** Yeh bilkul seedhay-saaday **bug fixes** hote hain. Developers ko bina kisi khaas review ya khauf ke in par upgrade kar lena chahiye.
* **Minor changes (doosra number — `Y`):** Yeh **naye features** shamil karte hain **bina kisi purani cheez ko torey**. Nazariyati taur par (in theory) developers ko apna code badle bina in versions par upgrade kar lena chahiye; **magar** yeh tabdeeliyan zyada pecheeda (complex) hoti hain, is liye in mein naye bugs paida hone ka khatra Patch ke muqablay mein thora zyada hota hai.
* **Major changes (pehla number — `X`):** Yeh batate hain ke tabdeeli itni badi hai (maslan purani cheez khatam kar di gayi ya variable ka naam badal diya gaya) ke upgrade karne ke liye user ko **apne code mein mehnat aur tabdeeli (effort)** karni paregi.

**Pattern aur misaal:**
Har field (`Major`, `Minor`, `Patch`) ko ek number se zahir kiya jata hai, aur poora pattern **`vMajor.Minor.Patch`** hota hai:

* Pehla stable version **`v1.0.0`** hota hai.
* Jab chhotay bug fixes add hon, sirf aakhri digit barhta hai: **`v1.0.1`**, **`v1.0.2`**, waghera.
* Jab koi naya feature shamil ho, **`Minor`** barhta hai aur **`Patch` dobara zero (0)** par reset ho jata hai: **`v1.1.0`**.
* Jab koi aisi tabdeeli aaye jo **backward compatibility** (purane code ke sath mil kar chalne ki salahiyat) ko tor de, toh **`Major`** barhta hai aur baqi dono digits zero par reset ho jate hain: **`v2.0.0`**.

**Table 8.1 Example changelog and semantic versions**

| Change | Field to increment | Version |
| --- | --- | --- |
| Pehla stable release |  | v1.0.0 |
| Variable validation mein error durust karna | `Patch` | v1.0.1 |
| Documentation ko behtar banana | `Patch` | v1.0.2 |
| Izafi resource parameters ko variables ke taur par expose karna | `Minor` | v1.1.0 |
| TFLint rule violation durust karna | `Patch` | v1.1.1 |
| Input variable ke naamon ko refactor karna | `Major` | v2.0.0 |

Aaiye Table 8.1 ki har line ko bacchon ki tarah aasan karke samajhte hain:

* **Pehli row (`v1.0.0`):** Yeh module ki pehli mukammal, bharosay mand release hai. Kisi field ko barhane ki baat nahi, kyunki shuru hi `v1.0.0` se hua.
* **Doosri row (`Patch` → `v1.0.1`):** Variable validation ka ek error fix kiya — yani koi naya feature nahi, sirf galti durust hui. Is liye teesra number `0` se `1` hua.
* **Teesri row (`Patch` → `v1.0.2`):** Documentation (README waghera) behtar banayi. Is se kisi ka code nahi tootta, is liye phir se `Patch` barh kar `2` hua.
* **Chauthi row (`Minor` → `v1.1.0`):** Kuch naye parameters ko variables ke taur par bahar dikhaya (expose kiya) taake users mazeed control le sakein. Naya feature hai lekin purana code abhi bhi chalega, is liye `Minor` `0` se `1` hua aur `Patch` wapas `0` ho gaya.
* **Paanchvi row (`Patch` → `v1.1.1`):** TFLint tool ki koi rule violation theek ki. Sirf androoni safai aur sudhaar hai, is liye `Patch` `0` se `1` hua.
* **Chhati row (`Major` → `v2.0.0`):** Input variables ke naam badal diye (refactor kar diye). Ab jo log purana variable naam istemal kar rahe thay un ka code fail ho jayega (backward compatibility toot gayi), is liye `Major` `1` se `2` hua aur `Minor` wa `Patch` dono `0` par reset ho gaye.

**Terraform Version Constraints (Versions ki hudood tay karna):**
Akele semantic versioning hi kaafi achi cheez hai, lekin is ko aur bhi taqatwar (powerful) **Terraform version constraints** banate hain. Chahe aap **provider** ka version likh rahe hon, **module** ka, ya khud **Terraform** ka — aap kisi ek pakkay number ke bajaye **qabil-e-qubool versions ki ek range (hadd)** tay kar sakte hain.

**Table 8.2 Example constraints with their allowed versions**

| Constraint | Allowed versions |
| --- | --- |
| = 1.1.1 | Sirf `v1.1.1` ki ijazat hai. |
| >= 1.1.0, < 2.0.0 | Kam se kam version `v1.1.0` hai, aur kisi bhi `Minor` ya `Patch` version ki ijazat hai. `Major` version ko upgrade karne ki ijazat nahi hai. |
| >= 1.1.0, < 2.0.0, != 1.3.2 | Bilkul upar jaisa, siwaye is ke ke hum version `v1.3.2` ke istemal par bhi pabandi laga rahe hain. Khaas versions ko exclude karna tab mufeed hota hai jab kisi khaas version mein bugs aa jayein aur phir fix kiye jayein. |
| ~> 1.1.0 | Pessimistic constraint operator sirf sab se daayein (rightmost) field ko upgrade karne ki ijazat deta hai. Is soorat mein, is ka matlab hai ke `v1.1` aur koi bhi bug fixes allowed hain, lekin `Minor` aur `Major` upgrades excluded hain. |
| ~> 1.1 | Yeh floor `v1.1` par set karta hai, lekin chonkay rightmost value `Minor` field hai, is liye yeh `Minor` aur `Patch` upgrades ki ijazat deta hai. Yeh bilkul `>= 1.1.0, < 2.0.0` jaisa hi hai lekin zyada mukhtasar (concise) hai. |

Aaiye Table 8.2 ki har line ko bilkul aasan misaal se samjhte hain:

* **`= 1.1.1`:** Barabar (`=`) ka nishaan matlab bilkul band taala — na `1.1.0` chalega, na `1.1.2`. Sirf aur sirf `v1.1.1` install hoga.
* **`>= 1.1.0, < 2.0.0`:** Kam se kam `1.1.0` ya us se bara, lekin `2.0.0` se chhota hona zaroori hai. Yani `1.1.0`, `1.1.5`, `1.9.9` sab theek hain, magar `2.0.0` (Major upgrade) ko darwaza band hai.
* **`>= 1.1.0, < 2.0.0, != 1.3.2`:** Upar wali range ke andar sab versions chalenge, sirf beech mein mojood kharab version `1.3.2` par "not equal" (`!=`) ki rok lag gayi hai. Misaal ke taur par agar `1.3.2` mein bug aa jaye aur `1.3.3` mein fix ho jaye, toh aap users ko `1.3.2` se bacha lete hain.
* **`~> 1.1.0`:** `~>` ko **pessimistic constraint operator** (muhtat / sambhal kar aage barhne wala operator) kehte hain. Yeh sirf **sab se daayein (rightmost)** digit ko barhne ki ijazat deta hai. Yahan `1.1.0` mein teen digits hain aur sab se daayein `0` (`Patch`) hai, is liye `1.1.1`, `1.1.2`, `1.1.9` sab chalenge, lekin `1.2.0` (`Minor`) ya `2.0.0` (`Major`) nahi chalega.
* **`~> 1.1`:** Yahan sirf do digits hain aur sab se daayein `1` (`Minor`) hai. Is liye kam az kam `1.1` (floor) se shuru kar ke `1.2.0`, `1.5.4`, sab `Minor` aur `Patch` updates chalenge, bas `2.0.0` nahi chalega. Yeh upar walay lambay `>= 1.1.0, < 2.0.0` likhne ka chhota aur khoobsurat tareeqa hai.

**Module banate waqt sab se zaroori design usool (best practice):**
Jab aap aise modules banate hain jo doosri teams ya developers istemal karenge, toh aap ko **zyada se zyada broad (wasi) version range** ko support karne ki koshish karni chahiye taake users tang versions ke andar qaid (lock in) na hon.

* **Kyu?** Kyunki ek developer aksar apne project mein **kai modules** aik saath istemal karta hai. Agar aap apni constraint bohat tang (tight) kar dein (jaise sirf ek hi exact version), toh bohat zyada imkaan hai ke aap ka module kisi doosre module ke versions se **conflict** (takrao) kar jaye.
* **Hal kya hai?** Sab se chhote (lowest) aise version se shuru karein jis ke sath aap ka module theek chalta hai, aur us ke baad **Major upgrades ko chhor kar baqi sab** ki ijazat de dein — aur is ke liye sab se behtareen tareeqa **`~> 1.1`** jaisa pessimistic constraint hai (jis mein Major aur Minor dono define hon).

**Listing 8.1 Using version constraints**

* **File kahan banayein aur file ka naam:** Apne Terraform project ki root directory (maslan `my-terraform-project/`) mein `main.tf` file mein rakhein.
* **Run kaise karein:** Terminal mein us directory ke andar ja kar `terraform init` chalayein (yeh `registry.example.com` ek misaali/placeholder address hai, asli private registry URL hone par hi download hoga).

```hcl
module "specific_example" {
  source  = "registry.example.com/example/provider/feature"
  version = "1.1.1" #A
}

module "update_except_major" {
  source  = "registry.example.com/example/provider/feature"
  version = ">= 1.1.0, < 2.0.0" #B
}

module "update_except_major_excluding" {
  source  = "registry.example.com/example/provider/feature"
  version = ">= 1.1.0, < 2.0.0, != 1.3.2" #C
}

module "pessimistic_constraint_bugfix" {
  source  = "registry.example.com/example/provider/feature"
  version = "~> 1.1.0" #D
}

module "pessimistic_constraint_minor" {
  source  = "registry.example.com/example/provider/feature"
  version = "~> 1.1" #E
}

#A Only this specific version will be installed.
#B The minimum version is 1.1.0, and upgrades can occur up to but not including 2.0.0.
#C The same as "update_except_major" but excluding 1.3.2.
#D Will update any bug release: equal to ">=1.1.0 , < 1.2.0"
#E Will update any minor or bug release: equal to ">=1.1.0 , < 2.0.0"
```

Ab is code ki har line aur block ko tafseel se samajhte hain:

* **`module "specific_example" { ... }`:** Yeh ek module block banata hai jis ka local naam `specific_example` hai.
* **`source = "[registry.example.com/example/provider/feature](https://registry.example.com/example/provider/feature)"`:** Yeh batata hai ke module kis private registry (`registry.example.com`) se uthana hai (format: hostname / namespace / name / system).
* **`version = "1.1.1" #A`:** Jab koi operator na likha ho toh Terraform usay `= 1.1.1` hi samajhta hai. Comment `#A` ke mutabiq sirf aur sirf yehi ek version install hoga.


* **`module "update_except_major" { ... }`:** Doosra module block.
* **`version = ">= 1.1.0, < 2.0.0" #B`:** Comma laga kar do shartein (AND logic) jori gayi hain — yani `1.1.0` ya us se bara **aur** `2.0.0` se chhota (`2.0.0` shamil nahi). Comment `#B` yehi wazeh karta hai.


* **`module "update_except_major_excluding" { ... }`:** Teesra module block.
* **`version = ">= 1.1.0, < 2.0.0, != 1.3.2" #C`:** Bilkul `update_except_major` jaisa hai, bas teesri shart `!= 1.3.2` us bug wale version ko chhor deti hai (Comment `#C`).


* **`module "pessimistic_constraint_bugfix" { ... }`:** Chautha module block.
* **`version = "~> 1.1.0" #D`:** Sirf patch/bugfix updates allow karta hai. Comment `#D` ke mutabiq yeh bilkul `">=1.1.0 , < 1.2.0"` ke barabar hai.


* **`module "pessimistic_constraint_minor" { ... }`:** Paanchwan module block.
* **`version = "~> 1.1" #E`:** Minor aur Patch dono updates allow karta hai. Comment `#E` ke mutabiq yeh bilkul `">=1.1.0 , < 2.0.0"` ke barabar hai.



**Aakhri zaroori baat (Culture aur Zimmedari):**
Yehi wajah hai ke Terraform modules par aik khaas version format lagata hai, taake mehfooz ranges tay karna aasan ho. Albatta is ka matlab yeh bhi hai ke module release karne walay developers par **zimmedari** aati hai ke woh semantic versioning ka **theek se istemal** karein. Abhi tak is baat ko **programmatically (kisi tool ya script ke zariye khud-ba-khud)** pakka karne ka koi acha tareeqa maujood nahi hai ke developer ne backward compatibility tori hai ya nahi — is liye yeh **team culture (aadat aur discipline)** se nibhana parta hai. Har naya release banate waqt tamam changes ka jaiza lein, dekhein ke kahin purani compatibility toh nahi toot rahi; agar toot rahi ho toh ya usay fix karke compatible rakhein, ya phir **Major** version number barha dein.

## 8.1.2 SCM-Based Module Delivery

Aap ke zehan mein yeh sawal zaroor aa sakta hai: *"Hum seedha apne SCM (Git/GitHub) se hi modules kyun na load kar lein? Registry ka jhanjhat kyun palein?"*
Beshak Terraform seedha Git se modules load karne ko support karta hai, aur GitHub ke liye toh kuch shortcuts bhi deta hai. Choonke aap pehle se SCM istemal kar hi rahe hain, is liye is mein extra mehnat na hone ke barabar hoti hai — khaas taur par agar aap seedha default branch (`main`) se module utha rahe hon.

**Listing 8.2 Defining a module source with Git**

* **File kahan banayein aur file ka naam:** Apne project folder (maslan `my-terraform-project/`) mein `main.tf` file mein rakhein.
* **Run kaise karein:** Us directory mein terminal khol kar `terraform init` chalayein (system mein `git` installed hona aur GitHub tak access hona chahiye).

```hcl
module "github_example" {
  source = "github.com/tedivm/terraform-aws-lambda" #A
}

module "generic_git_example" {
  source = "git@github.com:tedivm/terraform-aws-lambda.git" #B
}

#A Terraform has special handling for Github.
#B Terraform can also handle generic git sources. This module points to the same module as the above example.
```

Is code ki har line ko samajhte hain:

* **`module "github_example" { ... }`:** Yeh Terraform ka GitHub shortcut istemal karta hai.
* **`source = "[github.com/tedivm/terraform-aws-lambda](https://github.com/tedivm/terraform-aws-lambda)" #A`:** Yahan `git::` ya `.git` likhne ki zaroorat nahi; Terraform khud samajh jata hai ke yeh GitHub repo hai (Comment `#A`). Yeh default branch se code download kar lega.


* **`module "generic_git_example" { ... }`:** Yeh aam (generic) Git SSH URL wala tareeqa hai.
* **`source = "git@github.com:tedivm/terraform-aws-lambda.git" #B`:** Comment `#B` batata hai ke yeh bilkul usi GitHub repo ki taraf ishara kar raha hai, bas general Git format mein.



**Is tareeqay ki sab se badi khami (flaw):**
Git sources mein **`version` field support hi nahi hoti**. Agar aap module ko kisi khaas version par bandhna (lock karna) chahte hain, toh aap ko **`ref` field** istemal karni parti hai (jo kisi khaas Git commit hash ya tag ki taraf ishara karti hai), lekin yeh aap ko **sirf ek hi pakkay version** par bandh deti hai (range nahi de sakti).

**Listing 8.3 Defining a module source with Git reference**

* **File kahan banayein aur file ka naam:** Apne project folder mein `main.tf` file mein rakhein.
* **Run kaise karein:** Terminal mein `terraform init` chalayein (SSH keys GitHub ke sath configure honi chahiye kyunke `git@github.com:` SSH protocol hai).

```hcl
module "generic_git_example" {
  source = "git@github.com:tedivm/terraform-aws-lambda.git?ref=v1.0.1" #A
}

#A To use the ref field you have to use the generic git format, not the Github specific format.
```

Line-by-line tashreeh:

* **`module "generic_git_example" { ... }`:** Module block define karta hai.
* **`source = "git@github.com:tedivm/terraform-aws-lambda.git?ref=v1.0.1" #A`:** URL ke aakhir mein `?ref=v1.0.1` jora gaya hai jo Git tag `v1.0.1` ko lock karta hai. Comment `#A` nihayat zaroori nuqta batata hai: **`ref` istemal karne ke liye aap ko generic Git format (`git@github.com:...`) istemal karna parta hai, GitHub shortcut format nahi.**



**Trade-off (Nuksaan aur Majboori):**
Halan ke yeh chhoti baat lag sakti hai, magar version constraints ka faida uthana teams ka bojh bohat kam karta hai. Is ke bina aap aik bura **trade-off** jhelte hain — ya aap ki **stability (istehkam)** ghat jati hai, ya **maintenance ka bojh** barh jata hai:

* **Agar users default branch se install karein:** Toh unhein backward-incompatible (tor phor walay) changes review karne ka koi mauqa nahi milta, aur un ka code **achanak bina bataye (randomly) toot** sakta hai.
* **Agar users kisi khaas commit ya version par pin (lock) karein:** Toh woh khud-ba-khud naye bug fixes ya aise enhancements nahi utha sakte jo compatibility nahi tortay; unhein har update **haath se (manually)** chalani parti hai. Jaise jaise modules barhte hain, yeh ek **maintenance ka khaufnak khwab (nightmare)** ban jata hai. Natija yeh nikalta hai ke is raaste par chalne wali bohat si teams apne module versions **shaz-o-nadir (rarely)** hi update karti hain.

**Toh kya SCM se kabhi module pull nahi karna chahiye?**
Aisa nahi hai ke kabhi bhi nahi:

* **Chhoti teams** shayad is trade-off ko sambhal sakti hain.
* **Development branches par kaam/testing:** Yeh bohat aam (common) riwaj hai ke jab kisi module mein tabdeeli ban rahi ho aur abhi mukammal na hui ho, toh seedha SCM se woh branch pull kar li jaye.
* **Real-world misaal (Network Module):** Agar aap ek `network` module istemal kar rahe hain aur us mein koi bug mil jaye, toh aap aarzi taur par (temporarily) apne local code ko us module ki **bugfix branch** par point kar sakte hain jab tak woh fix merge ho kar baqaida release na ho jaye.

Lekin **scalability (baray paimane par kaam barhane)** ke nuqta-e-nazar se yehi aqalmandi hai ke jaldi se **registry** apnayi jaye taake version constraints ka poora faida mil sake.

## 8.1.3 Public Software Registries

Software registries koi nayi cheez nahi hain — yeh kam az kam **1995** se maujood hain jab **Perl** ka **CPAN** package registry launch hua tha. Aaj ke daur mein har modern language ke paas open-source projects ke liye apni public registry hoti hai:

* **JavaScript** → **NPM**
* **Python** → **PyPI**
* **PHP** → **Packagist**

**Terraform ke license change ka asar:**
Terraform ka license badalne ke baad public registries ki soorat-e-haal thori pecheeda ho gayi hai. HashiCorp kafi arsay se modules aur providers ke liye registry chala raha hai (writer ke technical editor ke mutabiq yeh **2017** mein launch hui thi). Yeh registry asal mein koi software apne paas store (host) nahi karti, balkay **sirf ek index (fehrist/directory)** ka kaam karti hai jo doosre packages ki taraf ishara karti hai (package managers mein yeh bohat aam tareeqa hai).

Jab HashiCorp ne Terraform ka license badla, toh us ne apni **Terms of Service (ToS)** mein bhi kuch sakht pabandiyan lagayin ke us index ko kaise istemal kiya ja sakta hai. Is ke nateejay mein **OpenTofu team** ne apni alag registry launch kar di.

**Aap par is ka kitna asar parega?**
Achi khabar yeh hai ke is badlaav ka asar sirf tab parta hai jab aap apne modules ko **open-source / public registry** par release kar rahe hon. Zyada tar developers ke liye haqeeqat yeh hai ke un ka code un ki **company ke andar** istemal hone ke liye hota hai, poori duniya ke liye nahi — yani zyada tar aap **private registry** hi istemal karenge.

**Public module publish karne ke zaroori usool:**
Phir bhi agar aap apna module publicly release karna chahte hain, toh:

1. Aap ki repository **public** honi chahiye aur **GitHub** par hi honi chahiye (abhi doosre SCM jaise **GitLab** public registries mein support nahi kiye jate).
2. Har registry ko sirf **ek hi dafa** apni repo ka link submit karna hota hai, kyunke registries sirf aap ke project ki **index** hain.

**OpenTofu Registry mein submission aur Figure 8.3 ka breakdown:**
Sab se pehle `OpenTofu.org` par jayein aur registry ke link ko follow karein. Wahan aap ko naya module submit karne ka form milega. Filhal (aur 2026 tak bhi yahi tareeqa jaari hai) yeh kaam **GitHub ke issue form** ke zariye hota hai, magar mumkin hai future mein yeh badal jaye jab OpenTofu registry mazeed develop ho.

<div align="center">
  <img src="./images/8.3.png" width="600"/>
</div>

Aaiye **Figure 8.3 — Registering a module for the OpenTofu module registry** ko step-by-step dekhte hain:

* Upar header par GitHub repo **`opentofu / registry`** khuli hui hai aur **`Issues`** tab active hai (tasveer mein 27 open issues nazar aa rahe hain).


* Page ka unwaan hai: **`Issue: Submit new Module`**, jis ke neeche likha hai ke yeh naya OpenTofu Module submit karne ka form hai.


* **`Add a title`** box mein **`Module:`** pehle se likha hai jahan aap module ka naam likhte hain.


* **`Module Repository *`** (laazmi field): Yahan public GitHub repository ka path dalna hota hai jo is khaas pattern ko follow karta hai: **`{owner}/terraform-{target}-{name}`** — tasveer mein misaal di gayi hai: **`GoogleCloudPlatform/terraform-google-secured-data-warehouse`**.


* **`DCO *`** checkbox (**`I sign this project's DCO`**): Yeh Developer Certificate of Origin ki tasdeeq ka laazmi checkbox hai jis se aap iqraar karte hain ke aap ko yeh code submit karne ka haq hai.


* Neeche daayi taraf **`Submit new issue`** ka sabz (green) button hai.


* Daayein sidebar par **`Labels`** mein khud-ba-khud **`module`** aur **`submission`** tags lage dikhai de rahe hain, aur neeche ek note batata hai ke aap GitHub ka naya **issue form template** istemal kar rahe hain. *(2026 ke OpenTofu docs ke mutabiq submission isi UI issue form se hi karni hoti hai kyunke automated validation pipeline isi structured data par chalti hai.)*



**HashiCorp Terraform Registry mein submission aur Figure 8.4 ka breakdown:**
Yeh tareeqa bhi bilkul milta-julta hai:

<div align="center">
  <img src="./images/8.4.png" width="600"/>
</div>

1. `registry.terraform.io` website par ja kar login karein.
2. Login ke baad **`Publish`** par aur phir **`Module`** par click karein.
3. Aap ke saamne apni GitHub repository chunne ka dropdown aayega.

Aaiye **Figure 8.4 — Registering a module for the HashiCorp Terraform module registry** ko step-by-step dekhte hain:

* Sab se upar neelay (purple/blue) banner mein **`Terraform | Registry`** ka logo aur naam hai.


* Neeche **`Select Repository on GitHub`** ka dropdown box hai jahan se aap apni GitHub repo chunte hain (saath mein daayi taraf **`How it works`** ka madadgar link hai).


* Dropdown ke neeche **`Refresh`** ka button hai (agar koi nayi repo fauran list mein na dikhayi de toh refresh karne ke liye).


* Us ke neeche **`I agree to the Terms of Use.`** ka checkbox hai.


* Sab se neeche **`PUBLISH MODULE`** ka button hai jo checkbox aur repo select karne ke baad active hota hai.


* Page ke bottom footer par **`INTRO`** aur **`© HashiCorp 2024`** likha hai.



**Bas itna hi!** Dono registries ab aap ki public repo par **khud nazar rakhti hain (monitor)**. Jab bhi aap sahi semantic version format ka naya Git tag ya GitHub release banate hain, woh khud-ba-khud registry mein add ho jata hai. *(Chhota sa editing note: kitaab mein yahan likha hai "which we'll discuss later in this section", jabke semantic versioning hum upar section 8.1.1 mein pehle hi parh chuke hain.)*

## 8.1.4 Private Registries

Haqeeqat yeh hai ke zyada tar log open-source modules nahi bana rahe hote, balkay unhein apni **day job (tankhwaah wali naukri)** ke taur par company ke andar ke liye modules banane ke paise milte hain. Aisi soorat mein company ka code internet par sab ke liye public karna bilkul ghalat aur ghair-mehfooz hoga. Yahan aap ko **private registry** ki zaroorat parti hai.

Bilkul CI systems ki tarah, registries bhi ab ek **commodity** (aam milne wali standard cheez) ban gayi hain. Is chapter mein aage aane wale zyada tar Terraform deployment tools apne **androoni module registry** ke sath aate hain, aur in mein se zyada tar public registry ki tarah hi aap ke SCM se jur jate hain. Yani bas apni registry ko SCM se jor dein aur Git tags banate jayein — phir aap ke users ko sirf us registry mein login karna hota hai taake woh modules utha sakein.

**Listing 8.4 Logging into a private registry**

* **Kahan run karein:** Kisi bhi directory se apne local terminal (macOS/Linux ya Windows WSL/PowerShell) mein run karein; yeh koi project file nahi, balkay seedhi **CLI command aur us ka console output** hai.
* **Run karne ka tareeqa:** Sirf pehli line (`terraform login registry.example.com`) type karke Enter dabayein; baqi sab output aur prompts hain.

```text
% terraform login registry.example.com #A
Terraform will request an API token for registry.example.com using your browser. #B

If login is successful, Terraform will store the token in plain text in
the following file for use by subsequent commands:
    /Users/tid/.terraform.d/credentials.tfrc.json

Do you want to proceed?
  Only 'yes' will be accepted to confirm.

  Enter a value: yes #C


---------------------------------------------------------------------------------

Terraform must now open a web browser to the tokens page for registry.example.com.

If a browser does not open this automatically, open the following URL to proceed:
    https://registry.example.com/app/settings/tokens?source=terraform-login #D


---------------------------------------------------------------------------------

Generate a token using your browser, and copy-paste it into this prompt.

Terraform will store the token in plain text in the following file
for use by subsequent commands:
    /Users/tedivm/.terraform.d/credentials.tfrc.json

Token for registry.example.com:
  Enter a value: #E


Retrieved token for user terraformindepth #F

#A If you don't specify a registry than HCP Terraform is used.
#B Terraform lets you know it will open a browser for login.
#C You must confirm before continuing.
#D If your terminal doesn't allow programs to open browsers you have to copy and paste this into one yourself.
#E Finally you have to enter the value that you received from your login flow.
#F Terraform will confirm the user you are logging in as. This may be slightly different for your registry, as each registry can response with it's own confirmation text.
```

Aaiye is CLI command aur poore console output ko har line ke hisaab se samajhte hain:

* **`% terraform login registry.example.com #A`:** `%` shell prompt ki nishani hai. Command `terraform login` API token haasil karti hai. Comment `#A` batata hai ke agar aap koi registry hostname na likhein toh default taur par **HCP Terraform** istemal hota hai.
* **`Terraform will request an API token ... using your browser. #B`:** Terraform pehle aagah karta hai ke woh login ke liye aap ka web browser kholega (Comment `#B`).
* **`If login is successful, Terraform will store the token in plain text in the following file...`:** Yeh aham security notice hai — token seedhe plain text (unencrypted) mein `~/.terraform.d/credentials.tfrc.json` (yahan misaal mein `/Users/tid/.terraform.d/credentials.tfrc.json`) mein save hota hai taake baad wali commands khud istemal kar sakein.
* **`Do you want to proceed? Only 'yes' will be accepted to confirm. Enter a value: yes #C`:** `y` ya `Y` nahi chalega, sirf poora lafz **`yes`** likhna lazmi hai (Comment `#C`).
* **`---------------------------------------------------------------------------------`:** Terminal mein saaf hissay (sections) alag karne wali divider line.
* **`If a browser does not open this automatically, open the following URL to proceed:`** aur URL **`[https://registry.example.com/app/settings/tokens?source=terraform-login](https://registry.example.com/app/settings/tokens?source=terraform-login) #D`:** Agar aap headless terminal/SSH/WSL par hon jahan browser khud na khul sake, toh is link ko copy karke khud browser mein kholna parta hai (Comment `#D`).
* **`Generate a token using your browser, and copy-paste it into this prompt.`:** Browser mein token bana kar wahan se copy karein. *(Chhota sa mushahida: is printed output mein pehle path `/Users/tid/...` hai aur neeche `/Users/tedivm/...` — yeh writer ki book formatting/editing ki chhoti si tabdeeli hai, asli run mein dono jagah aap ka hi home folder aayega.)*
* **`Token for registry.example.com: Enter a value: #E`:** Yahan copy kiya hua token paste kar ke Enter dabayein (security ki wajah se text screen par dikhai nahi deta) (Comment `#E`).
* **`Retrieved token for user terraformindepth #F`:** Login kamyab hone ki tasdeeq! Comment `#F` ke mutabiq alag-alag registries apna thora mukhtalif confirmation message dikha sakti hain.

**Open-source mutabadil (Terrareg):**
Agar aap ke paas pehle se koi private registry nahi hai, toh kuch open-source options bhi maujood hain. Un mein sab se mashhoor aur ache se maintain hone wala tool **Terrareg** (`[https://matthewjohn.github.io/terrareg/](https://matthewjohn.github.io/terrareg/)`) hai. *(2026 tak bhi Terrareg open-source GPL-3.0 license par active hai jis mein web UI, Git hooks, usage analytics aur SSO support shamil hai.)*

* **Trade-off:** Terrareg jaisa apna open-source tool chalana commercial product se **kahin zyada mehnat** (hosting, updates, security sambhalna) mangta hai, lekin is se aap **commercial license fees** se bach jate hain.

**Orchestrator/CD platform chunne ka nuqta:**
Choonke private registry bohat se Terraform CD platforms ke andar pehle se milti hai, agar aap ke paas abhi private registry nahi hai, toh aap yeh faisla karte waqt is baat ko zehen mein rakh sakte hain ke kya aisa orchestrator chuna jaye jis mein apni registry shamil ho ya alag se chalayi jaye.

## 8.1.5 Artifactory

Sab se mashhoor commercial software registries mein se ek **Artifactory** hai, jise **JFrog** ne banaya hai. Is application ki khaasiyat yeh hai ke yeh taqreeban har programming language ke package managers ko support karta hai (aur yahan tak ke kuch aisi cheezon ko bhi jo programming languages nahi hain). Jo companies ek khaas size tak pohnch jati hain, wahan taqreeban yaqeen hota hai ke kahin na kahin Artifactory install hoga hi.

**Artifactory ka mukhtalif tareeqa (Push vs Watch):**
Afsos ki baat yeh hai ke Artifactory mein Terraform modules publish karna baqi registries jaisa seedha nahi hai. Doosri registries aap ke SCM se jur kar khud naye tags par nazar rakhti hain (watch karti hain); **Artifactory mein aap ko har naya module release khud dhakelna (push karna) parta hai.**

Is kaam ke liye **JFrog CLI (`jf`)** istemal hoti hai. `jf` command chalane se pehle aap ko us ke zariye Artifactory mein login karna parta hai.

**Listing 8.5 Creating registry configuration on system**

* **Kahan run karein:** Apne local machine/system ke terminal mein kisi bhi directory se run karein (JFrog CLI pehle se install honi chahiye).
* **Run karne ka tareeqa:** Command seedha paste kar ke Enter dabayein aur sawalon (credentials/token) ke jawab dein.

```text
jfrog config add --artifactory-url=https://registry.example.com/ #A

#A You have to point the artifactory url to your private registry.
```

Line-by-line tashreeh:

* **`jfrog config add`:** Yeh command system par Artifactory server ki configuration save karti hai (`jfrog` aur chhota alias `jf` dono JFrog CLI ke hi naam hain).
* **`--artifactory-url=[https://registry.example.com/](https://registry.example.com/) #A`:** Comment `#A` batata hai ke is URL ko apni asli private Artifactory registry ke URL se badalna hota hai.

**Makefile mein automate karna:**
Ek dafa login hone ke baad aap apna module Artifactory par push kar sakte hain. Choonke yeh baar-baar duhrane wala (repeated) kaam hai, is liye writer ke mutabiq isay apni **`Makefile`** mein define karna chahiye — aur agar aap bohat zyada Artifactory istemal karte hain, toh apne project **Cookiecutter template** (reusable project skeleton) mein bhi shamil kar dein.

**Listing 8.6 Pushing to Artifactory makefile target**

* **File kahan banayein aur file ka naam:** Apne Terraform module repository ki **root directory** mein **`Makefile`** naam ki file mein rakhein (bina kisi file extension ke).
* **Run kaise karein:** Terminal mein usi module directory ke andar `make publish_artifactory TAG="v1.0.0"` run karein (aur dhyan rakhein ke Make mein target ke andar wali har command **tab character** se shuru hoti hai; neeche code exact kitaab ke mutabiq hai jis mein pehli `@if` line ke shuru mein 2 spaces aayi hui hain — chalate waqt usay tab mein badal dein warna Make syntax error dega).

```makefile
ARTIFACTORY_NAMESPACE:=your_namespace #A
ARTIFACTORY_TF_PROVIDER:=azurerm #B
TAG:= #C

publish_artifactory:
  @if [ -z "$(TAG)" ]; then echo "Please specify a tag for release (make create_migration TAG=\"v1.0.0\")."; exit 1; fi #D
	jf terraform-config #E
	jf tf p --namespace=$(ARTIFACTORY_NAMESPACE) --provider=$(ARTIFACTORY_TF_PROVIDER) --tag=$(TAG) #F

#A This should be replaced with your Artifactory namespace.
#B This depends on what provider you happen to be using for your module.
#C Although we set a default value here we expect this to be set at runtime.
#D This is just a little helper to make sure our release tag is passed to the script.
#E This converts the jf configuration to one that the jf tf command understands.
#F This final step pushes the package up to Artifactory.
```

Line-by-line tashreeh:

* **`ARTIFACTORY_NAMESPACE:=your_namespace #A`:** Makefile variable `ARTIFACTORY_NAMESPACE` set karta hai (`:=` ka matlab value foran assign kar do). Comment `#A` ke mutabiq yahan apni organization/Artifactory namespace likhein.
* **`ARTIFACTORY_TF_PROVIDER:=azurerm #B`:** Provider ka naam (yahan misaal `azurerm` yani Azure hai). Comment `#B` batata hai ke yeh aap ke module ke provider par munhasir hai (jaise `aws`, `google`).
* **`TAG:= #C`:** Khaali default value set ki hai, kyunki comment `#C` ke mutabiq hum umeed karte hain ke yeh command chalate waqt (runtime par) diya jayega.
* **`publish_artifactory:`:** Yeh Makefile target ka naam hai.
* **`@if [ -z "$(TAG)" ]; then echo "Please specify a tag for release (make create_migration TAG=\"v1.0.0\")."; exit 1; fi #D`:**
* `@` ka matlab command khud screen par print na karo, sirf us ka nateeja dikhao.
* `[ -z "$(TAG)" ]` check karta hai ke kya `TAG` khaali (`zero length`) hai.
* Agar khaali ho toh error message print karke `exit 1` se kaam rok do (Comment `#D`). *(Chhota sa note: writer ke echo message mein galti se `make create_migration` reh gaya hai — asli target ka naam upar `publish_artifactory` hai.)*


* **`jf terraform-config #E`:** Comment `#E` ke mutabiq yeh `jf` ki config ko is shakal mein dhalta hai ke `jf tf` command usay samajh sake. *(JFrog ke official docs ke mutabiq yeh project folder mein `.jfrog/projects/terraform.yaml` banata hai taake tool ko pata rahe ke module kis Artifactory repo mein upload karna hai.)*
* **`jf tf p --namespace=$(ARTIFACTORY_NAMESPACE) --provider=$(ARTIFACTORY_TF_PROVIDER) --tag=$(TAG) #F`:** `jf tf p` (`jf terraform publish` ka mukhtasar roop) module ko package kar ke namespace, provider aur tag ke sath Artifactory par push kar deta hai (Comment `#F`).

**GitHub Actions ke sath Automation aur OIDC:**
Makefile update hone ke baad aap apni **GitHub workflows** mein ek nayi pipeline bana sakte hain jo module ko automatically publish kare.

* Doosre workflows se sab se bada farq **trigger** ka hota hai: hum nahi chahte ke yeh har commit par chale — hum chahte hain ke yeh sirf tab chale jab GitHub mein **naya release tag** bane.
* Local machine ke bar-aks, GitHub par hum login/authentication command (username/password) nahi chalate. Is ke bajaye hum **OpenID Connect (OIDC)** istemal karte hain taake workflow ko Artifactory mein publish karne ki ijazat mil jaye.
* OIDC ki tafseel is chapter mein aage aayegi; abhi ke liye itna samjhein ke yeh **do services ke darmiyan bina kisi service user ya password ke** mehfooz raabta qayam karne deta hai.
* **JFrog GitHub Action** (`[https://mng.bz/9Y0l](https://mng.bz/9Y0l)`) OIDC ko support karta hai aur is ko enable karne ki hidayat (instructions) wahan maujood hain — setup se pehle un ka taaza jaiza zaroor le lein.

**Listing 8.7 Pushing to Artifactory GitHub action**

* **File kahan banayein aur file ka naam:** Apne Terraform module repository ke andar **`.github/workflows/`** folder mein ek YAML file banayein (maslan `.github/workflows/publish-artifactory.yml`).
* **Run kaise karein:** OIDC configure karne ke baad is file ko repository par push karein, phir Git mein semantic version tag banayein aur push karein (maslan `git tag v1.0.0` aur `git push origin v1.0.0`). GitHub Actions tab mein pipeline khud chal paregi. *(Aham note: neeche code bilkul kitaab/paste kiye gaye text ke mutabiq as-it-is diya gaya hai; asli YAML file mein chalate waqt `- "v[0-9]+..."` aur `- uses:` / `- name:` lines ki sahi indentation (spaces) zaroor check kar lein, warna GitHub Actions YAML parser error dega.)*

```yaml
name: Publish to Artifactory

on: #A
  push: #B
    tags: #B
- "v[0-9]+.[0-9]+.[0-9]+" #B

jobs:
  artifactory:
    runs-on: ubuntu-latest

    permissions: #C
      id-token: write #C

    steps:
- uses: actions/checkout@v4 #D


- uses: jfrog/setup-jfrog-cli@v4
        env:
          JF_URL: https://registry.example.com #E
        with:
          oidc-provider-name: github-action-workflow #F


- name: Publish Module
        run: make publish_artifactory TAG=${{ github.ref_name }} #G


#A Select the event that triggers a run.
#B We want to run on pushes that have tags with a very specific format.
#C This field tells Github that it can share an OIDC token with the workflow.
#D We check out our code.
#E This should be the URL to the private registry you want to use.
#F The OIDC Provider Name will match the one you considered in the JFrog Action instructions.
#G In our final step we pass the tag used to trigger the workflow to our makefile for publishing.
```

Line-by-line tashreeh:

* **`name: Publish to Artifactory`:** GitHub Actions UI mein nazar aane wala workflow ka naam.
* **`on: #A`:** Woh event chunta hai jis par yeh workflow chalega (Comment `#A`).
* **`push: #B` → `tags: #B` → `- "v[0-9]+.[0-9]+.[0-9]+" #B`:** Comment `#B` ke mutabiq yeh sirf tab chalega jab koi aisa tag push ho jo exact `vNumber.Number.Number` pattern se match kare (jaise `v1.0.0`, `v2.14.3`). `[0-9]+` ka matlab ek ya zyada digits (`0` se `9` tak). *(Ek chhota sa technical note: glob pattern ki wajah se yahan `v1.2.3` easily match hota hai, magar strict regex mein dot `.` kisi bhi character se match kar sakta hai.)*


* **`jobs:` → `artifactory:` → `runs-on: ubuntu-latest`:** Ek job banayi gayi hai jis ka naam `artifactory` hai aur yeh GitHub ke taaza Ubuntu runner par chalegi.
* **`permissions: #C` → `id-token: write #C`:** Comment `#C` batata hai ke yeh line GitHub ko ijazat deti hai ke woh is workflow ko ek **OIDC JWT token** (identity sabit karne wali aarzi parchi) de sake. Is ke bina passwordless authentication nahi hogi.
* **`steps:`:** Ab ek-ek karke chalne wale qadam:
* **`- uses: actions/checkout@v4 #D`:** Repository ka code GitHub runner par download karta hai taake `Makefile` aur module files maujood hon (Comment `#D`).
* **`- uses: jfrog/setup-jfrog-cli@v4`:** Runner par JFrog CLI install aur login/setup karta hai.
* **`env:` → `JF_URL: [https://registry.example.com](https://registry.example.com) #E`:** Private Artifactory registry ka URL batata hai (Comment `#E`).
* **`with:` → `oidc-provider-name: github-action-workflow #F`:** Yeh wahi OIDC provider naam hai jo aap ne JFrog Platform UI mein GitHub Actions integration banate waqt set kiya tha (Comment `#F`; text mein `considered` likha hai jis ka asal matlab `configured` hai).


* **`- name: Publish Module` → `run: make publish_artifactory TAG=${{ github.ref_name }} #G`:** Aakhri qadam mein hamara banaya hua Makefile target `publish_artifactory` chalaya jata hai, aur GitHub ka built-in variable `${{ github.ref_name }}` khud-ba-khud wahi tag (maslan `v1.0.0`) pass kar deta hai jis ne workflow ko trigger kiya tha (Comment `#G`).

---

# 8.2 Deploying Infrastructure

Terraform ek **infrastructure management tool** hai, jis ka seedha matlab yeh hai ke jo developers Terraform istemal karte hain, unhein yeh bhi sochna parta hai ke woh banaya gaya infrastructure aakhir users aur live systems tak **pohnchaya (deliver)** kaise jayega.

Writer shuru hi mein saaf kar deta hai ke yeh topic **module delivery** (Section 8.1) ke muqablay mein **kahin zyada pecheeda (complex)** hai:

* **Modules deliver karte waqt:** Aakhirkaar hum sirf **text files ka ek guccha (bundle)** aik jagah se doosri jagah bhej rahe hote hain. Agar kuch ghalat ho bhi jaye, toh kisi chalte hue system ko foran nuqsaan nahi pohnchta.
* **Infrastructure deliver karte waqt:** Yahan maamla **pecheeda (complex) live systems** ka hota hai — aur yeh systems aksar us waqt **asli mein istemal ho rahe hote hain** jab hum unhein upgrade ya tabdeel kar rahe hote hain.

**Industry ki mashhoor misaal (Aphorism):**
Software ki duniya mein ek aam kahawat hai ke chalte hue infrastructure mein tabdeeliyan deploy karna bilkul aisa hai jaise **"urte hue jahaz (plane) ko hawa mein hi dobara banana"** (*rebuilding a plane while it's flying*). Aam taur par jin systems ko badla ja raha hota hai, users un par usi lamhe kaam kar rahe hote hain — aur yehi baat har deployment mein **khatra (risk)** barha deti hai.

Terraform is kaam mein hamari madad zaroor karta hai:

* Yeh tabdeeliyon ko **sirf usi hissay tak mehdood (limit)** rakhta hai jis ki waqai zaroorat ho (poora system bar bar nahi girata).
* Yeh woh zaroori tabdeeliyan **seedha** apply kar deta hai.

**Magar aham nuqta:** Terraform deployment ke poore amal ka **sirf ek hissa** hai (bohat aham hissa, lekin akela hissa nahi). Yeh samajhne ke liye ke hum **CD platforms** jaise tools kyun istemal karte hain, humein pehle yeh samajhna hoga ke aik asli deployment ke andar kya kya cheezein shaamil hoti hain.

## 8.2.1 What Is A Deployment?

Bilkul aasan alfaaz mein samjhein: jab bhi aap **`terraform apply`** command chalate hain — chahe apne laptop par (locally) ya kisi automated system ke zariye — toh **aap ek deployment kar rahe hote hain.**

Lekin aam software packages (jaise ek zip file ya binary) ke bar-aks, aap ki Terraform deployment koi aasan, chhota sa "artifact" nahi hoti. Is ke do baray nateejay ek saath nikalte hain:

* Woh **poora infrastructure ka set** jo aap ne Terraform code se define kiya hota hai.
* Aap ke project ki **state file ka ek naya version**.

Aaiye **Figure 8.5 — Deployment components** ko step-by-step aur bacchon ki tarah aasan karke dekhte hain:

<div align="center">
  <img src="./images/8.5.png" width="600"/>
</div>

* **Baayi taraf (Left Box) — `terraform apply`:** Yeh woh command/trigger hai jis se poora amal shuru hota hai.
* **Seedha Arrow → Darmiyani Bara Box (`Deployment`):** Yeh command seedhi aik baray **`Deployment`** box mein dakhil hoti hai, jis ke andar 3 cheezein mil kar kaam karti hain:
1. **`code`** (aap ki `.tf` files aur modules jo batate hain ke kya banana hai)
2. **`variables`** (woh values aur settings jo is khaas deployment ke liye di gayi hain)
3. **`state`** (purani state file jo batati hai ke abhi asli dunya mein kya pehle se mojood hai)


* **Daayi taraf nikalne wale 2 Arrows:** Jab yeh teeno cheezein mil kar chalti hain, toh do nateejay (outputs) bahar nikalte hain:
* Upar wala arrow → **`Environment`** (asli infrastructure jahan servers, networks, databases waghera banay ya badlay gaye)
* Neeche wala arrow → **`New State`** (aap ke project ki nayi updated state file jis mein ab ki tabdeeli darj hoti hai)

**Local deployment kyun buri aadat hai?**
Mumkin toh hai ke aap apne laptop se hi deployments chalayein, lekin writer saaf kehta hai ke yeh **nihayat buri practice** hai — **siwaye aik soorat ke:**

* Jab aap wazeh taur par (explicitly) kisi **aarzi (temporary) environment** mein development kar rahe hon jo **sirf ek hi developer** ke istemal ke liye bana ho.
* Agar koi environment **lambay arsay tak zinda (long-lived)** rehne wala ho ya **ek se zyada developers** usay istemal kar rahe hon, toh deployments ko **laazmi markazi (centralized)** hona chahiye.

**Agar deployments centralized na hon toh kya afra-tafri machti hai?**
Aap bohat jaldi ek badi musibat (mess) mein phans jate hain. Yahan ek bohat gehra aur aham technical nuqta hai jisay aksar beginners ghalat samajhte hain:

* **Backend state locking kya karti hai?** Yeh sirf do jobs ko **ek hi waqt (simultaneously)** chalne se rokti hai (taake state file toot na jaye).
* **Backend state locking kya nahi karti?** Yeh team ke do alag logon ko **ek doosre ka kaam mita kar apna kaam chadhane (overwrite karne)** se **nahi rokti** — kyunke jab ek banda apna laptop se code chalata hai, us ke paas woh code hi nahi hota jo doosre bande ne apne laptop par likha tha!

Aaiye **Figure 8.6 — Local deployment chaos** ko bilkul aasan misaal se step-by-step dekhte hain:

<div align="center">
  <img src="./images/8.6.png" width="600"/>
</div>

* Tasveer mein baayi taraf 3 alag ufuqi (horizontal) dotted rastay ya lines hain:
1. **`main`** (sab se upar)
2. **`Alice`** (darmiyan mein gehray rang ki line)
3. **`Bob`** (sab se neeche halkay rang ki line)


* **Shuruat — `Shared Origin`:** Sab se pehle `main` par ek common nuqta hai (`Shared Origin`) jahan se neeche line utar kar **`Alice`** aur **`Bob`** dono ko barabar code deti hai. Ab dono apne alag laptops par kaam kar rahe hain aur aapas mein naya code share nahi kar rahe.
* **Qadam 1 — `Alice Adds Infrastructure`:** Alice apne laptop se kuch naya infrastructure deploy karti hai (state file update ho kar Alice ka kaam maan leti hai).
* **Qadam 2 — `Bob Overwrites Alice`:** Thori der baad Bob apne laptop se apna purana code (jis mein Alice wali tabdeeli nahi hai) deploy karta hai. State locking toh pass ho jati hai kyunke Alice ka kaam khatam ho chuka tha — magar Terraform dekhta hai ke Alice wale resources Bob ke code mein nahi hain, is liye Bob **Alice ka kaam mita kar (overwrite)** apna kaam laga deta hai!
* **Qadam 3 — `Alice Overwrites Bob`:** Ab Alice apna agla change deploy karti hai, magar us ke paas Bob ka code nahi hai — is liye woh **Bob ka kaam mita deti hai**.
* **Qadam 4 — `Bob Overwrites Alice Again`:** Bob phir deploy karta hai aur **Alice ka kaam dobara mita deta hai**.
* **Qadam 5 — `Alice Overwrites Bob Again`:** Alice phir deploy karti hai aur **Bob ka kaam dobara mita deti hai** — aur yun yeh kabhi na khatam hone wali jung jaari rehti hai.

**Is afra-tafri ka sahi hal:**
Is ka mutabadil (alternative) yeh hai ke deployment ek **centralized system** se ki jaye jis ke paas ek **Single Source of Truth** (haqeeqat aur code ka sirf ek markazi thikana) ho:

* Alice aur Bob apne laptops se deploy karne ke bajaye apna code ek **mushtarik jagah (shared location)** par push karte hain.
* Jaise hi naya code us markazi jagah par pohnchta hai, woh system usay **khud-ba-khud deploy** kar deta hai.
* Choonke Alice aur Bob (aur taqreeban tamam software teams) pehle hi ek **SCM** (jaise Git) istemal kar rahi hain, is liye woh apni **Git repositories ko hi Source of Truth** bana sakti hain — isi tareeqay ko **GitOps** kehte hain, jis par is chapter mein aage mazeed tafseel se baat hogi.

## 8.2.2 Environments

Is concept ko samajhne ke liye writer ek asli dunya jaisi misaal banata hai:

* **Real-world misaal — `Factory Analytics`:** Farz karein aap ek aisi company mein kaam karte hain jo factory ke andar lage sensors se analytics record karne wala software banati hai (jis ka dilchasp naam hai **Factory Analytics**).
* Is system ke kai hissay (components) hain:
* **Data streams** (sensors se musalsal aata data)
* **API endpoints** (applications aur devices ke rabtay ke raastay)
* **Data storage** (data mehfooz karne ki jagah)
* **Alerting systems** (masla aane par foran khabar dene wala nizam)


* Yeh **poora ka poora system** Terraform mein likha aur define kiya gaya hai.

**Aap ka naya feature banane ka safar (Feature Environment):**
Aap ko ek naya feature shamil karne ka kaam diya jata hai:

1. Sab se pehle aap apne local system par taaza code check out (pull) karte hain.
2. Phir aap **`terraform apply`** chalate hain — is se **local backend** ke sath is poore system ka ek bilkul naya **developer instance** (aap ki apni alag copy) khara ho jata hai.
* *Kahan aur kaise chalana hai:* Apni local project directory mein (jahan `Factory Analytics` ka Terraform code rakha hai) terminal khol kar **`terraform apply`** chalaya jata hai; is se aap aasaani aur hifazat se experiments kar sakte hain kyunke aap customers ke asli chalte systems se bilkul alag (isolated) hote hain.


3. Jab aap apni tabdeeliyon se mutma'in (happy) ho jate hain, toh usi directory mein **`terraform destroy`** chala kar woh aarzi instance khatam kar dete hain aur **pull request (PR)** khol dete hain.

Jis mahaul mein aap ne yeh feature banaya aur test kiya, usay **`feature environment`** kehte hain. Poore system ki bilkul nayi copy chand minton mein khari kar lena aur kaam hone par tabah (`destroy`) kar dena **Terraform ki sab se taqatwar khubiyon** mein se ek hai. Isay development lifecycle mein istemal karke developers **tez raftaar** se kaam karte hain **bina hifazat (safety) se samjhota kiye**.

**Sirf development nahi, har zaroorat ke liye environments:**
Jab bhi kisi system ki ek **alag-thalag (isolated) copy** chahiye ho, ek naya environment banaya ja sakta hai. Development environments ke ilawa companies ke paas aksar yeh environments hote hain:

* **Staging environments:** Testing ke liye istemal hote hain.
* **Production environments:** Asli live systems jinhein customers istemal kar rahe hote hain.

Kitne environments honge aur un ka dhancha (structure) kaisa hoga — yeh poori tarah **business ki zarooraton** par munhasir hota hai.

**1. Staging aur Production ka aam pattern (Figure 8.7):**
Khaas taur par **startups aur chhoti companies** mein yeh pattern bohat aam hai.

* **Aham farq (Automated vs Manual Testing):** Aam taur par **automated testing** ko **CI process** ke andar hi shamil kar dena chahiye. Isi wajah se **staging environments** zyada tar **manual testing** (insaanon ke haath se check karne) ke liye istemal hote hain.

Aaiye **Figure 8.7 — Staging and production flow** ko step-by-step dekhte hain:

<div align="center">
  <img src="./images/8.7.png" width="600"/>
</div>

* *(Chhota sa mushahida: text mein "staging and production environment" kaha gaya hai, magar tasveer mein 3 boxes ek seedhi katar mein baayein se daayein jure dikhaye gaye hain.)*
* **`Development`** → seedha arrow → **`Staging`** → seedha arrow → **`Production`**.
* Matlab code pehle **`Development`** mein banta aur test hota hai, phir aage **`Staging`** mein manual checking ke liye jata hai, aur sab theek hone par aakhri marhale **`Production`** (customers) tak pohnchta hai.



**2. Regions ke hisaab se taqseem (Figure 8.8):**
Ek aur aam pattern yeh hai ke deployments ko **geographical regions (ilaaqon)** mein baant diya jaye. Is ki do badi wajuhaat hain:

* **Qanooni wajuhaat (Legal reasons):** Alag jagahon ke mukhtalif qawaneen hote hain ke data kahan store kiya ja sakta hai aur kahan transfer kiya ja sakta hai *(kitaab ke text mein yahan `different companies` likha hua hai, magar siyaq-o-sabaq se asal murad alag mulkon/ilaaqon aur un ke data qawaneen ki hai)*.
* **Raftaar aur behtar tajarba (Latency aur Performance):** System ko us ke users ke **zyada qareeb** rakhne se aam taur par **latency** (data aane-jaane ki deri) kam hoti hai aur user experience behtar hota hai.
* **Factory Analytics ki misaal:** Performance aur qanooni taqazon ke liye yeh company **Asia**, **Europe**, aur **North America** mein alag-alag installations laga sakti hai.

Aaiye **Figure 8.8 — Region-based environments** ko step-by-step dekhte hain:

<div align="center">
  <img src="./images/8.8.png" width="600"/>
</div>

* Sab se upar ek markazi box hai: **`Application`**.
* Us se neeche 3 alag branches nikalti hain, aur har arrow par us region mein chalne wala **version number** likha hai:
* Baayi taraf arrow (`v1.4`) → **`North America`** (yahan naya version `v1.4` chal raha hai)
* Darmiyan wala arrow (`v1.3`) → **`Europe`** (yahan abhi purana version `v1.3` chal raha hai)
* Daayi taraf arrow (`v1.3`) → **`Asia`** (yahan bhi abhi `v1.3` chal raha hai)


* Is se yeh khoobsurat faida nazar aata hai ke har region apna version alag se sambhal sakta hai — aap naya update pehle aik region (`North America`) par chala kar tasdeeq kar sakte hain aur baqi dono (`Europe`, `Asia`) ko mehfooz rakh sakte hain.



**3. Customer-specific alag-thalag environments (Figure 8.9):**
Multiple environments ka ek aur zaroori istemal tab hota hai jab companies ko kisi application ke **bilkul mukammal isolated instances** har baray customer ke liye alag banane paren.

* **Factory Analytics ki misaal:** Is company ke kuch aise gahakon (companies) ke sath muahiday (contracts) ho sakte hain jin ki **security ki shartein nihayat sakht** hain — woh doosre customers ke sath apna environment share karne ki ijazat nahi dete.
* **Sab se bada faida:** Choonke har environment ko **alag alag (individually)** control kiya jata hai, is liye **har customer apna alag version** chala sakta hai aur us ka **apna alag upgrade schedule** ho sakta hai (jab woh raazi ho tab update kare).

Aaiye **Figure 8.9 — Customer-specific environments** ko step-by-step dekhte hain:

<div align="center">
  <img src="./images/8.9.png" width="600"/>
</div>

* Sab se upar wahi markazi box hai: **`Application`**.
* Neeche 3 alag customers ki taraf 3 branches nikalti hain, aur teeno par **bilkul mukhtalif versions** chal rahe hain:
* Baayi taraf arrow (`v1.2`) → **`AcmeCo`**
* Darmiyan wala arrow (`v1.3`) → **`Cyberdyne`**
* Daayi taraf arrow (`v2.0`) → **`MomCorp`** (yahan tak ke aik customer Major upgrade `v2.0` par ja chuka hai jabke doosra abhi `v1.2` par hai!)


**Isolation ka bunyadi usool (Infrastructure aur Terraform dono ke liye):**
Environments ko ek doosre se **zyada se zyada alag-thalag (isolated)** rakhna chahiye:

* **Infrastructure ke nuqta-e-nazar se:** Har environment ke apne alag hone chahiye:
* Accounts (jaise alag cloud accounts/subscriptions)
* Networks (VPCs/VNets)
* Subdomains (maslan `staging.example.com`, `app.example.com`)
* Databases
* Aur baqi tamam components
* **Maqsad (Goal):** Ek environment ko doosre environment ke **data tak rasai (access) nahi milni chahiye**, aur aik hi application ka ek environment chalne ke liye kisi **doosre environment par munhasir (depend) nahi** hona chahiye.


* **Terraform ke nuqta-e-nazar se:** Har environment ke apne alag hone chahiye:
* **`variables`** (taake values aur settings aapas mein mix na hon)
* **`state`** (taake ek environment mein ghalat tabdeeli doosre ki state ko na chhuye)

## 8.2.3 CD

Pichle chapter (**CI**) ka poora focus is khayal par tha ke jo kuch bhi **`main` branch** mein merge ho, woh hamesha kaam kare aur **qabil-e-istemal (usable)** rahe.

**CD** ka focus is se aage ka hai: naye features aur functionality ko **tez raftaar (quickly)** aur **mehfooz tareeqay (safely)** se deploy karke users ke istemal tak pohnchana. Jo teams CD par amal karti hain, woh baqaidgi se **din mein kai dafa (multiple times a day)** tabdeeliyan deploy karti hain — aur woh bhi **kam se kam galtiyon (minimal errors)** ke sath.

Yeh kamal **3 aham usoolon (practices)** ki wajah se mumkin hota hai:

1. **CI (Mazboot Bunyad):** Pichle chapter mein hum ne jo kuch parha, woh sab is chapter ki **bunyad (foundation)** ka kaam karta hai. Software banane ke dauran aap jitne zyada **quality controls** lagayenge, deployment ke waqt utni hi zyada **hifazat (safety)** milegi. Asal mein CI ki sari mehnat ka phal yahan milta hai — yeh ek **safety net (hifazati jaal)** bana kar aap ko yeh yaqeen (confidence) deta hai ke deploy hone wali tabdeeliyan waqai kaam karengi.
2. **Deployments ko Automate karna:** Deployment **shuru hone se le kar khatam hone tak**, developers ko darmiyan mein koi bhi **dasti kaam (manual action)** nahi karna chahiye. Jaise hi aap kisi process mein insaanon ko shaamil karte hain, aap **insaani ghalti (human error)** ka darwaza khol dete hain aur un par **ghair-zaroori kaam ka bojh** bhi daal dete hain. Jab aap **safety barhate** hain aur **manual kaam ghatate** hain, toh aap deployments ki raah ki **do sab se badi rukawatein** hata dete hain.
3. **Deployments ko chhota (Small) rakhna:** Pehle do usool apnane ke baad yeh teesra usool khud-ba-khud qudrati taur par aa jata hai.
* **Aasan misaal:** Hafte mein **1 bari deployment** karne ke bajaye, rozana **3 chhoti-chhoti (tiny) deployments** karein.
* **Faiday:** Chhoti deployments **zyada tez** hoti hain aur un mein **khatra (risk) bohat kam** hota hai. Agar kisi tabdeeli ki wajah se koi masla khara ho jaye, toh yeh dhoondna kahin zyada **waazeh aur aasan** hota hai ke kis cheez ne masla kiya — kyunke har deployment ek waqt mein sirf **ek hi feature** aage bhej rahi hoti hai.

## 8.2.4 Deployment Requirements And Limitations

Deployment system design karte ya chunte waqt teen bunyadi cheezon aur hudood (limitations) ka khayal rakhna laazmi hai:

* **Access (Rasai — Credentials aur Network dono):**
* Aap ke deployment system ke paas un tamam platforms tak access honi chahiye jin par woh kaam kar raha hai.
* Agar aap kisi **public cloud provider** par deploy kar rahe hain, toh is ka aam matlab **credentials** (API keys, roles, tokens) hota hai.
* Lekin yaad rakhein: Terraform sirf cloud ke liye nahi hai — yeh bohat se mukhtalif platforms ko control kar sakta hai.
* Is liye access ka matlab sirf credentials nahi hota, balkay un machines tak pohnchne ke liye **network access** bhi zaroori hai jinhein manage kiya ja raha hai.
* Khaas taur par agar aap **private clouds** (company ke apne band networks) mein deploy kar rahe hon, toh aap ko pehle se sochna hoga ke deployment system us private network tak kaise pohnchega.


* **Time (Waqt aur lambi deployments):**
* Kuch systems launch hone ya tabdeel hone mein **badnaam hadd tak lamba waqt** lete hain.
* **Real-world misaal:** Khaas taur par **databases** ke ek akelay instance ko banane mein hi **ek ghante (an hour)** tak ka waqt lag sakta hai!


* **Consistency (Yaksaniyat aur tarteeb):**
* Aap bilkul nahi chahte ke aik hi environment par **aik waqt mein ek se zyada deployments** chal rahi hon, kyunke aik deployment ki individual tabdeeliyan doosri deployment ki tabdeeliyon ko **overwrite (mita)** ya **mutasir (influence)** kar sakti hain.



**Centralized deployment system ab zyada tar teams ki majboori kyun ban gaya hai?**
In teeno nuqton ko zehen mein rakhein toh saaf samajh aa jata hai ke ek markazi (centralized) deployment system in tamam maslon ko kaise hal karta hai:

* **Network Access ka hal:** **Deployment runners** ko ek **linked (jure hue) environment** mein rakha ja sakta hai taake woh private systems aur networks tak mehfooz taur par pohnch sakein.
* **Consistency aur Tarteeb ka hal:** Yehi tools **job queuing** (jobs ko qatar mein lagana) sambhalte hain, jis se yeh yaqeeni hota hai ke tabdeeliyan usi **tarteeb (order)** mein chalein jis mein woh banayi gayi thin — na ke ek doosre ke upar chadh kar takrayein.
* **Lambay Waqt (Long-running jobs) ka hal:** Ek **highly available** (hamesha chalu aur bharosay mand) deployment tool hone ki wajah se 1 ghante jaisi lambi jobs ki fikar bohat kam ho jati hai — aur aap ko is baat ki pareshani bilkul nahi rehti ke kahin aap ka **laptop sleep mode mein chala jaye** aur chalti hui deployment beech mein fail ho jaye!

---

# 8.3 GitOps

Terraform ke sath kaam karna tab bohat aasan ho jata hai jab infrastructure ke liye **haqeeqat ka sirf ek markazi thikana (single source of truth)** ho, aur tamam deployments usi ek thikane se chalayi jayein. Is tareeqay se do baray maslay foran hal ho jate hain:

* **Ek doosre ka kaam mitne se bachav:** Team ke log ghalti se ek doosre ki tabdeeliyon ko overwrite nahi karte.
* **Code dhoondne mein aasaani:** Har kisi ke liye yeh dekhna nihayat aasan ho jata hai ke abhi maujood infrastructure asal mein kis code se banaya gaya tha.

Infrastructure ke liye ek single source of truth rakhne ki zaroorat aur markazi (centralized) deployments ki khwahish — in dono ko mila kar jo tareeqa-e-kaar paida hua, usay **GitOps** kehte hain.

**CNCF ne GitOps ke usool kyun banaye?**
Software industry mein pehle doosre `"ops"` walay lafzon par kaafi uljhan (confusion) phel chuki thi — writer mazaqia magar sachhi baat kehta hai ke agar aap kisi se poochein *"DevOps kya hai?"*, toh **do logon se poochne par aap ko teen alag jawab milenge!** Isi uljhan se bachne ke liye **Cloud Native Computing Foundation (CNCF)** ne GitOps ke **chaar pakkay usool** (`[https://mng.bz/jpgx](https://mng.bz/jpgx)`) tay kar diye hain:

* **Declarative:** GitOps ke tehat chalne walay kisi bhi system ki matlooba halat (desired state) **declarative** andaaz mein likhi jani chahiye — yani aap yeh batayein ke *"system kaisa hona chahiye"*, yeh nahi ke *"ek ek qadam karke kaise banana hai"*.
* **Versioned and immutable:** Matlooba halat ko aisi jagah aur is tareeqay se mehfooz kiya jaye ke har version pakka aur na-qabil-e-tabdeeli (**immutable**) rahe, us ki proper **versioning** ho, aur poori **history** (kis ne kab kya badla) mehfooz rahe.
* **Pulled automatically:** Khaas software agents khud-ba-khud us markazi source se matlooba halat ke declarations **khainch kar (pull karke)** uthate rahein.
* **Continuously reconciled:** Software agents musalsal asli system ki maujooda halat (actual state) par nazar rakhein aur usay matlooba halat (desired state) ke mutabiq apply karke durust rakhne ki koshish karein.

**Khaas Warning (lafz `"continuously"` ka asli matlab):**
Kitaab mein writer alag se **WARNING** de kar aagah karta hai ke lafz `"continuously"` (musalsal) parhte waqt mohtat rahein. **Cloud Native Computing Foundation (`[https://mng.bz/W2P0](https://mng.bz/W2P0)`)** ke hawale se samajhein ke yahan `"continuously"` industry ke aam istemal ke mutabiq likha gaya hai — is ka matlab yeh hai ke **milap aur durusti (reconciliation) ka amal baar baar hota rehta hai, yeh zaroori nahi ke har tabdeeli foran usi lamhe (instantaneous) theek ho jaye.** Aasan alfaaz mein: agar har 15 ya 30 minute baad check karke farq theek ho raha ho, toh woh bhi continuous reconciliation hi kehlayega.

**Terraform in usoolon par kaise poora utarta hai?**
Yeh chaar usool aap ko jaanay-pehchanay lag rahe honge:

* **Terraform** ek declarative language hai jis se system ki desired state likhi jati hai.
* Is ki **state file** ka har naya version munfarid (unique) aur immutable hota hai.
* Aur Terraform desired state ko asli halat ke sath milane (reconcile karne) ke kaam aata hai.
* Isi liye writer ke mutabiq Terraform jaisa tool istemal karna bunyadi taur par **GitOps ki ek shart** jaisa hai.

**GitOps woh do izafi cheezein kaise deta hai jo akele Terraform mein nahi thin?**
Akele Terraform mein do baray hissay ghaib hote hain, aur GitOps wohi dono shamil karta hai:

* **Pehli cheez — SCM (Git) ko Source of Truth banana:**
* Amali taur par (in practice) is ka matlab yeh hai ke developers aik shared Git repository khol kar bilkul wahi **exact configuration** dekh sakein jis se maujooda live infrastructure chal raha hai.
* Git repo ko source of truth bana kar aur aise system se jor kar jo wahin se deploy kare, **koi bhi shakhs** sirf repository ka jaiza le kar poore system ka naqsha aur irada (intended system) samajh sakta hai.
* Is se system ke liye ek **changelog** (ya audit log — aap jis nazariye se dekhein) khud-ba-khud tayar ho jata hai.
* Jaise hi sab kuch Git mein aa jata hai, CD systems ko GitOps ka teesra usool (*pulled automatically*) poora karne ka zariya mil jata hai aur woh desired state seedha wahin se utha lete hain.


* **Doosri cheez — GitOps deployment system ka seedha source se code pull karna:**
* Jo bhi deployment system Terraform ko call kar raha ho, woh khud us source code ko (jo system ki desired state dikhata hai) Git se kheench kar laata hai aur Terraform ke hawale kar deta hai.
* Khud **Terraform ko is baat se koi farq nahi parta** ke aap woh code kahan se aur kaise laaye — usay bas us directory ke andar se call hona chahiye jahan woh code rakha ho.
* Code fetch (download/pull) karne ka asal kaam us **orchestration tool** ke zimmay hota hai jo aap ne chuna hai.

## 8.3.1 GitOps Development Workflows

GitOps itna aham kyun hai yeh samajhne ke baad, writer ek **chhota sa raaz** kholta hai: **GitOps ka poora amal hairat-angez hadd tak aasan hai!** Dekhein yeh sirf 5 seedhay qadam hain:

1. Developer project ki Git repository se taaza code (current changes) check out karta hai aur ek **nayi branch** banata hai.
2. Developer apna aam local kaam karta hai — jis mein testing ke liye apne laptop par **aarzi (temporary) environments** khara karna bhi shamil hai.
3. Jab kaam tayar ho jata hai, developer ek **pull request (PR)** kholta hai:
* **a.** Khud-ba-khud **automated tests** chalte hain, aur agar kuch fail ho toh developer zaroori fixes push karta rehta hai.
* **b.** Ek **speculative plan** chalaya jata hai taake poori team ko dikh sake ke merge hone par asli infrastructure mein kya-kya tabdeeliyan hongi.
* **c.** **Reviewers** apna feedback aur mashwaray dete hain, aur sab baatein theek hone ke baad pull request ko approve kar dete hain.


4. Developer apni tabdeeliyan **`main` branch** mein merge kar deta hai.
5. Project us **`main` branch** se deploy ho jata hai.

**Sab se dilchasp nuqta:**
Zyada tar developers pehle hi bilkul aise hi kaam kar rahe hote hain! Sirf **aakhir mein khud-ba-khud hone wali deployment** ko alag kar dein, toh yeh kisi bhi doosre software development kaam jaisa hi hai — chahe aap ek Terraform module bana rahe hon ya koi Python library.

**Figure 8.10 — GitOps flow that deploys from Main ka step-by-step jaiza:**

<div align="center">
  <img src="./images/8.10.png" width="600"/>
</div>

Is sequence diagram mein upar se neeche 5 seedhi vertical lines (lifelines / kirdaar) hain: **`Local`**, **`Pull Request`**, **`Main Branch`**, **`Orchestrator`**, aur **`Infrastructure`**. Aaiye is tasveer ke har qadam (1 se 13 tak) aur teeno loops ko tarteeb se dekhte hain:

* **Qadam 1 (`Local` → `Pull Request`): `Development Code Pushed`:** Developer apne laptop par likha hua naya code push karke Pull Request banata hai.
* **Pehla Loop — `[Repeat Until Tests Pass]` (jab tak tests pass na hon tab tak duhrao; Qadam 2 se 5):**
* **Qadam 2 (`Pull Request` → `Local`): `Tests Fail`:** Agar CI ke automated checks fail ho jayein, toh khabar wapas developer ko milti hai.
* **Qadam 3 (`Local` → `Pull Request`): `New Code Pushed`:** Developer ghalti theek karke naya code dobara PR par push karta hai.
* **Qadam 4 (`Pull Request` → `Orchestrator`): `Orchestrator Pulls Code`:** *(Tasveer mein arrow PR se Orchestrator ki taraf khincha gaya hai taake zahir ho ke PR chalne par Orchestrator code pull karta hai.)*
* **Qadam 5 (`Orchestrator` → `Pull Request`): `Orchestrator Creates Speculative Plan`:** Orchestrator ek sirf-dekhne wala plan (speculative plan) bana kar wapas PR par post karta hai taake sab dekh sakein ke asal mein kya tabdeeli hone wali hai.


* **Doosra Loop — `[Repeat Until Code Review Is Approved]` (jab tak code review manzoor na ho tab tak duhrao; Qadam 6 se 9):**
* **Qadam 6 (`Pull Request` → `Local`): `Changes Requested`:** Team ka reviewer code ya plan dekh kar kuch tabdeeliyon ki farmaish karta hai.
* **Qadam 7 (`Local` → `Pull Request`): `New Code Pushed`:** Developer woh tabdeeliyan karke code dobara PR mein bhejta hai.
* **Qadam 8 (`Pull Request` → `Orchestrator`): `Orchestrator Pulls Code`:** Orchestrator taaza code dobara pull karta hai.
* **Qadam 9 (`Orchestrator` → `Pull Request`): `Orchestrator Creates Speculative Plan`:** Orchestrator naya speculative plan bana kar PR par wapas dikhata hai taake reviewer tasalli kar le.


* **Qadam 10 (`Pull Request` → `Main Branch`): `Merge Pull Request`:** Jab tests bhi pass hon aur review bhi approve ho jaye, toh PR **`Main Branch`** mein merge kar di jati hai.
* **Teesra Loop — `[Repeat Forever]` (hamesha chalta rehne wala chakkar; Qadam 11 se 13):**
* **Qadam 11 (`Main Branch` → `Orchestrator`): `Orchestrator Pulls Code`:** Orchestrator `main` branch se tasdeeq shuda code uthata hai.
* **Qadam 12 (`Orchestrator` → `Infrastructure`): `Refresh State`:** Orchestrator asli infrastructure ko check karke state ko taaza karta hai taake pata chale wahan abhi asal mein kya chal raha hai.
* **Qadam 13 (`Orchestrator` → `Infrastructure`): `Reconcile Differences`:** Agar `main` branch ke code aur asli infrastructure mein koi farq (difference ya drift) nazar aaye, toh Orchestrator usay apply karke wapas barabar kar deta hai — aur yeh loop hamesha waqfay waqfay se chalta rehta hai.





**Pull Request par zyada zor aur CI ki ahmiyat:**
Aap ne mehsoos kiya hoga ke yahan saara wazan **pull request** walay marhalay par hai. Yeh woh jagah hai jahan **CI asal mein CD ko mumkin banata hai**:

* Aap ke **tests** jitne behtar honge (jin ke banane ka tareeqa hum agle chapter mein parhenge), reviewers ke liye PR review karna utna hi **aasan** hoga.
* Pichle chapter mein parhe gaye tools — yani **linters, security scanners, aur validation workflows** — ek izafi **safety net (hifazati jaal)** banate hain jis se deployments par bharosa barhta hai.

**Agar CI aur tests na hon toh GitOps kitna khatarnak hai?**

* **Behtareen soorat mein bhi (At best):** Aap ko is baat par bharosa karna parega ke insaan reviewers apni aankhon se har ghalti pakar lein — jo lambay arsay mein **ghair-bharosay mand (unreliable)** hai aur developers ka bohat zyada **waqt (time commitment)** zaya karta hai.
* **Badtareen soorat mein (At worst):** Teams ghatiya/kamzor quality ka code merge kar dengi, errors aur **outages** (system band hone) paida hongi, aur naye features deploy karne mein lagne wala waqt aur barh jayega.
* **Writer ki zabardast misaal (Seatbelt):** *"CI ke bina automated deployments bilkul aisi hain jaise **bina seatbelt lagaye gaari chalana**: kuch arsa shayad aap bach kar nikal jayein, magar aakhirkaar aik din aap ko bohat zyada pachtana parega."*

## 8.3.2 Continuous Reconciliation

GitOps ka ek behad aham hissa — jo aksar logon ki nazar se chhoot jata hai — woh hai **continuous reconciliation** ki zaroorat. Is ka seedha matlab yeh hai ke agar live infrastructure mein kuch **badal jaye ya bhatak jaye ("drift")** aur SCM mein maujood configuration se mukhtalif ho jaye, toh system se yeh tawaqqo ki jati hai ke woh infrastructure ko **wapas source of truth ki seedh mein** le aaye.

**Déjà vu (Section 6.6 ka hawala):**
Yahan shayad aap ko mehsoos ho ke *"yeh baat pehle bhi kahin suni hai?"* Bilkul sahi — **Section 6.6** mein hum ne kaafi tafseel se drift ki mukhtalif qismon aur Terraform ke unhein sambhalne ke tareeqay par baat ki thi. Choonke **Infrastructure as Code (IaC)** aur **GitOps** dono ek sath taraqqi karte hue aage barhe hain aur dono ne ek doosre par gehra asar dala hai, is liye koi hairat ki baat nahi ke Terraform taqreeban GitOps ke sath kaam karne ke liye hi design hua lagta hai.

**Sab se barha farq — Terraform akela "continuous" nahi hai:**

* Terraform drift ko **pakar (detect)** bhi sakta hai aur **theek (fix)** bhi kar sakta hai — yani reconciliation ki salahiyat is mein poori tarah maujood hai.
* **Lekin** Terraform khud-ba-khud **continuous** (musalsal chalne wala) nahi hai! Yeh sirf tab chalta hai jab koi isay chalaye.
* Is liye continuous reconciliation haasil karne aur GitOps ke qawaneen par poora utarne ke liye Terraform ko ek **baray system ka hissa** banana parta hai.
* **PR-only running ka khatra:** Agar hum reconciliation sirf pull requests ke waqt chalayein, toh darmiyani waqt mein aane wale bohat se **state drift** aasaani se hamari nazar se chhoot jayenge.

**CI aur CD ke alag hone ki sab se badi wajah:**
Continuous reconciliation ka yehi tasawwur shayad **CI aur CD systems ko alag (split)** karne wali sab se badi wajah hai. Zyada tar CD systems aap ko yeh option dete hain ke aap sirf pull requests ya merges par nahi, balkay ek **baqaidah schedule (regular schedule)** par state ko reconcile karein — aur zaroorat parne par drift theek karne ke liye Terraform ko khud-ba-khud chala dein.

## 8.3.3 GitOps And CD Platforms

Mumkin zaroor hai ke aap seedha **CI systems** (jaise **GitHub Actions**) se deployment chala lein, **magar** asli CD aur khaas taur par state drift ki **khud-ba-khud durusti (automatic remediation)** ko CI systems par banana kahin zyada **pecheeda (complicated)** ho jata hai.

**Dedicated CD platforms ka urooj:**

* GitOps ke sath hi sath **khaas (dedicated) CD platforms** ki maqbooliyat mein izafa hua hai, aur dono (GitOps ka falsafa aur CD tools) ne ek doosre ko behtar banane mein madad ki hai.
* Aaj ke daur mein koi bhi CD platform jo ghaur karne ke qabil ho (common features aur mukhtalif platforms ke tafseeli jaize ke liye **Section 8.6** aage aayega), us ke andar **GitOps philosophy ki gehri support** pehle se maujood hoti hai.

**Factory Analytics Project Ki Mukammal Misal (End-to-End GitOps Example)**

Kitaab wale hi project **`Factory Analytics`** (Section 8.2.2 se) ko le kar aik bilkul asli project scenario dekhte hain taake upar ke chaaro usool aur Figure 8.10 ke tamam 13 qadam bilkul crystal clear ho jayein:

* **Project ka setup aur Single Source of Truth:**
* Company ki ek shared Git repository hai **`factory-analytics-infra`**, jis mein `staging/` aur `production/` folders ke andar saara Terraform code rakha hai (sensor data streams, API endpoints, data storage, aur alerting system).
* Har folder ke andar declarative definitions, variables aur remote backend setup maujood hai.
* Ek dedicated **CD Orchestrator** is repository ki `main` branch ke sath jura hua hai aur har **30 minute** baad scheduled reconciliation chalata hai *(yahi CNCF ke mutabiq `"continuously"` hai — zaroori nahi ke usi second, balkay har waqfay par baar baar)*.


* **Naye kaam ka aaghaz (Local aur Temporary Feature Environment):**
* Developer **Alice** ko `production` ke liye ek naya task milta hai: *"High-temperature sensor alert (85°C) shamil karo aur sensor data storage retention ko 30 din se barha kar 90 din karo."*
* Alice `main` branch se taaza code pull karke nayi branch **`feat/high-temp-alert`** banati hai.
* Woh apne laptop par local backend ke sath ek aarzi feature environment chala kar check karti hai ke alert sahi trigger ho raha hai; mutma'in hone ke baad us aarzi environment ko destroy kar deti hai.


* **Qadam 1 (PR kholna):**
* Alice apni branch push karke **`main`** ki taraf Pull Request kholti hai.


* **Pehla Loop — Automated Tests aur Speculative Plan (Figure 8.10 ke Qadam 2–5):**
* CI workflow (linters, security scanners, validation) chalta hai aur **fail** ho jata hai — security scanner pakar leta hai ke storage configuration mein encryption setting chhoot gayi hai (**Qadam 2: Tests Fail**).
* Alice local par encryption add karke fix push karti hai (**Qadam 3: New Code Pushed**).
* Ab saare tests pass ho jate hain; Orchestrator PR ka code pull karta hai (**Qadam 4**) aur PR par aik **Speculative Plan** comment mein chhap deta hai (**Qadam 5**): maslan *"1 naya alert resource add hoga, 1 storage resource mein retention 30 se 90 din update hoga, aur 0 resources destroy honge."*


* **Doosra Loop — Team Review (Figure 8.10 ke Qadam 6–9):**
* Senior engineer **Bob** PR aur speculative plan dono dekhta hai. Woh feedback deta hai ke *"Alert ka threshold ghalti se 80°C reh gaya hai, isay 85°C karo aur billing team ke liye cost-center tag add karo"* (**Qadam 6: Changes Requested**).
* Alice dono tabdeeliyan karke push karti hai (**Qadam 7**).
* Orchestrator naya code pull karke (**Qadam 8**) taaza **Speculative Plan** PR par update karta hai (**Qadam 9**).
* Bob naya plan dekh kar tasalli karta hai aur PR **Approve** kar deta hai.


* **Qadam 10 (Merge aur Immutable Audit Log):**
* Alice PR ko **`main`** mein merge kar deti hai. Git history mein ab pakka record darj hai ke kis ne, kab, kis review ke baad yeh tabdeeli ki (**Versioned and immutable**).


* **Teesra Loop — Pehli Dafa Deploy (Figure 8.10 ke Qadam 11–13):**
* Orchestrator automatically `main` ka taaza code pull karta hai (**Qadam 11 — Pulled automatically**), asli cloud state refresh karta hai (**Qadam 12**), dekhta hai ke alert abhi mojood nahi aur retention 30 din hai, is liye woh farq ko reconcile karke (**Qadam 13**) naya 85°C alert bana deta hai aur retention 90 din kar deta hai.


* **Asli GitOps Test — Drift aur Continuous Reconciliation:**
* Teen din baad raat 2 bajay ek engineer issue debug karte hue seedha **Cloud Console** mein ja kar haath se (manually) storage retention wapas **30 din** kar deta hai aur alert ko **disable** kar ke wapas theek karna bhool jata hai.
* Agar sirf PR par Terraform chalta, toh yeh ghalti hafton tak chhupi rehti!
* Magar chuke CD Orchestrator ka scheduled loop hamesha chal raha hai, agli subah apne 30-minute walay chakkar mein woh phir **`main`** pull karta hai (**Qadam 11**), live state refresh karta hai (**Qadam 12**), **drift** pakarta hai (Git mein 90 din + alert ON hai, jabke asli cloud mein 30 din + alert OFF hai), aur **`Reconcile Differences`** (**Qadam 13**) chala kar bina kisi insaan ke jagaye usay wapas **90 din aur alert ON** kar deta hai!


* **Architecture ka aham trade-off (yaad rakhne ki baat):**
* Agar waqai kisi emergency outage ke dauran engineer ko Console se kuch temporary badalna pare, toh GitOps ka auto-reconciliation agle loop par us ki manual tabdeeli ko wapas mita dega. Is liye real-world projects mein aisi soorat mein teams ya toh **aarzi taur par auto-reconcile pause** karti hain, ya phir fauran chhoti emergency PR **`main`** mein merge kar deti hain taake Git aur live system ek doosre se larne ke bajaye hamesha aik rahein.

---

# 8.4 Project Structures

**Root module** kisi bhi Terraform project ka **dakhli darwaza (entry point)** hota hai. Pooray project mein yeh do aham kaam karne ki **akeli jagah** hai:

* Yeh woh wahid jagah hai jahan plan ya apply chalane wale users **variables** ko andar bhej (inject kar) sakte hain.
* Yeh woh wahid jagah hai jahan **providers** (jaise AWS, Azure, Google) ko configure kiya ja sakta hai.

Ab tak is kitaab mein hum ne zyada tar **reusable modules** par focus kiya hai — jinhein hum ne development ke waqt khud root module ki tarah chala kar test kiya, lekin woh kisi bari application ka hissa nahi thay. Yeh is liye kaam kar gaya kyunke **root modules asal mein modules hi hote hain**, is liye modules ke bare mein jo kuch hum ne seekha, woh sab yahan bhi lagu (apply) hota hai. Magar jab **delivery** (environments mein live deploy karne) ki baat aati hai, toh humein project ke dhanchay (structure) par dobara ghaur karna parta hai.

**Real-world misaal — ek saada Three-Tier Application:**
Aaiye ek aam **three-tier web application** se shuru karte hain. Is architecture mein 3 alag partain (layers) hoti hain:

* **Presentation layer** (frontend jo user dekhta hai — maslan static files aur CDN)
* **Application layer** (backend logic jo servers/containers par chalta hai)
* **Data layer** (database aur cache jahan data aur tezi ke liye aarzi maloomat rehti hain)

Halan ke yeh application bunyadi taur par saada kehlati hai, phir bhi is mein kaafi saare components hote hain. Aaiye **Figure 8.11 — Three-tier web application architecture** ko step-by-step aur bilkul aasan tareeqay se samajhte hain:


<div align="center">
  <img src="./images/8.11.png" width="600"/>
</div>

* Sab se baayi taraf **`CDN`** (Content Delivery Network) maujood hai, jo user ki request ko sab se pehle sambhalta hai.
* **`CDN`** se daayi taraf do rastay (arrows) nikalte hain:
* **Neeche wala arrow → `Static Hosting Bucket`:** Tasveerein, HTML, CSS, JavaScript jaisi fixed files seedha is bucket se user ko di jati hain.
* **Upar wala arrow → `Load Balancer`:** Dynamic requests (jaise login ya data save karna) load balancer tak jati hain taake traffic sahi server par baanta jaye.


* **`Load Balancer`** se ek seedha arrow daayi taraf ek teen-dabbay wale nizam mein jata hai:
* Sab se bahar wala bada box **`Container Orchestrator`** hai.
* Us ke andar **`Backend Service`** ka box hai.
* Aur sab se andar **`Running Tasks`** hain (yahi asal containers hain jo application ka backend code chala rahe hote hain).

* **`Running Tasks`** se daayi taraf do arrows nikalte hain:
* **Upar wala arrow → `Database`:** Pakka data mehfooz karne aur nikalne ke liye.
* **Neeche wala arrow → `Cache`:** Baar-baar maanga jane wala data jaldi dene ke liye taake database par bojh kam rahe.


**Ise Terraform mein kaise banate hain?**
Is poore nizam ko Terraform mein banane ke liye aap aam taur par in sab cheezon ke alag reusable modules istemal karenge:

* Content Delivery Network (CDN) ka module
* Load Balancer ka module
* Container Service ka module
* Database ka module
* Cache ka module *(aur Figure 8.12 ke mutabiq Static Hosting ka module bhi)*

Phir yeh sab ek hi **single application module** ke andar rakhe jate hain, jo in tamam reusable modules ko call karta hai aur **ek module ke outputs ko doosre module ke inputs se jor (wire kar) deta hai**. Saath hi kuch **input variables** diye jate hain taake developers environment ke hisaab se settings badal sakein — maslan development environment mein **paise bachane ke liye chhota database** istemal hota hai aur woh aksar kisi **alag network** par chalaya jata hai.

Aaiye **Figure 8.12 — Module usage for the three-tier application module** ki poori wiring (kaun sa output kis input mein ja raha hai) ko step-by-step dekhte hain:


<div align="center">
  <img src="./images/8.12.png" width="600"/>
</div>

* **Baayi taraf sab se pehla column — `Module Inputs`:** Yahan bahar se 3 input variables aate hain:
* **`var.db_size`:** Seedha arrow **`Database Module`** ke **`db_inputs`** ke andar **`Database Size`** mein jata hai.
* **`var.network`:** Is ek variable se teen jagah wiring jati hai:
* Pehla arrow → **`Database Module`** ke **`db_inputs`** → **`Database Network`** mein.
* Doosra arrow → **`Cache Module`** ke **`cache_inputs`** → **`Cache Network`** mein.
* Teesra arrow (lamba arrow neeche se) → **`Container Service Module`** ke **`Inputs`** → **`Container Network`** mein.


* **`var.num_tasks`:** Seedha arrow **`Container Service Module`** ke **`Inputs`** → **`Number of Tasks`** mein jata hai.


* **`Database Module` ke `Outputs` se `Container Service Module` ke `Inputs` tak:**
* **`Database DNS`** ka arrow → **`Container Service Module`** → **`Inputs`** → **`Environment Variables`** mein.
* **`Credentials`** ka arrow → **`Container Service Module`** → **`Inputs`** → **`Environment Variables`** mein.


* **`Cache Module` ke `Outputs` se `Container Service Module` ke `Inputs` tak:**
* **`Cache DNS`** ka arrow → **`Container Service Module`** → **`Inputs`** → **`Environment Variables`** mein.
* **`Credentials`** ka arrow → **`Container Service Module`** → **`Inputs`** → **`Environment Variables`** mein.
* *(Isi tarah hamara container app jaan leta hai ke database aur cache ka address aur login password kya hai!)*


* **`Container Service Module` ke `Outputs` se `Load Balancer Module` tak:**
* **`Container Service Identifier`** ka arrow → **`Load Balancer Module`** → **`Inputs`** → **`Load Balance Target`** mein (taake load balancer ko pata chale ke traffic kin containers ko bhejna hai).


* **`Load Balancer Module` aur `Static Hosting Module` ke `Outputs` se `CDN Module` tak:**
* **`Load Balancer Module`** ke **`Outputs`** se **`Load Balancer DNS`** → **`CDN Module`** ke **`Inputs`** → **`API Target`** mein.
* **`Static Hosting Module`** ke **`Outputs`** se **`Bucket DNS`** → **`CDN Module`** ke **`Inputs`** → **`Static Site Target`** mein.


**Aham sawal:**
Yeh jo application module hai jis ne hamare poore system ko define kar diya, **kya yahi hamara root module hai?**
Terraform mein har module ke andar yeh salahiyat hoti hai ke usay top level par call kiya ja sake — is liye yeh **bilkul root module ban sakta hai**, magar yeh **zaroori nahi** hai ke aap isay hi root module banayein. Aaiye ab teenon options (tareeqon) ko gehrai se dekhte hain.

## 8.4.1 Application As Root Module

Apne application module ko hi root module bana dena kaafi aam baat hai. Is ki chand wajuhaat hain:

* Zyada tar log pehle hi yehi module bana rahe hote hain, aur local development ke dauran isay root module ke taur par hi chalate hain.
* Choonke Terraform aap ko **state backends ko chalte waqt (on the fly)** configure karne ki ijazat deta hai, is liye koi bhi shakhs ek hi codebase ko apna entry point bana sakta hai aur **variables** ke zariye alag-alag providers configure kar sakta hai.
* Jab yeh tareeqa apnaya jata hai, toh developers har environment ki settings apni alag **`.tfvars` files** mein rakh dete hain — maslan **`staging.tfvars`**, **`prod.tfvars`**, waghera.

**Listing 8.8 Root module with variable files**

* **Directory aur file layout:** Yeh tamam files aur folders aap ke **single application repository ki root directory** mein banayi jati hain.
* **Run karne ka tareeqa:** Isi root directory ke andar terminal khol kar pehle environment ke mutabiq backend ke sath **`terraform init`** chalaya jata hai, aur phir har environment ke liye us ki mutallika `.tfvars` file de kar **`terraform plan`** ya **`terraform apply`** run kiya jata hai.

```text
.checkov.yml #A
.github #A
.gitignore #A
.opentofu-version #A
.pre-commit-config.yml #A
.terraform-docs.yml #A
.terraform-version #A
.tflint.hcl #A
README.md #A
main.tf #A
makefile #A
outputs.tf #A
providers.tf #A
variables.tf #A
.staging.tfvars #B
.production.tfvars #B
.future.tfvars #B

#A Since the Root Level Module is still a module it should have all the support files you'd expect.
#B In addition the repository contains a settings file for every environment.
```

*(Chhota sa editing mushahida: oopar text mein writer ne `staging.tfvars` aur `prod.tfvars` bina shuruati dot ke likha hai, jabke Listing 8.8 mein `.staging.tfvars`, `.production.tfvars`, aur `.future.tfvars` ke shuru mein dot `.` laga hua hai; asal projects mein aam taur par shuru mein dot nahi lagate — yahan hum ne kitaab ki exact listing as-it-is rakhi hai.)*

Aaiye is directory structure ki har entry ko aik aik karke aasan alfaaz mein samajhte hain:

* **`.checkov.yml #A`:** Checkov security scanner ki settings file (taake ghalat ya ghair-mehfooz configuration pakri ja sake).
* **`.github #A`:** GitHub Actions workflows aur repository config wala folder.
* **`.gitignore #A`:** Git ko batata hai ke kin files (jaise `.terraform/`, local state files, secrets) ko upload/track nahi karna.
* **`.opentofu-version #A`:** Version manager (`tenv` waghera) ko batata hai ke is project mein OpenTofu ka kaun sa exact version chalana hai.
* **`.pre-commit-config.yml #A`:** Pre-commit hooks ki file jo commit karne se pehle formatting aur checks khud chala deti hai.
* **`.terraform-docs.yml #A`:** `terraform-docs` tool ki configuration jo module ki README documentation auto-update karta hai.
* **`.terraform-version #A`:** Batata hai ke is project ke liye Terraform ka kaun sa exact version istemal hoga.
* **`.tflint.hcl #A`:** TFLint tool ke qawaneen (rules) jo HCL code mein ghaltiyan aur behtari ke points pakarte hain.
* **`README.md #A`:** Module ko samajhne aur istemal karne ki mukammal maloomat.
* **`main.tf #A`:** Asli infrastructure aur child module calls (CDN, DB, Cache, waghera) wali mukhya file.
* **`makefile #A`:** Baar-baar chalne wali commands ke shortcuts rakhne wali file.
* **`outputs.tf #A`:** Module se bahar nikali jane wali values (outputs) define karne ki file.
* **`providers.tf #A`:** Cloud providers aur un ke settings ki configuration.
* **`variables.tf #A`:** Tamam input variables ki definitions aur types. *(Comment `#A` ke mutabiq: choonke Root Level Module bhi asal mein ek module hi hota hai, is liye is mein woh tamam support files honi chahiyein jin ki aap ek ache module se tawaqqo karte hain.)*
* **`.staging.tfvars #B`:** Staging environment ki specific values wali settings file.
* **`.production.tfvars #B`:** Production environment ki specific values wali settings file.
* **`.future.tfvars #B`:** Aane walay ya kisi izafi (future) environment ki settings file. *(Comment `#B` ke mutabiq: upar wali module files ke ilawa is repository mein har environment ke liye ek settings file bhi shamil hoti hai.)*

**Is tareeqay ki sab se badi khami (aur writer ke liye dealbreaker):**

* **Sab environments ka ek hi code share karna:** Halan ke har environment ke **variables** mukhtalif hote hain, lekin us ke peeche chalne wali **asli Terraform configuration** sab environments mein **bilkul mushtarik (shared)** hoti hai.
* **Version control khatam ho jana:** Aap is baat par control **kho dete hain** ke kaun sa environment aap ke infrastructure ka kaun sa version chalaye.
* **Staged rollout na mumkin:** Agar aap koi naya variable ya feature add karte hain, toh woh **sirf ek environment (jaise staging) mein nahi**, balkay **sab environments mein aik saath** deploy ho jata hai.
* **Feature flag/variable gating bhi adhoora hal:** Beshak aap kisi feature ko variable ke peeche chhupa (gate kar) dein (maslan staging mein `true` aur production mein `false`), phir bhi aap apna naya code har environment tak dhakel (push kar) rahe hote hain — aur **staged rollout** (pehlay chhotay/testing environment mein alag code chalana, tasdeeq karna, phir production upgrade karna) ke asli faiday aap ko nahi milte.

## 8.4.2 Environment As Root Module

Apne root modules ko dekhne ka ek aur (aur zyada mehfooz) zawiya **environments ki nazar** se hai. Ek hi root module par sab environments ka bojh daalne ke bajaye, aap **har environment ke liye ek alag root module** bana dete hain.

**Listing 8.9 Environment root modules**

* **Directory aur file layout:** Project repository ki root directory mein har environment ka apna alag folder (`staging/`, `production/`, `future/`) banta hai aur us ke andar apni **`main.tf`** file hoti hai.
* **Run karne ka tareeqa:** Jis environment ko chalana ho, terminal mein usi ke folder (maslan `staging/`) ke andar ja kar **`terraform init`**, **`terraform plan`**, aur **`terraform apply`** run karein.

```text
staging/main.tf #A
production/main.tf #A
future/main.tf #A

#A Each environment gets its own folder with a main.tf file.
```

Line-by-line tashreeh:

* **`staging/main.tf #A`:** Staging environment ka apna alag root module folder aur file.
* **`production/main.tf #A`:** Production environment ka apna alag root module folder aur file.
* **`future/main.tf #A`:** Future environment ka apna alag root module folder aur file.
* **Comment `#A`:** Har environment ko apna alag folder milta hai jis ke andar us ki apni `main.tf` file hoti hai.

**Yeh mushkil nahi, balkay bohat halka-phulka (thin wrapper) hai:**
Shuru mein yeh kaafi zyada kaam lag sakta hai, magar is tareeqay se kaam karne par root-level module asal mein aap ke application module ke upar **ek patla sa lifafa (thin wrapper)** hota hai. Haqeeqat yeh hai ke zyada tar soorton mein yahan sirf **ek hi `module` block** define kiya jata hai jo aap ke application module ko call karta hai.

**Listing 8.10 Environment main.tf example**

* **File kahan banayein aur file ka naam:** Har environment ke apne folder mein **`main.tf`** ke naam se banayein (maslan `staging/main.tf` ya dev folder ke liye `dev/main.tf`, jaisa ke neeche `network_name = "dev_network"` likha hai).
* **Run kaise karein:** Usi environment folder mein ja kar **`terraform init`**, **`terraform plan`**, aur **`terraform apply`** chalayein (dhyan rahe `logging_api_key` ko secret variable ke taur par environment variable ya prompt se dein, code mein save na karein).

```hcl
variable "logging_api_key" { #A
  sensitive = true #B
}

module "application" { #C
  source  = "registry.example.com/example/aws/application"
  version = "1.1.1" #D

  network_name = "dev_network" #E
  db_size      = 20 #E
  num_tasks    = 5 #E

  logging_api_key = var.logging_api_key #F
}

output "application_url" { #G
  value = module.application.url
}

#A Sensitive values should be passed in as variables, not saved in source control.
#B Don't forget to mark the value as sensitive so it doesn't show up in logs.
#C You should only have a single module that builds your application.
#D This should be an exact version, not a range, so that upgrading the environment requires a pull request.
#E Environment specific values can be hardcoded since this workspace is only for this environment.
#F Any secrets should be passed into the module from a variable, never hardcoded.
#G Any values meant to be accessed by other workspaces need to be exposed as outputs on the root level.
```

Aaiye is code ki har line aur har comment (`#A` se `#G`) ko aasan tareeqay se samajhte hain:

* **`variable "logging_api_key" { #A`:** Logging service ki API key ke liye input variable declare kiya gaya hai. Comment `#A` yaad dilata hai ke **sensitive (khufiya) values hamesha variable ke zariye pass karni chahiyein, kabhi source control (Git) mein save nahi karni chahiyein.**
* **`sensitive = true #B`:** Terraform ko batata hai ke yeh secret value hai. Comment `#B` ke mutabiq isay mark karna kabhi na bhoolein taake yeh plan/apply ke **logs mein khule aam nazar na aaye**.
* **`}`:** Variable block khatam.
* **`module "application" { #C`:** Hamare application module ko call karne wala block. Comment `#C` ka usool: **yahan sirf aik hi module hona chahiye jo aap ki poori application banaye.**
* **`source = "[registry.example.com/example/aws/application](https://registry.example.com/example/aws/application)"`:** Private registry se application module ka pata (address).
* **`version = "1.1.1" #D`:** Yahan `~> 1.1` jaisi range nahi, balkay **bilkul exact version (`1.1.1`)** diya gaya hai! Comment `#D` ke mutabiq aisa is liye hai taake jab bhi is environment ko upgrade karna ho, us ke liye **baqaida Pull Request (PR)** kholni pare (taake koi update achanak chupkay se deploy na ho jaye).
* **`network_name = "dev_network" #E`**, **`db_size = 20 #E`**, **`num_tasks = 5 #E`:** Is khaas environment ki settings (network ka naam, database ka size, container tasks ki tadaad). Comment `#E` batata hai ke yeh values **seedhi code mein likhi (hardcode) ja sakti hain** kyunke yeh workspace sirf aur sirf isi ek environment ke liye hai.
* **`logging_api_key = var.logging_api_key #F`:** Secret value ko upar walay variable se utha kar module ko diya ja raha hai. Comment `#F`: **koi bhi secret kabhi hardcode na karein, hamesha variable se pass karein.**
* **`}`:** Module block khatam.
* **`output "application_url" { #G` → `value = module.application.url` → `}`:** Application module se milne wala `url` root level par output ke taur par bahar dikhaya gaya hai. Comment `#G`: **jin values ko doosre workspaces (ya projects) ne parhna/access karna ho, unhein root level par outputs mein expose karna zaroori hai.**

**Is tareeqay ke baray faiday:**

* **Har environment ka apna exact version (Sab se bada aur fori faida):** Aap `staging` ko `1.1.2` par rakh sakte hain aur `production` ko `1.1.1` par! Is se har environment **waqai azaad (truly independent)** ban jata hai — aisa alagpan shared root module mein nahi mil sakta.
* **Variables ka jhanjhat kam (Chhota faida):** Choonke har environment ka apna module hai, aap ko yaqeen hota hai ke yeh root module **sirf ek hi dafa** istemal hoga. Is liye zyada tar input variables banane aur manage karne se jaan chhoot jati hai — aap seedha module block par hi is environment ki values likh dete hain.
* **Sirf ek istisna (Exception):** **Sensitive values** ko aap SCM mein save nahi kar sakte, is liye woh variables ke zariye hi aayengi (secret management par tafseeli baat is chapter mein aage aayegi).

**Ek repository rakhein ya har environment ki alag repository?**
Jab teams is tareeqay se environments sambhalti hain, toh ek aam sawal yeh uthta hai: *"Kya sab top-level environment modules ek hi repo mein hon, ya alag-alag repos mein?"*

* **Writer ki pasand — ek hi repository:** Jab tak alag karne ki koi **nihayat thos wajah (compelling reason)** na ho, ek application ke tamam environments **aik hi repository** mein rakhne chahiyein. Kyunki zyada tar ek hi team saare environments sambhalti hai, is liye ek shared repo mein kaam aur maintenance kahin zyada **aasan** ho jata hai.
* **Kab alag repositories banayein?** Agar **mukhtalif teams** usi ek module ke alag-alag installations ko manage kar rahi hon, toh **har team ki apni alag repository** honi chahiye jis mein woh sirf apne environments sambhale.

## 8.4.3 Terragrunt

**Terragrunt** Terraform ke upar bana ek **patla sa wrapper** hai jo *"Environment as root module"* walay khayal ko ek qadam aur aage le jata hai. Literal (asli) Terraform root module (`.tf` files) banane ke bajaye, Terragrunt aap ko aik **saada configuration file** banane deta hai jo bilkul wahi kaam anjaam deti hai. Is config ko apne application module ki taraf point karke aap kai environments mein infrastructure install aur manage kar sakte hain.

**Terragrunt install karna (`tenv` ke zariye):**
Agar aap ne Chapter 7 se follow kiya hai, toh shayad aap ke system par Terragrunt ka version manager pehle hi maujood ho — kyunke **`tenv`** tool OpenTofu, Terraform, aur Terragrunt teeno ko support karta hai. Bas isay install karne ke liye command chalani hogi:

* **Kahan aur kaise run karein:** Apne local system ke terminal mein kisi bhi directory se run karein (pehle se `tenv` install hona chahiye).

```text
tenv terragrunt install
```

Line-by-line tashreeh:

* **`tenv terragrunt install`:** `tenv` version manager ke zariye Terragrunt ka latest/muqarrar shuda version download aur install karta hai.

**`terragrunt scaffold` command se khud config banana:**
Terragrunt mein **`scaffold`** naam ki ek built-in command hoti hai jo kisi registry ya SCM mein publish shuda module ko parh kar khud hi configuration file tayar kar deti hai. Hamare misaali module ke liye aap farzi taur par (hypothetically) yeh command chala sakte hain:

* **Kahan aur kaise run karein:** Apne naye environment folder (maslan `staging/`) ke andar ja kar terminal mein run karein (taake **`terragrunt.hcl`** file wahin ban jaye).

```text
terragrunt scaffold github.com/TerraformInDepth/three_tier_example
```

Line-by-line tashreeh:

* **`terragrunt scaffold`:** Yeh command source module ke required variables parh kar boilerplate configuration file generate karti hai.
* **`[github.com/TerraformInDepth/three_tier_example](https://github.com/TerraformInDepth/three_tier_example)`:** Woh GitHub module repository jis ke liye config banani hai (aap kisi bhi Git repo ya registry module ki taraf point kar sakte hain). Yeh command **`terragrunt.hcl`** file banati hai jis mein required inputs ke placeholders hote hain, aur module ke **latest version** ka hawala daalti hai.

**Listing 8.11 Terragrunt configuration**

* **File kahan banayein aur file ka naam:** Har environment ke apne folder (maslan `staging/terragrunt.hcl`) mein **`terragrunt.hcl`** naam se hoti hai (upar wali `scaffold` command isi file ko auto-create karti hai).
* **Run kaise karein:** `TODO` wale placeholders mein asli values bhar kar usi folder (`staging/`) mein terminal se **`terragrunt plan`** aur **`terragrunt apply`** run karein.

```hcl
# This is a Terragrunt module generated by boilerplate.
terraform {
  source = "git::https://github.com/TerraformInDepth/three_teir_example?ref=v1.0.2" #A
}

inputs = { #B
  # --------------------------------------------------------------------------------------------------------------------
  # Required input variables
  # --------------------------------------------------------------------------------------------------------------------

  # Type: number
  # Description: The number of tasks to launch for the container service.
  num_tasks = "" # TODO: fill in value

  # Type: string
  # Description: The size of the DB instance to use.
  db_size = "" # TODO: fill in value

  # Type: string
  # Description: The network to launch the services into.
  network = "" # TODO: fill in value

}

#A This points to a specific version of a module. Terragrunt doesn't even support version constraints since they should not be used at the top level.
#B The terragrunt config generator will create boilerplate for required variables, but you can also add optional ones.
```

*(Aham micro-detail: upar command mein repo spelling **`three_tier_example`** hai jabke Listing 8.11 ke generated source URL mein writer/source text mein **`three_teir_example`** chhapa hua hai; hum ne exact kitaab wala code rakha hai, asli run karte waqt durust spelling zaroor check karein. Isi tarah `num_tasks` ke comment mein `Type: number` hai magar placeholder `""` (empty string) diya gaya hai — asli number fill karte waqt double quotes hata kar number likhein.)*

Aaiye Listing 8.11 ki har line ko tarteeb se samajhte hain:

* **`# This is a Terragrunt module generated by boilerplate.`:** Auto-generated comment jo batata hai ke yeh file template generator (`boilerplate`) ne banayi hai.
* **`terraform {`:** Terraform block jis ke andar Terragrunt ko module ka pata milta hai.
* **`source = "git::[https://github.com/TerraformInDepth/three_teir_example?ref=v1.0.2](https://github.com/TerraformInDepth/three_teir_example?ref=v1.0.2)" #A`:** Git source URL aur `?ref=v1.0.2` se exact tag pin kiya gaya hai. Comment `#A` batata hai ke **yeh ek khaas module version ki taraf ishara karta hai — Terragrunt version constraints (ranges) ko support hi nahi karta kyunke top level par constraints istemal nahi honi chahiyein.**
* **`}`:** `terraform` block band.
* **`inputs = { #B`:** Woh block jahan aap module ke tamam input variable values set karte hain. Comment `#B` ke mutabiq generator sirf **required (laazmi)** variables ka boilerplate banata hai, magar aap yahan **optional** variables bhi apni marzi se shamil kar sakte hain.
* **`# --------------------------------------------------------------------------------------------------------------------` / `# Required input variables` / `# --------------------------------------------------------------------------------------------------------------------`:** Section alag dikhane wale comments.
* **`# Type: number` / `# Description: The number of tasks to launch for the container service.` / `num_tasks = "" # TODO: fill in value`:** Container service ke tasks ki tadaad ke liye required input placeholder.
* **`# Type: string` / `# Description: The size of the DB instance to use.` / `db_size = "" # TODO: fill in value`:** Database instance ke size ke liye required input placeholder. *(Yahan comment ke mutabiq string type hai, jo Listing 8.10 wale alag misaali module ke `db_size = 20` number se mukhtalif hai — yani har module ke apne declared type ke mutabiq value dein.)*
* **`# Type: string` / `# Description: The network to launch the services into.` / `network = "" # TODO: fill in value`:** Network ke naam ke liye required input placeholder.
* **`}`:** `inputs` block band.

**Commands chalane ka aasan aur jana-pehchana andaaz:**

* Terragrunt banane walon ne isay aasan rakhne ke liye bilkul **Terraform jaisa command structure** rakha hai.
* `terraform plan` ya `terraform apply` chalane ke bajaye aap sirf **`terragrunt plan`** aur **`terragrunt apply`** chalate hain.
* **Parday ke peeche (Behind the scenes):** Terragrunt asal mein aap ke liye khud hi root module generate kar ke Terraform ko chala deta hai.
* **Multi-environment taqat (`run-all`):** Terragrunt aap ko aik hi command se **kai configurations par aik sath** kaam karne ki ijazat deta hai — is ke liye **`run-all`** command hoti hai (maslan **`terragrunt run-all plan`**). Jo teams bohat saare environments chalati hain, un ke liye yeh feature intehai taqatwar hai.

**Listing 8.12 Terragrunt repository structure**

* **Directory aur file layout:** Apni repository ki root directory mein har environment ke naam ka alag folder (`staging/`, `production/`, `future/`) banayein aur har folder mein **`terragrunt.hcl`** file rakhein.
* **Run kaise karein:** Kisi ek environment ke folder mein ja kar **`terragrunt plan`** / **`terragrunt apply`** chalayein, ya root directory se tamam environments par ek sath chalane ke liye **`terragrunt run-all plan`** run karein.

```text
staging/terragrunt.hcl #A
staging/main.tf #B
production/terragrunt.hcl
future/terragrunt.hcl

#A Each environment gets its own folder with a terragrunt.hcl file.
#B A main.tf file can be used to define the provider, but there are features of Terragrunt that will automatically generate those for you.
```

Line-by-line tashreeh:

* **`staging/terragrunt.hcl #A`:** Staging environment ke folder mein us ki Terragrunt configuration file. Comment `#A`: **har environment ko apna alag folder aur us mein `terragrunt.hcl` file milti hai.**
* **`staging/main.tf #B`:** Ikhtiyari (optional) `main.tf` file. Comment `#B`: **provider define karne ke liye `main.tf` file istemal ki ja sakti hai, lekin Terragrunt mein aise features maujood hain jo yeh files aap ke liye khud-ba-khud generate kar dete hain** (isi wajah se neeche `production/` aur `future/` mein `main.tf` nahi rakhi gayi).
* **`production/terragrunt.hcl`:** Production environment ki Terragrunt configuration file.
* **`future/terragrunt.hcl`:** Future environment ki Terragrunt configuration file.

**Khaas NOTE (Version Constraints aur Audit Trail):**
Kitaab mein alag se note de kar samjhaya gaya hai ke:

* Terragrunt configuration **Terraform version constraints ko support nahi karti**. Is ke bajaye aap ko hamesha kisi **khaas exact module version** ka hawala dena parta hai.
* Nateeja: har dafa jab module ka naya upgrade deploy karna ho, aap ko apni config file update karni paregi.
* **Kya yeh mushkil hai?** Bilkul nahi! Choonke har environment sirf **ek hi module** ki taraf ishara kar raha hota hai, is liye maintenance ke lihaz se yeh koi bada masla nahi banta.
* **Izafi faida (Audit Trail):** Agar aap yeh configuration apne SCM (Git) mein rakhte hain — jo aap ko **bilkul rakhni hi chahiye** — toh is se ek zabardast **audit trail** ban jata hai, kyunke har version upgrade ke peeche ek **alag commit** (kis ne, kab aur kyun version badla) darj hota hai.

**Aakhri tajziya (Kya Terragrunt laazmi hai?):**
Terragrunt ek shandar tool hai jis mein in saada deployments ke ilawa bhi bohat se behtareen features hain. Magar yeh baat wazeh honi chahiye ke **Terraform istemal karne ke liye Terragrunt bilkul laazmi nahi hai** — bohat si teams isay kabhi haath tak nahi lagatin. Albatta jo teams **bohat zyada environments** sambhal rahi hain, un ke liye is par ghaur karna yaqeenan faide-mand hai.

---

# 8.5 Managing Secrets

Jitni bhi hamari khwahish ho ke hum apne tamam variables ko Git mein daal dein taake **GitOps** ke usoolon ke mutabiq un ki har tabdeeli ko track kar sakein, wahin humein ek bohat bara masla samne aata hai: **secrets** (khufiya maloomat, jaise passwords, tokens, aur keys).

Bahut si aisi values hoti hain jinhein hum kisi bhi soorat **source control (SCM / Git)** mein nahi rakhna chahte:

* **Sensitive values:** Jaise cloud provider ki authentication keys ya doosri services ki API keys.
* Agar aap inhein SCM mein rakh dein, toh woh **har us shakhs** ke liye khuli aur dastyab ho jati hain jis ke paas repository ki access hoti hai.
* **Writer ki sakht hidayat:** Writer kehta hai ke woh is baat par jitna zor daal sakta hai woh kam hai — **chahe aap apni team ke har fard par aankh band karke bharosa karte hon, tab bhi credentials ko Git mein hargiz save na karein.**
* **Is ki do badi wajuhaat hain:**
* Ek dafa repository **clone** ho jaye *(note: kitaab mein ghalti se `loned` chhapa hua hai, asli lafz `cloned` hai)*, toh aap ke paas yeh track karne ka koi tareeqa nahi rehta ke woh copy kahan kahan aur kis ke computer ya server tak pohnchi.
* Aam taur par teams apne andazay se **kahin zyada logon aur tools** ko Git repositories ki access de deti hain — **real-world misaal:** **GitHub applications** (bots, scanners, third-party integrations) ke paas aksar source code parhne ki poori access hoti hai.

## 8.5.1 OpenID Connect

Writer ek nihayat aqalmandi aur gold-rule wali baat se shuruat karta hai: **kisi secret ko mehfooz rakhne ka sab se behtareen tareeqa yeh hai ke us secret ki zaroorat hi khatam kar di jaye!**

Aaj ki industry mein ek tezi se barhta hua rujhan hai ke **machine-to-machine workflows** (yani jab aik software/platform doosre cloud ya server se baat kare) ko authenticate karne ke liye mehfooz protocols istemal kiye jayein. Is ki sab se behtareen misaal **OIDC (OpenID Connect)** standard hai:

* Yeh standard **OpenID Foundation** ne banaya hai aur yeh **OAuth 2.0** ke upar build kiya gaya hai.
* Is ka istemal sirf IaC (Infrastructure as Code) tak mehdood nahi, balkay us se kahin aage hai — **magar IaC developers ke liye yeh bilkul ek game changer hai**, kyunke yeh bohat si services ke liye **service users** aur **API keys share karne** ki zaroorat ko mukammal taur par khatam kar deta hai.
* **Kya OIDC ki andaruni physics samajhna zaroori hai?** Writer ke mutabiq nahi! Halan ke yeh apne aap mein bohat dilchasp standard hai (aur is ki gehrai mein jayein toh aik poori kitaab likhi ja sakti hai; agar shoq ho toh `[http://openid.net/](http://openid.net/)` par ja sakte hain). Asal aham baat yeh hai:
* **Har bara cloud provider aur platform** OIDC ko support karta hai.
* Jo chand vendors abhi nahi karte, bohat mumkin hai ke un ke roadmap mein yeh jald aa raha ho kyunke poori industry isay apna rahi hai.
* Security experts ko poora yaqeen hai ke yeh tareeqa bohat mazboot aur kaargar hai.
* **Khushkhabri:** Isay samajhne ke muqablay mein **istemal karna kahin zyada aasan** hai!



**OIDC set up karne ka aam 2-qadmi tareeqa:**
Halan ke har vendor thora mukhtalif hoga aur aap ko us ki alag documentation parhni paregi, magar bunyadi amal taqreeban har jagah ek jaisa rehta hai:

1. Jis platform ko aap access dena chahte hain (maslan **GitHub Actions** ya koi **CD platform**), us ki documentation mein ek **provider URL** diya hota hai. **GitHub Actions** ke liye yeh URL **`[https://token.actions.githubusercontent.com](https://token.actions.githubusercontent.com)`** hai *(note: kitaab mein ghalti se `GitHhub` likha hai)*; baqi platforms ka apna munfarid URL hoga.
2. Jis vendor (maslan AWS ya Azure) se aap connect karna chahte hain, us ki taraf ja kar us URL ko ek **naye provider** ke taur par add kar dein. Har vendor ka tareeqa thora alag hota hai, lekin aam taur par yeh ek saada web form ya API hoti hai. Agar yeh kaam API se ho sakta hai, toh aap isay **Terraform** se hi manage kar sakte hain.

**Listing 8.13 Registering an OIDC provider with AWS**

* **File kahan banayein aur file ka naam:** Apne AWS bootstrap/account-setup Terraform project ki root directory (maslan `aws-oidc-setup/`) mein **`main.tf`** (ya `oidc.tf`) naam se file banayein.
* **Run kaise karein:** Usi directory mein terminal khol kar **`terraform init`** chalayein (taake AWS aur TLS providers download hon), aur phir valid AWS admin credentials ke sath **`terraform plan`** aur **`terraform apply`** run karein. *(Aham 2026 note: AWS ki taaza documentation ke mutabiq GitHub Actions ke OIDC provider URL ke liye thumbprint agar diya bhi jaye toh ab AWS usay ignore kar deta hai, aur provider ko bina thumbprint ke bhi banaya ja sakta hai; magar neeche kitaab ki exact listing as-it-is rakhi gayi hai.)*

```hcl
locals {
  gh_actions_token_url = "https://token.actions.githubusercontent.com" #A
}

data "tls_certificate" "gh_actions" {
  url = local.gh_actions_token_url #B
}

resource "aws_iam_openid_connect_provider" "github" { #C
  url             = local.gh_actions_token_url #D
  thumbprint_list = data.tls_certificate.gh_actions.certificates[*].sha1_fingerprint #E
  client_id_list  = ["sts.amazonaws.com"] #F
}

#A This is the URL for the Github Actions OIDC token service.
#B OIDC uses the TLS certificate to verify the identity of the service.
#C This resource should only be called once per account per url.
#D These values comes from the Github Actions Documentation.
#E This is the SHA1 fingerprint of the certificates attached to the Github OIDC Service.
#F For AWS you will almost always use the Security Token Service as the client.
```

Aaiye is code ki har line aur comment (`#A` se `#F`) ko bilkul aasan karke samajhte hain:

* **`locals {` → `gh_actions_token_url = "[https://token.actions.githubusercontent.com](https://token.actions.githubusercontent.com)" #A` → `}`:** Ek local variable banaya gaya hai taake GitHub Actions ke OIDC token URL ko baar-baar likhna na pare. Comment `#A` batata hai ke yeh GitHub Actions ki OIDC token service ka sarkari URL hai.
* **`data "tls_certificate" "gh_actions" {` → `url = local.gh_actions_token_url #B` → `}`:** Yeh read-only data block internet par ja kar us URL ka **TLS certificate** (asli website/service hone ki digital tasdeeq) parh kar lata hai. Comment `#B` ke mutabiq OIDC service ki shanakht verify karne ke liye TLS certificate istemal karta hai.
* **`resource "aws_iam_openid_connect_provider" "github" { #C`:** Yeh AWS account mein GitHub ko ek bharosay-mand identity provider ke taur par darj (register) karta hai. Comment `#C` bohat zaroori nuqta batata hai: **har AWS account mein ek URL ke liye yeh resource sirf ek hi dafa banna chahiye** (dobara banane par conflict error aayega).
* **`url = local.gh_actions_token_url #D`:** Provider ka URL upar wale local se uthaya gaya hai. Comment `#D` ke mutabiq yeh values GitHub Actions ki official documentation se milti hain.
* **`thumbprint_list = data.tls_certificate.gh_actions.certificates[*].sha1_fingerprint #E`:** Splat expression `[*]` se hasil kiye gaye certificates ke tamam **SHA1 fingerprints** ki list nikal kar AWS ko di ja rahi hai (Comment `#E`).
* **`client_id_list = ["sts.amazonaws.com"] #F`:** Yeh audience/client batata hai jis ke liye token qubool hoga. Comment `#F` ke mutabiq AWS ke liye aap taqreeban hamesha **Security Token Service (`sts.amazonaws.com`)** hi istemal karenge.

**Authentication aur Authorization mein aham farq:**
Aam taur par upar wala setup sirf **ek hi dafa** karna parta hai taake identity provider (**IdP**) vendor ke samne apni pehchan kara sake. Yahan writer do aham alfaaz ka farq saaf karta hai:

* **Authentication (Shanakht):** Yeh woh tareeqa hai jis se system kisi request ko aik khaas identity (aam taur par kisi user ya machine) ke sath jorta hai — yani *"tum kaun ho?"*
* **Authorization (Ijazat):** Yeh woh tareeqa hai jis se system us shanakht shuda identity ko koi khaas kaam karne ki ijazat deta hai — yani *"tum kya kar sakte ho?"*

**Listing 8.13 ne sirf Authentication ki hai!** Hum ne sirf AWS ko itna bataya hai ke *"hamara IdP (GitHub ya Spacelift) jis identity ki tasdeeq kare, usay sachha maano."* Isi wajah se:

* **GitHub Actions** keh sakta hai: *"yeh repository yeh workflow chala rahi hai"*, aur AWS ya Azure us ki baat par yaqeen kar leta hai.
* **Spacelift** keh sakta hai: *"yeh wala stack chal raha hai"*, aur cloud provider us par yaqeen kar leta hai.

Ab us identity ko **kaam karne ki ijazat (Authorization)** dene ke liye aik **aur qadam** uthana parta hai. Yeh marhala har vendor ke liye mukhtalif hota hai, lekin baray clouds mein yeh un ke **IAM (Identity and Access Management)** system ka hissa hota hai:

* **AWS mein:** Aap ek **IAM Role** banate hain jisay woh identity assume (ikhtiyar) kar sake.
* **Azure mein:** Aap us identity ko ek **Service Principal** se map (jor) dete hain.

Aaiye **Figure 8.13 — OIDC IdP to identity mapping** ko step-by-step aur aasan andaaz mein dekhte hain:


<div align="center">
  <img src="./images/8.13.png" width="600"/>
</div>

* **Baayi taraf bada box — `GitHub`:** Is ke andar do alag repositories dikhayi gayi hain:
* **Upar wali repository — `example/azure_infra`:** Is ke andar **`Deploy Workflow`** hai. Yahan se seedha arrow daayi taraf **`Azure`** box ke andar **`Service Principal`** tak jata hai, aur arrow par **`repo:example/azure_infra`** likha hai.
* **Neeche wali repository — `example/aws_infra`:** Is ke andar do alag workflows hain:
* **`Production Workflow`** → seedha arrow (label: `repo:example/aws_infra`) → daayi taraf **`AWS`** box ke andar **`Production Account`** → **`Production IAM Role`**.
* **`Development Workflow`** → seedha arrow (label: `repo:example/aws_infra`) → usi **`AWS`** box ke andar **`Development Account`** → **`Development IAM Role`**.




* **Aham bariki (Micro-detail):** Tasveer mein dono AWS arrows par sirf repo naam (`repo:example/aws_infra`) likha hua hai, magar asal zindagi mein aap IAM conditions se **workflow/branch/environment** ko bhi alag bandhte hain taake `Development Workflow` ghalti se `Production IAM Role` na utha sake.



**Conditions lagana intihai zaroori kyun hai?**
Chahe aap koi bhi system istemal kar rahe hon, aap ko apne third-party IdP aur cloud identity ke darmiyan ke rishtay ko **sakhti se mehdood (restrict)** karna chahiye:

* Misal ke taur par AWS mein role banate waqt aap ek **principal** (jo IdP ko ijazat de) aur saath hi **conditions** lagate hain taake woh role **sirf aap ki batayi hui khaas repository aur workflows** hi assume kar sakein.
* **Agar conditions na lagayein toh kya tabahi hogi?** Aap apna AWS role **kisi bhi doosre IdP user** (maslan poori duniya ke kisi bhi GitHub account ya repository) ke liye khol denge!

**Listing 8.14 Allowing a GitHub Actions workflow to assume a role**

* **File kahan banayein aur file ka naam:** Apni Terraform project repository ke **`.github/workflows/`** folder mein ek YAML file (maslan `.github/workflows/terraform.yml`) ke andar rakhein.
* **Run kaise karein:** `on:` trigger (jaise `push` ya `pull_request`) ke sath file ko commit karke GitHub par push karein aur Actions tab mein job dekhein; `999999999999` ko apne asli AWS account ID se badlein aur pehle AWS IAM mein role + trust policy bana chuke hon. *(Aham formatting note: kitaab ke paste kiye gaye code mein `- name:` lines ke shuru mein indentation ghaib hai; asli YAML file mein `steps:` ke neeche unhein 6 spaces se indent karke rakhein warna YAML syntax error aayega. Mazeed 2026 update: `aws-actions/configure-aws-credentials` ab `v6` line jaise `v6.3.3` tak pohnch chuka hai, magar neeche kitaab wala exact `@v4` code hi diya gaya hai.)*

```yaml
jobs:
  terraform:
    name: Run Terraform against AWS
    runs-on: ubuntu-latest

    permissions: #A
      id-token: write #A
      contents: read #A

    steps:
- name: Checkout #B
        uses: actions/checkout@v4

- name: Configure AWS credentials
        uses: aws-actions/configure-aws-credentials@v4 #C
        with:
          role-to-assume: arn:aws:iam::999999999999:role/github-actions-${{ github.repository }} #D
          region: us-west-2 #E

#A The AWS Action needs the OIDC token to be accessible.
#B Checkout our repository.
#C This action is published by AWS and converts the OIDC token into AWS Credentials.
#D When using OIDC you have to tell AWS what role you want to assume.
#E AWS requires a region when logging in.
```

Aaiye is workflow ki har line ko samajhte hain:

* **`jobs:` → `terraform:` → `name: Run Terraform against AWS` → `runs-on: ubuntu-latest`:** Ek job banayi gayi hai jis ka display naam `Run Terraform against AWS` hai aur yeh Ubuntu runner par chalegi.
* **`permissions: #A` → `id-token: write #A` → `contents: read #A`:**
* `id-token: write` AWS Action ko GitHub se OIDC token mangne ki ijazat deta hai (Comment `#A`: AWS Action ko OIDC token tak rasai chahiye).
* `contents: read` sirf repository ka code parhne ki ijazat deta hai (least privilege).


* **`steps:`:**
* **`- name: Checkout #B` → `uses: actions/checkout@v4`:** Repository ka code runner par download karta hai (Comment `#B`).
* **`- name: Configure AWS credentials` → `uses: aws-actions/configure-aws-credentials@v4 #C`:** Yeh AWS ka banaya hua official action hai jo GitHub ke OIDC token ko aarzi (temporary) AWS credentials mein tabdeel kar deta hai (Comment `#C`).
* **`with:` → `role-to-assume: arn:aws:iam::999999999999:role/github-actions-${{ github.repository }} #D`:** AWS ko batata hai ke kaun sa IAM role assume karna hai (Comment `#D`). `${{ github.repository }}` khud-ba-khud `owner/repo` bhar deta hai.
* **`region: us-west-2 #E`:** Login karte waqt AWS ko aik region dena laazmi hota hai (Comment `#E`).



**GitHub Actions ke ilawa doosra IdP — Spacelift ki misaal:**
GitHub Actions akela IdP nahi hai. Misaal ke taur par aap **Spacelift** istemal kar sakte hain (is vendor par is chapter mein aage baat hogi):

* Bilkul isi tarah aap Spacelift ko bhi AWS mein ek OIDC provider ke taur par configure karke usay roles assume karne ki ijazat de sakte hain.
* **Khusoosi farq (Subject & Extra Fields):** Har vendor apne token ka **`subject`** field aur izafi fields (jaise GitHub Actions ka workflow field) apne **alag format/structure** mein banata hai.
* Isi liye aap ko apne **IdP aur target platform — dono ki documentation** laazmi parhni parti hai.
* Spacelift ke sath kaam karte waqt hum aisi conditions lagate hain jo Spacelift ke apne khaas tokens istemal karke access ko **sirf aik specific stack** tak mehdood rakhein.
* **Provider configuration ka farq:** Spacelift (aur bohat se doosre CD platforms) par kisi built-in action par bharosa karne ke bajaye aap ko **Terraform ke `provider` block mein khud wazeh taur par (explicitly) OIDC configure karna parta hai**. Spacelift har run par khud ek OIDC file bana deta hai aur aap apne provider ko usi file ki taraf point kar dete hain.

**Listing 8.15 Allowing a Spacelift stack to assume a role**

* **File kahan banayein aur file ka naam:** Apne Spacelift stack ki Terraform root directory mein **`providers.tf`** (ya `main.tf`) file mein rakhein.
* **Run kaise karein:** Local par chalane ke bajaye is code ko Git repository mein push karein jo Spacelift stack se juri ho, aur `aws_role_arn` input variable set kar ke Spacelift run trigger karein. *(2026 ke official Spacelift docs ke mutabiq yeh token **paid Spacelift accounts** par har run mein `/mnt/workspace/spacelift.oidc` file aur `SPACELIFT_OIDC_TOKEN` environment variable dono mein milta hai aur **1 ghante** tak valid rehta hai.)*

```hcl
variable "aws_role_arn" {
  type        = string
  description = "The AWS Role to assume."
}

provider "aws" {
  assume_role_with_web_identity {
    role_arn                = var.aws_role_arn
    web_identity_token_file = "/mnt/workspace/spacelift.oidc" #A
  }
}

#A This file is created by Spacelift when run on their system.
```

Line-by-line tashreeh:

* **`variable "aws_role_arn" {` → `type = string` → `description = "The AWS Role to assume."` → `}`:** Ek string variable define kiya gaya hai jis mein us IAM role ka ARN pass hoga jisay Spacelift ne assume karna hai.
* **`provider "aws" {`:** AWS provider ki settings.
* **`assume_role_with_web_identity {`:** Yeh block AWS provider ko batata hai ke purani access key/secret key ke bajaye **web identity token (OIDC)** ke zariye role assume karna hai.
* **`role_arn = var.aws_role_arn`:** Assume kiye jane wale role ka ARN upar wale variable se liya ja raha hai.
* **`web_identity_token_file = "/mnt/workspace/spacelift.oidc" #A`:** Us file ka exact path jahan Spacelift apne system par run chalte waqt signed OIDC token rakh deta hai (Comment `#A`).

**Aakhri nateeja — OIDC token ke badlay aarzi credentials (Figure 8.14):**
Yeh setup hone ke baad aap kisi bhi static credentials/password ke bina apne cloud vendor (ya doosre provider) mein login kar sakte hain. Is ke bajaye OIDC flow aap ke **OIDC token** ko **temporary credentials** se tabdeel (exchange) kar deta hai.

Aaiye **Figure 8.14 — OIDC and AWS workflow** ke tamam 5 qadam step-by-step dekhte hain:


<div align="center">
  <img src="./images/8.14.png" width="600"/>
</div>

* Is sequence diagram mein 3 vertical kirdaar (lifelines) hain: **`IdP`** (baayi taraf), **`CD Platform`** (darmiyan mein), aur **`AWS`** (daayi taraf).
* **Qadam 1 (`CD Platform` → `IdP`): `Identity Token Requested`:** Deployment chalte waqt CD Platform apne IdP se ek identity token mangta hai.
* **Qadam 2 (`IdP` → `CD Platform`): `Identity Token Provided`:** IdP is run/workflow ki shanakht tasdeeq karke ek signed JWT/OIDC token wapas de deta hai.
* **Qadam 3 (`CD Platform` → `AWS`): `IdP Signed Token Sent`:** CD Platform wahi IdP se signed kiya hua token AWS ko bhej deta hai.
* **Qadam 4 (`AWS` → `CD Platform`): `AWS Credentials Provided`:** AWS us token aur trust policy/conditions ki tasdeeq karta hai aur badlay mein **temporary AWS credentials** wapas bhej deta hai.
* **Qadam 5 (`CD Platform` → `AWS`): `Assume Role`:** Ab CD Platform un temporary credentials ko istemal karke matlooba role ke tehat AWS par apna kaam anjaam deta hai *(chhota sa technical note: AWS ke asli STS API flow mein step 3 par hi `AssumeRoleWithWebIdentity` call ke badlay step 4 mein temporary credentials milte hain, aur us ke baad un credentials ke sath actions chalaye jate hain)*.



**Amali taur par yeh kyun jeet hai:**
Halan ke diagram dekh kar yeh thora pecheeda lag sakta hai, lekin haqeeqat mein yeh bohat aasan hai. Zyada tar vendors aasan aur baar-baar istemal hone wale **actions** publish kar dete hain jo chand qadmon mein authentication sambhal lete hain. Is se:

* Zyada tar providers ke liye credentials save karne ka masla hi khatam ho jata hai.
* **Credential rotation** (bar bar purani keys badalna) ki mehnat khatam ho jati hai.
* **Service user accounts** banane aur sambhalne ka jhanjhat khatam ho jata hai.

## 8.5.2 Secret Managers

Afsos ki baat yeh hai ke **OIDC har secret ke liye option nahi hota**. Misaal ke taur par aap ke paas kuch aisi khaas services ki **API keys** ho sakti hain jo OIDC ko support hi nahi kartin. Aise secrets ko plain text mein store karne ke bajaye aap **Secret Manager** istemal kar sakte hain.

**Secret Manager kya hota hai?**
Aasan lafzon mein samjhein: **Secret managers automated systems ke liye password managers hote hain!**

* Har bare cloud ka apna secret manager hota hai — **Azure Key Vault** se le kar **AWS Secrets Manager** *(kitaab mein `AWS Secret Manager` likha hai)* tak.
* Agar khud host karna chahein toh **HashiCorp Vault** jaise options bhi maujood hain.
* **Faiday:** Aap ki team tamam sensitive data ko aik **markazi (centralized)** jagah par mehfooz rakh sakti hai jahan **Role-Based Access Controls (RBAC)** (kis ko kya parhne ki ijazat hai) ke tamam faiday milte hain.

**Terraform mein secret kaise parhte hain?**
Ek dafa secret manager mein secret ban jaye toh usay aik **unique identifier (naam/path/ARN)** mil jata hai. Ab secret ki **asli value** ko variable mein rakhne ke bajaye aap sirf us secret ka **path/identifier** save karte hain aur **`data` source** ke zariye runtime par value utha lete hain.

**Listing 8.16 Examples of different secret managers**

* **File kahan banayein aur file ka naam:** Apne Terraform root module folder mein **`secrets.tf`** ya **`main.tf`** file ke andar rakhein (sirf usi cloud/tool ka hissa rakhein jo aap istemal kar rahe hain — AWS, Vault, ya Azure).
* **Run kaise karein:** Provider configure aur authenticate karke (behtar hai OIDC ke zariye) aur mutallika variables (`secret_arn`, `vault_path`, `vault_key`, waghera) de kar usi folder mein **`terraform init`**, **`terraform plan`**, aur **`terraform apply`** run karein. *(Aham typo alerts: kitaab ke is code mein AWS wale output mein `data.aws_secretsmanager_secret-version.value` likha hai — Terraform AWS provider ke 2026 official docs ke mutabiq sahi attribute reference **`data.aws_secretsmanager_secret_version.secret-version.secret_string`** hai! Isi tarah comment `#D` mein `#D #D` do dafa aur `#E` mein `two` ke bajaye `too` chhapa hua hai; neeche code exact kitaab ke mutabiq as-it-is diya gaya hai.)*

```hcl
#
# AWS
#

data "aws_secretsmanager_secret" "example" { #A
  arn = var.secret_arn
}

data "aws_secretsmanager_secret_version" "secret-version" { #B
  secret_id = data.aws_secretsmanager_secret.example.id
}

output "aws_secret_value" {
  value     = data.aws_secretsmanager_secret-version.value #C
  sensitive = true #D
}

#
# Vault
#

data "vault_generic_secret" "example" { #E
  path = var.vault_path
}

output "vault_secret" {
  value     = data.vault_generic_secret.example.data[var.vault_key] #F
  sensitive = true
}

#
# Azure
#

data "azurerm_key_vault" "example" { #G
  name                = var.azure_vault_id
  resource_group_name = var.azure_resource_group
}

data "azurerm_key_vault_secret" "example" { #H
  name         = var.azure_secret_name
  key_vault_id = data.azurerm_key_vault.example.id
}

output "secret_value" {
  value     = data.azurerm_key_vault_secret.example.value #I
  sensitive = true
}

#A With AWS you have to look up the secret first.
#B Once you have the secret you can get the version, which is the latest version by default.
#C The version contains the secret value.
#D #D You have to make your output as sensitive to prevent Terraform from raising an error.
#E Vault only has one resource to look up instead of too. That said Vault also has more secret types than just generic.
#F All Vault secrets are objects, so we need to pass in a key to get a specific value.
#G Azure allows multiple vaults per account so you need to specify which one you are referring to.
#H Now you can specify the secret to retrieve.
#I The secret contains the value directly.
```

Aaiye in teeno misaalon ki har line ko tarteeb se samajhte hain:

* **AWS wala hissa:**
* **`data "aws_secretsmanager_secret" "example" { #A` → `arn = var.secret_arn` → `}`:** Comment `#A` batata hai ke AWS mein pehle secret ka metadata/object dhoondna (look up karna) parta hai.
* **`data "aws_secretsmanager_secret_version" "secret-version" { #B` → `secret_id = data.aws_secretsmanager_secret.example.id` → `}`:** Secret milne ke baad us ka version nikala jata hai; agar koi version na batayein toh default taur par **latest (`AWSCURRENT`)** version milta hai (Comment `#B`).
* **`output "aws_secret_value" {` → `value = data.aws_secretsmanager_secret-version.value #C` → `sensitive = true #D` → `}`:** Comment `#C` ke mutabiq secret ki asli value version ke andar hoti hai (exact provider syntax mein `secret_string` ya `secret_binary`). Aur Comment `#D` yaad dilata hai ke output par **`sensitive = true`** lagana laazmi hai warna Terraform error de dega.


* **Vault wala hissa:**
* **`data "vault_generic_secret" "example" { #E` → `path = var.vault_path` → `}`:** Comment `#E` ke mutabiq HashiCorp Vault mein do ke bajaye **sirf ek hi data source** look up karna parta hai (agarche Vault mein generic ke ilawa bhi aur secret types hoti hain).
* **`output "vault_secret" {` → `value = data.vault_generic_secret.example.data[var.vault_key] #F` → `sensitive = true` → `}`:** Comment `#F` ke mutabiq Vault ke tamam secrets objects (key-value maps) ki shakal mein hote hain, is liye koi khaas value lene ke liye `[var.vault_key]` pass karna parta hai.


* **Azure wala hissa:**
* **`data "azurerm_key_vault" "example" { #G` → `name = var.azure_vault_id` → `resource_group_name = var.azure_resource_group` → `}`:** Comment `#G` batata hai ke Azure ek hi account mein **kai vaults** banane ki ijazat deta hai, is liye pehle batana parta hai ke kis vault ki baat ho rahi hai.
* **`data "azurerm_key_vault_secret" "example" { #H` → `name = var.azure_secret_name` → `key_vault_id = data.azurerm_key_vault.example.id` → `}`:** Ab us vault ke andar se matlooba secret ka naam de kar mangwaya jata hai (Comment `#H`).
* **`output "secret_value" {` → `value = data.azurerm_key_vault_secret.example.value #I` → `sensitive = true` → `}`:** Azure mein secret ki asli value seedha `.value` attribute mein maujood hoti hai (Comment `#I`).



**Ek dilchasp sawal (Chicken-and-Egg Problem):**
Agar aap apne secrets **secret manager** mein rakh rahe hain, toh phir khud **secret manager mein login karne ke credentials** kahan mehfooz karein?

* **Khushkhabri:** Har woh secret manager jo istemal ke qabil hai, **OIDC ko support karta hai** — jis se us ke credentials save karne ki zaroorat hi khatam ho jati hai!

**Khaas Warning (State File mein Secret Leak!):**
Kitaab mein alag se sakht **WARNING** di gayi hai:

* Data sources ke zariye mangwayi gayi sensitive values **phir bhi aap ki Terraform state file mein plain text ke taur par save ho sakti hain**!
* Yani agar aap centralized secret manager istemal karein, tab bhi agar aap developers ko state file ki access de rahe hain, toh unhein sensitive data dikh sakta hai.
* **Behtareen hal:** Agar aap ka cloud resource support karta ho, toh secret ko Terraform state se guzarne ke bajaye **seedha machine-to-machine** tariqay se mangwayein.
* **Real-world misaal:** **AWS EC2 Container Service (ECS)** aap ko ijazat deta hai ke aap seedha Secrets Manager secret ka **Amazon Resource Name (ARN)** usay dein — phir ECS khud hi chalte waqt (runtime par) woh secret load kar leta hai! *(2026 ke Terraform 1.11+ aur taaza AWS/Azure providers mein write-only arguments jaise `secret_string_wo` aur `value_wo` ke sath ephemeral resources bhi dastyab hain jo state file mein secret likhe jane se bachane ke liye banaye gaye hain.)*

## 8.5.3 Orchestrator Settings

Agar **OIDC** mumkin na ho **aur** aap ke paas koi **secret manager** bhi maujood na ho, toh aap ka **aakhri option** yeh hai ke apni sensitive values ko **seedha apne orchestrator (CD platform) ke andar** store kar dein.

**Yeh kaise kaam karta hai?**

* Tamam CD platforms (chahe woh Terraform ke liye khaas hon ya general purpose) apne system ke andar sensitive values save karne ka tareeqa dete hain.
* In mein se zyada tar **"write-only"** usool par kaam karte hain: aap secret ko **likh (save kar)** toh sakte hain, lekin baad mein usay **seedha parh (read) nahi sakte** — ek dafa save hone ke baad agar badalna ho toh sirf naye secret se replace hi kiya ja sakta hai.

**Is tareeqay ka sab se bara masla — Scale aur Maintenance:**
Tasawwur karein ke aap ko ek API key apne tamam projects mein update karni hai:

* **Agar 5 projects hon:** Yeh koi bada bojh nahi hai — chand minton mein ho jayega.
* **Agar 500 projects hon:** Phir har project mein ja ja kar secrets badalna bohat badi musibat (hassle) ban jata hai — us maqam par aap ko laazmi **secret manager** apnana chahiye jo sab credentials ko **aik hi jagah** se manage karne de.

**Security ka hamesha rehne wala khatra aur real-world hadsa:**
Ek sachhi aur zaroori baat yaad rakhein: aap secrets chahe apne **CD orchestrator** mein rakhein ya kisi **dedicated secret manager** mein, **aap ke CD orchestrator ko un secrets tak access zaroor milegi.**

* **Real-world misaal — Travis CI (September 2021):** 2021 mein **Travis CI** company ne ek khatarnak security vulnerability ka inkishaf kiya tha jis ke tehat un ke platform par **open-source (public) repositories** ke store kiye gaye secrets (API keys, tokens, credentials) fork se aane wali pull request builds mein **aasaani se users ko zahir (expose)** ho sakte thay.

**Nateeja aur sunehri usool:**

1. Agar mumkin ho, toh sab se pehle secrets ki **zaroorat hi khatam karne** ki koshish karein (maslan **OIDC** se connect karein).
2. Agar yeh mumkin na ho, toh izafi hifazati iqdaam zaroor karein — maslan apne credentials ke istemal ki **auditing** (lagatar monitoring) karein taake koi bhi **mashkook rawayya (suspicious behavior)** foran pakra ja sake.

---

# 8.6 CD Platform Features

Kisi **CD platform** (Continuous Delivery tool) ka chunao (selection) shuru mein mushkil aur pecheeda lag sakta hai. Lekin agar aap yeh samajh lein ke in platforms mein kaun-kaun se features milte hain aur **aap ki team ke liye sab se aham kya hai**, toh lambi list ko chhota karna (narrow down karna) bohat aasan ho jata hai.

Mukhtalif platforms ko ek-ek karke dekhne se pehle, writer humein woh tamam zaroori features step-by-step samjhata hai jin par sochna zaroori hai — aur yeh bhi batata hai ke woh aap aur aap ki team ke liye kyun aham hain.

## 8.6.1 Common Features

Taqreeban har us **orchestrator** (deployment chalane walay platform) mein, jis par aap ghaur karenge, yeh 5 bunyadi (standard) features pehle se maujood hote hain:

* **GitOps-based workflows:** Code Git repository se utha kar automated tareeqay se deploy karna.
* **Role-based access control (RBAC):** Yeh tay karna ke kaun si team ya banda sirf plan dekh sakta hai aur kaun apply/approve kar sakta hai.
* **OIDC support:** Bina static passwords ya API keys save kiye mehfooz tareeqay se cloud/services mein login karna.
* **Secret management:** Sensitive values (tokens, passwords, keys) ko mehfooz tareeqay se rakhne aur runtime par dene ka intezam.
* **Speculative plan support:** Pull request (PR) khulte hi dikha dena ke merge hone par infrastructure mein kya badlega, bina asli tabdeeli kiye.

**Yeh features kahan se aate hain?**

* Kuch tools yeh features **GitHub ke sath gehray rabtay (tight integration)** se haasil karte hain (maslan RBAC ya PR flow GitHub se hi utha lete hain).
* Doosre tools inhein **apne khud ke system ke andar** banate (built-in rakhte) hain.
* **Aam usool:** Aap har us platform se yeh tawaqqo rakh sakte hain ke woh bunyadi taur par GitOps flow ki kisi na kisi shakal par chale aur us mein **mazboot user authentication system** maujood ho.
* Jo tools **Terraform ko first-party provider** (bunyadi darjay ka tool) samajh kar support karte hain, woh PR par speculative plans banate hain, aur aam taur par OIDC aur secret management dono bhi dete hain.

## 8.6.2 Terraform Vs. OpenTofu

Terraform aur **OpenTofu** ke darmiyan sab se bada farq **delivery systems** ke ird-gird hai. Aaiye is ki poori kahani aur wajah bilkul aasan alfaaz mein samajhte hain:

* **HashiCorp ka business model:** HashiCorp ke paas apna delivery orchestration system hai jis ka naam **HCP Terraform** hai, aur yehi woh bunyadi zariya hai jis se HashiCorp ne Terraform se **paise (revenue)** kamaye hain.
* **Muqablay (Competitors) ka masla:** Masla yeh hua ke doosri companies ne bhi apne delivery orchestration systems bana liye jo Terraform ko support karte thay — aur un mein se bohat se platforms logon mein nihayat **maqbool (popular)** ho gaye.
* **License badalne ki asal wajah:** Writer ke mutabiq yehi baat HashiCorp ke license badalne ki sab se badi wajah lagti hai. Terraform ka naya **Business Source License (BSL)** saaf-saaf rokta hai ke koi bhi competitor company Terraform ko istemal karke **apna product** nahi bana sakti.
* **OpenTofu ka janam:** Is ke jawab mein un competitor companies ne mil kar **OpenTofu** bana diya, jo poori tarah **open-source** tool ke taur par aage barh raha hai.

**Aap ki team ke liye is ka matlab kya hai?**

* **Agar aap HashiCorp Terraform ke naye versions istemal karna chahte hain:** Toh aap ya toh **HCP Terraform** ke sath bandh (lock in) jate hain, ya phir aap ko apna CD system **khud host (self-host)** karna parta hai.
* **Agar aap CD platforms ke baray ecosystem ka faida uthana chahte hain ya poora open-source code pasand karte hain:** Toh us ke liye aap ko **OpenTofu** istemal karna parega.

*(2026 ka aham update: **27 February 2025** ko IBM ne HashiCorp ki khareedari mukammal kar li, is liye ab Terraform 1.6.0 aur us ke baad ke BSL 1.1 releases mein licensor IBM hai. Doosri taraf **OpenTofu** ko **23 April 2025** ko Cloud Native Computing Foundation (**CNCF**) ne sandbox project ke taur par qubool kar liya hai aur woh **MPL 2.0** license par production-ready hai.)*

## 8.6.3 State Management And Private Registry

Aise systems jo **delivery + state management + private registries** teeno ek saath dete hain, unhein aksar **Terraform Automation and Collaboration Software** — yani aam bol-chal mein **TACOS** — kaha jata hai. Yeh *"all-in-one"* packages developers ke liye Terraform chalana bilkul seedha aur aasan banane ki koshish karte hain.

* **State management (khud-ba-khud aur parday ke peeche):**
* Jo tools state management dete hain, woh yeh kaam aam taur par **transparently** (bina user ko pareshan kiye khud hi) sambhalte hain.
* Choonke woh delivery seedha apne servers/instances par chalate hain, un ke paas aap ki taraf se poora backend manage karne ka ikhtiyar hota hai.
* Un ke web interface mein ja kar aap **state ke purane versions** dekh aur check kar sakte hain.
* **Zaroori hifazati naseehat:** Halan ke yeh primary state storage ke taur par bohat ache hain, phir bhi aap ko **bahar (external) backups** lena kabhi nahi bhoolna chahiye!


* **Private registries:**
* Is par hum chapter ke shuru mein baat kar chuke hain; yeh bohat seedhi cheez hain.
* Inhein dene walay vendors ke darmiyan koi bada farq nahi hota — zyada tar faisla bas *"haan milti hai"* ya *"nahi milti"* ka hota hai.
* Aakhirkaar private registry sirf aap ke **modules ki ek directory/fehrist** hi hoti hai.

## 8.6.4 Drift Detection And Correction

GitOps ki ek laazmi shart **continuous reconciliation** hai: jab asli infrastructure code mein likhi hui halat se bhatak (**drift**) jaye, toh system ko usay **pakarna (detect)** aur **theek (correct)** karna chahiye.

* **Terraform isay aasan kaise banata hai:** Drift pakarne ke liye bas naya **plan** bana kar farq dekha jata hai, aur usay theek karne ke liye wahi plan **apply** kar diya jata hai.
* **Khauf aur amali tareeqa (Detect haan, Auto-correct na):** Chalte hue live systems mein **bina insaan ke review kiye khud-ba-khud tabdeeliyan karna** bohat se logon ke liye **khaufnak (frightening)** hota hai.
* Isi wajah se bohat si teams **drift detection** toh on kar deti hain (taake foran pata chal jaye), magar **automatic correction** band rakhti hain (taake insaan pehle dekh kar apply kare).
* Bohat se CD platforms yeh feature apne system ke andar hi de dete hain aur drift hone par **Slack** jaise chat platforms par seedha alert bhej dete hain.

## 8.6.5 IaC Frameworks

Writer dilchasp sach bolta hai: chahe us ki khwahish kuch bhi ho, **Terraform akela IaC tool nahi hai**. Kai mauqon par Terraform istemal karna aqalmandi nahi hoti:

* **Real-world misaal:** Agar aap ki company ke paas **Kubernetes** platform hai, toh wahan **Helm** istemal karna zyada samajhdari hai (ek aisa tool jo kai hawalay se Terraform jaisa hai, magar khaas Kubernetes ke liye banaya gaya hai).
* **Mustaqbil ki zaroorat:** Jo teams aaj Kubernetes jaise tools nahi chala rahi, woh bhi **future** mein shayad istemal karein — aur do mukhtalif deployment systems sambhalna developers ke liye **behad jhunjhlahat bhara (frustrating) tajarba** ban jata hai.

**Enterprise level ka bada khatra:**

* Hum jin bohat se CD platforms ka zikr kar rahe hain, woh **sirf Terraform aur OpenTofu** ko support karte hain.
* Jaise jaise companies barhti hain, yeh ek **sakht rukawat (severe limitation)** — aur enterprise level par **dealbreaker** (faisla todne wali wajah) — ban sakta hai.
* **Business aur Tech ka takrao:** Har naye IaC ya orchestration tool ke liye alag company ke sath **contract negotiate** karna parta hai; is jhanjhat ki wajah se company naye tools apnane se ghabrati hai, jis se industry ke sath barhne ki salahiyat ko nuqsaan pohnchta hai.

**Writer ka sunehri faisla-usool:**

> Agar aap do CD platforms ka muqabla kar rahe hon aur dono ek jaise hon, magar **ek platform Terraform ke ilawa bhi doosre tools ko support karta ho**, toh **usi ko chunein** — chahe aaj aap ko un doosre tools ki zaroorat na bhi ho!

## 8.6.6 Policy Enforcement

Pichle chapter (Chapter 7) mein hum ne **CI side** par policy enforcement dekhi thi, magar **delivery (CD) side** par bhi policy lagana mumkin hai — aur aksar zyada pasandeeda bhi hai.

**Module level (CI) ki sab se badi kamzori (Chapter 7 ki GPU misaal):**

* Module level par policy scanning thori **mehdood (limited)** hoti hai, kyunki woh un **variables** ka andaza nahi laga sakti jo user baad mein pass karega.
* **Real-world misaal:** Chapter 7 mein hum ne ek policy lagane ki koshish ki thi ke users khaas machine types istemal na kar sakein (maqsad tha **paise bachana** taake teams ghalti se mehnge **GPUs** launch na kar dein).
* **Masla:** Zyada tar modules machine type andar **hardcode** nahi karte, balkay usay **input variable** ke taur par bahar expose karte hain.
* Is ka nateeja yeh hai ke **Checkov** jaise tools sirf module ko scan karke ghalti nahi pakar sakte — kyunke asli `instance_type` toh module istemal karne walay users baad mein deployment par set karte hain!

**Deployment level par OPA ka raaj:**

* Is liye deployment level par policy lagana kahin zyada **mazboot (robust)** hota hai, aur qudrati taur par bohat se delivery systems koi na koi policy tool shamil rakhte hain.
* Dilchasp baat yeh hai ke zyada tar platforms ne **ek hi tool** chuna hai: **Open Policy Agent (OPA)**.
* **OPA aur Rego:** Pehle bhi hum ne parha ke yeh ek open-source framework hai jo policies likhne ke liye apni **Rego** language istemal karta hai.
* **Faida:** Choonke itne saare tools OPA istemal kar rahe hain, ek tool ke liye likhe gaye policy documents aasaani se doosre tool mein chal (translate ho) jate hain.
* **Nuqsaan:** Is ke liye aap ko **ek aur nayi language (Rego)** seekhni parti hai.

**HCP Terraform: Sentinel se OPA tak ka safar:**

* Kuch arsay tak **HCP Terraform** sab se alag khara tha — HashiCorp ne apna alag policy tool **Sentinel** banaya tha jis ki apni alag language thi.
* Magar **2023** mein HashiCorp ne HCP Terraform mein **OPA ki native support** ka elaan kar diya. Ab taqreeban poora ecosystem OPA par khara hai.
* **Writer ka mashwara:** Choonke OPA sirf Terraform hi nahi balkay jahan bhi policy engine chahiye ho wahan istemal hota hai, is liye teams ko **Sentinel ke bajaye OPA** seekhna aur apna standard banana chahiye.

## 8.6.7 Infrastructure Cost Estimates

IaC (Infrastructure as Code) ka ek bohat dilchasp faida yeh hai ke hum apne infrastructure ka **programmatically (software ke zariye)** tajziya kar sakte hain — aur companies ne is se **kharchay ka andaza (cost estimates)** khud-ba-khud lagane ka faida uthaya hai.

* **Is ka asar:** Developers ko apne changes ka **maali asar (financial effect)** aise automated aur **"nazar-andaaz na hone walay" (hard-to-ignore)** andaaz mein dikhana behtar maali istemal ki hausla-afzai karta hai — aur yaad dilata hai ke cloud ki duniya mein **har resource ke sath keemat (price tag) lagi hoti hai**.
* **Kaun deta hai:**
* **HCP Terraform** mein cost estimation khud service ke andar shamil hai.
* Baqi orchestrators yeh feature **Infracost** naam ki doosri service ke sath jur kar dete hain — jis ka matlab hai ke agar aap un vendors ke sath price estimation chahte hain, toh aap ko **Infracost ka alag account khareedna** parta hai.

**Cost estimation ki do badi hudood (Limitations):**

1. **Sirf chand cloud vendors ki support:** Yeh sab tools abhi intihai mehdood vendors ko hi support karte hain — **Google (GCP), Azure, aur AWS** hi taqreeban wahid systems hain jin ka andaza lag sakta hai. Agar aap in ke ilawa kuch istemal kar rahe hain toh yeh feature bilkul bekaar hai. Yahan tak ke jo teams in baray clouds par hain, woh bhi aksar doosre vendors (maslan kisi aur company ka **DNS** *(note: kitaab mein ghalti se `Domain Main System` chhapa hua hai, durust naam **Domain Name System** hai)* ya third-party **CDN**) istemal karti hain — is liye andaza aksar **adhoora (incomplete)** hota hai.
2. **Andaza sirf andaza hai (Consumption-based billing):** Yeh kabhi 100% durust nahi ho sakte, khaas taur par tab jab cloud mein kharcha **istemal (consumption)** ke hisaab se ho. Beshak Infracost consumption-based resources ka andaza lagane ki koshish karta hai, magar us ke paas sachai jaanne ka koi zariya nahi hota. **Real-world misaal:** Ek application mein naya feature add hone se **bandwidth** ka istemal bohat barh sakta hai — aur yeh woh cheez hai jis ka andaza koi automated tool pehle se nahi laga sakta!

**Aakhri raaye:** Agar aap in hudood ke sath chal sakte hain, toh cost estimation ek shandar tool hai jo teams ko system design par **cost-benefit analysis** (faida vs kharcha) sochne mein madad deta hai. Infracost jaise tools abhi kaafi naye hain, is liye waqt ke sath behtari (aur umeed hai mazeed vendors ki shمولiyat) ki tawaqqo rakhi ja sakti hai.

---

# 8.7 CD Platform Overview

Har platform har feature ko support nahi karta, is liye pehle yeh samajhna zaroori hai ke **aap ke liye kaun se features aham hain:**

* Kya aap ek **open-source** option chahte hain jise aap **khud host** karein?
* Ya phir **SaaS** (Software as a Service) jo seedha chalna shuru ho jaye bina apni server management ki tension ke?
* Kya aap ko **built-in cost estimates** aur **private registry** chahiye?

Writer wazeh karta hai ke **Table 8.3** mein diye gaye providers ko sirf features ki tick/cross list se nahi samjha ja sakta — har ek ka apna **focus** aur **kashish (appeal)** hai.

**Table 8.3 CD platform feature matrix**

| System | Open source | State backend | Registry | Terraform only | Policy enforcement | Cost estimates |
| --- | --- | --- | --- | --- | --- | --- |
| HCP Terraform | Nahi | Haan | Haan | Haan | Sentinel aur OPA | Haan |
| Spacelift | Nahi | Haan | Haan | Nahi | OPA | Infracost |
| Env0 | Nahi | Haan | Haan | Nahi | OPA | Infracost |
| Scalr | Nahi | Haan | Haan | Haan | OPA | Infracost |
| Digger | Haan | Nahi | Nahi | Haan | OPA | Nahi |
| Terrateam | Nahi | Nahi | Nahi | Haan | Checkov aur OPA | Infracost |
| Atlantis | Haan | Nahi | Nahi | Haan | Koi nahi | Nahi |
| Terrakube | Haan | Haan | Haan | Haan | OPA | Infracost |
| Harness | Nahi | Nahi | Nahi | Nahi | OPA | Infracost |
| Octopus Deploy | Nahi | Nahi | Nahi | Nahi | Koi nahi | Infracost |

*(2026 ke taaza haalat ka chhota sa factual note — Table 8.3 upar bilkul kitaab ke mutabiq as-it-is rakha gaya hai, magar kuch tools mein baad mein aane wali tabdeeliyan yeh hain:*

* **Terrateam:** Kitaab chhapne ke baad December 2024 mein Terrateam ka core **MPL-2.0** license ke tehat **open source** kar diya gaya hai aur ab yeh Terraform, OpenTofu, aur Terragrunt teenon ko support karta hai.
* **Scalr:** Scalr ab Terraform (1.5.7 tak) aur OpenTofu ke ilawa **Terragrunt** (`run-all` / `run --all`) ko bhi support karta hai.*)*

Aaiye Table 8.3 ke har column ka aasan matlab samajhte hain:

* **`Open source`:** Kya code aam logon ke liye khula hai aur aap khud free chala sakte hain? (Digger, Atlantis, aur Terrakube kitaab mein `Haan` hain).
* **`State backend`:** Kya yeh platform khud state file store, version aur lock karta hai? (HCP Terraform, Spacelift, Env0, Scalr, aur Terrakube mein `Haan` — yani yahi mukammal TACOS hain).
* **`Registry`:** Kya is ke andar private module registry built-in hai? (Bilkul wahi 5 TACOS platforms mein `Haan`).
* **`Terraform only`:** `Nahi` ka matlab yeh tool Terraform/OpenTofu ke ilawa bhi doosre IaC/deployment tools chalata hai (Spacelift, Env0, Harness, Octopus Deploy); `Haan` ka matlab sirf Terraform/OpenTofu par focused hai.
* **`Policy enforcement`:** Deployment rokne ya check karne ke liye kaun sa policy engine chalta hai (zyada tar `OPA`; HCP Terraform mein `Sentinel aur OPA`; Terrateam mein `Checkov aur OPA`; Atlantis aur Octopus Deploy mein `Koi nahi`).
* **`Cost estimates`:** `Haan` (sirf HCP Terraform ka apna built-in), `Infracost` (zyada tar platforms alag Infracost account ke sath), ya `Nahi` (Digger aur Atlantis).

## 8.7.1 HCP Terraform

> **NOTE:** **HCP Terraform** wahid service hai jo Terraform ke **closed-source** versions deti hai, aur yeh **OpenTofu ya Terragrunt ko support nahi karti**. Baqi tamam commercial vendors v1.6 aur us se aage ke liye **OpenTofu** par shift ho jate hain. *(2026 ke Scalr docs ke mutabiq bhi Terraform Cloud/HCP Terraform Terragrunt ko natively run nahi karta.)*

**Pehchan aur tareekh:**

* **HCP Terraform** (pehle isay **Terraform Cloud** kaha jata tha) sab se pehla asal TACOS tha.
* Baqi TACOS ki tarah yeh bhi **state management + module registries + infrastructure delivery** sab ek package mein deta hai.
* Isay aur is ke self-hosted version **Terraform Enterprise** ko HashiCorp (Terraform banane walon) ne khud banaya tha.
* Kai saalon tak yeh TACOS chahne wali teams ke liye **de facto standard** (sab se aam pasand) raha, kyunki yeh **GitHub** se bohat aasaani se jurta tha aur HashiCorp ke naam ki wajah se bohat mashhoor tha.

**Writer HCP Terraform ki sifarish kyun nahi karta? (2 baray maslay):**

1. **Sirf Terraform support:** Jaisa ke Section 8.6.5 mein behas hui, writer ke khayal mein teams ko aisa delivery tool chunna chahiye jo ek se zyada languages/tools ko support kare. Writer ki zabardast misaal: *"Main kabhi kisi aise CI tool ki sifarish nahi karunga jo sirf Java ko support kare, aur sirf Terraform support karne walay CD tool ki sifarish karna bhi bilkul waisi hi baat hai."*
2. **Ajeeb aur mehnaga Pricing Model (Per-Resource Hourly Billing):**
* Zyada tar competitors **projects ki tadaad**, **concurrency** (aik waqt mein chalne wale jobs), **compute minutes** (runner kitni der chala), ya **users** ke hisaab se charge karte hain.
* HashiCorp ne apna model badal kar aap ki **state file mein maujood resources ki tadaad par har ghante (hourly)** fee lagani shuru kar di!



**VPC ki Real-World Pricing Misaal (72 Resources = $7.25/month):**

* Tasawwur karein aap ek **Virtual Private Cloud (VPC)** banate hain jo best practices follow kare: alag public aur private subnets, 3 availability zones mein phela hua, aur saath ek NAT instance.
* Is mein taqreeban **72 resources** bante hain.
* In mein se zyada tar resources **bilkul muft** hote hain (maslan AWS routing table ke andar bane ek route ka koi paisa nahi leta).
* Lekin HCP Terraform **in mein se har ek resource** par har ghante fee charge karta hai!
* Kitaab ke hisaab ke mutabiq 72 resources wali is akeli VPC ka mahana bill **$7.25** ban jata hai — **har ek VPC** ke liye jo developers launch karein!
* **HCP Terraform Fee ka exact Formula (kitaab ke mutabiq):**

```text
Resources × Hourly Fee × Hours per Day × Days per Month = HCP Terraform Fee
```

Aaiye is formula ke har hissay ko aasan alfaaz mein samajhte hain:

* **`Resources`:** State file mein majood manage kiye jane walay resources ki kul tadaad (maslan VPC misaal mein `72`).
* **`Hourly Fee`:** Har ek resource par har ghante ki keemat.
* **`Hours per Day`:** Ek din ke ghante (yani `24`).
* **`Days per Month`:** Ek maheene ke din (aam taur par `30`).
* **`HCP Terraform Fee`:** Mahana kul bill.

*(2026 ka taaza pricing update: HashiCorp ke 2026 pricing page ke mutabiq **RUM — Resources Under Management** model ab teen paid tiers mein chalta hai: **Essentials** **$0.10/resource/month** (`$0.00013/hour`), **Standard** **$0.47/resource/month** (`$0.00064/hour`, jis mein drift detection aur unlimited Sentinel/OPA shamil hain), aur **Premium** **$0.99/resource/month** (`$0.00135/hour`). Free tier **500 resources** tak mehdood hai.)*

**Is pricing model par writer ke 3 sakht aitrazat:**

* **Ghalat aadat ko barhawa:** Yeh developers ko majboor karta hai ke woh resources ki tadaad kam karein — chahe zyada resources rakhne se application **zyada saaf** aur **zyada mehfooz (secure)** hi kyun na hoti ho.
* **Muft cheezon par bill:** Yeh un cheezon par bhi paisay jorta hai jin ka cloud provider khud koi charge nahi karta (jaise free routes ya security group rules).
* **Asli kharchay se koi talluq nahi:** HashiCorp ki asli lagat **runs** (CPU aur network jo runner khata hai) par hoti hai, magar woh runs ke bajaye basically ek **database entry** (state file ki line) ke paisay le raha hai!

**Khubiyan (Negatives ke bawajood):**

* **Built-in cost estimation:** Kai doosre tools ke bar-aks is mein cost estimation apni built-in shamil hai.
* **Terraform CLI ke sath gehra rabta:** Jab **`cloud` backend** configure ho, toh developers seedha apne **local CLI** se HCP Terraform par runs chala sakte hain. Yeh plan chalate waqt bohat kaam aata hai kyunke plan seedha HCP Terraform ke andar chalta hai aur wahan save kiye gaye **secrets** khud shamil ho jate hain.

## 8.7.2 Env0 And Spacelift

* **OpenTofu Sponsors:** **Env0** aur **Spacelift** dono **OpenTofu ke official sponsors** hain — kitaab ke mutabiq dono mein se **har ek OpenTofu project ko 5 full-time developers** faraham karta hai.
* **TACOS Plus More:** Yeh dono tools IaC ki duniya ke **leaders** hain. In mein shandar documentation, khoobsurat (polished) user interface, aur mukammal GitOps workflows milte hain.
* **Sab se bada imtiyaz (Multi-IaC Support):** Yeh sirf Terraform tak mehdood nahi! Dono platforms support karte hain:
* **Terragrunt**
* **Helm**
* **Ansible**
* **CloudFormation**
* **Pulumi**
* Yahan tak ke **custom systems** bhi!


* Aur dono products baqaidgi se apne features barha rahe hain.

**Behtareen kis ke liye aur kami kya hai:**

* **Behtareen:** Jo teams poora IaC tajarba chahti hain (private module registry + state management + multiple tools), un ke liye yeh sab se behtareen option hain.
* **Sab se badi kami:** Terraform ke naye licensing ki wajah se aap in dono platforms par **Terraform ke naye versions** (1.6+) ki support ki tawaqqo nahi rakh sakte.
* **Achi khabar:** Choonke dono OpenTofu ke sponsors hain, teams apna Terraform code aasaani se OpenTofu par la sakti hain aur woh bilkul waise hi kaam karega.

**In dono mein farq kya hai?**
Writer bilkul imandarana jawab deta hai: dono ki products **bohat milti-julti** hain, dono ki support mazboot hai, aur dono OpenTofu par mil kar kaam kar rahi hain. Chhotay-motay farq waqti taur par zaroor aate hain, magar zyada tar zabardast features jald hi dono platforms mein aa jate hain.

## 8.7.3 Scalr

* **OpenTofu Sponsor:** **Scalr** bhi OpenTofu ka official sponsor hai aur is project ko **3 full-time developers** deta hai. Spacelift aur Env0 ki tarah yeh bhi mukammal Terraform suite (TACOS) faraham karta hai.
* **Tareekh:** Scalr ka dilchasp pas-manzar hai — yeh company **2011** se IT teams ke liye tools bana rahi thi, aur phir rukh badal (pivot) kar apna Terraform platform launch kar diya.
* **Focus (Kitaab ke mutabiq):** Spacelift aur Env0 ke bar-aks Scalr ne khud ko poori tarah **Terraform ecosystem** (aur yaqeenan **OpenTofu**) par hi markooz rakha — yani Kubernetes-based deployment tools jaise alag frameworks support nahi kiye. *(2026 ka update: ab Scalr **Terraform 1.5.7 tak**, **OpenTofu**, aur **Terragrunt** teenon ko support karta hai, magar K8s/Helm jaisi cheezon ke bajaye Terraform/OpenTofu/Terragrunt ecosystem hi us ka focus hai.)*
* **Sab se badi khoobi (CLI-Driven Workflows):** Scalr Terraform ke **CLI-driven workflows** ko aise support karta hai jaise Spacelift aur Env0 nahi karte. Yeh bilkul **HCP Terraform jaisa** lagta hai aur us ki bohat si CLI integrations ko support karta hai.
* **Kis ke liye best hai:** Un teams ke liye zabardast intekhab jo HCP Terraform ke workflow ki aadi hain ya us ke ird-gird apni automation bana chuki hain, magar ab kisi doosre platform par **migrate** karna chahti hain.

## 8.7.4 Digger And Terrateam

**Digger** aur **Terrateam** Terraform chalane walay tools ki ek **nayi nasal (new generation)** ka hissa hain:

* **Sirf Deployment par focus:** Baqi TACOS ke bar-aks yeh tools mukammal taur par **deployment** pehlu par focus karte hain — in mein **private registries** ya **state backends** nahi hote *(kitaab mein note hai ke Terrateam ke roadmap mein state backend shamil tha)*.
* **GitHub ke sath intihai gehra rabta ("GitOps Plus"):** Yeh GitOps ko ek naye darjay par le jate hain aur **GitHub Issues aur Pull Requests ko hi apna User Interface** bana lete hain!
* Developers seedha Pull Request ke **comments mein Terraform commands** likh kar reply kar sakte hain, aur yeh systems unhein chala dete hain.
* **Security fikar na karein:** Dono mein mazboot **RBAC** hota hai taake sirf muqarrar shuda aur ijazat-yafta logon ke comments hi commands trigger kar sakein.


* **Kya yeh sab ke liye hai?** Yeh baqi orchestrators se bilkul mukhtalif andaz hai — aur kaafi maqbool bhi ho raha hai. Writer mashwara deta hai ke apni team se zaroor baat karein ke kya unhein GitHub ke andar reh kar kaam karne ka yeh tareeqa pasand hai, ya woh koi traditional alag delivery web app chahte hain — yahan **personal preference** ka bohat amal-dakhal hai.

*(2026 ka update: Terrateam ab **MPL-2.0 open source** ho chuka hai aur Terraform/OpenTofu/Terragrunt sab support karta hai, jabke Digger aap ke maujooda CI ke andar chalne walay open-source TACOS model ke taur par mashhoor hai.)*

## 8.7.5 Harness And Octopus Deploy

* **OpenTofu Sponsor:** **Harness** OpenTofu ka official sponsor hai aur **5 full-time developers** faraham karta hai.
* **Asal pehchan (General CD Platforms):** **Harness** aur **Octopus Deploy** dono khud ko **CD platforms** kehte hain — yeh sirf IaC par markooz nahi hain, balkay aise **extensible** (barhaye ja sakne walay) systems hain bilkul jaise GitHub Actions apni CI functionality ko action marketplace ke zariye barhata hai.
* **Dono mein farq:**
* **Octopus Deploy:** Poori tarah sirf **deployment space** par focus karta hai.
* **Harness:** Deployment ke ilawa doosre developer platform products bhi deta hai, jaise **feature flags**, **internal development platforms (IDPs)**, aur yahan tak ke apna **SCM**.


* **Sab se bada faida (IaC se bohat aage):** Yeh aam IaC tools ke dayere se kahin aage ja sakte hain — sirf **Helm charts ya Kubernetes** hi nahi, balkay:
* **Alag containers** release karna
* **Asli physical hardware nodes** par software push karna
* **Advanced observability systems** ke sath integrate hona
* Is liye yeh un mahol ke liye ideal hain jahan **purane (legacy) aur naye (modern)** dono deployment tareeqon ka milan ho.


* **Khamiyan (Kya ghaib hai?):** Choonke yeh khaas Terraform ke liye design nahi hue thay, in mein **private module registry** nahi hai (apni alag lani parti hai) aur **state management system** bhi nahi hai.
* **Market focus:** Yeh zyada tar **enterprise market** ko target karte hain, jahan bohat imkaan hota hai ke teams state/registry jaise maslon ke liye pehle hi **Artifactory** jaisa tool istemal kar rahi hon.

## 8.7.6 Atlantis And Terrakube

**Atlantis** aur **Terrakube** dono **open-source systems** hain jinhein developers **khud host (self-host)** karte hain. Dono aap ke SCM se jurte hain aur poora GitOps flow support karte hain.

* **Dono mein sab se bada farq:**
* **Atlantis:** Bilkul Digger aur Terrateam ki tarah **GitOps Plus** model follow karta hai (PR comments ke zariye kaam — aur jaisa ke Table 8.3 mein dekha, koi built-in state backend/registry/OPA/cost estimate nahi). *(2026 mein bhi yeh chhoti-darmiyani teams ke liye PR-based automation ka classic free self-hosted option hai.)*
* **Terrakube:** Zyada **traditional TACOS** jaisa system hai — mukammal **module registry aur state backend** ke sath.


* **Kaun sa chunein?** Agar aap open-source option lena chahte hain:
* Mukammal TACOS features chahiye hon → **Terrakube**
* SCM (PR/comments) ke sath intihai gehra integration chahiye ho → **Atlantis**



**Self-hosting ka Trade-off (Faida vs Khatra):**

* **Faiday:**
1. **Paise ki bachat:** Commercial platforms ki fees se bach jate hain — chhoti companies aur startups ke liye yeh bohat aham baat hai.
2. **Naye Terraform versions ki qanooni ijazat:** Jab HashiCorp ne apna license badla, toh us ne **commercial hosted services** ko roka magar **self-hosting ki ijazat** barqarar rakhi! Is liye yeh self-hosted tools qanooni taur par **Terraform aur OpenTofu dono** chala sakte hain.
3. **Compliance aur Private Networks:** Apna system khud chalane se kuch compliance qawaneen aasan ho jate hain aur alag-thalag (isolated) private networks tak jorna aasan rehta hai.


* **Khatra (Risk — Single Point of Failure):**
* Self-hosted tool khud aap ki team ki zimmedari ban jata hai aur failure ka ek **naya nuqta (point of failure)** add ho jata hai.
* **Sab se bura khwab (Worst-case scenario):** Kisi **outage** ke dauran agar aap ka deployment system bhi us ke sath baith jaye, toh us outage ko theek karne ki aap ki salahiyat hi band ho jati hai!
* **Bachav ka zaroori usool (Isolation):** Apne self-hosted deployment tool ko baqi systems par munhasir (dependent) na banayein — usay **apne alag cloud account**, **apne alag network**, aur agar mumkin ho toh baqi infrastructure se **bilkul alag region** mein host karein!



**Aakhri faisla aur aglay chapter ki jhalak:**
Aakhirkaar yeh bhi ek **business decision** hai jis mein faiday aur nuqsaan taulne parte hain; agar aap self-hosted rasta chunte hain toh **Atlantis aur Terrakube** shuruat karne ki sab se behtareen jagah hain. Chahe aap koi bhi platform chunein, **CI aur CD ke milan** se aap zyada **tez** aur **mehfooz** tareeqay se development kar sakenge. Agle chapter (Chapter 9) mein hum isi safar ko **Terraform modules ki automated testing** ke sath aage barhayenge.

---

## Summary

Kitaab ke chapter ke aakhir mein diye gaye chhey (6) markazi nuqtaat:

* **Module delivery** doosri software libraries ko publish karne jaisi hi hoti hai (versioning aur registry ke zariye).
* **Semantic versioning** (`vMajor.Minor.Patch`) developers ke liye shared modules istemal karna aasan banati hai kyunki yeh **khatarnak (breaking) upgrades** ko foran wazeh kar deti hai.
* **Infrastructure deliver karna** modules deliver karne se bohat mukhtalif (aur zyada khatarnak/pecheeda) hota hai.
* **GitOps aur CD** jaise tareeqay infrastructure ki tabdeeliyon ko deploy karna kahin zyada **mehfooz** bana dete hain.
* **CD platforms** is poore CD nizam ko mumkin banane ke liye ek nihayat aham tool sabit ho sakte hain.
* **Mukhtalif teams ki mukhtalif zarooratein** hoti hain, aur har team ko apni zarooraton ke mutabiq sahi CD platform ka intekhab karna parta hai.
