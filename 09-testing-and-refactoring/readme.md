# 9. Testing And Refactoring

Is chapter mein **Robert Hafner** ne bataya hai ke jab hum apna infrastructure code ke zariye (**Infrastructure as Code - IaC**) banate hain, toh us code ko automatically test kaise kiya jata hai aur bina cheezon ko tode usay behtar (refactor) kaise kiya jata hai.

### Is Chapter Mein Kya Cover Hoga?

Shuru mein writer ne ek list di hai ke is poore chapter mein hum kya kya seekhne wale hain:

* **The hows and whys of testing:** Testing kyun zaroori hai aur usay karne ka asal tareeqa kya hai.
* **Challenges of testing infrastructure as code:** Aam software testing ke muqable mein real cloud infrastructure ko test karne mein kaun si mushkilaat aati hain.
* **Terratest:** Gruntwork ka banaya hua mashhoor Go-based testing tool.
* **The Terraform testing framework:** Terraform ka apna naya native testing framework jo seedha HCL mein likha jata hai.
* **Copilot:** GitHub ka AI coding assistant aur testing mein iska kirdar.
* **Module refactoring:** Code ko andar se saaf, mazboot aur naye tareeqe ke mutabiq dobara organize karna.
* **Managing and breaking backward compatibility:** Agar aap module mein koi aisi tabdeeli karein jo purane users ka code tod sakti hai, toh usay samajhdari se kaise sambhala jaye.

### Automated Testing Ke Faide Aur Psychological Safety

Writer kehte hain ke **IaC (Infrastructure as Code)** ka sab se bada aur taqatwar faida yeh hai ke aap apne infrastructure ke liye **automated tests** (khud-ba-khud chalne wale checks) chala sakte hain. Haan, shuru mein tests likhne ke liye thodi mehnat aur waqt lagta hai (upfront effort), bilkul aise jaise ghar banane se pehle mazboot buniyaad rakhni padti hai, lekin iska phal poore project ki zindagi bhar milta rehta hai.

Writer batate hain ke automated testing se turant **teen bade faide** milte hain:

* **Behtar quality aur regression se bachao:** Jin modules ke automated tests hote hain, unki quality aam taur par zyada achi hoti hai kyunki ghaltiyan (bugs/errors) foran pakdi jati hain. Jab bhi koi naya bug milta hai, team us bug ka ek naya test apne test suite mein daal deti hai. Is se **regression** ka khatra bohot kam ho jata hai. *Regression* ka aasan matlab yeh hai ke: koi aisi purani ghalti jo aap ne pehle theek kar di thi, woh ghalti se dobara code mein wapas aa jaye, ya koi aisa feature jo pehle sahi chal raha tha, naye change ki wajah se achanak band ho jaye. Test suite pehra de kar isay rokta hai.
* **Pull request (PR) review karne mein asani:** Jab koi developer naya code change karke Pull Request bhejta hai, toh agar automated tests na hon, toh review karne wale dusre developer ko woh code apne computer par download (pull) karna padega, khud run karna padega, aur phir nateeja (response) check karna padega. Itni mehnat dekh kar aksar developers ya toh PRs ko ignore kar dete hain ya bina test kiye hi approve kar dete hain. Automated tests yeh saara kaam khud kar ke time aur mehnat bacha dete hain.
* **Backward compatibility bachaye rakhna:** *Backward compatibility* ka matlab hai ke aap ka naya updated code purane users ya purane setups ke saath bhi sahi chale aur kuch tode nahi. Jin projects ke paas test suite hota hai, unmein agar koi developer ghalti se aisa change kar de jo purane tareeqe ko tod raha ho (breaking change), toh tests foran fail ho kar laal batti jala dete hain. Is se developer ko waqt rehte pata chal jata hai ke uski tabdeeli se compatibility toot rahi hai—phir woh ya toh us change ko ache se manage karta hai ya usay dobara design karta hai taake purana kaam chalta rahe.

Yeh saari cheezein mil kar aap ke infrastructure ko zyada **resilient** (mazboot aur jhatke bardasht karne wala) banati hain aur developers ka qeemti waqt bachati hain.

Lekin writer yahan ek **chautha (4th) aur sab se aham raaz** batate hain: ek acha test suite team ki **psychological safety** (zehni sukoon aur bharosa) ko badhata hai. Aap soch rahe honge ke ek technical kitab mein zehni sukoon ki baat kyun ho rahi hai? Writer bilkul sidhi aur sachi baat karte hain ke aakhirkar har company aur team ka maqsad mil kar productive kaam karna hota hai, aur bohot saari studies ne yeh sabit kiya hai ke team ki productivity badhane ka sab se behtareen tareeqa yeh hai ke team mehfooz aur be-khauf mehsoos kare.

Zara socho:

* Incidents, outages (system band hona), security breaches, aur bugs—yeh sab bohot zyada tension aur stress dete hain.
* Koi change production (asli users wale server) mein dalna aur phir usay toot-te hue dekhna team ka hosla tod deta hai (demoralizing).
* Jab asli log system istemal kar rahe hon aur us waqt aap ko bhaag-daud kar ke ghaltiyan dhoondni (debug karni) padein, toh woh intehai pareshan-kun aur gussa dilane wala mahol hota hai.

Isi liye jab tests aap ke system ko mazboot banate hain, toh team ko ek acha aur sukoon bhara mahol milta hai. Beshak psychological safety sirf tests se nahi aati (is mein team culture wagaira bhi shamil hota hai), lekin automated testing is mein bohot bada hissa daalti hai. Team ko yeh bharosa milta hai ke *"hum naya code ya bada change confidence ke saath daal sakte hain"* aur kamzor (fragile) codebase wali roz ki tension aur ghabrahat khatam ho jati hai.

Iske ilawa, ek sahi test suite **bade changes aur refactoring** ko bohot aasan bana deta hai. Socho jaise circus mein hawa mein kartab dikhane wale ke neeche ek mazboot jaal (safety net) laga hota hai—waise hi tests aap ke liye safety net ban jate hain. Chahe chhota refactor ho ya bada, aap bina dare code ko sudhar sakte hain. Isi se aap ke modules waqt ke saath, team ki tarah, aur tech industry ke saath pakke (mature) aur behtar (evolve) hote rehte hain.

Aakhir mein writer do khaas khushkhabriyan dete hain:

* Terraform ke paas **do alag-alag aur bohot taqatwar testing frameworks** hain (jinhein hum is chapter mein padhenge).
* Kyunki Terraform kisi ek cloud company (jaise sirf AWS ya sirf Azure) ke saath bandha hua (decoupled) nahi hai, is liye isay kisi bhi third-party **continuous integration (CI)** system (jaise GitHub Actions wagaira) ke saath jodna aam taur par kaafi aasan hota hai.

---

# 9.1 The Theory Of IaC Testing

Infrastructure as Code (IaC) ki testing bohot had tak aam software testing jaisi hi hoti hai. Jo usool hum normal software (jaise Python, Java, ya Node.js) test karne mein seekhte hain, woh yahan bhi lagte hain. Lekin kyunki IaC software development ki ek khaas qism hai jo **asli infrastructure** (real servers, networks, databases) ke saath kaam karti hai, is mein apni alag pechidgiyan (complexities) aur challenges aa jate hain. Is liye practical testing shuru karne se pehle writer humein iski buniyadi theory samjha rahe hain taake hum behtar test suites bana sakein.

## 9.1.1 What To Test (And What Not To Test)

Hum ne yeh toh samajh liya ke testing kyun zaroori hai, ab bada sawal yeh hai ke **kya test karna chahiye (aur kya nahi)**? Dil toh chahta hai ke jawab ho "sab kuch test kar lo!", lekin haqeeqat yeh hai ke developers ke paas waqt limited hota hai. Is liye smart faisla kar ke **priority** tay karni padti hai ke asli aham cheez kya hai.

IaC ke maamle mein aap ko sirf **apne khaas systems, apni configurations, aur woh aapas mein kaise interact karte hain**, us par dhyan dena chahiye.

Iska matlab samjho: Terraform mein jo **providers** (jaise AWS provider, Azure provider) aap istemal karte hain, aap aam taur par maan kar chal sakte hain ke woh provider companies ne pehle se ache se test kiye hue hain aur sahi kaam karte hain. Aap ka kaam **apna code test karna** hai, na ke AWS provider ko test karna. Agar aap ne ek variable utha kar seedha ek resource ko diya, woh resource banaya, aur phir test mein bas yeh check kiya ke *"kya jo naam maine diya tha wahi naam resource mein save hua?"*—toh aisa test kisi kaam ka nahi hai, woh bas waqt ka zaya hai.

Iske bajaye aap ko apna **asli logic (dimagh wala kaam)** test karna chahiye:

* **Data transformations:** Agar aap kisi data ko badal rahe hain ya joda-todi kar rahe hain (transform kar rahe hain), toh test karein ke woh transformation bilkul waisi hi hui hai jaisi aap chahte the.
* **String generation:** Jab aap data sources aur dusre attributes ko mila kar koi nayi string (jaise domain name, URL, ya tag) bana rahe hain, toh pakka karein ke bani hui string bilkul sahi match karti hai.
* **Regular expressions (Regex):** Jahan bhi regex pattern (text matching/validation rule) istemal ho, usay alag-alag kai patterns (sahi aur ghalt dono tarah ke inputs) ke saath test karein.
* **Dynamic blocks:** Dynamic blocks ko alag-alag halaat mein check karein ke jab zero (0) blocks banne hon, jab ek (1) block banana ho, ya jab bohot saare (many) blocks banne hon—har halat mein code sahi chale.
* **System functionality:** Yeh check karein ke jo system aap ne banaya hai woh waqai kaam bhi kar raha hai ya nahi—maslan, kya HTTP endpoint (website ka address) khul raha hai? Kya jo password/credentials generate kiye hain woh login kar pa rahe hain? Ya koi aur khaas kaam jo us system ka maqsad hai.

Writer wazeh karte hain ke yeh list aakhri nahi hai (comprehensive nahi hai), bas ek ishara (idea) dene ke liye hai ke aap ke test suite mein kis qism ki cheezein honi chahiye.

Is baat ko samjhane ke liye writer ek aasan **DNS (Domain Name System) record** wali misal lete hain. Pehli misal mein sirf ek seedha resource hai jo input variable lekar record bana raha hai—bina kisi logic ke.

#### Listing 9.1 Simple DNS Record

Is code ko test karne ke liye aap ek naya folder (maslan `dns-simple/`) bana kar uske andar `main.tf` ke naam se yeh file save kar sakte hain:

```hcl
variable "zone_id" {
  type = string
}

variable "records" {
  type = list(string)
}

variable "name" {
  type = string
}

resource "aws_route53_record" "main" { #A
  zone_id = var.zone_id
  name    = var.name #B
  records = var.records #C
  type    = "A"
  ttl     = "300"
}

#A This resource creates a record but doesn't have any logic.
#B The name is passed in directly.
#C Records are passed in without change.
```

**Chalanay ka tareeqa:** Kyunki yeh `aws_route53_record` resource hai (AWS ka real DNS record), isay run karne se pehle us folder mein apna AWS provider configure aur authentic credentials set hona zaroori hai, aur ek asli Route 53 Hosted Zone ID dena hoga. Us folder ke andar yeh commands chala kar test kiya jata hai:

```bash
terraform init
terraform plan
terraform apply
terraform destroy
```

Is code ke har hisse ka matlab samjhein:

* `variable "zone_id" { type = string }`: Yeh user se DNS zone ki ID (text ki shakal mein) input maangta hai ke record kis domain zone mein banana hai.
* `variable "records" { type = list(string) }`: Yeh IP addresses ya record values ki ek list (kai string values) input maangta hai.
* `variable "name" { type = string }`: Yeh record ka naam (jaise `www` ya `app`) text ki shakal mein input maangta hai.
* `resource "aws_route53_record" "main" { #A`: Yeh AWS Route 53 ke andar ek DNS record banata hai jiska internal Terraform naam `main` hai. Writer ke comment `#A` ke mutabiq, is resource mein koi apna logic ya dimagh istemal nahi ho raha.
* `zone_id = var.zone_id`: Input mein aayi hui `zone_id` bina kisi badlao ke seedhi resource ko de di gayi.
* `name    = var.name #B`: Comment `#B` batata hai ke `name` bhi bilkul seedha (directly) pass kar diya gaya hai.
* `records = var.records #C`: Comment `#C` batata hai ke `records` wali list ko bhi bina chhede seedha aage bhej diya gaya hai.
* `type    = "A"`: DNS record ki qism `"A"` rakhi gayi hai (jo kisi domain naam ko IPv4 address se jodti hai).
* `ttl     = "300"`: Time To Live 300 seconds (5 minute) rakha gaya hai, yani internet par yeh DNS maloomat 5 minute tak cache rahegi.
* Closing `}` aur `#A`, `#B`, `#C` ki tashreeh: Yeh writer ke diye hue explanation notes hain jo batate hain ke teeno variables seedhe bina logic ke resource ko de diye gaye hain.

Writer is misal ka nateeja yeh nikalte hain ke is code mein is baat ke ilawa ke resource ban gaya (jo asal mein aap ke code se zyada aap ki di hui variable values ko test kar raha hai), test karne ke liye kuch khaas hai hi nahi. Agar aap yeh check karein ke jo values aap ne daali wahi wapas mili, toh yeh AWS provider ki pehle se ki hui testing par koi naya faida (value) nahi dalta.

Ab doosri taraf dekhein: agar wahi system seedha naam lene ke bajaye **khud ek domain naam calculate (banaye)**, yani code mein **logic** aa jaye, toh phir testing ki ahmiyat bohot badh jati hai!

#### Listing 9.2 DNS Record With Dynamic Name

Is code ko aap ek alag naye folder (maslan `dns-dynamic/`) mein `main.tf` ke naam se bana sakte hain:

```hcl
variable "zone_id" {
  type = string
}

variable "records" {
  type = list(string)
}

variable "name" {
  type = string
}

variable "domain" {
  type = string
}

data "aws_region" "current" {} #A

resource "aws_route53_record" "main" {
  zone_id = var.zone_id
  name    = "${var.name}.${data.aws_region.current.name}.${var.domain}" #B
  records = var.records
  type    = "A"
  ttl     = "300"
}

#A We're looking up the region to use in the name.
#B Unlike our previous example we're dynamically generating the name.
```

**Chalanay ka tareeqa:** Is folder mein bhi AWS provider configuration aur valid credentials ke saath aap yeh commands chalate hain (aur aakhir mein paise bachane ya extra record hatane ke liye `terraform destroy` zaroor chalate hain):

```bash
terraform init
terraform plan
terraform apply
terraform destroy
```

Is doosre code ke har hisse ka kaam ghaur se samjhein:

* `variable "zone_id"`, `variable "records"`, `variable "name"`: Yeh teeno bilkul Listing 9.1 ki tarah hi strings aur list of strings input lete hain.
* `variable "domain" { type = string }`: Yahan ek naya variable shamil kiya gaya hai jo base domain naam (jaise `example.com`) text ki shakal mein lega.
* `data "aws_region" "current" {} #A`: Yeh ek read-only data source hai jo AWS se pooch kar laata hai ke is waqt aap ka provider kis AWS region (jaise `us-east-1`) mein chal raha hai. Comment `#A` batata hai ke hum is region ko dhoondh kar DNS naam ke andar istemal karne ja rahe hain.
* `resource "aws_route53_record" "main" {`: Pehle ki tarah Route 53 DNS record bana raha hai.
* `zone_id = var.zone_id`: Input `zone_id` de raha hai.
* `name    = "${var.name}.${data.aws_region.current.name}.${var.domain}" #B`: Yeh hai asli logic! Pichli misal ke baraks (comment `#B`), yahan hum string interpolation ke zariye **teen alag cheezon ko jod kar** dynamically ek naya naam bana rahe hain—`var.name`, phir dot, phir AWS se mila hua mojooda region ka naam (`data.aws_region.current.name`), phir dot, aur aakhir mein `var.domain` (maslan agar `name` hai `api`, region hai `us-east-1`, aur `domain` hai `example.com`, toh naam banega `api.us-east-1.example.com`).
* `records = var.records`, `type = "A"`, `ttl = "300"`: Yeh IP records list, A-record type, aur 5 minute TTL set kar rahe hain.

Ab dekho farq: is code mein hum sirf yeh nahi check karenge ke resource ban gaya, balkay yeh bhi check karenge ke **hamara logic sahi chala ya nahi**. Jab bhi aap variables ya resource attributes ke data ko transform karte hain, toh aap ne confirm karna hai ke transformation bilkul waisi hui jaisi aap ko umeed thi—yani module ke andar jo string jud kar bani aur `aws_route53_record` ko mili, woh bilkul sahi format mein hai.

Iske sath writer ek aur zaroori cheez yaad dilate hain: **asli system function check karna**. Do real-world misalein dekhein:

* **Web service ki misal:** Farz karo aap ka banaya hua DNS record kisi bade system ka hissa hai aur ek web service (website ya API) ki taraf ishara kar raha hai. Is soorat mein sirf DNS record ka naam sahi hona kaafi nahi; aap ko yeh bhi test karna chahiye ke kya us web address par ja kar web service waqai khul (reachable) rahi hai ya nahi.
* **Database aur Secret Manager ki misal:** Farz karo aap ek database ka module bana rahe hain jo database ke password/credentials ko kisi secret manager mein save karta hai. Toh testing mein yeh check karna bhi zaroori hai ke kya woh save kiye gaye credentials waqai database se connect/login karne mein kaam kar rahe hain ya nahi.

## 9.1.2 How IaC Testing Differs From Software Testing

Writer dil ki baat kehte hain ke kaash IaC ko test karna ek simple Python library ko test karne jitna aasan hota—lekin afsos, Terraform jaise tools ke saath kuch bohot bade farq samne aate hain. In sab farqon ke peeche ek hi buniyadi baat hai: **IaC asli infrastructure launch karta hai**. Sunne mein yeh baat bohot aam (obvious) lagti hai, lekin iske asraat bohot gehre hain:

* **Pehla aur sab se bada farq — Time (Waqt):** Beshak kuch infrastructure jhatpat ban jata hai (jaise DNS record lagbhag foran ban jata hai), lekin bohot saare components ko banne mein kaafi waqt lagta hai. Ek virtual machine (VM) launch hone mein aasani se 2–3 minute lag jate hain, jabke ek mukammal (full-fledged) database banne mein **30 minute se bhi zyada** lag sakte hain! Writer seedhe lafzon mein kehte hain: *"sach bataoon toh yeh waqai bohot bura (sucks) lagta hai."* Aam software development mein aap code badalte hain, test chalate hain, error padhte hain, aur phir se change kar dete hain—yeh poora chakar 1 ya 2 minute mein khatam ho jata hai. Lekin Terraform mein aap ko asli infrastructure banana (launch) aur phir mitana (destroy) padta hai, jiski wajah se aap ka **cycle time** (har test ka dauraniya) bohot lamba ho jata hai.
* **Doosra bada farq — Money (Paisa):** Ek aam software project ka unit test chalate waqt aam taur par paise ke baare mein sochna hi nahi padta. Local computer par free chalta hai, aur agar CI platform par kuch minute ke paise lagte bhi hain, toh woh itni chhoti raqam hoti hai ke koi tawajjoh nahi deta. Magar real infrastructure launch karna shaz-o-nadir (rarely) hi free hota hai! Virtual machines aur databases jitni der chalte rehte hain, unka bill banta rehta hai. Isi wajah se yeh **intehai zaroori** hai ke test khatam hote hi jitne bhi resources banaye gaye the, unhein foran **destroy** (delete) kar diya jaye. Agar yeh kaam sahi tareeqe se kiya jaye, toh test ka kharcha itna kam ho jata hai ke aap ke mahana cloud bill mein woh sirf ek chhota sa "rounding error" (mamooli si raqam) lagta hai—magar iske liye zaroori hifazati intizamaat (safeguards) lagana laazmi hain. Writer batate hain ke aage is chapter mein woh time aur paise dono maslon ke hal (remedies) batayenge.

> **NOTE:** Beshak testing karne mein waqt aur paisa dono lagte hain, lekin humein **test na karne ki keemat (costs of not testing)** ke baare mein bhi sochna chahiye. Testing aap ko ek bohot aham safety net deti hai aur system band hone (outage) ka khatra kam karti hai—aur jab outage hota hai, toh uska apna bohot bada maali (financial) nuqsan hota hai.

## 9.1.3 Terraform Testing Frameworks

2023 tak Terraform ke khilaf automated tests chalane ke liye sirf ek hi raasta tha, aur woh tha **Terratest**. Terratest ko **Gruntwork** company ne banaya hai—yeh wahi log hain jinhone **Terragrunt** bhi banaya hai. Terratest **Go language** ke testing package ke upar bana hua hai. Yeh ek bohot purana, mazboot (mature) software hai aur ismein aap ka code verify karne ke liye dher saare helper functions pehle se bane hue milte hain.

Lekin Terratest ka sab se bada nuqsan (drawback) yeh hai ke developers ko apne tests **Go zaban** mein likhne padte hain. Halaanke Go kaafi mashhoor language hai, lekin har kisi ko nahi aati. Jo teams pehli baar Terraform seekh rahi hain, unke liye ek hi waqt mein doosri programming language seekhna kaafi darawana aur mushkil (daunting) ho sakta hai. Isi wajah se aksar dekhne ko milta hai ke log Terratest se ya toh sirf bohot mamooli tests likhte hain, ya phir tests likhte hi nahi hain.

Hal hi mein, **HashiCorp** aur **OpenTofu** projects ne mil kar ek **native Terraform testing framework** release kiya hai. Is se developers apne tests apni jani-pehchani **HCL (HashiCorp Configuration Language)** mein hi likh sakte hain—matlab kisi nayi zaban ko seekhne ki jhanjhat hi khatam! Bohot saari teams ke liye is se apne modules aur infrastructure ka test suite banana kaafi aasan ho jayega. Writer is muqable ko **Table 9.1** mein dikhate hain:

#### Table 9.1 Terratest And Terraform Testing Framework Comparison

| Khasiyat | Terratest | Terraform testing framework |
| --- | --- | --- |
| Zuban (Language) | Go | HCL |
| Release ka saal | 2018 | 2023 |
| Native | Nahi | Haan |
| Flexible versions | Haan | Nahi |
| Copilot support | Nahi | Haan |
| Community contributions | Haan | Nahi |
| Third-party libraries | Haan | Nahi |

Is table ki har ek line ko aasan alfaz mein samjhein:

* **Zuban (Language):** Terratest mein tests **Go** mein likhne padte hain, jabke Terraform testing framework mein seedhe **HCL** mein (wahi zaban jis mein aap Terraform code likhte hain).
* **Release ka saal:** Terratest **2018** mein aaya tha (purana aur aazmaya hua), jabke Terraform testing framework **2023** mein launch hua (kaafi naya).
* **Native:** Terratest Terraform ka apna androoni hissa nahi hai (**Nahi**, ek alag program hai), jabke Terraform testing framework seedha Terraform CLI ke andar hi maujood hai (**Haan**).
* **Flexible versions:** Terratest purane aur naye kai Terraform versions ko test kar sakta hai (**Haan**), jabke native framework sirf unhi naye versions par chalta hai jinmein yeh feature maujood hai (**Nahi**).
* **Copilot support:** Table ke mutabiq GitHub Copilot ki madad is waqt native framework ke liye behtar tayar dikhayi gayi hai (**Haan** vs Terratest **Nahi**).
* **Community contributions:** Terratest mein bahar ke log aur community khoob madad aur naye tools shamil karte hain (**Haan**), jabke native framework mein abhi aisa nahi hai (**Nahi**).
* **Third-party libraries:** Go ka bohot bada ecosystem hone ki wajah se Terratest mein third-party libraries (dusron ke banaye hue tayar tools) aasani se mil jati hain (**Haan**), jabke HCL native framework mein nahi (**Nahi**).

> **NOTE:** **Copilot**, jo **GitHub** ka ek product hai, ek large-language-model (LLM) par mabni AI tool hai jo developers ko code examples aur doosri advanced madad faraham karta hai. Kai maanon mein isay ab tak ka **"sab se advanced autocomplete"** kaha ja sakta hai.

Ab kuch ahem gehri baatein jo writer ne batayi hain:

* **License change ke baad pehla bada farq:** Terraform Testing Suite pehli baar **Terraform aur OpenTofu ke version v1.6** mein release hua tha, aur uske baad har release mein is mein naye features dale gaye hain. Is wajah se yeh **license change** (Terraform ke MPL se BSL par jane aur OpenTofu alag hone) ke baad likha gaya pehla bada feature hai—aur isi liye yeh un chand jagahon mein se ek hai jahan **Terraform aur OpenTofu ke andar kaam karne ke tareeqe (implementation) mein sab se bade farq** ho sakte hain. Abhi tak aam developers ke liye yeh bada masla nahi bana kyunki yeh androoni details chhupi rehti hain, lekin iska matlab yeh zaroor hai ke dono ke darmiyan chhote-chhote (subtle) farq ho sakte hain.
* **Purane Terraform versions ka masla:** Kyunki native Terraform testing framework bohot naya hai, is se aap Terraform ke purane versions test nahi kar sakte. Aasan alfaz mein: agar aap ka banaya hua module aisi teams istemal kar rahi hain jo purane Terraform versions chala rahi hain, toh aap native testing framework se un purane versions par testing nahi kar payenge. Yahan woh tool faida uthata hai jo Terraform ke saath bahar se baat karta hai aur ek bilkul alag program hai. *(Ek chhoti si wazahat: is jumle mein writer ne ghalti se **Terragrunt** likh diya hai, jabke baat testing framework ke muqable mein **Terratest** ki ho rahi hai—kyunki Gruntwork company hi yeh dono tools banati hai.)*
* **Writer ka mashwara (Recommendation):** In kamzoriyon ke bawajood, Terraform testing framework lagatar behtar hota jayega aur bohot had tak yehi Terraform testing ka mustaqbil (future) hai. Jo teams abhi apna testing ka safar shuru kar rahi hain, writer unhein **native Terraform testing framework** ko Terratest par tarjeeh dene ka mashwara dete hain. Wajah aasan hai: jo log Terraform par kaam kar rahe hain un se umeed hoti hai ke unhein Terraform aata hai—is liye agar infrastructure aur testing dono ek hi zaban mein hon, toh naye logon ko project mein shamil karna aur seekhna bohot aasan ho jata hai (barrier to entry kam ho jata hai).
* **Terratest kyun abhi bhi aham hai:** Iska matlab yeh bilkul nahi ke Terratest jaldi khatam ho jayega. Jo teams pehle se Terratest use kar rahi hain, ya jinhein bohot se alag-alag Terraform versions ko support karna hai, unke liye Terratest par tike rehna hi samajhdari hai. Terratest ko **"first to market"** (sab se pehle market mein aane) ka bohot bada faida hasil hai—writer ke alfaaz mein yeh Terraform testing framework se saat (7) saal pehle se maujood tha *(note: upar Table 9.1 mein release saal 2018 aur 2023 likha hai jiske beech 5 saal ka farq hai, toh text mein yeh writer ka taqreebi/hisaabi farq ho sakta hai)*. Ab tak Terraform ke liye likhe gaye zyadatar tests Terratest mein hi likhe gaye hain. Is liye agar aap khud kabhi Terratest use na bhi karein, phir bhi is se thodi jaan-pehchan hona acha hai kyunki apne career mein kahin na kahin aap ka samna is se zaroor hoga.

## 9.1.4 Unit Testing Vs. Integration Testing

Functional testing ke andar bhi kai alag qism ke tests hote hain. Software developers mein sab se aam **do qismein** hain: **unit testing** aur **integration testing**.

* **Unit testing:** Is mein code ke bilkul chhote aur alag-thalg (isolated) hisson ko alag se test kiya jata hai ke woh theek kaam kar rahe hain ya nahi. Aam programming language mein aap apne program ke har ek function ke liye alag unit test likhenge. Unit testing mein koshish yeh hoti hai ke kisi bhi bahari cheez (external dependency, jaise internet ya database) ko hata diya jaye, ya uski jagah **"mocks"** laga diye jayein. *Mock* ek aisa nakli code hota hai jo kisi bahari service banne ki acting karta hai aur har baar predictable aur ek jaisa jawab deta hai. Iske peeche soch yeh hoti hai ke agar aap ki machine ka har ek chhota purza (component) alag se sahi chal raha hai, toh un purzon ko jod kar bana hua bada system bhi zyada ummeed hai ke sahi chalega.
* **Integration testing:** Iske ulat, integration testing yeh check karti hai ke **alag-alag components mil kar aapas mein kaisa kaam kar rahe hain**. Yeh poore system ko ikatha (bina alag kiye) test karti hai ke sab kuch mil kar chal raha hai ya nahi. Yahan mocks (nakli actors) nahi lagaye jate, balkay integration tests **asli systems** ke saath hi chalte hain jinse code ko kaam lena hota hai.

Asli duniya (real world) mein zyadatar test suites in dono ka mixture hote hain. *"Bilkul alag-thalg"* aur *"poori tarah juda hua"* koi black-and-white (sirf Haan ya Nahi, yani binary) faisla nahi hai, balkay ek **spectrum** (range) hai jahan beech mein kai darje aate hain. Kabhi-kabhi unit tests likhne walon ke paas bhi koi aur chara nahi hota aur unhein kisi real external system ka sahara lena padta hai warna test adhoora reh jata hai. Asal zaroori baat yeh hai ke test aise hon jo aap ki team ko ek **safety net** dein.

**Terraform mein Unit Testing kyun mushkil hai?**
Terraform aur baqi IaC platforms ko unit test karna kaafi mushkil hai, kyunki Terraform ki poori buniyaad aur maqsad hi **bahari (external) systems ko configure karna** hai. Beshak market mein kuch aise emulation tools maujood hain jo external cloud systems ki naqal (emulate) karne ki koshish karte hain, lekin aksar woh asli system se itne mukhtalif hote hain ke Terraform modules ko unke khilaf test karna zyada kaam ka sabit nahi hota.

Iska matlab yeh nahi hai ke Terraform ki duniya mein unit tests bilkul hote hi nahi—hote zaroor hain, lekin aam taur par woh **Terraform developer nahi likhta**. Yaad karein ke **Terraform providers** Go zaban mein likhe hote hain, aur unke andar pehle se hi bohot gehri (extensive) unit testing ki gayi hoti hai (halaanke woh bhi aksar "pure" ya 100% isolated unit tests nahi hote, kyunki woh bhi kai baar real systems se jud kar chalte hain). Agar aap Terraform ke har ek `resource` aur `data source` ko ek function ke barabar samjhein, toh aap befikar ho kar maan sakte hain ke woh apne aap mein pehle se ache se test kiye hue hain.

Isi liye ek Terraform developer ko jin tests ki asli fikar aur zimmedari leni hoti hai, woh hain **integration tests**: yani yeh tasalli karna ke aap ke saare resources (chahe woh seedha root code mein hon ya modules ke zariye aaye hon) **mukhtalif configurations** mein mil kar aapas mein bilkul sahi kaam kar rahe hain. Haan, is mein kuch aise hisse zaroor honge jo unit testing ke qareeb lagte hain—jaise yeh check karna ke data transformation (jaise hamari dynamic DNS record wali misal mein string banana) sahi hua ya nahi—magar Terraform mein aise tests chalane ke liye bhi aam taur par resources ko banana (create hona) zaroori hota hai.

---

# 9.2 Testing IaC In Practice

Writer kehte hain ke **theory** (usool/soch) ek alag cheez hai aur **practice** (asli kaam) ek alag cheez hai. Pichle hisse mein hum ne IaC testing ki buniyad aur usoolon ko mazboot tareeqe se samajh liya tha. Ab is hisse mein hum un khaas aamli (practical) aadaton aur tareeqon ko seekhenge jo sirf IaC par lagte hain—aur jinhein apna kar hum apni testing ko banana, chalana, aur lambe arse tak sambhalna (maintain karna) bohot aasan bana sakte hain.

## 9.2.1 Simple Testing Flow

Infrastructure as Code (IaC) ko test karne ka tareeqa (flow) bohot hi seedha aur saaf hai. Isay samajhne ke liye writer ne **Figure 9.1** ka hawala diya hai.

**Figure 9.1 (IaC Testing Flow) Ki Step-By-Step Tashreeh:**
Tasveer mein char (4) bare dabbe (boxes) ek line mein baayein se daayein (`→`) teeron ke zariye jude hue hain, aur har bare dabbe ke andar ek chhota dabba uska asli kaam dikhata hai:

<div align="center">
  <img src="./images/9.1.png" width="600"/>
</div>

1. **Configure (`Set Variables`):** Sab se pehle aap yeh tay karte hain ke aap kin settings aur options ko test karna chahte hain, aur unke mutabiq variables set karte hain.
2. **Launch (`Create Resources`):** Is teer (`→`) ke baad doosre qadam par aap un set kiye gaye options ke saath asli cloud resources banate (launch karte) hain.
3. **Validate (`Run Test Cases`):** Agle teer (`→`) par jab saare resources ban kar tayar ho jate hain, tab aap unke khilaf apne test cases chalate hain taake tasalli ho jaye ke sab kuch sahi kaam kar raha hai.
4. **Cleanup (`Destroy Resources`):** Aakhri teer (`→`) ke baad aap banaye gaye tamaam resources ko dobara mita (destroy kar) dete hain, taake ideale tor par aap ka cloud account bilkul saaf-suthri (clean slate) halat mein wapas aa jaye.



Ab isay gehrai se samjhein: **ek single test** ka matlab hai ek makhsoos (unique) configuration, aur us ek configuration ke andar **kai alag-alag test cases**. Misal ke taur par, agar aap ek **web service** ka single test chala rahe hain, toh uske andar yeh sab checks ek hi baar mein ho sakte hain:

* Kya woh web service makhsoos endpoints (addresses) par sahi jawab de rahi hai (mumkin hai ke har alag endpoint se mukhtalif jawab ki umeed ho)?
* Kya woh HTTP **port 80** se mehfooz HTTPS **port 443** ki taraf sahi redirect kar rahi hai?
* Kya woh apne logs kisi bahari (external) logging service ko bhej rahi hai?

Kyunki yeh saare checks ek hi configuration par chal sakte hain, is liye in sab ko **ek hi test ke andar group (ikatha)** kar diya jata hai. Is tarah ikatha karne ka bohot bada faida hai: infrastructure ko banne mein lamba waqt lagta hai, is liye hum har chhote check ke liye alag se poora system bana kar phir destroy nahi karna chahte. Saath hi aam taur par ek hi configuration ke saath bohot si chhoti-chhoti cheezein test karne ko milti hain, is liye unhein saath rakhne se aap ke tests bhi aasan aur sada (simple) rehte hain.

> **TIP:** Yeh baat kabhi na bhulein ke **tests bhi khud ek code hi hain**. Jis tarah aap doosre software projects ko sambhalte aur aage badhate hain, bilkul usi tarah tests ko bhi maintain aur expand karna padta hai. Inhein sada rakhne aur in par ache comments likhne se aap aur aap ki team ek behtareen test suite bana sakte hain.

Lekin hamesha sab kuch ek hi test mein nahi aa sakta. Khaas taur par jab aap ke modules zyada pechida (complex) hon, toh aksar aise test cases samne aate hain jinhein **alag-alag configurations** ki zaroorat hoti hai aur unhein ek hi test mein nahi rakha ja sakta. Writer yahan **S3 (Simple Storage Solution)** module ki misal dete hain:

* Ek test cases ka group aisi configuration chahta hai jo **poori tarah private** ho aur sirf logs jama karne (logging) ke kaam aaye.
* Doosra test cases ka group S3 ko ek **public-facing static web host** (sab ke liye khuli website chalane) ke taur par istemal karta hai.

Kyunki in dono groups ki zarooratein ek doosre se bilkul ulta aur takraati (contradict) hain (ek band chahiye, ek sab ke liye khuli), is liye inhein test karne ke liye **alag configurations aur alag tests ke sets** banane hi padte hain. Agle hisse mein writer batate hain ke in mukhtalif configurations ko tarteeb (organize) kaise diya jaye.

## 9.2.2 Starting With Examples

Writer ek zabardast sawal se baat shuru karte hain: kya hoga agar main kahoon ke **sirf ek chhoti si aadat** se aap yeh teeno kaam ek saath kar sakte hain?

* Testing ka poora amal aasan bana sakte hain.
* Developers ke liye apna code aage badhana (expand karna) aasan bana sakte hain.
* Apne module ke users ko aisi kaam karne wali misalein (working examples) de sakte hain jin se woh seekh sakein.

Writer apne kai saalon ke tajurbe se batate hain ke sab se bada sabaq yeh hai ke **hamesha developers ke liye apne computer par (locally) kaam karna aasan rakho**. Agar aap kisi module ke maintainer (zimmedar/banane wale) hain, toh us module ko chalana aur us mein bar-bar tabdeeliyan karke test karna (iterate karna) aasan hona chahiye. Agar module complex hai, toh uski alag-alag qismein (variations) chalana bhi aasan hona chahiye—bina kisi faltu jhanjhat ke ya har baar naya boilerplate (fazool buniyadi) code likhe baghair.

Iske liye writer ne ek tareeqa (pattern) apnaya jo lajawab sabit hua: **har module ke liye poori tarah kaam karne wali (fully working) examples banao**. Har example module ke alag features aur kaam ko dikhati hai. Agar module bohot sada hai (jaise koi DNS record manager), toh shayad sirf **ek hi example** kaafi ho; lekin agar module bohot bada aur complex hai (jaise container orchestrators), toh usmein aam taur par kaafi zyada examples hongi.

Ahem baat yeh hai ke examples sirf chhote-mote dikhawe (simple demo) nahi hone chahiye, balkay unmein **doosre systems ke saath jur kar kaam karne (integration)** ki misalein bhi shamil honi chahiye. Misal ke taur par, **AWS Application Load Balancer (ALB)** in cheezon ke saath jud sakta hai:

* **EC2 Container Service (ECS; containers)**
* **Lambda functions**
* **Direct IP addresses**

Writer kehte hain ke agar woh ALB manage karne wala koi module sambhal rahe hote, toh woh in sab integrations ki alag-alag examples shamil karte—taake module use karne wale log jaldi seekh sakein aur use shuru kar sakein.

#### Listing 9.3 ALB Examples Structure

Yeh folder structure aap ko apne **ALB module ki main (root) directory** ke andar banana hai—yaani jahan module ki `main.tf` aur `variables.tf` rakhi hain, wahin ek `examples/` naam ka folder aur uske andar neeche diye gaye sub-folders aur files banayein:

```text
examples/
- basic/main.tf #A
- lambda/main.tf #B
- ecs/main.tf #C
- ec2/main.tf #D

#A The simplest example to show the module works.
#B Integrating the module with AWS Lambda.
#C Integrating the module with AWS ECS.
#D Integrating the module with AWS EC2.
```

**Chalanay ka tareeqa:** Jab yeh examples mukammal working code ke saath in folders mein ban jati hain, toh jis configuration ko chalana ho, terminal mein seedha usi folder mein ja kar (jaise `cd examples/basic` ya `cd examples/lambda`) normal Terraform commands chala kar test kiya jata hai:

```bash
terraform init
terraform plan
terraform apply
terraform destroy
```

Is structure ke har hisse ka matlab samjhein:

* `examples/`: Yeh woh buniyadi folder hai jo module ke andar rakha jata hai taake saari working misalein ek jagah saaf tarteeb se rahein.
* `- basic/main.tf #A`: Comment `#A` ke mutabiq yeh sab se sada misal hai jo sirf itna sabit karti hai ke buniyadi module theek chal raha hai.
* `- lambda/main.tf #B`: Comment `#B` batata hai ke is folder mein ALB module ko **AWS Lambda** ke saath jod kar dikhaya gaya hai.
* `- ecs/main.tf #C`: Comment `#C` ke mutabiq yeh misal ALB module ko **AWS ECS** (containers) ke saath jodne ka tareeqa dikhati hai.
* `- ec2/main.tf #D`: Comment `#D` ke mutabiq yeh misal ALB module ko **AWS EC2** ke saath jodne ka tareeqa dikhati hai. *(Ghaur karein ke writer ne upar paragraph mein teesri integration "direct IP addresses" likhi thi, jabke listing mein `#D` folder ka naam `ec2/main.tf` diya hai—yeh dono integration ko samjhane ka unka tareeqa hai.)*
* `#A` se `#D` tak aakhri lines: Yeh har file ke maqsad ki mukhtasar wazahat hain.

Is pattern ke do aur zabardast faide hain:

* **Maintainers ke liye asani:** Agar aap ki examples waqai poori tarah chalti hain, toh developers ko jab bhi kisi hisse par kaam karna ho, woh seedha terminal mein us example ke folder mein `cd` kar ke usay launch kar sakte hain.
* **Tests ki buniyaad (sab se aham faida):** Terraform ke liye tests likhte waqt aap ko aksar module ke **bahar** alag se custom Terraform code likhna padta hai. Agar aap yeh check karna chahte hain ke ALB module Lambda ke saath kaisa chalta hai, toh aap ko ek aisa ALB banana hi padega jo asli Lambda se juda ho. Sirf variable badal dene se kaam nahi chalta (jaise unit test mein hota hai); sahi testing ke liye module ko uske **bahari (external) resources** se jod kar test karna zaroori hota hai.

Is tarah module ke saath kaam karne wali examples banane se ek hi teer se teen shikar ho jate hain: **users** ko seekhne ko milta hai, **developers** ko kaam karne ki aasan jagah milti hai, aur **tests** ko alag-alag configurations mil jati hain. Jab bhi koi naya feature shamil ho, aap ya toh purani example ko aage badha sakte hain ya ek nayi example add kar sakte hain. Aur kyunki yeh seedha aap ke tests se judi hoti hain, aap ko hamesha yeh pakka yakeen rehta hai ke aap ki examples **hamesha chal rahi hain** (tooti nahi hain).

## 9.2.3 Concurrency And Automated Testing

Kyunki IaC tests chalne mein lamba waqt lagta hai, is liye unhein aksar **concurrently** (ek hi waqt mein kai tests ek saath/mutawazi) chalaya jata hai. Iska matlab hai ke ek hi waqt mein ek se zyada test environments (har ek ki apni configuration ke saath) ban rahe ho sakte hain. Yeh baat tab bhi sach hai jab aap ke test suite mein sirf ek hi configuration ho—kyunki hamesha yeh mumkin hai ke alag-alag log ek hi waqt par mukhtalif pull requests (PRs) khol dein aur un sab ke tests saath chal padein.

Aam software mein yeh koi bada masla nahi hota, kyunki wahan tests aam taur par kisi khaas node (jaise GitHub Actions runner) ki memory ke andar alag-thalg chalte hain aur ek doosre ke kaam mein dakhal nahi de sakte. Lekin IaC projects test karte waqt hum **sach much ka asli infrastructure** bana aur mita rahe hote hain. Kyunki yeh tests bahari cloud systems se baat kar rahe hote hain aur wahan asli tabdeeliyan kar rahe hote hain, is liye pehle se sochna padta hai ke yeh tests ek hi waqt mein aapas mein takraye baghair kaise chalenge.

Yeh takrao sab se zyada tab samne aata hai jab kisi resource ko **unique naam** (jo pehle kisi ka na ho) chahiye hota hai. Agar do tests ek hi waqt par chal kar bilkul ek hi naam ka resource banane ki koshish karein, toh un mein se ek test zaroor fail ho jayega. Aur kuch resources toh itne sakht hote hain ke unhein **delete karne ke baad bhi** usi naam se naya resource banane ke liye lamba intezar karna padta hai! Misal ke taur par, **AWS Secrets Manager** ka `aws_secretsmanager_secret` resource: isay delete karne ke baad, by default, dubara wahi naam istemal karne ke liye aap ko **poora ek hafta (full week)** intezar karna padta hai.

Khushkismati se is masle ka hal nihayat aasan hai: **apne naamon mein randomness (be-tarteeb huroof) shamil kar do**. Apne tests mein **`random` provider** ka istemal kar ke aap har test run ko uska apna anokha (unique) naam de sakte hain (ya kam az kam aisa naam jiske takrane ka chance takreeban na hone ke barabar ho). Is se saare tests bina dare ek saath chal sakte hain.

#### Listing 9.4 Adding Randomness To Names For Testing

Yeh code aap apni kisi working example ke `main.tf` file mein (maslan `examples/basic/main.tf` ke andar) rakhte hain.

```hcl
resource "random_string" "random" {
  length  = 8 #A
  special = false #B
  upper   = false #C
}

module "alb_example" {
  source = "../"
  name   = "testing_${random_string.random.result}" #D
  ... #E
}

#A The length of the random string should be high enough to reduce the chance of collision.
#B Lots of systems will get upset if you use special characters in names.
#C Since names may be case insensitive it's easier to just stick with lowercase.
#D The name is now random, reducing the chance of collision.
#E The rest of your parameters would go here.
```

**Chalanay ka tareeqa:** Kyunki yahan `... #E` ek nishani hai ke baqi zaroori parameters wahan aayenge, asli test mein un parameters ko bhar kar aap us example ke folder (maslan `examples/basic/`) ke andar ja kar yeh commands chalate hain (`terraform init` khud hi `random` provider bhi download kar lega):

```bash
terraform init
terraform plan
terraform apply
terraform destroy
```

Is code ke har ek lafz ka maqsad samjhein:

* `resource "random_string" "random" {`: Yeh `random` provider ka ek resource hai jo ek be-tarteeb (random) lafz/string tayar karta hai, aur iska androoni Terraform naam `random` hai.
* `length  = 8 #A`: String ki lambai 8 rakhi gayi hai. Comment `#A` batata hai ke lambai itni kaafi honi chahiye ke do alag tests ke same naam nikalne (collision) ka khatra kam se kam ho.
* `special = false #B`: Khaas alamaat (jaise `@`, `#`, `$`, `%`) band kar di gayi hain. Comment `#B` ke mutabiq bohot saare cloud systems resource ke naamon mein special characters dekh kar naraz ho jate hain (error dete hain).
* `upper   = false #C`: Bade huroof (capital letters `A-Z`) band kar diye gaye hain. Comment `#C` batata hai ke bohot se naamon mein chhote-bade huroof ka farq nahi mana jata (case insensitive hote hain), is liye seedha sirf chhote huroof (lowercase) use karna aasan aur mehfooz rehta hai.
* `}`: `random_string` block band hua.
* `module "alb_example" {`: Ab hum apne module ko bula rahe hain aur isay `alb_example` ka naam de rahe hain.
* `source = "../"`: Yeh batata hai ke asli module code ek folder upar (parent directory mein) rakha hai. *(Agar file `examples/basic/main.tf` jaisi 2 level gehri directory mein ho, toh wahan path `../../` hota hai—yahan writer ne 1 level upar ki misal dikhayi hai.)*
* `name   = "testing_${random_string.random.result}" #D`: Yeh hai asli kaam! `name` ke aage `testing_` likh kar uske saath random bani hui 8 huroof wali value (`.result`) jod di gayi hai (jaise `testing_k9m2p4q1`). Comment `#D` ke mutabiq ab naam har baar anokha hoga aur takrao ka khatra kam ho jayega.
* `... #E`: Comment `#E` batata hai ke yahan aap ke module ke baqi saare zaroori input arguments/parameters likhe jayenge.
* `}`: Module block band hua.

Writer ek aur smart mashwara dete hain: jo resources delete karne ke baad bhi duplicate naam ki ijazat nahi dete (jaise hamari AWS Secrets Manager wali misal), wahan **module ke andar khud** naam mein randomness daal dena zyada behtar ho sakta hai. Is se sirf testing mein hi nahi, balkay aam zindagi mein bhi jab aap kisi environment ko jaan-bujh kar band kar ke usi naam se dubara chalana chahein, toh masla nahi aata.

## 9.2.4 Timeouts

IaC testing ke dauran ek aur bohot bada sir-dard (annoyance) **timeouts** ka aana hai. IaC ki duniya se bahar aam software testing mein timeouts itni jaldi nahi aate, kyunki wahan tests bohat tezi se chal jate hain. Lekin afsos, infrastructure launch karte waqt yeh baat laagu nahi hoti.

Timeouts ko sambhalte waqt aap ko **do jagahon** par dhyan dena padta hai:

* **Aap ka test system khud:** Maslan **Terratest**, jo Go language ke testing package ka istemal karta hai aur usi ke default timeouts khud apna (inherit kar) leta hai.
* **Aap ka CI system:** Jaise **GitHub Actions**, **Jenkins**, wagaira.

In dono jagahon par aap ko yeh pakka karna hota hai ke timeout ki hadd (limit) itni zyada ho ke test ko poora hone ka waqt mil jaye—aur us mein aakhir mein **resources ko mitaane (tear down karne) ka waqt bhi shamil ho**.

Timeout hit hone ka nuqsan behad bura hota hai. Jaise hi timeout ki hadd poori hoti hai, aap ke tests **beech mein hi foran rok (stop kar) diye jate hain**. Is wajah se **orphaned resources** (laawaris reh gaye resources jinhein koi destroy karne wala nahi bacha) aap ke cloud account mein chalte reh jate hain aur musalsal aap ke **paise kharch** karwate rehte hain. Aur kyunki tests ke andar aam taur par koi remote state backend configure nahi kiya jata, is liye aap ko woh saari safai **khud haath se (manual cleanup)** karni padti hai (iska hal agle section mein aa raha hai). Yahan tak ke agar aap ne tests ke liye state backend laga bhi rakha ho, tab bhi timeout ki soorat mein aksar **state file save hi nahi ho pati**.

Writer batate hain ke testing frameworks ke apne timeouts kaise set karne hain, yeh hum **sections 9.3 aur 9.4** mein dekhenge kyunki woh har framework ke apne alag tareeqe hote hain. Jahan tak aap ke **CI systems** ka taalluq hai, toh unke default timeouts check karein ke aap ki zaroorat ke mutabiq hain ya nahi:

* **GitHub Actions:** Iska default timeout **360 minutes** (yaani poora 6 ghante) hota hai, jo aam taur par aap ki zaroorat se kahin zyada hota hai.
* **Doosre systems (khaas taur par self-managed jaise Jenkins):** In mein hamesha default value tasdeeq (confirm) karein, ya pehle se hi (preemptively) apni job mein koi badi timeout value set kar ke rakhein.

## 9.2.5 Automatic Cleanup

Kabhi-kabhi tests aise ajeeb tareeqe se fail hote hain ke test suite khud safai (cleanup) nahi kar pata. Is ki kai wajuhaat ho sakti hain:

* Terraform apna **state save karne se pehle hi crash** ho jaye.
* Code mein koi aisa **logic error** aa jaye jo `terraform destroy` ko chalne hi na de.
* Khud **CI system** mein koi error aa jaye aur job poori hone se pehle hi beech mein ruk jaye.

Wajah kuch bhi ho, in ghaltiyon ka nateeja yeh nikalta hai ke cloud accounts ke andar resources **zinda aur chalte reh jate hain**. Aur aaj ki cloud duniya mein iska seedha matlab hai ke jab tak woh saaf nahi kiye jate, aap ka **paisa kat-ta rahega**.

Isi liye writer ek aisa tareeqa rakhna bohot mufeed samajhte hain jis se aap kisi account ko aasani se uski **bilkul asli (original) halat** par wapas le aayein aur uske saare resources delete kar dein. Aur is se bhi behtar yeh hai ke aap yeh reset **automation ke zariye ek schedule (muqarrara waqt)** par chalate rahein.

> **WARNING:** Resources ko khud-ba-khud (automatically) mita dena bohot khatarnak ho sakta hai! Is khatre ko kam karne ke liye **hamesha apne tests ek bilkul alag-thalg (isolated) account mein chalao**, aur account reset karne wali scripts sirf unhi test accounts ke khilaf chalao. **Kabhi bhi apne production accounts mein tests mat chalao!**

Kyunki Terraform ke paas hazaron providers hain, is liye koi ek seedha-saadha universal tool maujood nahi hai jo har provider ke account ko saaf kar sake. Is ke bajaye aap ko apne cloud/vendor ke mutabiq tools dhoondhne (research karne) padte hain. Khushkismati se yeh ek bohot aam zaroorat hai, is liye pehle se kai tools maujood hain. Writer ki aasan search trick:

* Sab se pehle Google/GitHub par **"Vendor Nuke"** search karein.
* Misal ke taur par, agar aap **"AWS Nuke"** search karein, toh sab se pehle GitHub repository **`rebuy-de/aws-nuke`** (`[https://github.com/rebuy-de/aws-nuke](https://github.com/rebuy-de/aws-nuke)`) samne aati hai.
* Agar yahi search **Azure** ke liye karein, toh **`ekristen/azure-nuke`** (`[https://github.com/ekristen/azure-nuke](https://github.com/ekristen/azure-nuke)`) mil jayegi.
* Agar is se kaam na bane, toh milti-julti phrases jaise **"vendor cleanup"** ya **"vendor account reset"** search karne se aksar sahi tool mil jata hai.

#### Listing 9.5 GitHub Actions For Account Cleanup

Yeh file aap ko apni GitHub repository ke andar **`.github/workflows/`** directory mein banani hai (maslan `.github/workflows/aws-nuke.yml`). Iske chalne ke liye repository mein **`nuke-config.yml`** naam ki configuration file bhi honi chahiye, aur `ACCOUNT_ID` wa `ROLE_NAME` ko apni asli AWS IAM details se badalna hoga.

```yaml
name: AWS Nuke Job

on:
  schedule:
- cron: "0 0 * * *" # Runs every day at midnight

env:
  AWS_ROLE_ARN: arn:aws:iam::ACCOUNT_ID:role/ROLE_NAME #A
  AWS_DEFAULT_REGION: us-east-1 #B
  AWS_NUKE_VERSION: 2.25.0 #C

jobs:
  aws-nuke:
    runs-on: ubuntu-latest

    permissions: #D
      id-token: write
      contents: read

    steps:
- name: Checkout code
        uses: actions/checkout@v4

- name: Setup AWS credentials #E
        uses: aws-actions/configure-aws-credentials@v4
        with:
          role-to-assume: ${{ env.AWS_ROLE_ARN }}
          aws-region: ${{ env.AWS_DEFAULT_REGION }}

- name: Install AWS Nuke #F
        run: |
          curl -L https://github.com/rebuy-de/aws-nuke/releases/download/v${AWS_NUKE_VERSION}/aws-nuke-v${AWS_NUKE_VERSION}-linux-amd64.tar.gz --output aws_nuke.tar.gz
          tar -xvf aws_nuke.tar.gz
          sudo mv aws-nuke-v${AWS_NUKE_VERSION}-linux-amd64 /usr/local/bin/aws-nuke

- name: Run AWS Nuke #G
        run: aws-nuke --config nuke-config.yml #H

#A This should be the role with permission to delete everything.
#B AWS requires a region to be set.
#C The version of AWS Nuke to use. You generally want to manually upgrade this after testing.
#D We this to enable OIDC from Github to AWS.
#E This will log us in using OIDC.
#F Download and install AWS Nuke.
#G Run AWS Nuke with the configuration file.
#H This configuration file should be crafted with care to only delete what you want.
```

**Chalanay ka tareeqa:** File ko `.github/workflows/aws-nuke.yml` ke naam se commit aur GitHub repository ki default branch par push kar dein (saath mein apni `nuke-config.yml` file bhi zaroor rakhein). Yeh workflow `schedule` aur `cron` ki wajah se **rozana raat 12 baje (midnight)** khud-ba-khud GitHub Actions par chal padegi. *(Chhoti si ahem takneeki yaad-dihani: book se copy karte waqt `- cron:` aur `- name:` wali dash lines bilkul baayein kinare par aa gayi hain; asli `.yml` file save karte waqt inhein sahi YAML indentation yani `schedule:` aur `steps:` ke neeche 2 spaces aage rakhna zaroori hai warna GitHub Actions syntax error dega.)*

Is workflow ki har ek line ka aasan matlab samjhein:

* `name: AWS Nuke Job`: GitHub Actions ke interface mein is workflow ka dikhne wala naam set karta hai.
* `on:` / `schedule:` / `- cron: "0 0 * * *"`: Yeh workflow kab chalegi—cron expression `"0 0 * * *"` ka matlab hai rozana raat ke 12 baje (minute 0, ghanta 0, har din, har mahine, har hafte).
* `env:`: Poore workflow mein istemal hone wale environment variables yahan define kiye gaye hain.
* `AWS_ROLE_ARN: arn:aws:iam::ACCOUNT_ID:role/ROLE_NAME #A`: Comment `#A` batata hai ke yeh us AWS IAM role ka ARN (address) hona chahiye jiske paas account mein sab kuch delete karne ki ijazat (permission) ho.
* `AWS_DEFAULT_REGION: us-east-1 #B`: Comment `#B` ke mutabiq AWS ko kaam karne ke liye ek default region set karna zaroori hota hai.
* `AWS_NUKE_VERSION: 2.25.0 #C`: AWS Nuke ka kaun sa version download karna hai. Comment `#C` mashwara deta hai ke naya version pehle khud test kar ke phir hi **dasti (manually)** upgrade karein, taake achanak koi anjana change account mein gadbad na kare.
* `jobs:` / `aws-nuke:` / `runs-on: ubuntu-latest`: `aws-nuke` naam ka ek job banaya gaya hai jo GitHub ke taaza-tareen Ubuntu Linux runner par chalega.
* `permissions: #D`: Job ko milne wale GitHub token ke ikhtiyaraat set kar raha hai. (Comment `#D` mein writer ka ek chhota sa lafz miss hua hai—"We this to enable..." jiska asal matlab hai ke GitHub se AWS tak **OIDC** authentication chalu karne ke liye humein yeh zaroori hai.)
* `id-token: write`: GitHub ko is baat ki ijazat deta hai ke woh OIDC identity token bana sake (bina purani lambi static AWS keys dale).
* `contents: read`: Runner ko repository ka code aur `nuke-config.yml` padhne ki ijazat deta hai.
* `steps:`: Ab is job ke andar ek ke baad ek chalne wale qadam (steps) shuru hote hain.
* `- name: Checkout code` aur `uses: actions/checkout@v4`: GitHub ka official action jo aap ki repository ka code runner machine par download karta hai (taake `nuke-config.yml` wahan maujood ho).
* `- name: Setup AWS credentials #E` aur `uses: aws-actions/configure-aws-credentials@v4`: Comment `#E` batata hai ke yeh qadam humein **OIDC** ke zariye AWS mein login karwayega.
* `with:` / `role-to-assume: ${{ env.AWS_ROLE_ARN }}` / `aws-region: ${{ env.AWS_DEFAULT_REGION }}`: Yeh upar diye gaye `env` variables ko utha kar AWS ke official action ko batata hai ke kis role ko assume karna hai aur kis region mein kaam karna hai.
* `- name: Install AWS Nuke #F`: Comment `#F` ke mutabiq yeh qadam Linux runner par AWS Nuke download aur install karta hai (`run: |` ka matlab hai ke neeche kai terminal commands chalengi).
* `curl -L [https://github.com/rebuy-de/aws-nuke/releases/download/v$](https://github.com/rebuy-de/aws-nuke/releases/download/v$){AWS_NUKE_VERSION}/aws-nuke-v${AWS_NUKE_VERSION}-linux-amd64.tar.gz --output aws_nuke.tar.gz`: GitHub releases se AWS Nuke ka Linux archive (version `2.25.0`) download kar ke `aws_nuke.tar.gz` ke naam se save karta hai (`-L` redirects follow karne ke liye hai).
* `tar -xvf aws_nuke.tar.gz`: Us download kiye hue archive ko extract (khol) deta hai.
* `sudo mv aws-nuke-v${AWS_NUKE_VERSION}-linux-amd64 /usr/local/bin/aws-nuke`: Nikli hui binary file ko `/usr/local/bin/aws-nuke` par rakh deta hai taake system mein kahin se bhi sirf `aws-nuke` likh kar chalaya ja sake.
* `- name: Run AWS Nuke #G`: Comment `#G` ke mutabiq yeh configuration file ke saath AWS Nuke chalata hai.
* `run: aws-nuke --config nuke-config.yml #H`: `nuke-config.yml` file de kar cleanup run karta hai. Comment `#H` sakht hidayat deta hai ke yeh config file **bohot ehtiyat se** banani chahiye taake sirf wahi cheezein delete hon jinhein aap waqai mitana chahte hain (aur zaroori base account cheezein bach jayein).

Doosre cloud vendors ke baare mein writer batate hain ke kuch providers jaise **Azure** aur **GCP** safai karna aasan bana dete hain, kyunki woh aap ko resources ko **projects** ya **resource groups** ke neeche ikatha karne ki sahulat dete hain. Unmein aam taur par sirf woh poora project ya resource group delete kar dene se uske andar banaye gaye saare resources ek hi baar mein saaf ho jate hain.

Afsos ke har cloud/vendor ke paas account reset karne ka itna aasan tareeqa nahi hota. Agar aap aisi halat mein hon jahan khud-ba-khud test account reset karna mumkin hi na ho, toh:

* Jab bhi koi test fail ho, usay **dhyan se check karein** taake pakka ho jaye ke saare resources delete ho chuke hain.
* Apne accounts par **budget alerts** (limit se zyada bill hone par khabardar karne wale alarms) zaroor lagayein—iska tareeqa har vendor ke mutabiq alag hoga.

## 9.2.6 Authentication And Secrets

Beshak aap ke tests lambe arse tak chalne wala infrastructure nahi bana rahe hote, phir bhi unhein alag-alag cloud vendors se rabta karna hi padta hai—aur is ke liye unhein **asli authentication (login)** ki zaroorat hoti hai. Writer hidayat dete hain ke secrets ko sahi aur mehfooz tareeqe se sambhalne ke liye book ka **section 8.5** dobara zaroor dekhein.

Khaas taur par, agar aap jin systems ko manage kar rahe hain woh support karte hon, toh apne tests ki authentication ke liye **OpenID Connect (OIDC)** ko sab se pehli pasand (method of choice) ke taur par mazbooti se istemal karein—bilkul waise hi jaise upar **Listing 9.5** mein static secret keys rakhne ke bajaye GitHub se AWS mein OIDC ke zariye login kiya gaya tha.

## 9.2.7 Testing As Code

Terraform ke makhsoos testing frameworks mein koodne se pehle writer ek aakhri aur nihayat qeemti soch dete hain: **hamesha yaad rakhein ke aap ke test suites bhi khud code hi hain**. Iska seedha matlab yeh hai ke aap ko apne tests par bhi bilkul **wahi aala quality standards** lagane chahiye jo aap kisi bhi asli software code par lagate hain:

* **Saaf variable names:** Aise variable naam istemal karein jo padh kar aasani se samajh aa jayein.
* **Comments ka istemal:** Apne tests ke alag-alag qadmon aur configurations par comments likhein—jinmein yeh bhi likha ho ke us test se aap **kya hasil karna (check karna) chahte hain**.
* **PR review mein barabar tawajjoh:** Pull requests review karte waqt tests ko bhi **utni hi tawajjoh** dein jitni aap asli module code ko dete hain.
* **Tests ko refactor karne se na darein:** Zaroorat padne par tests ko sudharne (refactor karne) se mat ghabrayein, khaas taur par agar is se aage naye tests likhna aasan hota ho.

Writer baat is par khatam karte hain ke apne test suites mein waqt aur mehnat lagana (invest karna) high-quality projects banane ke behtareen tareeqon mein se ek hai.

---

# 9.3 Terratest

Writer yaad dilate hain ke jaisa is chapter mein pehle baat hui thi, **Terratest** ek testing framework hai jo **Go zaban** ke built-in testing package ke upar bana hai. Yeh ek open-source project hai jisay **Gruntwork** ke logon ne banaya hai, aur yeh practically Terraform ki duniya mein testing ke liye **"de facto"** (yaani bina kisi qanoon ke, aam riwaj aur sab se zyada maana jane wala) tool ban chuka hai.

Terraform ke liye sab se pehle jis testing suite ko bari maqbooliyat (adoption) mili, woh Terratest hi hai. Ab tak Terraform ke liye jitne bhi tests likhe gaye hain, un ki bohot badi tadaad Terratest mein hi likhi gayi hai—is liye is baat ke poore chances hain ke Terraform use karne wale har developer ka kisi na kisi mod par Terratest se samna zaroor hoga.

Writer ek mazboot yaqeen dilate hain: agar aap ko is waqt Go nahi aati, toh shayad dil kare ke is hisse ko chhod kar seedha aage naye Terraform testing framework par chhalang laga do—lekin writer waada karte hain ke yeh shuru mein jitna mushkil lagta hai, **utna bilkul bhi pechida (complicated) nahi hai**. Aur agar aap khud Terratest istemal na bhi karein, tab bhi yeh samajhna bohot zaroori hai ke industry kaise kaam karti hai aur wahan kaun se tools chal rahe hain.

## 9.3.1 Getting Started With Go

Terratest Go ke testing package se likha jata hai. Aap kis se pooch rahe hain, is buniyad par yeh ya toh is ki **sab se badi taqat** hai ya **sab se badi kamzori**:

* **Taqat:** Aap ke haath mein poori Go programming language ki taqat aa jati hai, jis mein un tamam third-party libraries (doosron ke bane banaye tayar tools) ka istemal bhi shamil hai jo aap ke modules ko behtar tareeqe se test karne mein madad karti hain.
* **Kamzori:** Aap ki team ko ek bilkul nayi programming language seekhni padti hai.

Lekin writer samjhate hain ke Go seekhne ke khauf ko aksar kuch zyada hi badha-chadha kar (overstated) pesh kiya jata hai. Yahan hum poori bhaari-bharkam Go language ki nahi, balkay us ke ek bohot **mehdood (limited) hisse** — yaani sirf Test framework — ki baat kar rahe hain. Is chhote se daayre ki wajah se developers aasani se shuru kar sakte hain aur jaise-jaise un ke tests badhte jayein, waise-waise mazeed cheezein seekhte ja sakte hain. Aasan alfaz mein: Terratest use karne ke liye aap Go mein bade-bade software ya applications nahi bana rahe hote, balkay **chhoti scripts ke barabar** code likh rahe hote hain—is liye is tak pahunchna kaafi aasan hai.

> **TIP:** Go ke baare mein internet par dhoondhne mein mushkil aa rahi hai? Seekhne ke liye searches chalate waqt **"Golang"** likh kar search karein, kyunki lafz "go" itna aam (generic) aur rozmarrah mein istemal hone wala hai ke us se kaam ki cheez dhoondhna mushkil ho sakta hai.

Go testing ke saath tests likhne ka **pattern (tarteeb)** hamesha ek jaisa rehta hai:

1. Sab se pehle aap project ki **`tests`** directory (folder) ke andar ek file banate hain jis ke naam ke aakhir mein **`_test.go`** laga ho (jaise `module_test.go`).
2. File ke bilkul upar (top par) aap apna **package ka naam** likhte hain (tests banate waqt yeh takreeban hamesha **`tests`** hi hota hai).
3. Us ke baad aap zaroori packages **import** karte hain, jin mein **`testing`** package shamil hota hai.
4. Aakhir mein aap ek **test function** banate hain.

#### Listing 9.6 Example Test In Go

Yeh file aap ko apne project ki **`tests/`** directory mein **`_test.go`** ke naam se banani hai (maslan `tests/example_test.go`, jaisa aage Listing 9.8 mein dikhta hai, ya `tests/module_test.go`).

```go
package tests #A

import (
	"testing" #B

	"github.com/stretchr/testify/assert" #C
)

func TestExample(t *testing.T) { #D
	assert.Equal(t, 1, 1) #E
}

#A The package will pretty much always be tests.
#B We import the testing package, which is built into Go.
#C The assert package is commonly used for testing.
#D Functions that start with Test are run by the testing package.
#E This extremely contrived example confirms that 1 is equal to 1.
```

*(Chhoti si zaroori yaad-dihani: book mein samjhane ke liye writer ne `#A` se `#E` tak nishaniyan lagayi hain; asli Go file save karte waqt `#A` wagaira aur aakhir wali `#A`-`#E` lines hata dena ya Go wale comment `//` mein badalna zaroori hai, warna Go syntax error dega.)*

Is code ki har ek line ko bacchon ki tarah aasan kar ke samjhein:

* `package tests #A`: Go ko batata hai ke yeh file kis dabbe (package) ka hissa hai. Comment `#A` ke mutabiq tests mein is ka naam takreeban hamesha `tests` hi rakha jata hai.
* `import (`: Yahan se un doosre packages ki list shuru hoti hai jinhein is file mein madad ke liye bulaya ja raha hai.
* `"testing" #B`: Go ke andar pehle se bana hua (built-in) testing package import kiya gaya hai. Comment `#B` yehi batata hai.
* `"[github.com/stretchr/testify/assert](https://github.com/stretchr/testify/assert)" #C`: Ek bohot mashhoor bahari (third-party) package import kiya gaya hai jo yeh check karne mein madad karta hai ke koi cheez hamari umeed ke mutabiq hai ya nahi (assertion). Comment `#C` ke mutabiq `assert` testing mein aam taur par istemal hota hai.
* `)`: Import list band hui.
* `func TestExample(t *testing.T) { #D`: Yeh ek test function hai jise Go chalayega. Comment `#D` ke mutabiq jis function ka naam bade **`Test`** lafz se shuru hota hai, Go ka testing package usi ko khud dhoondh kar chalata hai. Bracket ke andar **`t *testing.T`** Go ka testing controller object hai jo pass/fail aur errors ko record karta hai.
* `assert.Equal(t, 1, 1) #E`: Yeh asli check (assertion) hai! Yeh `assert` se keh raha hai: check karo ke pehli value `1` aur doosri value `1` aapas mein barabar (Equal) hain ya nahi, aur agar na hon toh `t` ko bata kar test fail kar do. Comment `#E` batata hai ke yeh bohot hi banawati/sada (contrived) misal sirf itna tasdeeq kar rahi hai ke `1` aur `1` barabar hain.
* `}`: Function band hua.
* `#A` se `#E` tak aakhri lines: Writer ke diye hue mukhtasar notes.

**Tests chalane se pehle tayari:**
Tests run karne se pehle humein apna Go package initialize karna padta hai aur zaroori dependencies (bahari packages jaise `assert`) download karni padti hain. Yeh bilkul Terraform ki **`terraform init`** command jaisa kaam hai aur usi maqsad ke liye chalaya jata hai. Apni **`tests`** directory ke andar ja kar yeh do commands chalani hain:

1. **`go mod init`**: Yeh command sirf ek argument leti hai—aap ke module ka naam. Zyadatar waqt yeh aap ki GitHub repository ka path hota hai, maslan: `go mod init [github.com/TerraformInDepth/terraform-module-example](https://github.com/TerraformInDepth/terraform-module-example)`. Is command ke chalte hi **`go.mod`** naam ki ek file ban jati hai jis mein aap ke Go package ke baare mein buniyadi maloomat (metadata) hoti hain.
2. **`go mod tidy`**: Yeh command tamaam zaroori packages download karti hai aur **`go.sum`** naam ki file banati hai jis mein saari dependencies ki list aur un ke version ka checksum (tasdeeqi code) hota hai. Yeh **`go.mod`** file ko bhi update karti hai taake zaroori direct dependencies jodi ya hatai ja sakein. Jab bhi aap apne imports badlein, toh `go mod tidy` dobara chalana zaroori hai; is ke ilawa yeh dono commands test chalane se pehle sirf **ek baar** chalani padti hain.

**Test run karne ka tareeqa:** Apni `tests` directory ke andar seedha yeh command chalayein:

```bash
go test
```

#### Listing 9.7 Go Test Output

Jab `go test` kamyabi se chalta hai, toh terminal par bilkul yeh output aata hai:

```text
PASS #A
ok  	ExampleTests	0.132s #B

#A Our test suite passed!
#B Tests will be shown here and include how long the test took to run.
```

Is output ki har ek line ka matlab samjhein:

* `PASS #A`: Mubarak ho! Comment `#A` ke mutabiq hamara poora test suite kamyab (pass) ho gaya.
* `ok  	ExampleTests	0.132s #B`: Yahan package ka naam (`ExampleTests`) aur `ok` dikha kar bataya gaya hai ke poore tests chalane mein sirf `0.132` seconds (ek second ka bohot chhota hissa) lage. Comment `#B` ke mutabiq yahan tests aur un ke chalne ka waqt dikhaya jata hai.
* `#A` aur `#B`: Writer ki tashreehi lines.

Lo ji! Hum ne apna pehla Go "program" (jo jaisa kaha tha, ek chhoti si script jaisa laga) likh kar chala bhi liya. Halaanke is mein chand qadam the, lekin woh badalte nahi hain—is liye is chapter mein aage chal kar writer apni Makefile update karenge taake humein yeh commands yaad rakhni (memorize karni) na padein.

Ab socho: **jab test fail hota hai toh kaisa dikhta hai?** Is ke liye writer kehte hain ke apne test mein **`assert.Equal(t, 1, 1)`** ko badal kar **`1=2`** (yaani `1` aur `2` barabar hon) check karein, jo saaf zahir hai ke ghalt hai. Ab dobara `go mod init` ya `go mod tidy` chalane ki zaroorat nahi—bas seedha `go test` dobara chalayein.

#### Listing 9.8 Go Test Failed Test

Fail hone par `go test` ka mukammal terminal output yeh hota hai:

```text
--- FAIL: TestExample (0.00s) #A
    example_test.go:10: #B
        	Error Trace:	/terraform_in_depth/chapter_09/listings/go_test/example_test.go:10 #C
        	Error:      	Not equal: #D
        	            	expected: 1 #D
        	            	actual  : 2 #D
        	Test:       	TestExample #E
FAIL #F
exit status 1
FAIL	ExampleTests	0.148s #G

#A This time our test is marked as failed.
#B Failures get more details than successes to help developers debug.
#C This is the line where our failure occurred.
#D Here we can see what the assertion expected, and what it got.
#E Finally we can see the test name itself, which maps back to our function name.
#F This is the full status for the job itself.
#G Just like with successes we can see the time it took for tests to run.
```

Is fail output ki har ek line ko ghaur se dekhein:

* `--- FAIL: TestExample (0.00s) #A`: Is baar `TestExample` naam ka test **FAIL** (nakam) karar diya gaya hai aur bracket mein is ke chalne ka waqt `0.00s` (lagbhag zero second) dikh raha hai. Comment `#A` batata hai ke is baar test fail mark hua hai.
* `    example_test.go:10: #B`: Yeh dikhata hai ke ghalti `example_test.go` file ki line number **10** par hui hai. Comment `#B` ke mutabiq fail hone par kamyabi ke muqable mein kahin zyada tafseel milti hai taake developers ghalti aasani se dhoondh (debug kar) sakein.
* `        	Error Trace:	/terraform_in_depth/chapter_09/listings/go_test/example_test.go:10 #C`: Yeh us ghalti ka mukammal folder path aur line number (`:10`) batata hai (comment `#C`).
* `        	Error:      	Not equal: #D`: Asal shikayat batata hai ke dono values aapas mein barabar nahi thin.
* `        	            	expected: 1 #D`: Hum ne kya umeed rakhi thi (`1`).
* `        	            	actual  : 2 #D`: Asal mein kya mila (`2`). Comment `#D` ke mutabiq yahan dikhta hai ke assertion ko kis cheez ki umeed thi aur mila kya.
* `        	Test:       	TestExample #E`: Us test ka naam jisme ghalti hui, jo seedha hamare function ke naam (`TestExample`) se match karta hai (comment `#E`).
* `FAIL #F`: Pooray test run/job ka aakhri nateeja FAIL hai (comment `#F`).
* `exit status 1`: Operating system ko batane wala error code (`0` ka matlab kamyabi, `1` ya koi non-zero number ka matlab nakami—CI systems isi code ko dekh kar laal nishan dikhate hain).
* `FAIL	ExampleTests	0.148s #G`: Bilkul pass hone ki tarah yahan bhi dikhta hai ke poore package (`ExampleTests`) ko chalne mein kul `0.148s` lage (comment `#G`).
* `#A` se `#G` tak aakhri lines: Writer ke diye hue notes.

## 9.3.2 Terratest Hello World

Ab jab aap ne aam (generic) Go testing package dekh liya hai, toh ab seedha **Terratest** mein koodte hain. Asal mein Terratest **helper functions ka ek majmua (set)** hai jo Go testing package ke saath mil kar Terraform ki testing karne ke liye banaya gaya hai.

Asli test suite likhne se pehle writer sab se aasan mumkin Terraform module banate hain: ek input variable jo ek hi resource ko attribute deta hai, aur phir wahi resource ek attribute ko output ke taur par wapas bhej deta hai.

#### Listing 9.9 Simple Project For Testing

Yeh file aap ko apne **project ki main (root) directory** mein **`main.tf`** ke naam se banani hai (taake agle code mein `TerraformDir: "../"` sahi se is ki taraf ishara kar sake).

```hcl
variable "test_input" { #A
  type = string
}

resource "terraform_data" "this" { #B
  input = var.test_input #C
}

output "test_output" {
  value = terraform_data.this.output #D
}

#A We have a single simple input.
#B For this test we have a single state only resources.
#C Our input is passed to the terraform_data resources.
#D We return the output of the terraform_data resource.
```

**Chalanay ka tareeqa:** Yeh akela `main.tf` aam taur par `terraform init` aur `terraform apply` se bhi chalta hai, lekin yahan isay agle step (Listing 9.10) mein Terratest khud chalayega aur phir destroy bhi kar dega. *(HCL mein `#` comment ke liye valid hota hai, albatta aakhir wali `#A`-`#D` notes likhne mein koi syntax masla nahi aayega.)*

Is chhote se module ki har line ka matlab samjhein:

* `variable "test_input" { #A`: Ek sada input variable define kiya gaya hai jiska naam `test_input` hai (comment `#A`).
* `type = string`: Yeh variable text (string) value lega.
* `}`: Variable block band hua.
* `resource "terraform_data" "this" { #B`: Yeh Terraform ka apna ek state-only resource hai (`this`) jo kisi cloud company (AWS/Azure wagaira) par kuch nahi banata, sirf state file mein data rakhta hai—is liye yeh bilkul free aur palak jhapakte hi ban jata hai (comment `#B`).
* `input = var.test_input #C`: User se aaya hua `test_input` variable is resource ke `input` mein daal diya gaya (comment `#C`).
* `}`: Resource block band hua.
* `output "test_output" {`: Module se bahar bhejne ke liye ek output variable define kiya gaya hai.
* `value = terraform_data.this.output #D`: Jo value `terraform_data` resource ke andar gayi thi, wahi us ke `.output` se nikal kar bahar `test_output` ke taur par wapas bheji ja rahi hai (comment `#D`).
* `}`: Output block band hua.
* `#A` se `#D` tak: Writer ke comments.

Ab is chhote module ke liye ek buniyadi test case jodte hain. Hamari test script wahi purana pattern apnayegi: upar package ka naam, phir imports ki list, aur phir hamara pehla test function. Is baar hum Terratest ke andar se **`terraform`** module import karenge aur Terraform ke makhsoos checks likhenge.

Terratest se banaye jane wale har test function ka **pattern hamesha yehi 4 qadam** hota hai:

1. Apna **`terraformOptions`** object banayein: Yeh Terraform ko options pass karne ke kaam aata hai bilkul waise hi jaise aap CLI command mein flags dete hain. Is se hum batate hain ke Terraform kis directory mein chalega, input variables kya honge, aur **`terraform`** aur **`tofu`** mein se kaun sa chalana hai.
2. **`defer`** ke saath **`terraform.Destroy`** call karein: Taake test khatam hone ke baad (chahe test fail hi kyun na ho jaye!) saare resources pakka saaf (cleanup) ho jayein.
3. **`terraform.InitAndApply`** call karein: Di gayi directory mein Terraform ko initialize aur apply karne ke liye.
4. **Module-specific validations** chalayein: Launch kiye gaye environment ki jaanch karein—yeh seedhe output check karne se le kar kisi HTTP endpoint ke jawab dene ki tasdeeq karne tak kuch bhi ho sakta hai.

> **NOTE:** Agli misal mein pichle Go testing example ke muqable mein pehla farq yeh dekhne ko milega ke hum **`os`** module import kar rahe hain aur us ke zariye ek environment variable load kar ke apne `terraform.Options` object ke **`TerraformBinary`** field mein de rahe hain. Is se hum sirf ek environment variable badal kar **`terraform`** aur **`tofu`** binaries ke beech switch kar sakte hain, taake ek hi test suite dono programs par chal sake.

#### Listing 9.10 Basic Structure Of A Terratest Test

Yeh file aap ko project root mein ek sub-directory **`testing/`** bana kar us ke andar **`_test.go`** ke naam se rakhni hai (maslan `testing/module_test.go` — note karein ke upar writer ne `tests` naam bola tha aur yahan run command mein `testing` folder naam diya hai; dono mein se jo bhi naam rakhein, `TerraformDir: "../"` se woh seedha ek level upar wali `main.tf` par jayega).

```go
package tests

import ( #A
	"os"
	"testing" #B

	"github.com/gruntwork-io/terratest/modules/terraform" #C
	"github.com/stretchr/testify/assert"
)

func TestExample(t *testing.T) {
	t.Parallel() #D

	testInput := "test" #E

	terraformBinary := os.Getenv("TERRATEST_BINARY") #F
	if len(terraformBinary) <= 0 {
		terraformBinary = "terraform" #G
	}

	terraformOptions := terraform.WithDefaultRetryableErrors(t, &terraform.Options{

		TerraformDir:    "../",
		TerraformBinary: terraformBinary, #H

		Vars: map[string]interface{}{
			"test_input": testInput, #I
		},
	})

	defer terraform.Destroy(t, terraformOptions) #J

	terraform.InitAndApply(t, terraformOptions) #K

	testOutput := terraform.Output(t, terraformOptions, "test_output") #L

	assert.Equal(t, testInput, testOutput) #M
}

#A We import our packages.
#B This is the same testing package as before.
#C Now we also pull in Terratest.
#D This allows multiple tests to run at the same time
#E This is what we'll pass to the input and will expect from the output.
#F We use this to switch between Terraform and OpenTofu.
#G If the environment variable is not set, we default to Terraform.
#H We use the binary we set above.
#I We pass the test input to the Terraform module.
#J We defer the destroy to ensure the resources are cleaned up after tests are run.
#K We run the Terraform init and apply.
#L We get the output from the Terraform module.
#M Finally we test that the output is equal to the input.
```

**Chalanay ka tareeqa:** Asli Go file se `#A`-`#M` annotations hata kar, terminal mein bilkul wohi Go testing tareeqa chalayein (pehle `testing` folder mein jayein, `go mod init`, phir `go mod tidy`, phir `-v` yaani verbose flag ke saath `go test -v`):

```bash
cd testing; go mod init PACKAGENAME; go mod tidy; go test -v

```

Pehle ki tarah, agli baar dobara tests chalane ke liye `init` ya `tidy` nahi chalana padega—sirf `go test -v` kaafi hoga (`-v` lagane se poori tafseel aur Terraform logs screen par dikhte hain).

Ab is code ki har ek line ko aasan tareeqe se samjhein:

* `package tests`: File ke package ka naam `tests`.
* `import ( #A`: Packages ki list shuru hui (comment `#A`).
* `"os"`: Operating system ke environment variables padhne ke liye Go ka built-in package.
* `"testing" #B`: Wahi purana Go testing package (comment `#B`).
* `"[github.com/gruntwork-io/terratest/modules/terraform](https://github.com/gruntwork-io/terratest/modules/terraform)" #C`: Ab hum Terratest ka Terraform module bhi la rahe hain taake `InitAndApply`, `Destroy`, aur `Output` jaise tayar helpers mil jayein (comment `#C`).
* `"[github.com/stretchr/testify/assert](https://github.com/stretchr/testify/assert)"`: Values ko aapas mein compare karne wala assertion package.
* `func TestExample(t *testing.T) {`: Hamara test function (`Test` se shuru hone ki wajah se Go isay khud chalayega).
* `t.Parallel() #D`: Go ko ijazat deta hai ke agar ek se zyada tests hon, toh unhein ek hi waqt par saath-saath (concurrently) chala de (comment `#D`).
* `testInput := "test" #E`: Ek local Go variable `testInput` banaya jis mein `"test"` rakha hai—yehi hum input denge aur output mein bhi yehi wapas aane ki umeed rakhenge (comment `#E`).
* `terraformBinary := os.Getenv("TERRATEST_BINARY") #F`: System ke `TERRATEST_BINARY` environment variable ki value padh kar `terraformBinary` mein save karta hai, taake hum `terraform` aur `tofu` ke beech switch kar sakein (comment `#F`).
* `if len(terraformBinary) <= 0 {` aur `terraformBinary = "terraform" #G` aur `}`: Agar us environment variable ki lambai 0 ya khaali ho (matlab user ne set hi na kiya ho), toh by default `"terraform"` istemal karo (comment `#G`).
* `terraformOptions := terraform.WithDefaultRetryableErrors(t, &terraform.Options{`: Yeh hamari settings ka dabba banata hai—`WithDefaultRetryableErrors` ek zabardast safety wrapper hai jo agar raste mein koi aarzi (temporary) network ya API glitch aaye toh Terraform command ko khud retry (dobara koshish) karta hai.
* `TerraformDir:    "../",`: Batata hai ke asli Terraform code ek folder upar (`../`) maujood hai.
* `TerraformBinary: terraformBinary, #H`: Upar tay ki gayi binary (`terraform` ya `tofu`) yahan lagayi gayi (comment `#H`).
* `Vars: map[string]interface{}{` aur `"test_input": testInput, #I` aur `},`: Bilkul `-var test_input=test` ki tarah hamara input variable Terraform module ko pass karta hai (comment `#I`). (`map[string]interface{}` ka matlab hai aisa key-value dabba jisme key text ho aur value kisi bhi qism ki—string, number, list—ho sakti hai.)
* `})`: Options object band hua.
* `defer terraform.Destroy(t, terraformOptions) #J`: Yeh bohot khaas Go jadu hai! **`defer`** ka matlab hai: *"is line ko abhi mat chalao, balkay yaad rakh lo aur jab yeh poora `TestExample` function khatam hone lage—chahe kamyabi se ya beech mein kisi error se—tab aakhir mein sab se pehle isay chalao."* Is se resources hamesha saaf ho jate hain (comment `#J`).
* `terraform.InitAndApply(t, terraformOptions) #K`: Seedha `terraform init` aur `terraform apply` chala deta hai (comment `#K`).
* `testOutput := terraform.Output(t, terraformOptions, "test_output") #L`: Applied Terraform state se `"test_output"` naam ka output nikal kar `testOutput` variable mein daalta hai (comment `#L`).
* `assert.Equal(t, testInput, testOutput) #M`: Tasdeeq karta hai ke `testOutput` bilkul hamare `testInput` (`"test"`) ke barabar hai (comment `#M`).
* `}`: Function band hua.

#### Listing 9.11 Go Testing Output

`go test -v` chalane par jo mukammal console output aata hai, woh bilkul yeh hai:

```text
=== RUN   TestExample
=== PAUSE TestExample
=== CONT  TestExample
TestExample retry.go:91: terraform [init -upgrade=false]
TestExample logger.go:66: Running command terraform with args [init -upgrade=false]
 #A
TestExample retry.go:91: terraform [apply -input=false -auto-approve -var test_input=test -lock=false] #B
TestExample logger.go:66: Running command terraform with args [apply -input=false -auto-approve -var test_input=test -lock=false]
TestExample logger.go:66:
TestExample logger.go:66: Terraform used the selected providers to generate the following execution
TestExample logger.go:66: plan. Resource actions are indicated with the following symbols:
TestExample logger.go:66:   + create
TestExample logger.go:66:
TestExample logger.go:66: Terraform will perform the following actions:
TestExample logger.go:66:
TestExample logger.go:66:   # terraform_data.this will be created
TestExample logger.go:66:   + resource "terraform_data" "this" {
TestExample logger.go:66:       + id     = (known after apply)
TestExample logger.go:66:       + input  = "test"
TestExample logger.go:66:       + output = (known after apply)
TestExample logger.go:66:     }
TestExample logger.go:66:
TestExample logger.go:66: Plan: 1 to add, 0 to change, 0 to destroy.
TestExample logger.go:66:
TestExample logger.go:66: Changes to Outputs:
TestExample logger.go:66:   + test_output = (known after apply)
TestExample logger.go:66: terraform_data.this: Creating...
TestExample logger.go:66: terraform_data.this: Creation complete after 0s [id=37c58929-ea6e-2a46-41ad-3609b78ec857]
TestExample logger.go:66:
TestExample logger.go:66: Apply complete! Resources: 1 added, 0 changed, 0 destroyed.
TestExample logger.go:66:
TestExample logger.go:66: Outputs:
TestExample logger.go:66:
TestExample logger.go:66: test_output = "test"
TestExample retry.go:91: terraform [output -no-color -json test_output] #C
TestExample logger.go:66: Running command terraform with args [output -no-color -json test_output]
TestExample logger.go:66: "test"
TestExample retry.go:91: terraform [destroy -auto-approve -input=false -var test_input=test -lock=false] #D
TestExample logger.go:66: Running command terraform with args [destroy -auto-approve -input=false -var test_input=test -lock=false]
TestExample logger.go:66: terraform_data.this: Refreshing state... [id=37c58929-ea6e-2a46-41ad-3609b78ec857]
TestExample logger.go:66:
TestExample logger.go:66: Terraform used the selected providers to generate the following execution
TestExample logger.go:66: plan. Resource actions are indicated with the following symbols:
TestExample logger.go:66:   - destroy
TestExample logger.go:66:
TestExample logger.go:66: Terraform will perform the following actions:
TestExample logger.go:66:
TestExample logger.go:66:   # terraform_data.this will be destroyed
TestExample logger.go:66:   - resource "terraform_data" "this" {
TestExample logger.go:66:       - id     = "37c58929-ea6e-2a46-41ad-3609b78ec857" -> null
TestExample logger.go:66:       - input  = "test" -> null
TestExample logger.go:66:       - output = "test" -> null
TestExample logger.go:66:     }
TestExample logger.go:66:
TestExample logger.go:66: Plan: 0 to add, 0 to change, 1 to destroy.
TestExample logger.go:66:
TestExample logger.go:66: Changes to Outputs:
TestExample logger.go:66:   - test_output = "test" -> null
TestExample logger.go:66: terraform_data.this: Destroying... [id=37c58929-ea6e-2a46-41ad-3609b78ec857]
TestExample logger.go:66: terraform_data.this: Destruction complete after 0s
TestExample logger.go:66:
TestExample logger.go:66: Destroy complete! Resources: 1 destroyed.
TestExample logger.go:66:
--- PASS: TestExample (0.16s) #E
PASS
ok  	github.com/TerraformInDepth/terraform-null-test	0.690s #F

#A Terraform Init Output skipped for conciseness.
#B Terratest runs the plan and applies it automatically.
#C Terratest grabs the outputs with the output command.
#D Terratest only runs the destroy after checking your assertions.
#E Terratest shows the results of the test.
#F Each individual test gets its own output as well.
```

Is poore output ki ek ek karri aur har zaroori line ka matlab samjhein:

* `=== RUN   TestExample`: Go ne `TestExample` shuru kiya.
* `=== PAUSE TestExample`: Kyunki hum ne code mein `t.Parallel()` likha tha, Go ne isay thodi der roka taake baqi parallel tests bhi ek saath jama ho kar chal sakein.
* `=== CONT  TestExample`: Ab Go ne isay dobara chalana shuru kar diya (continue).
* `TestExample retry.go:91: terraform [init -upgrade=false]` aur `Running command...`: Terratest khud `terraform init -upgrade=false` command chala raha hai (retry logic ke zariye, aur providers ko bina wajah upgrade kiye baghair).
* `#A`: Comment `#A` batata hai ke `init` ka lamba output chhota rakhne (conciseness) ke liye yahan chhod diya gaya hai.
* `TestExample retry.go:91: terraform [apply -input=false -auto-approve -var test_input=test -lock=false] #B` aur `Running command...`: Ab Terratest khud plan bana kar apply kar raha hai (comment `#B`). Is ke flags dekhein: `-input=false` (koi sawal mat poochna), `-auto-approve` (haan kehne ka intezar mat karna), `-var test_input=test` (hamara variable), aur `-lock=false` (state lock mat lagana).
* Agli 18 `logger.go:66:` lines (`Terraform used the selected providers...` se `test_output = (known after apply)` tak): Yeh aam Terraform plan hai jo dikhata hai ke `+ create` ke tehat ek `terraform_data.this` resource banega, jiska `input = "test"` hoga aur `id`, `output`, wa `test_output` apply ke baad pata chalenge (`Plan: 1 to add, 0 to change, 0 to destroy.`).
* `terraform_data.this: Creating...` se `Creation complete after 0s [id=37c58929-ea6e-2a46-41ad-3609b78ec857]`: Resource zero second mein ban gaya aur usay yeh unique ID mil gayi.
* `Apply complete! Resources: 1 added, 0 changed, 0 destroyed.` aur `Outputs:` / `test_output = "test"`: Apply mukammal hua aur output mein `"test"` ban gaya.
* `TestExample retry.go:91: terraform [output -no-color -json test_output] #C` aur `Running command...` aur `"test"`: Terratest `output` command chala kar JSON format (bina rang-o-roghan wale codes ke) mein `"test_output"` ki value `"test"` kheench laata hai (comment `#C`). Is ke foran baad hamara `assert.Equal` check chalta hai.
* `TestExample retry.go:91: terraform [destroy -auto-approve -input=false -var test_input=test -lock=false] #D` aur `Running command...`: Kyunki hum ne `defer` lagaya tha, saari assertions check ho jane ke **baad** aakhir mein Terratest khud `destroy` chalata hai (comment `#D`).
* `Refreshing state...` se `Changes to Outputs: - test_output = "test" -> null` tak: Yeh destroy plan hai jo dikhata hai ke `- destroy` ke tehat `terraform_data.this` ke `id`, `input`, `output` aur `test_output` sab `-> null` ho kar mitne wale hain (`Plan: 0 to add, 0 to change, 1 to destroy.`).
* `terraform_data.this: Destroying...` aur `Destruction complete after 0s` aur `Destroy complete! Resources: 1 destroyed.`: Resource saaf kar diya gaya.
* `--- PASS: TestExample (0.16s) #E`: Sirf `0.16` seconds mein yeh `TestExample` pass ho gaya (comment `#E`).
* `PASS`: Poora run kamyab.
* `ok  	[github.com/TerraformInDepth/terraform-null-test](https://github.com/TerraformInDepth/terraform-null-test)	0.690s #F`: Package aur us ka kul waqt `0.690s`—comment `#F` batata hai ke har test ko apna nateeja aur kul summary milti hai.

**Timeout ka bada khatra:** Is sada misal ki achi baat yeh hai ke yeh pal bhar mein chal jati hai. Lekin zyadatar asli IaC projects ke saath aisa nahi hota, kyunki ek database jaise resource ko launch kar ke phir mitane mein aasani se **ek ghanta (1 hour)** lag sakta hai. Go testing by default **10 minute** se zyada chalne wale tests ko **timeout** kar ke maar deta hai! Is liye aap ko lambe tests ke liye **`-timeout`** flag laga kar waqt badhana laazmi hai (maslan writer ne text mein `go tests -timeout 60m` likha hai; asli Go command mein singular `test` hota hai yaani `go test -timeout 60m`).

> **WARNING:** Agar aap timeout flag lagana bhool gaye, toh poora chance hai ke aap ka test **resources destroy hone se pehle hi beech mein maar (kill kar) diya jaye**. Is se aap ka waqt aur paisa dono barbad ho sakte hain, is liye yeh flag lagana kabhi na bhulein.

## 9.3.3 Building On Examples

Tests likhte waqt aksar aap apne module ko alag-alag scenarios mein test karna chahte hain, jis mein yeh dekhna bhi shamil hai ke woh module doosre systems aur doosre modules ke saath mil kar kaisa kaam karta hai. Halaanke aap apne module ko seedha root workspace bana kar infrastructure launch kar sakte hain, lekin is se aap ki poori **integration testing** karne ki taqat aksar mehdood (limit) ho jati hai.

Yahan woh **`examples`** folder chamakta hai jis ki baat hum ne pehle (section 9.2.2 mein) ki thi! Tests likhte waqt aap ke paas sirf apna root module hi nahi, balkay aap ki likhi hui **saari examples** ko entry point banane ka option hota hai. Aam taur par yeh kaam itna aasan hai ke bas woh **directory badal dein** jis ki taraf Terratest ishara kar raha hai, aur us example ke mutabiq input variables adjust kar dein.

Pichle chapters mein hum jo **Cookiecutter template** bana rahe the, woh examples ko test karne ka boilerplate code rakhne ke liye behtareen jagah hai. Writer batate hain ke GitHub organization **`TerraformInDepth`** (`[https://github.com/TerraformInDepth/](https://github.com/TerraformInDepth/)`) par maujood template (`[https://mng.bz/OBMn](https://mng.bz/OBMn)`) is ke saath pehle hi update ho chuka hai.

#### Listing 9.12 Testing Examples With Terratest

Yeh file aap **`tests/`** ya **`terratest/`** folder ke andar **`_test.go`** ke naam se rakhte hain (taake `TerraformDir: "../examples/basic"` ek level upar ja kar `examples/basic` folder ko pakad sake).

```go
package tests

import (
	"os"
	"testing"

	"github.com/gruntwork-io/terratest/modules/terraform"
	"github.com/stretchr/testify/assert" #A
)

func TestExample(t *testing.T) {
	t.Parallel()

	terraformBinary := os.Getenv("TERRATEST_BINARY")
	if len(terraformBinary) <= 0 {
		terraformBinary = "terraform"
	}

	terraformOptions := terraform.WithDefaultRetryableErrors(t, &terraform.Options{

		TerraformDir:    "../examples/basic", #B
		TerraformBinary: terraformBinary,

		Vars: map[string]interface{}{
			"test_input": "test", #C
		},
	})

	defer terraform.Destroy(t, terraformOptions)

	terraform.InitAndApply(t, terraformOptions)

 #D
}

#A We will use this package to build out our assertions
#B To utilize one of our examples we just need to point Terratest to the directory.
#C The variables passed here will be specific to the example, not the root module.
#D Now we can build out assertions here. If you don't use the assert package we imported above you will get an error.
```

**Chalanay ka tareeqa:** Comments `#A`-`#D` hata kar aur `#D` ki jagah apni assertions (jisme `assert` package use ho) add karne ke baad, test directory mein ja kar `go mod init`, `go mod tidy`, aur `go test -v` chalaya jata hai.

Is code ke har aham hisse ka matlab samjhein:

* `package tests` aur imports: Bilkul Listing 9.10 jaisa hai; comment `#A` yaad dilata hai ke `assert` package hamari assertions banane ke liye import hua hai.
* `func TestExample(t *testing.T)` se `if len(terraformBinary) <= 0` tak: Bilkul pehle jaisa parallel chalana aur `TERRATEST_BINARY` se `terraform`/`tofu` switch karna.
* `TerraformDir:    "../examples/basic", #B`: Yeh hai asal tabdeeli! Comment `#B` ke mutabiq kisi example ko test karne ke liye bas Terratest ko us directory ki taraf ishara karana hota hai.
* `Vars: map[string]interface{}{ "test_input": "test", #C }`: Comment `#C` wazeh karta hai ke ab yahan jo variables pass honge woh **root module ke nahi, balkay us khaas example ke** honge.
* `defer terraform.Destroy` aur `terraform.InitAndApply`: Cleanup aur launch ka wahi mehfooz tareeqa.
* `#D`: Comment `#D` ke mutabiq yahan apni assertions likhi jati hain—aur ek zaroori warning: agar aap ne upar `assert` import kiya aur neeche use na kiya, toh **Go error dega**.

Examples ko tests ke liye use karne ke zabardast faide:

* Mukhtalif use cases ke liye examples likhne ka mazeed **hausla (incentive)** milta hai.
* Extra bonus: agar koi naya code aap ki purani examples ko tod de, toh aap ko **foran pata chal jata hai**.
* Module ke users ko kaam shuru karne ke liye behtareen buniyaad aur yeh bharosa milta hai ke modules sahi chalenge.
* **Tests khud sada ho jate hain:** Kyunki examples poora Terraform code hoti hain, aap test ke liye zaroori bahari resources seedha un examples ke andar hi bana sakte hain. Aap **data sources** use kar ke zaroori inputs ki tadaad kam kar sakte hain ya test ke liye makhsoos **custom outputs** bana sakte hain—**bina apne asli main module ko gandha (pollute) kiye baghair**.

#### Listing 9.13 Terratest Makefile Changes

Yeh code aap ko apne project/module ki root directory mein maujood **`Makefile`** ke andar shamil karna hai.

```makefile
TERRATEST_FILES:=$(wildcard terratest/*_test.go) #A
GO_TEST_OPTS:= #B

#
# Terratest
#

terratest/go.mod: #C
	cd terratest && \ #D
	go mod init ModuleTests #E

terratest/go.sum: tests/go.mod $(TERRATEST_FILES) #F
	cd tests && \
	go mod tidy #G

.PHONY: terratest #H
terratest: terratest/go.sum #I
	cd terratest && \
	TERRATEST_BINARY=$(TF_BINARY) go test -v -timeout 60m $(GO_TEST_OPTS) #J

#A This finds all of the test files and stores them in a variable for later.
#B This is an empty variable that can be overridden by the user to pass custom options to the Go test command.
#C Without the .Phoney target, this command will only run if the file doesn't exist.
#D We need to be inside of our tests directory to run this and other Go testing command.
#E Since we're not planning on publishing this as a reusable Go module we can hardcode a name here.
#F This target depends on our test files and the go.mod file, so it will rerun only if either change.
#G This command will update the go.sum file with the latest versions of our dependencies.
#H This target is marked as phony so it will always run.
#I Here we depend on the go.sum file, which itself depends on go.mod.
#J We pass through our binary and our test options to both can be overridden by the user. Notice the timeout as well.
```

**Chalanay ka tareeqa:** Root directory mein ja kar seedha yeh command chalayi jati hai:

```bash
make terratest

```

Aur agar koi user sirf ek makhsoos test (maslan `TestExample`) chalana chahe, toh woh `GO_TEST_OPTS` ko override kar ke yeh command chalata hai:

```bash
make terratest GO_TEST_OPTS="-run TestExample"
```

*(Chhoti si zaroori technical yaad-dihani: is listing mein writer ke haath se do jagah directory naam alag likh gaya hai—`terratest/go.sum: tests/go.mod $(TERRATEST_FILES)` aur us ke neeche `cd tests &&`, jabke upar-neeche baqi sab jagah `terratest/` hai. Asli Makefile mein dono jagah ek hi naam yaani `terratest` rakhna zaroori hai taake `make` fail na ho, aur `#A`-`#J` inline comments bhi asli Makefile mein alag lines par ya hata kar likhne chahiye kyunki Make shell commands ke saath `#` ka raw behaviour mukhtalif ho sakta hai.)*

Is Makefile ki har ek line ko asani se samjhein:

* `TERRATEST_FILES:=$(wildcard terratest/*_test.go) #A`: `terratest/` folder ke andar jitni bhi `*_test.go` files hain un sab ko dhoondh kar `TERRATEST_FILES` variable mein jama kar leta hai (comment `#A`).
* `GO_TEST_OPTS:= #B`: Ek khaali variable rakha gaya hai taake user zaroorat padne par bahar se apni marzi ke Go test flags pass kar sake (comment `#B`).
* `#` / `# Terratest` / `#`: Sirf saaf-suthri heading comment.
* `terratest/go.mod: #C`: Yeh ek file target hai; comment `#C` ke mutabiq (jisme spelling `.Phoney` likhi hai, matlab `.PHONY` hai) `.PHONY` na lagane ki wajah se yeh command sirf tab chalegi jab **`terratest/go.mod` file maujood na ho**.
* `cd terratest && \ #D`: Go testing commands chalane ke liye humein `terratest` folder ke andar jana zaroori hai (comment `#D`); `\` ka matlab hai ke command agli line par jaari hai.
* `go mod init ModuleTests #E`: Comment `#E` ke mutabiq kyunki hum in tests ko kisi reusable Go module ke taur par publish nahi karne wale, is liye yahan koi bhi naam (jaise `ModuleTests`) seedha hardcode kar sakte hain.
* `terratest/go.sum: tests/go.mod $(TERRATEST_FILES) #F`: Yeh target `go.mod` aur saari test files par depend karta hai—is liye yeh dobara sirf tab chalega jab un mein se koi file badle (comment `#F`).
* `cd tests && \` aur `go mod tidy #G`: Folder mein ja kar `go.sum` ko dependencies ke taaza versions ke saath update karta hai (comment `#G`).
* `.PHONY: terratest #H`: Is target ko phony mark kiya gaya hai taake `make terratest` **hamesha** chale, chahe koi `terratest` naam ka folder maujood hi kyun na ho (comment `#H`).
* `terratest: terratest/go.sum #I`: `terratest` chalne se pehle `terratest/go.sum` tayar hona zaroori hai, aur `go.sum` khud `go.mod` par depend karta hai (comment `#I`).
* `cd terratest && \` aur `TERRATEST_BINARY=$(TF_BINARY) go test -v -timeout 60m $(GO_TEST_OPTS) #J`: Yahan `TF_BINARY` (jo pichle chapters ki Makefile mein `terraform`/`tofu` switch karta hai) `TERRATEST_BINARY` ko diya jata hai, `-v` se poora output, `-timeout 60m` se 1 ghante ka mehfooz timeout, aur aakhir mein user ke diye hue custom `$(GO_TEST_OPTS)` chalaye jate hain (comment `#J`).

Ab koi bhi **`make terratest`** chala kar hamare saare pasandeeda options ke saath tests chala sakta hai; agar test files update hon toh `go mod tidy` khud chal padega, aur pichle chapters wale tareeqe se **OpenTofu aur Terraform** ke beech switch bhi ho jayega *(text mein writer ne zaban phisalne se "OpenTofu and Terratest" likh diya hai, jabke asal murad OpenTofu aur Terraform hai)*.

Writer kehte hain ke hum is se bhi ek qadam aage ja kar apne template mein ek basic test skeleton daal sakte hain. Is se jo log Go ya Terratest se zyada waqif nahi hain, un ke liye tests likhne ki mushkil (barrier) bohot kam ho jati hai—woh dekh sakte hain ke bas chhoti si chand tabdeeliyan kar ke asli faida hasil kiya ja sakta hai. Saath mein ache comments lagana shuru karne walon ki bohot madad karta hai.

#### Listing 9.14 Terratest Basic Test Template

Yeh template file aap ke module/template ke **`terratest/`** folder ke andar **`_test.go`** ke naam se rakhi jati hai (maslan `terratest/basic_test.go`, taake `TerraformDir: "../examples/basic"` sahi point kare—note karein yahan `package test` singular likha gaya hai).

```go
package test

import (
	"os"
	"testing"

	"github.com/gruntwork-io/terratest/modules/terraform"
)

func TestTerraformBasicExample(t *testing.T) {
	t.Parallel()

	// Allow the TerraformBinary option to be changed by users. #A
	// This makes it possible to switch to tofu easily. #A
	terraformBinary := os.Getenv("TERRATEST_BINARY") #B
	if len(terraformBinary) <= 0 { #B
		terraformBinary = "terraform" #B
	} #B

	terraformOptions := terraform.WithDefaultRetryableErrors(t, &terraform.Options{

		// Point this at the specific module or example to test.
		TerraformDir: "../examples/basic", #C

		// Switch between Terraform binaries.
		TerraformBinary: terraformBinary,

		Vars: map[string]interface{}{
			// Input Variables go here. #D
			// "test_input": testInput, #E
		},
	})

	// Run terraform destroy after all other test code has run, even with errors.
	defer terraform.Destroy(t, terraformOptions)

	// Run terraform apply immediately.
	terraform.InitAndApply(t, terraformOptions)

	// Get any outputs from Terraform. #F
	// testOutput := terraform.Output(t, terraformOptions, "test_output") #F
 #F
	// Run assertions to confirm that outputs are what you expect. #F
	//assert.Equal(t, testInput, testOutput) #F
}

#A Notice how there are a lot of comments here: this will make it easier for new developers to create tests.
#B By putting this switch in our test template we make sure it's always present.
#C We're pointing to the basic example here.
#D We don't just have a comment, we also have an example to help developers get started.
#E Note that this won't work, it's just an example of how to pass a variable.
#F Even though our example doesn't have an output or assertion yet, we provide the structure for the developer to fill in.
```

**Chalanay ka tareeqa:** Comments (`#A`-`#F`) hata kar, agar aap `assert` line uncomment karein toh upar `"[github.com/stretchr/testify/assert](https://github.com/stretchr/testify/assert)"` bhi import karein, aur root directory se **`make terratest`** chalayein (ya `terratest/` folder mein `go test -v`).

Is template ki har line aur comment ka maqsad samjhein:

* `package test` aur imports: Sirf buniyadi `os`, `testing`, aur `terratest/modules/terraform` import kiye gaye hain (kyunki abhi `assert` comment out hai, agar import kar ke use na karte toh Go error deta).
* `func TestTerraformBasicExample(t *testing.T) {` aur `t.Parallel()`: Basic example test function jo parallel chal sakta hai.
* `// Allow the TerraformBinary...` (`#A`): Comment `#A` dhyan dilata hai ke template mein khoob comments rakhe gaye hain taake naye developers ko tests banana aasan lage.
* `terraformBinary := os.Getenv(...)` block (`#B`): Comment `#B` ke mutabiq is switch ko seedha template mein daal kar yeh pakka kiya gaya hai ke yeh har naye test mein hamesha maujood rahega.
* `terraformOptions := terraform.WithDefaultRetryableErrors(...)`: Safe retry options ke saath settings object.
* `TerraformDir: "../examples/basic", #C`: Comment `#C` batata hai ke yeh `examples/basic` ki taraf ishara kar raha hai.
* `TerraformBinary: terraformBinary,`: Switch ki hui binary.
* `Vars: map[string]interface{}{ // Input Variables go here. #D // "test_input": testInput, #E }`: Comment `#D` ke mutabiq sirf comment nahi balkay ek misal bhi di hai, aur `#E` batata hai ke yeh comment wali line seedha chalegi nahi (kyunki `testInput` define nahi hai)—yeh sirf yeh dikhane ke liye hai ke variable kaise pass karte hain.
* `defer terraform.Destroy(...)` aur `terraform.InitAndApply(...)`: Wazeh comments ke saath cleanup aur launch commands.
* `// Get any outputs...` aur `// Run assertions...` (`#F`): Comment `#F` ke mutabiq chahe abhi basic example mein koi output ya assertion na ho, phir bhi developer ke bharne ke liye pehle se dhancha (structure) rakh diya gaya hai.

Writer batate hain ke `TerraformInDepth` GitHub organization mein maujood example template mein yeh saari tabdeeliyan pehle hi shamil hain.

## 9.3.6 Testing With CI

*(Chhoti si wazahat: bheje gaye book text mein writer ne `9.3.3` ke baad seedha `9.3.6` number diya hai—numbering ko bilkul as-it-is rakha gaya hai.)*

Ab jab hamare tests likhe ja chuke hain, humein yeh pakka karna hai ke woh **hamesha chalein**. Iska sab se aasan tareeqa yeh hai ke apne tests ko apne **CI (Continuous Integration) system** mein shamil kar dein.

#### Listing 9.15 Terratest With GitHub Actions

Yeh workflow file aap ko apni repository ke andar **`.github/workflows/`** directory mein banani hai (maslan `.github/workflows/terratest.yml`).

```yaml
name: Terratest

on:
  push:
  pull_request:

jobs:
  terratest:
    strategy:
      matrix: #A
        engine: ["opentofu", "terraform"]
        version: ["1.6", "1.7", "1.9"]
        experimental: [false]
        include:
- version: "1.9"
            engine: "opentofu"
            experimental: true
- version: "1.9"
            engine: "terraform"
            experimental: false

    continue-on-error: ${{ matrix.experimental }}
    runs-on: ubuntu-latest
    steps:
- uses: actions/checkout@v4

- name: Install Terraform
        uses: hashicorp/setup-terraform@v3
        if: ${{ matrix.engine == 'terraform' }}
        with:
          terraform_version: ${{ matrix.version }}

- name: Install OpenTofu
        uses: opentofu/setup-opentofu@v1
        if: ${{ matrix.engine == 'opentofu' }}
        with:
          tofu_version: ${{ matrix.version }}

- name: Run Terratest
        run: make terratest TF_ENGINE=${{matrix.engine}} #B

#A We want to test both Terraform and OpenTofu, and we want to test multiple versions of each.
#B Since our makefile and test uses the same TF_ENGINE variable to switch between engines we can include it here.
```

**Chalanay ka tareeqa:** File ko `.github/workflows/terratest.yml` ke naam se save, commit, aur GitHub par push kar dein (asli YAML file mein `- version:`, `- uses:`, aur `- name:` lines ko unke parent `include:` aur `steps:` ke neeche sahi 2-space YAML indentation dena laazmi hai). Is ke baad har **`push`** aur **`pull_request`** par yeh khud-ba-khud GitHub Actions mein chal jayegi.

Is workflow ki har line ka matlab samjhein:

* `name: Terratest`: GitHub Actions mein is workflow ka naam.
* `on:` / `push:` / `pull_request:`: Jab bhi code push ho ya Pull Request khule/update ho, yeh workflow chal padegi.
* `jobs:` / `terratest:` / `strategy:` / `matrix: #A`: Comment `#A` batata hai ke hum **Terraform aur OpenTofu dono** ko aur un ke **kai alag versions** ko ek hi baar mein test karna chahte hain.
* `engine: ["opentofu", "terraform"]`, `version: ["1.6", "1.7", "1.9"]`, `experimental: [false]`: Yeh tamam combinations bana kar har ek ke liye alag runner job chalayega (`experimental: false` matlab failure se CI fail maana jayega).
* `include:` ke do blocks: Khas overrides shamil kiye gaye hain—OpenTofu `1.9` ko `experimental: true` rakha gaya hai aur Terraform `1.9` ko `experimental: false`.
* `continue-on-error: ${{ matrix.experimental }}`: Agar koi combination `experimental: true` ho aur fail ho jaye, toh bhi poori pipeline laal kar ke rukti nahi.
* `runs-on: ubuntu-latest`: Ubuntu Linux runner par chalta hai.
* `steps:` / `- uses: actions/checkout@v4`: Repo ka code runner par download karta hai.
* `Install Terraform`: Sirf tab chalta hai jab `matrix.engine == 'terraform'` ho; official `hashicorp/setup-terraform@v3` se `matrix.version` install karta hai.
* `Install OpenTofu`: Sirf tab chalta hai jab `matrix.engine == 'opentofu'` ho; official `opentofu/setup-opentofu@v1` se `matrix.version` install karta hai.
* `Run Terratest` aur `run: make terratest TF_ENGINE=${{matrix.engine}} #B`: Hamari Makefile command ko `TF_ENGINE` pass kar ke tests chalata hai (comment `#B` batata hai ke Makefile aur test wahi variable switch karne ke liye istemal karte hain—note: Listing 9.13 mein hum ne `TF_BINARY` dekha tha, jabke pichle chapters ki poori Makefile mein `TF_ENGINE` us `TF_BINARY` ko set karta hai).

**Is workflow ka bada masla (jab kai test functions hon):**
Agar project mein sirf **ek hi test function** ho (beshak us ke andar dher saari assertions hon), toh pichla workflow badi aasani se chal jata hai. Lekin jaise hi aap ke paas **ek se zyada test functions** aate hain, toh **do bade masle** khade ho jate hain:

1. Ya toh aap saare tests ek hi waqt par chalne dein, jis se un sab ke **console logs aapas mein khichdi (mix)** ban jate hain aur debugging mushkil ho jati hai.
2. Ya aap concurrency ko `1` kar ke ek-ek kar ke chalayein, jis se tests chalne mein **bohot zyada lamba waqt** lagta hai.

**Real-world misal — AWS RDS:** Writer **AWS Relational Database Service (RDS)** ki misal dete hain jo un resources ka sab se mashhoor chehra ("poster child") hai jo banne aur mitne mein had se zyada waqt lete hain—taqreeban **45 minute ka poora cycle time**! Agar aap ke paas 4 alag examples hain jo test karni hain, toh:

* Ya toh 4 jobs ek hi console mein ikathi messages bhej kar ghalti dhoondhna behad mushkil kar dengi;
* Ya phir **3 ghante ka lamba test cycle** (4 × 45 min) jhelna padega!

Dono hi tareeqe behtar nahi hain. Khushkismati se hamare paas behtar hal hai: Go testing CLI mein **ek makhsoos test chalane** ka flag (`-run`) hota hai! Hum usay apni Makefile ke `GO_TEST_OPTS` variable ke saath jod sakte hain, aur phir usay apni GitHub Actions **matrix strategy** mein ek nayi **`test`** field bana kar daal sakte hain—is se GitHub Actions har test function ko bilkul **alag aur azaad (independent) job** mein chalayega!

#### Listing 9.16 Terratest With GitHub Actions Strategy Matrix

Yeh aap ki usi **`.github/workflows/terratest.yml`** file ka behtar (updated) version hai.

```yaml
name: Terratest

on:
  push:
  pull_request:

jobs:
  terratest:
    strategy:
      matrix:
        engine: ["opentofu", "terraform"]
        version: ["1.6", "1.7", "1.8"]
        experimental: [false]
        test: [BasicTest, LambdaTest, ECSTest, Ec2Test] #A

        include:
- version: "1.9"
            engine: "opentofu"
            experimental: true
            test: [BasicTest, LambdaTest, ECSTest, Ec2Test] #B
- version: "1.9"
            engine: "terraform"
            experimental: false
            test: [BasicTest, LambdaTest, ECSTest, Ec2Test] #C

    continue-on-error: ${{ matrix.experimental }}
    runs-on: ubuntu-latest
    steps:
- uses: actions/checkout@v4

- name: Install Terraform
        uses: hashicorp/setup-terraform@v3
        if: ${{ matrix.engine == 'terraform' }}
        with:
          terraform_version: ${{ matrix.version }}

- name: Install OpenTofu
        uses: opentofu/setup-opentofu@v1
        if: ${{ matrix.engine == 'opentofu' }}
        with:
          tofu_version: ${{ matrix.version }}

- name: Run Terratest
        run: make terratest TF_ENGINE=${{matrix.engine}} GO_TEST_OPTIONS=”-run ${{matrix.test}}” #D

#A Add our test cases as another matrix item.
#B Unfortunately we have to duplicate the test cases in our include section.
#C This means duplicating it here as well.
#D Now we pass the test cases through to our make command.
```

**Chalanay ka tareeqa:** File ko `.github/workflows/terratest.yml` mein save kar ke commit/push karein. *(Teen ahem asli-duniya wali yaad-dihaniyan jo file lagate waqt dhyan mein rakhein: (1) YAML indentation `- version:`, `- uses:`, `- name:` ke liye 2 spaces andar sahi karein; (2) `run:` line par writer ne `GO_TEST_OPTIONS` likha hai jabke Listing 9.13 ki Makefile mein naam `GO_TEST_OPTS` tha, aur seedhe quotes `"` ke bajaye curly quotes `”` aa gaye hain—asli workflow mein dono ek jaise aur seedhe quotes `"` hone chahiye; (3) Go ka `-run` flag substring match karta hai, is liye `BasicTest` wagaira naamon ka asli Go function ke naam mein hona zaroori hai.)*

Is updated file mein pichli Listing 9.15 ke muqable mein kya khaas tabdeeli hai:

* `version: ["1.6", "1.7", "1.8"]`: `1.9` ko yahan se hata kar sirf `include:` mein rakha gaya hai.
* `test: [BasicTest, LambdaTest, ECSTest, Ec2Test] #A`: Comment `#A` ke mutabiq hamare chaaron test cases ko ek nayi matrix item bana kar daal diya gaya hai.
* `include:` ke dono blocks mein `test: [BasicTest, LambdaTest, ECSTest, Ec2Test]` (`#B` aur `#C`): Comment `#B` aur `#C` batate hain ke afsos, humein yeh test cases ki list dono `include` sections mein dobara likhni (duplicate karni) padti hai taake `1.9` version par bhi saare test cases alag-alag chalein.
* `run: make terratest TF_ENGINE=${{matrix.engine}} GO_TEST_OPTIONS=”-run ${{matrix.test}}” #D`: Comment `#D` batata hai ke ab matrix se aaya hua ek ek test naam `-run` flag ke zariye `make` command ko pass kar diya jata hai.

Bas itna hi! Ab har aane wali Pull Request par aap ka har test, Terraform aur OpenTofu ke har supported version par alag-alag saaf logs ke saath chalega. Agar kahin kuch toot jaye, toh aap ko seedha apni Pull Request ke andar nazar aa jayega—bilkul waise hi jaise chapter 7 ke baqi checks mein hota tha.

## 9.3.7 Terratest And Copilot

**GitHub Copilot** un naye AI tools ki lehar ka hissa hai jo large language models (LLMs) use kar ke developers ko code likhne ke mashware dete hain. Isay buniyadi taur par ab tak ka **"sab se advanced autocomplete tool"** kaha ja sakta hai. Copilot ko GitHub (`[https://github.com/features/copilot](https://github.com/features/copilot)`) par on kiya ja sakta hai aur yeh zyadatar mashhoor IDEs (code editors) ke saath jud jata hai.

**LLMs kaise kaam karte hain?** Yeh bohot bade datasets ko advanced algorithms aur model training ke saath mila kar banaye jate hain. Inhein aise design kiya jata hai ke yeh input (jise **prompt** kehte hain) le kar matlooba jawab ka apna **behtareen andaza (best guess)** wapas dein. Halaanke yeh aam baton mein acha andaza laga lete hain, lekin yeh un kaamon par **kahin behtar** chalte hain jo in ke training data mein khoob maujood hon. Writer ke waqt (at the moment) Copilot Terraform par itna zabardast nahi hai (halaanke shandaar comments likh leta hai), lekin is ke dataset mein **Go ke bohot zyada examples** maujood hone ki wajah se yeh Go mein kahin behtar kaam karta hai.

Un teams aur developers ke liye jo abhi Go seekh rahe hain, Copilot ek kamaal ka tool sabit ho sakta hai—khaas taur par jab isay hamare "examples ko tests ke taur par use karne" wale tareeqe ke saath milaya jaye. **Copilot Chat** use karte waqt aap ka prompt aur aap ke editor mein **khuli hui windows/files** dono model ko bheji jati hain, aur woh unhein dekh kar jawab deta hai.

Chalein, section 9.3.2 wali bilkul sada Terraform misal (Listing 9.9) ko window mein khol kar Copilot Chat ko yeh prompt bhejte hain:

> `Write a test for this Terraform code using Terratest. As part of the test make sure the input variable and output variable match.`

Is prompt ke jawab mein Copilot ek tayar test suite bana kar dega. (Ahem baat: LLMs lagatar update hote rehte hain, is liye ho sakta hai ke aap ka nateeja bilkul 100% writer jaisa na ho, magar kaafi qareeb zaroor hoga.)

#### Listing 9.17 Copilot-Generated Test

Yeh code aap ko apni **`tests/`** ya **`terratest/`** directory mein **`_test.go`** ke naam se save karna hota hai (maslan `terratest/module_test.go`, jahan `../` par Listing 9.9 wali `main.tf` rakhi hai).

```go
package test

import (
    "testing"

    "github.com/gruntwork-io/terratest/modules/terraform"
    "github.com/stretchr/testify/assert"
)

func TestTerraformModule(t *testing.T) {
    // Define the input variable
    testInput := "example_input"

    terraformOptions := &terraform.Options{ #A
        // The path to where your Terraform code is located
        TerraformDir: "../",

        // Variables to pass to our Terraform code using -var options
        Vars: map[string]interface{}{
            "test_input": testInput, #B
        },
    }

    // This will run `terraform init` and `terraform apply` and fail the test if there are any errors
    defer terraform.Destroy(t, terraformOptions) #C
    terraform.InitAndApply(t, terraformOptions)

    // Check if the output variable "test_output" matches the input variable "test_input"
    testOutput := terraform.Output(t, terraformOptions, "test_output") #D
    assert.Equal(t, testInput, testOutput)
}
#A Copilot is using the base Options, rather than the WithDefaultRetryableErrors options.
#B Copilot did figure out our test_input name.
#C Just like in our examples, Copilot is using defer to destroy the resources after the test.
#D Copilot also figured out our output name.
```

**Chalanay ka tareeqa:** Inline `#A`-`#D` comments hata kar, us directory mein `go mod init`, `go mod tidy`, aur `go test -v` chalaya jata hai (ya root se `make terratest`).

Is Copilot ke banaye hue code ki har line dekhein:

* `package test` aur imports: `testing`, `terratest/modules/terraform`, aur `assert` (yahan `os` nahi hai!).
* `func TestTerraformModule(t *testing.T)` aur `testInput := "example_input"`: Function bana kar ek sample string set ki.
* `terraformOptions := &terraform.Options{ #A`: Comment `#A` ghaur dilata hai ke Copilot ne seedha base `Options` use kiya hai, hamare pasandeeda **`WithDefaultRetryableErrors`** wrapper ko nahi.
* `TerraformDir: "../",`: Root module folder ka sahi rasta.
* `Vars: map[string]interface{}{ "test_input": testInput, #B }`: Comment `#B` ke mutabiq Copilot ne khud hi hamara `test_input` variable naam pehchan liya!
* `defer terraform.Destroy(t, terraformOptions) #C`: Comment `#C` batata hai ke hamari misalon ki tarah Copilot ne bhi `defer` ke saath destroy lagaya hai.
* `terraform.InitAndApply(t, terraformOptions)`: Init aur apply chala raha hai.
* `testOutput := terraform.Output(t, terraformOptions, "test_output") #D`: Comment `#D` ke mutabiq Copilot ne hamare output ka naam (`test_output`) bhi khud pehchan liya.
* `assert.Equal(t, testInput, testOutput)`: Input aur output match hone ki tasdeeq ki.

**Copilot ke is jawab mein 2 kamzoriyan:**

1. Hamara **OpenTofu aur Terraform ke beech switch** karne wala code (`TERRATEST_BINARY`) is mein **ghayab** hai—kyunki Copilot hamari is khaas sahulat (quality-of-life improvement) se waqif nahi hai aur shayad usay doosri jagahon par aisa nahi mila.
2. Hamare tajweez kiye hue **`terraform.WithDefaultRetryableErrors`** ke bajaye Copilot ne seedha sada **`terraform.Options`** object istemal kiya hai.

Writer kehte hain ke shayad alag prompt likh kar yeh dono cheezein theek karwayi ja sakti hain, magar phir aap ko har prompt mein yeh sab yaad rakhna padega. **Is se behtar tareeqa:** Copilot ko ek **"inspiration" (khayal/mashwara lene ke zariye)** ke taur par use karein—us ke banaye test function ke andar jhank kar dekhein ke kya cheez aap miss kar rahe the, aur phir un suggestions ko apne tayar kiye hue mazboot skeleton (Listing 9.14) mein adjust kar lein. Is tarah aap ke apne saare improvements bhi mehfooz rahenge aur LLM se nayi madad bhi mil jayegi.

Is ki taqat mazeed dekhne ke liye writer ek aur misal lete hain: woh purani example jahan hum yeh check karte hain ke koi **HTTP endpoint** khul raha hai ya nahi. Pehle us Terraform file ko editor mein kholein taake Copilot ko context mil jaye, aur phir yeh prompt dein:

> `Write a test for this Terraform code using Terratest. As part of this test ensure that the http endpoint is reachable. Utilize Terratest helpers to automatically retry.`

Copilot wahi sab kuch bana dega jo manga gaya hai, bas upar wali wahi limitations ke saath. Is liye OpenTofu/Terraform switching aur retryable default options ke liye aap ko is ki assertions utha kar apne skeleton mein daalni hongi.

#### Listing 9.18 Copilot-Generated Endpoint Test

Yeh file aap apni **`tests/`** ya **`terratest/`** directory mein **`_test.go`** ke naam se rakhte hain (jahan `../` par woh Terraform module/example ho jo `endpoint_url` output deta hai).

```go
package test

import (
    "testing"
    "time"

    "github.com/gruntwork-io/terratest/modules/http-helper"
    "github.com/gruntwork-io/terratest/modules/retry" #A
    "github.com/gruntwork-io/terratest/modules/terraform"
    "github.com/stretchr/testify/require" #B
)

func TestHttpEndpoint(t *testing.T) { #C
    // Define the terraform options #D
    terraformOptions := &terraform.Options{ #E
        TerraformDir: "../",
    }

    // Init and apply
    terraform.InitAndApply(t, terraformOptions)

    // Get output
    endpointUrl := terraform.Output(t, terraformOptions, "endpoint_url") #F

    // Define a maximum of 10 retries with a time between retries of 30 seconds
    maxRetries := 10 #G
    timeBetweenRetries := 30 * time.Second #G

    // Define the expected status code
    expectedStatusCode := 200

    // Verify that we get back a 200 OK with the expected text
    http_helper.HttpGetWithRetry(t, endpointUrl, nil, expectedStatusCode, "", maxRetries, timeBetweenRetries) #H
}
#A Note that this module is not actually used in the code.
#B This module is also not used.
#C When looking at this function note how similar it is to our test structure.
#D Copilot is nice enough to leave a lot of comments.
#E Here we lose our code to switch between OpenTofu and Terraform.
#F Copilot made an assumption that our endpoint would be in an output with this name.
#G Users might want to change these values to something more appropriate for their use case.
#H This can be really helpful for a developer who didn't know how to check endpoints in Go.
```

**Chalanay ka tareeqa:** Inline `#A`-`#H` annotations hatane, unused imports (`retry` aur `require`) nikalne, aur `defer terraform.Destroy(t, terraformOptions)` shamil karne ke baad hi `go mod init`, `go mod tidy`, aur `go test -v` chalana chahiye *(ghaur karein ke is Copilot code mein `defer terraform.Destroy` bhi ghayab hai—agar bina add kiye chala diya toh resources delete nahi honge!)*.

Is code ki har ek line ko ghaur se dekhein:

* `package test`, `"testing"`, `"time"`, `"[github.com/gruntwork-io/terratest/modules/http-helper](https://github.com/gruntwork-io/terratest/modules/http-helper)"`: `time` package retry ke darmiyan waqfa (`30 * time.Second`) dene ke liye hai, aur `http-helper` HTTP requests bhejne aur check karne ke liye.
* `"[github.com/gruntwork-io/terratest/modules/retry](https://github.com/gruntwork-io/terratest/modules/retry)" #A`: Comment `#A` batata hai ke yeh package import toh kar liya gaya hai magar neeche code mein kahin istemal nahi hua.
* `"[github.com/gruntwork-io/terratest/modules/terraform](https://github.com/gruntwork-io/terratest/modules/terraform)"`: Terratest Terraform module.
* `"[github.com/stretchr/testify/require](https://github.com/stretchr/testify/require)" #B`: Comment `#B` ke mutabiq yeh package bhi import hua hai magar istemal nahi hua.
* `func TestHttpEndpoint(t *testing.T) { #C`: Comment `#C` batata hai ke yeh function hamare apne test structure se kitna milta-julta hai.
* `// Define the terraform options #D`: Comment `#D` ke mutabiq Copilot itna meharban hai ke khoob ache comments likh deta hai.
* `terraformOptions := &terraform.Options{ #E` / `TerraformDir: "../",` / `}`: Comment `#E` batata hai ke yahan hum phir se apna OpenTofu aur Terraform switch karne wala code kho baithe (aur `WithDefaultRetryableErrors` bhi nahi hai).
* `terraform.InitAndApply(t, terraformOptions)`: Terraform apply chala kar resources banata hai.
* `endpointUrl := terraform.Output(t, terraformOptions, "endpoint_url") #F`: Comment `#F` batata hai ke Copilot ne khud hi yeh farz (assume) kar liya ke hamare endpoint ka address `"endpoint_url"` naam ke output mein hoga.
* `maxRetries := 10 #G` aur `timeBetweenRetries := 30 * time.Second #G`: Ziada se ziada 10 baar koshish karo aur har koshish ke beech 30 second ka waqfa rakho (comment `#G` ke mutabiq users apni zaroorat ke hisab se yeh values badalna chahenge).
* `expectedStatusCode := 200`: HTTP status code **`200` (OK)** ki umeed.
* `http_helper.HttpGetWithRetry(t, endpointUrl, nil, expectedStatusCode, "", maxRetries, timeBetweenRetries) #H`: Yeh line us website address par GET request bhejti hai, 200 jawab aur khaali text check karti hai, aur fail hone par 30-30 second ruk kar 10 baar dobara koshish karti hai (`nil` ka matlab hai koi custom TLS config nahi). Comment `#H` batata hai ke yeh us developer ke liye bohot madadgar hai jo pehle Go mein endpoint check karna nahi janta tha.

> **NOTE:** Is code mein ek ghalti hai, halaanke woh chhoti si hai aur zyadatar users ke liye khud hi hal ho jati hai: Copilot ne **`retry` package** import toh kiya hai lekin code mein kahin istemal nahi kiya (aur comment `#B` ke mutabiq `require` bhi unused hai). Go is maamle mein kaafi sakht hai aur unused import dekh kar **error** phenk deta hai—lekin zyadatar code editors file save karte waqt is masle ko khud pakad kar theek kar dete hain.

Aakhir mein writer yeh nateeja nikalte hain ke Copilot waqai bohot madadgar ho sakta hai: agar koi developer Go se zyada waqif na bhi ho, toh woh Copilot se mukhtalif assertions banwa kar apne test function mein copy kar sakta hai aur ek kaafi mazboot test suite khada kar sakta hai. Phir bhi, yeh 100% perfect nahi hai—is liye hamesha acha rehta hai ke aap ki team ka koi aisa member jo Go jaanta ho, Pull Requests ko review kare taake koi bhi chhupi hui ghalti pakdi ja sake.

---


# 9.4 Terraform Testing Framework

**Terraform testing framework** ko **Terraform** aur **OpenTofu ke version v1.6** mein pesh kiya gaya tha, aur us ke baad aane wali har release mein is mein naye features jode jate rahe hain. (Terraform v1.6.0 October 2023 mein release hua tha aur OpenTofu v1.6.0 January 2024 mein general availability par aaya tha.) Beshak yeh **Terratest** ke muqable mein kaafi naya hai, lekin is ke paas do bohot bade aur seedhe faide hain:

* Yeh seedha **Terraform ke andar hi bana hua (directly integrated)** hai—koi bahari tool ya alag language runtime nahi chahiye.
* Is mein tests likhne ke liye bilkul **pure HCL (HashiCorp Configuration Language)** istemal hoti hai.

HCL istemal karne ke faide bilkul saaf aur zahir hain: jo teams pehli baar Terraform seekh rahi hoti hain, unhein yeh kehna ke *"tests likhne ke liye saath mein Go programming language bhi seekho"* kaafi darawana aur mushkil (daunting) lag sakta hai. Halaanke native testing framework kuch naye HCL blocks (jaise `run`, `assert`, `variables`) zaroor shamil karta hai, magar yeh developers ke liye pehle se seekhi ja rahi zaban se koi badi chhalang (far leap) nahi hai—woh bohot jaldi isay pakad lete hain.

Iske ilawa, Terraform ke saath seedha judey hone (direct integration) ka ek aur chhupa hua magar zabardast (**subtle**) faida hai:

* **Terratest** ko yeh samajhne ke liye ke project mein kya hua, **outputs** par munhasar (depend) rehna padta hai (jab tak aap kisi value ko `output` block mein na likho, Terratest usay bahar se dekh nahi sakta).
* **Terraform testing framework** ke paas yeh kamaal ki taqat hai ke woh bina `output` banaye hi Terraform ke andar kisi bhi cheez ke attributes—jaise **resource ke attributes** aur yahan tak ke **`local` variables**—ko seedha access aur check kar sakta hai!

## 9.4.1 Hello World

Native **`terraform test`** command ke saath apna pehla test likhne ke liye writer wahi purana sada module use kar rahe hain jo section 9.3.1 (actually Listing 9.9, section 9.3.2) mein dekha tha: ek simple module jo ek input variable (`test_input`) leta hai, usay **`terraform_data`** resource ko pass karta hai, aur phir usi resource ke attribute se ek output (`test_output`) banata hai.

Terraform ke native tests hamare Go tests se thode mukhtalif hote hain:

* In ke liye hum seedha apni main directory (ya aam taur par `tests/` folder — jaisa neeche Listing 9.21 mein `tests/example.tftest.hcl` dikh raha hai, aur Terraform dono jagah yaani current directory aur `tests/` sub-directory dono mein test files dhoondhta hai) mein ek nayi file banate hain jis ka naam **`.tftest.hcl`** par khatam hota hai.
* *(Chhoti si 2026 maloomat: OpenTofu mein `.tftest.hcl` bilkul chalta hai, aur agar aap **`.tofutest.hcl`** file bhi rakhein toh OpenTofu usay `.tftest.hcl` par tarjeeh deta hai.)*
* Is file ke andar hum do naye blocks—**`run`** aur **`variables`**—use kar ke apna test define karte hain.
* **`run`** block ke andar hum **`assert`** block ke zariye apne checks (assertions) likhte hain.

#### Listing 9.19 Hello World Test

Yeh file aap ko apne **module ki main (root) directory** mein ya **`tests/`** folder ke andar **`.tftest.hcl`** ke naam se banani hai (maslan `tests/example.tftest.hcl`, jahan root mein Listing 9.9 wali `main.tf` maujood hai).

```hcl
variables { #A
  test_input = "test" #B
}

run "input_and_output_match" { #C

  assert { #D
    condition     = output.test_output == "test" #E
    error_message = "The output does not match the input." #F
  }
}

#A The variables block takes the module input variables in as parameters. It applies to all tests in the file.
#B This is our input variable, which we expect to match the output.
#C Each run block is a test.
#D Run blocks can have multiple assert blocks.
#E This is the condition we are testing.
#F This is the error message we will get if the condition is not met.
```

**Chalanay ka tareeqa:** Project ki root directory mein ja kar pehle initialize aur phir test command chalayein (HCL mein `#` comments pehle se hi valid hain, toh file seedhi chal jati hai):

```bash
terraform init
terraform test
```

Is code ki har ek line ko bilkul aasan tareeqe se samjhein:

* `variables { #A`: Yeh file-level `variables` block hai jo module ke input variables ko parameters ke taur par leta hai. Comment `#A` batata hai ke yeh is poori file ke andar maujood **saare tests (`run` blocks)** par lagta hai.
* `test_input = "test" #B`: Yeh hum apna input variable set kar rahe hain—aur hamari umeed yeh hai ke output bhi bilkul yehi `"test"` wapas aayega (comment `#B`).
* `}`: `variables` block band hua.
* `run "input_and_output_match" { #C`: Har `run` block apne aap mein **ek test** hota hai (comment `#C`), aur `"input_and_output_match"` us test ka insaanon ke padhne layak naam hai.
* `assert { #D`: Test ke andar check lagane wala block. Comment `#D` ke mutabiq ek hi `run` block ke andar aap **kai `assert` blocks** rakh sakte hain.
* `condition     = output.test_output == "test" #E`: Yeh woh asli shart (condition) hai jisay hum jaanch rahe hain—agar `true` ho toh test pass, agar `false` ho toh test fail (comment `#E`). Yahan check ho raha hai ke module ka `test_output` bilkul `"test"` ke barabar hai ya nahi.
* `error_message = "The output does not match the input." #F`: Agar upar wali condition poori na ho (`false` ho jaye), toh screen par yeh message dikh kar test fail hoga (comment `#F`).
* `}` aur `}`: Pehle `assert` block aur phir `run` block band hua.
* `#A` se `#F` tak aakhri lines: Writer ki wazahat.

**Har `run` block ka default kaam:** Har `run` block Terraform ke zariye hone wale ek action ko zahir karta hai. **By default**, yeh action **`apply`** hota hai (yani asli resources bana kar phir test khatam hone par destroy kar deta hai). Lekin aap **`command`** parameter use kar ke isay badal kar sirf **`plan`** bhi kar sakte hain!

#### Listing 9.20 Hello World Test Plan

Yeh wahi **`tests/example.tftest.hcl`** file hai jis mein hum ne **`command = plan`** shamil kar diya hai.

```hcl
variables {
  test_input = "test"
}

run "input_and_output_match" {

  command = plan #A

  assert {
    condition     = output.test_output == "test" #B
    error_message = "The output does not match the input."
  }
}

#A The default command is "apply". We can change it to "plan" to test the plan output.
#B This will fail because the plan can not create the resource to get the output from.
```

**Chalanay ka tareeqa:** Project ki root directory se wahi command chalayein:

```bash
terraform test
```

Is code mein naye hisse ko samjhein:

* `variables { test_input = "test" }`: Input variable set kar raha hai.
* `run "input_and_output_match" {`: Test shuru hua.
* `command = plan #A`: Default command `"apply"` hoti hai, magar comment `#A` ke mutabiq hum ne isay `"plan"` kar diya hai taake sirf plan ke nateeje ko test kiya ja sake (bina asli resource banaye).
* `assert { condition = output.test_output == "test" #B ... }`: Comment `#B` pehle hi khabardar kar raha hai ke **yeh test fail ho jayega!** Kyunki `terraform_data.this.output` ki value apply hone ke baad hi banti hai—`plan` step ke waqt woh resource asliyat mein bana hi nahi hota, is liye wahan se output nahi mil sakta.

Writer aham usool batate hain: `plan` ke saath kaam karte waqt hamesha yaad rakhein ke aap sirf **unhi cheezon ko access kar sakte hain jo plan ke dauran pehle se maujood (known) hon**. Agar aap plan ke dauran kisi aise module output ko padhne ki koshish karenge jo apply hone ke baad tay hoga, toh error aa jayega!

#### Listing 9.21 Plan “Unknown Condition” Output

Jab aap Listing 9.20 wali file par `terraform test` chalate hain, toh bilkul yeh output aata hai:

```text
% terraform test
tests/example.tftest.hcl... in progress
  run "input_and_output_match"... fail #A
╷
│ Error: Unknown condition value #B
│
│   on tests/example.tftest.hcl line 9, in run "input_and_output_match":
│    9:     condition     = output.test_output == "test"
│
│ Condition expression could not be evaluated at this time. This means you have executed a `run` block with `command = plan` and one of the values your condition depended on is not known until
│ after the plan has been applied. Either remove this value from your condition, or execute an `apply` command from this `run` block.
╵
tests/example.tftest.hcl... tearing down
tests/example.tftest.hcl... fail

Failure! 0 passed, 1 failed. #C

#A You can see here that the test failed.
#B This error means that there was a problem with your test, not the module itself.
#C You will always get a list of the passes and failures at the end.
```

Is error output ki har ek line ko aasani se samjhein:

* `% terraform test`: Terminal prompt (`%` aam taur par macOS/zsh ka nishan hai) par chali command.
* `tests/example.tftest.hcl... in progress`: Terraform ne is file ke tests chalane shuru kar diye hain.
* `  run "input_and_output_match"... fail #A`: Yeh test nakam (fail) ho gaya (comment `#A`).
* `╷` aur `╵`: Error dabbe (box) ki upar aur neeche ki borders.
* `│ Error: Unknown condition value #B`: Comment `#B` ek bohot qeemti baat batata hai—yeh error is baat ki nishani hai ke **masla aap ke module mein nahi, balkay aap ke test likhne ke tareeqe mein hai**, kyunki condition ki value abhi maloom hi nahi hai.
* `│   on tests/example.tftest.hcl line 9, in run "input_and_output_match":`: Ghalti ki exact jagah (file name, line number 9, aur run block ka naam).
* `│    9:     condition     = output.test_output == "test"`: Exact wahi line jahan ghalti pakdi gayi.
* `│ Condition expression could not be evaluated...`: Terraform saaf alfaz mein wajah aur dono hal samjha raha hai: aap ne `command = plan` chalaya hai jabke `output.test_output` apply hone se pehle pata nahi chal sakta—toh ya is value ko condition se hatao, ya is `run` block ko `apply` ke saath chalao.
* `tests/example.tftest.hcl... tearing down`: Har test file ke baad Terraform khud safai (teardown) wala marhala chalata hai.
* `tests/example.tftest.hcl... fail`: Is poori file ka nateeja fail raha.
* `Failure! 0 passed, 1 failed. #C`: Comment `#C` batata hai ke aakhir mein hamesha pass aur fail tests ki poori ginti (summary) milti hai.

Writer kehte hain ke is wajah se `plan` ke saath kaam karna kuch had tak mehdood (limited) ho jata hai kyunki bohot si values plan ke waqt tayyar nahi hotin. Phir bhi, `plan` bohot saari jagahon par kamaal kaam aata hai—khaas taur par jab aap resources ke banne ke baad milne wale attributes ke bajaye **woh values test kar rahe hon jo aap resources ko bhej (pass kar) rahe hain**.

## 9.4.2 Accessing Named Values

Native testing framework ke sab se zabardast (cool) features mein se ek yeh hai ke yeh aap ke module ke andar ki **saari values** ko dekh sakta hai—sirf unhein nahi jo aap ne `output` block mein bahar nikali hain! Resource ka poora path (address) de kar aap apne module ke run hone ke baad us se koi bhi value nikal sakte hain. Aur yeh sahulat sirf **resources** aur **data sources** tak mehdood nahi hai—aap is se apne **`local` variables** ko bhi check (validate) kar sakte hain!

#### Listing 9.22 Accessing Named Values

Yeh file aap apni **`tests/`** directory mein **`.tftest.hcl`** ke naam se rakhte hain (maslan `tests/example.tftest.hcl`, root mein maujood Listing 9.9 wale `main.tf` ke saath).

```hcl
variables {
  test_input = "test"
}

run "input_passed_to_resource" {
  assert {
    condition     = terraform_data.this.input == "test" #A
    error_message = "The resource parameter does not match the input."
  }
}

#A We are able to test the resource directly, not just through an output.
```

**Chalanay ka tareeqa:** Root directory se yeh command chalayein (yahan `command` nahi likha, is liye default `apply` chalega):

```bash
terraform test
```

Is code ki har line ka matlab samjhein:

* `variables { test_input = "test" }`: Module ko input variable `"test"` de raha hai.
* `run "input_passed_to_resource" {`: Test ka naam jo check kar raha hai ke input seedha resource tak sahi pahuncha ya nahi.
* `assert {`: Check shuru hua.
* `condition     = terraform_data.this.input == "test" #A`: Yahan dekhein—hum ne `output.test_output` nahi likha, balkay seedha **`terraform_data.this.input`** (resource ka androoni attribute) pakad kar check kar liya! Comment `#A` yehi khasiyat bata raha hai.
* `error_message = "The resource parameter does not match the input."`: Agar match na kare toh yeh error dikhayega.
* `}` aur `}`: Dono blocks band hue.

Is taqat ke zariye aap apne modules ki **androoni halat (internal state)** ko aise tareeqe se test kar sakte hain jo Terratest jaise tools se mumkin hi nahi—kyunki Terratest Terraform ke bahar baith kar usay lapet (wrap kar) ke chalata hai, jabke native framework seedha Terraform ke andar se chalta hai.

## 9.4.3 Mocks

**Mocks** ek naya feature hai jo **Terraform v1.7** mein pesh kiya gaya tha (aur writer ke likhte waqt yeh beta stage mein tha; **2026 ke taaza status** ke mutabiq Terraform mein `mock_provider` ab **generally available (GA)** ho chuka hai, aur **OpenTofu** mein mock providers **v1.8** mein shamil kiye gaye the).

**Mocks kaam kaise karte hain?** Mocks aap ke modules ke asli provider (jaise AWS) ko us provider ke ek **nakli (fake) version** se badal dete hain. Yeh nakli provider computed attributes ke liye nakli values wapas bhejta hai, lekin **asli infrastructure bilkul nahi banata**! Kyunki asli resources ban hi nahi rahe, is liye aap IaC testing ke dono sab se bade nuqsanon—**waqt (time)** aur **paise (money)**—se bach jate hain:

* Asli **RDS database** launch karne mein aadha ghanta (30 min) lag sakta hai.
* Ek nakli (mocked) RDS instance launch hone mein **ek second ka chhota sa hissa** lagta hai!

Mocks aap ka **logic test karne** ke liye zabardast hote hain, aur in ke zariye aap Terraform mein **unit tests** banane ke sab se zyada qareeb pahunch sakte hain.

#### Listing 9.23 Mocks

Yeh block aap apni **`.tftest.hcl`** file ke bilkul upar (top level par, jaise `tests/example.tftest.hcl` mein) likhte hain.

```hcl
mock_provider "aws" {} #A

#A Enabling mocks is as simple as adding a mock_provider block. Now all AWS resources will be mocked.
```

**Chalanay ka tareeqa:** Is line ko kisi `.tftest.hcl` test file mein `run` blocks ke saath shamil karein aur project root directory se `terraform test` chalayein (bina AWS credentials aur bina asli AWS bill ke!).

Is ek line ka matlab samjhein:

* `mock_provider "aws" {} #A`: Comment `#A` ke mutabiq mocks on karna bas itna hi aasan hai—sirf ek `mock_provider` block daal dene se ab is file ke saare **AWS resources** nakli (mocked) ban jayenge.

**Default mock values ka masla:**
Kyunki mocks nakli data wapas bhejte hain, woh aam taur par asli provider ki seedhi-saadhi adla-badli (swap-in replacement) nahi ban sakte. Jo data mocks se nikalta hai, woh shaz-o-nadir hi waisa hota hai jaisi aap asli infrastructure se umeed rakhte hain. **Data type** toh bilkul sahi wahi rahegi (number ki jagah number, list ki jagah list), magar un ki values ek khaas **default value** par set hoti hain (**Table 9.2** dekhein).

#### Table 9.2 Mock Value Defaults

| Type | Mock value |
| --- | --- |
| Numbers | 0 |
| Booleans | False |
| Maps | {} |
| Lists and Sets | [] |
| Objects | Attributes upar diye gaye defaults ke mutabiq banaye jaate hain |

Is table ki har line ka aasan matlab samjhein:

* **Numbers:** Koi bhi number wala attribute by default **`0`** return karega.
* **Booleans:** Koi bhi true/false wala attribute by default **`False`** (`false`) return karega.
* **Maps:** Koi bhi map attribute ek khaali map **`{}`** return karega.
* **Lists and Sets:** Koi bhi list ya set attribute ek khaali list/set **`[]`** return karega.
* **Objects:** Object ke andar jitne sub-attributes honge, woh upar diye gaye unhi rules ke mutabiq apne-apne default se khud ban jate hain.
* *(Chhoti si official docs yaad-dihani: book ke Table 9.2 mein **Strings** ki row shamil nahi thi, lekin official HashiCorp documentation ke mutabiq mocked **Strings** by default ek **8 characters ki random alphanumeric string** return karti hain.)*

Yeh default values kaafi mehdood (limiting) ho sakti hain, lekin khushkismati yeh hai ke aap apne test ke andar in defaults ko **apni marzi ki kisi bhi value se badal (override kar)** sakte hain. Terraform is ke liye **do alag-alag tareeqe** deta hai:

1. **Resource-type default value set karna:** Maslan poore test mein har `aws_subnet.id` ke liye ek default value tay kar dena (`mock_resource` / `mock_data`).
2. **Kisi ek makhsoos (specific) resource ki value override karna:** Sirf apne module ke andar kisi ek khaas named resource ya data source ki value badalna (`override_resource` / `override_data` / `override_module`).

**Pehla tareeqa — `mock_resource` aur `mock_data`:**
`mock_provider` block ke andar aap **`mock_resource`** aur **`mock_data`** blocks laga kar kisi bhi resource ya data type ke liye naye defaults set kar sakte hain. Yeh is test file mein us qism ke **saare resources/data sources** par asar dalta hai. Chalein dekhein ke chapter ke shuru wali **DNS dynamic name example** (Listing 9.2) ko mock kar ke kaise test kiya jata hai!

#### Listing 9.24 Mock Resources And Data Sources

Yeh file aap ko Listing 9.2 (`dns-dynamic/main.tf`) wale module folder ke andar **`tests/`** directory mein **`.tftest.hcl`** ke naam se banani hai (maslan `dns-dynamic/tests/dns.tftest.hcl`).

```hcl
mock_provider "aws" {
  mock_data "aws_region" { #A
    defaults = {
      name = "us-east-1"
    }
  }
}

run "dns_record_name" {

  command = plan #B

  variables {
    zone_id = "Z1234567890"
    records = ["127.0.0.1"]
    domain  = "example.com"
    name    = "my_test"
  }

  assert {
    condition     = aws_route53_record.main.name == "my_test.us-east-1.example.com" #C
    error_message = "Domain name not properly generated from region."
  }
}

#A Here we provide mock data for all of the tests in this file.
#B Since we testing what a parameter is going to be set to we can run a plan instead of an apply.
#C Now our domain will be generated with the region we set in our mock.
```

**Chalanay ka tareeqa:** `dns-dynamic/` root directory ke andar ja kar yeh commands chalayein:

```bash
terraform init -backend=false
terraform test
```

Is code ki har line ka aasan matlab samjhein:

* `mock_provider "aws" {`: AWS provider ko nakli banaya taake koi real AWS API call ya login na ho.
* `mock_data "aws_region" { #A` / `defaults = { name = "us-east-1" }` / `}`: Comment `#A` batata hai ke is file ke saare tests ke liye jab bhi koi `data "aws_region"` chalega, toh us ka default `name` hamesha **`"us-east-1"`** milega (na ke koi random 8-letter nakli string!).
* `run "dns_record_name" {`: Test shuru hua.
* `command = plan #B`: Comment `#B` ke mutabiq kyunki hum yeh test kar rahe hain ke `aws_route53_record.main.name` parameter kya **set hone wala hai**, is liye `apply` ki jagah sirf tez-tareen `plan` chalana kaafi hai!
* `variables { ... }`: DNS module ke chaaron zaroori input variables—`zone_id`, `records`, `domain`, aur `name`—nakli test values ke saath pass kiye gaye hain.
* `assert { condition = aws_route53_record.main.name == "my_test.us-east-1.example.com" #C ... }`: Ab dekhein hamara dynamic logic test ho gaya! `my_test` + mocked region `us-east-1` + `example.com` jud kar bilkul `"my_test.us-east-1.example.com"` banna chahiye (comment `#C`).
* `error_message`: Fail hone par wazeh paigham.

**Mock files ko dubara istemal karna (`tfmock.hcl`):**
Aap mocks ko alag-alag tests ke beech **reuse (dobara istemal)** bhi kar sakte hain—is ke liye unhein **`tfmock.hcl`** (yaani **`.tfmock.hcl`** extension wali) files mein define kiya jata hai. Is tareeqe mein aap `mock_resource` aur `mock_data` blocks ko file ke seedha top level par likhte hain (bina `mock_provider` ke lapete), aur phir unhein apne alag-alag tests mein import kar lete hain.

#### Listing 9.25 Mock Files

Yeh file aap ko **`tests/aws/`** directory ke andar **`.tfmock.hcl`** ke naam se banani hai (maslan `tests/aws/region.tfmock.hcl`, taake agli Listing 9.26 mein `source = "./tests/aws/"` isay utha sake).

```hcl
mock_data "aws_region" { #A
  defaults = {
    name = "us-east-1"
  }
}

#A All mocks in this file will be loaded when imported. It's possible to build up a library of mocks this way.
```

**Chalanay ka tareeqa:** Yeh file akeli nahi chalti; agli **Listing 9.26** ke zariye `.tftest.hcl` mein import ho kar **`terraform test`** chalane par load hoti hai.

Is code ka matlab:

* `mock_data "aws_region" { #A`: Seedha top level par `aws_region` data source ka mock bana diya. Comment `#A` batata hai ke jab yeh file import hogi toh is mein likhe saare mocks load ho jayenge—is tarah aap apne mocks ki ek poori **library** khadi kar sakte hain!
* `defaults = { name = "us-east-1" }`: Default region `"us-east-1"` tay kiya.

Ab file ban gayi toh isay include (import) karne ke baare mein ek **bohot dilchasp aur aham baat**: Terraform aap ko kisi ek akeli mock file ko import karne ki ijazat **nahi** deta! Is ke bajaye `source` ke taur par ek **directory (folder)** ki umeed karta hai, aur phir us folder ke andar rakhi **saari mock files** ko ek saath load kar leta hai.

#### Listing 9.26 Importing Mock Files

Yeh code aap apni **`.tftest.hcl`** test file ke upar likhte hain (maslan `tests/dns.tftest.hcl`), jab project root mein `tests/aws/` folder ke andar `.tfmock.hcl` files rakhi hon.

```hcl
mock_provider "aws" {
  source = "./tests/aws/" #A
}

#A The source has to be a directory, not a file, and all files in the directory will be loaded as mocks.
```

**Chalanay ka tareeqa:** Project ki root directory se `terraform test` chalayein (kyunki path `./tests/aws/` project root ke hisab se hai).

Is code ki har line ka matlab:

* `mock_provider "aws" {`: AWS provider mock shuru.
* `source = "./tests/aws/" #A`: Comment `#A` ke mutabiq `source` hamesha ek **directory** honi chahiye, akeli file nahi—aur us directory ki saari `.tfmock.hcl` files khud-ba-khud mocks ke taur par load ho jayengi.

**Doosra tareeqa — `override_resource`, `override_data`, aur `override_module`:**
Data badalne ka aakhri tareeqa yeh teen override blocks hain. Inhein aap **teen alag jagahon (scopes)** par rakh sakte hain, aur har jagah ka asar alag hota hai:

* **`mock_provider` block ke andar:** Sirf tab istemal honge jab woh mock provider ittefaq se (happens to) us resource ya data source ko bana raha ho.
* **Test file ke top level par:** Us file ke **har ek `run` block** par asar dalenge.
* **Kisi khaas `run` block ke andar:** Sirf usi ek `run` block par asar dalenge (baqi tests par koi farq nahi padega).

#### Listing 9.27 Overrides And Scope

Yeh file aap **`dns-dynamic/tests/`** directory mein **`.tftest.hcl`** ke naam se save kar sakte hain (maslan `dns-dynamic/tests/dns_override.tftest.hcl`).

```hcl
mock_provider "aws" {}

run "dns_record_name" {

  command = plan

  override_data { #A
    target = data.aws_region.current #B
    values = {
      name = "us-east-1"
    }
  }

  variables {
    zone_id = "Z1234567890"
    records = ["127.0.0.1"]
    domain  = "example.com"
    name    = "my_test"
  }

  assert {
    condition     = aws_route53_record.main.name == "my_test.us-east-1.example.com" #C
    error_message = "Domain name not properly generated from region."
  }
}

#A Rather than changing the default for every data source we can target a specific one.
#B This is the path to the exact resource we want to override.
#C Now our domain uses our region.
```

**Chalanay ka tareeqa:** `dns-dynamic/` root directory se chalayein:

```bash
terraform init -backend=false
terraform test
```

Is code ke har aham hisse ka matlab samjhein:

* `mock_provider "aws" {}`: Bilkul sada AWS mock provider (is mein koi default nahi set kiya).
* `run "dns_record_name" {` aur `command = plan`: Ek test jo sirf `plan` mode mein chal raha hai.
* `override_data { #A`: Comment `#A` batata hai ke is data source type ke sabhi instances ka default badalne ke bajaye, hum sirf **ek khaas data source** ko nishana (target) bana rahe hain.
* `target = data.aws_region.current #B`: Exact us data source/resource ka poora address jisay hum override karna chahte hain (comment `#B`).
* `values = { name = "us-east-1" }`: Notice karein ke `mock_data` mein hum ne **`defaults`** likha tha, jabke `override_data` mein hum **`values`** likhte hain! Yahan sirf is `run` block ke liye region `"us-east-1"` ban gaya.
* `variables { ... }` aur `assert { ... #C }`: Input de kar verify kiya ke domain naam `"my_test.us-east-1.example.com"` bana ya nahi (comment `#C`).

**Mocks ki kamzoriyan aur sahi istemal:**
Mocks logic test karne ka lajawab tareeqa hain, lekin in ke **apne nuqsanaat (drawbacks)** bhi hain:

* Jitne zyada pechida (complex) aap ke modules honge, unhein sahi test karne ke liye mock data manage karna utna hi mushkil hota jayega.
* Aasani se woh muqaam aa sakta hai jahan aap itna zyada nakli data khud likh rahe hon ke aap ke tests **asli duniya ke halaat se kat (detach ho)** jayein!
* **Real-world khatra:** Farz karein aap ne maan liya (assume kiya) ke kisi attribute ki value sirf ek khaas format mein aa sakti hai; magar agar provider ne asliyat mein woh format badal diya aur aap ne apne mocks update nahi kiye, toh aap ke tests **woh change pakad nahi payenge**.
* **Sunehri hidayat:** Jab bhi kisi aise provider ka **major version upgrade** karein jis ke aap ne mocks bana rakhe hain, toh apne mocks ko dobara review zaroor karein taake tasalli ho jaye ke woh naye provider se match karte hain.
* **Mocks ka asli maqsad:** Mocks ko apne integration tests ki **mukammal jagah (replacement)** ke taur par nahi, balkay un ke **saathi (supplement)** ke taur par unit tests ke liye istemal karein. Hamesha apne pure integration tests asli infrastructure par chalana pakka karein; mocks ko sirf edge cases ya code ke chhote hisson ko test karne ke liye lagayein jo dher saara real infrastructure launch kar ke check karna mushkil hota hai.

## 9.4.4 Building On Examples

Jaisa hum ne Terratest section mein baat ki thi, apne project ke liye asli **examples** ko test cases ke taur par use karne ke bohot saare faide hain. Chahe aap Terraform testing framework use karein ya Terratest, yeh faide bilkul wahi rehte hain—asli farq sirf is baat mein hai ke unhein **lagoo (implement)** kaise kiya jata hai.

Afsos, Terraform is kaam ko Terratest jitna aasan nahi banata:

* Jab aap native Terraform testing framework use karte hain, toh Terraform yeh maan kar chalta hai ke aap ke tests hamesha **usi folder mein rakhe module** ke khilaf chal rahe hain jahan se aap `terraform test` command chala rahe hain.
* Iska matlab yeh hai ke agar aap apni examples ke khilaf tests chalana chahte hain, toh aap ko woh **`.tftest.hcl` tests khud un example folders ke saath** (maslan `examples/basic/tests/`) rakhne padte hain!
* **Acha pehlu:** Aap aasani se dekh sakte hain ke kaun se tests kis example ke saath jude hue hain.
* **Bura pehlu:** Tests chalana ab root directory mein sirf ek `terraform test` command chalane jitna sada nahi raha—ab aap ko **har ek example folder mein jana padta hai, us module ko `init` karna padta hai, aur wahin se test chalana padta hai**.

#### Listing 9.28 The Module Block

*(Chhoti si wazahat: book mein is listing ka caption "The module block" chhapa hai, lekin andar asal mein yeh hamari **`Makefile`** ka update hai—is code ko project ki root directory mein maujood **`Makefile`** mein shamil karna hai.)*

```makefile
TERRAFORM_EXAMPLES:=$(wildcard examples/*) #A
TF_TEST_OPTS:=

.PHONY: $(TERRAFORM_EXAMPLES) #B
$(TERRAFORM_EXAMPLES): #C
	@echo "Testing $@" #D
	cd $@ && \ #E
	$(TF_BINARY) init -backend=false && \ #F
	$(TF_BINARY) test $(TF_TEST_OPTS) #G

.PHONY: terraform_test
terraform_test: $(TERRAFORM_EXAMPLES) #H
	@echo "Testing Root Module"
	$(TF_BINARY) test $(TF_TEST_OPTS) #I

#A Collect a list of all directories in the examples directory.
#B Declare these examples as phony targets, since we aren't trying to generate them.
#C Define a target for each example directory.
#D Print the name of the example being tested.
#E Change into the example directory, making sure to use the \ at the end to continue the command on the next line.
#F Initialize the Terraform configuration, but don't use a backend.
#G Run the Terraform test command with the options specified in the TF_TEST_OPTS variable.
#H Depend on the examples so all of them run when the terraform_test target is invoked.
#I Run the test command from the local directory.
```

**Chalanay ka tareeqa:** Inline `#A`-`#I` comments ko asli `Makefile` mein shell command lines ke aage se hata kar, root directory se saare tests ek saath chalane ke liye yeh chalayein:

```bash
make terraform_test
```

Aur agar sirf ek khaas example (maslan `examples/basic/tests` folder ke tests) seedha chalana ho, toh yeh chalayein:

```bash
make examples/basic
```

Is Makefile ki har ek line ka aasan matlab samjhein:

* `TERRAFORM_EXAMPLES:=$(wildcard examples/*) #A`: `examples/` folder ke andar jitni bhi sub-directories hain un sab ki list nikal kar `TERRAFORM_EXAMPLES` variable mein rakh leta hai (comment `#A`).
* `TF_TEST_OPTS:=`: Khaali variable taake user bahar se `terraform test` ko koi extra flags (jaise `-filter` ya `-verbose`) de sake.
* `.PHONY: $(TERRAFORM_EXAMPLES) #B`: In saare example paths ko phony target declare karta hai kyunki yeh asli folders pehle se disk par maujood hain aur hum unhein generate nahi kar rahe (comment `#B`).
* `$(TERRAFORM_EXAMPLES): #C`: Har ek example folder ke naam se ek alag Make target ban jata hai—jaise `examples/basic` (comment `#C`).
* `@echo "Testing $@" #D`: `$@` mojooda target (folder) ka naam hai; `@` ki wajah se sirf message print hota hai, command khud screen par nahi chap-ti (comment `#D`).
* `cd $@ && \ #E`: Us example directory ke andar jata hai; aakhir mein `\` batata hai ke command agli line par jaari hai (comment `#E`).
* `$(TF_BINARY) init -backend=false && \ #F`: Us folder mein Terraform/OpenTofu initialize karta hai **bina kisi remote state backend ko chhede** (`-backend=false`) (comment `#F`).
* `$(TF_BINARY) test $(TF_TEST_OPTS) #G`: Us example folder mein `TF_TEST_OPTS` ke options ke saath test chalata hai (comment `#G`).
* `.PHONY: terraform_test` aur `terraform_test: $(TERRAFORM_EXAMPLES) #H`: Jab koi `make terraform_test` chalata hai, toh pehle saari examples wale targets ek-ek kar ke chalte hain (comment `#H`).
* `@echo "Testing Root Module"` aur `$(TF_BINARY) test $(TF_TEST_OPTS) #I`: Aakhir mein root directory ke apne tests chalata hai (comment `#I`).

## 9.4.5 Managing Versions

**Terraform testing framework** aur **Terraform** khud aapas mein bohot mazbooti se jude (tightly coupled) hue hain, kyunki dono **bilkul ek hi binary** (`terraform` ya `tofu`) se chalte hain. Iska seedha matlab hai ke aap jis Terraform version ko test kar rahe hain, wahi aap ke testing framework ka version bhi hota hai!

Is ka **musbat (positive) pehlu** yeh hai ke alag-alag versions par switch karna sirf apna Terraform version badalne jitna aasan hai:

* Agar aap **`tenv`** istemal kar rahe hain (jaisa chapter 7 mein mashwara diya gaya tha), toh yeh sirf apni config file (`.terraform-version` ya `.opentofu-version`) update karne jitna aasan hai.
* Agar aap **OpenTofu aur Terraform** ke beech switch karna chahte hain, toh aap pehle se bani hui Makefile ki sahulaten istemal kar sakte hain.

Lekin socho: **agar testing ke dauran alag-alag versions par switch karna ho toh?** Baar-baar apni version files ko edit karna bohot uktaane wala (tedious) kaam ho sakta hai. Isi liye writer apni `Makefile` ko upgrade kar rahe hain taake jis tarah hum `TF_ENGINE` pass karte hain, bilkul usi tarah ek naya **`TF_VERSION`** option bhi pass kar sakein!

> **NOTE:** Humein yaad rakhna hoga ke yehi `Makefile` hamare **CI platform** par bhi chalti hai, jahan hum ne pehle se install actions ke zariye versions switch karne ka intezam kiya hua hai. Zyadatar CI platforms khud-ba-khud ek **`CI` environment variable** set karte hain taake code ko pata chal sake ke woh CI system ke andar chal raha hai—hum usay dekh kar command badal sakte hain (CI mein `tenv use` skip kar denge).

#### Listing 9.29 Makefile Support

Yeh code aap ki project root directory mein maujood **`Makefile`** ka upgraded version hai.

```makefile
TERRAFORM_VERSION:=$(shell cat .terraform-version) #A
TOFU_VERSION:=$(shell cat .terraform-version) #B
TF_ENGINE:=terraform #C
ifeq ($(TF_ENGINE), terraform) #D
	TF_BINARY:=terraform
	TF_VERSION:=$(TERRAFORM_VERSION) #E
else ifeq ($(TF_ENGINE), opentofu)
	TF_BINARY:=tofu
	TF_VERSION:=$(TOFU_VERSION) #F
endif

ifeq ($(CI), ) #G
	TF_ENV_COMMAND:=tenv use $(TF_BINARY) $(TF_VERSION)
else #H
	TF_ENV_COMMAND:=echo "skipping tenv use in CI"
endif

TERRAFORM_EXAMPLES:=$(wildcard examples/*)
TF_TEST_OPTS:= #I

.PHONY: $(TERRAFORM_EXAMPLES)
$(TERRAFORM_EXAMPLES):
	@echo "Testing $@"
	cd $@ && \
	$(TF_ENV_COMMAND) && \ #J
	$(TF_BINARY) init -backend=false && \
	$(TF_BINARY) test $(TF_TEST_OPTS)

.PHONY: terraform_test_root
terraform_test_root: #K
	@echo "Testing Root Module"
	$(TF_ENV_COMMAND) && \ #L
	$(TF_BINARY) test $(TF_TEST_OPTS)

.PHONY: terraform_test #M
terraform_test: $(TERRAFORM_EXAMPLES) terraform_test_root #N

#A Read the default Terraform version from the .terraform-version file.
#B Read the default OpenTofu version from the .opentofu-version file.
#C This variable was already defined in our makefile.
#D This block was already here to allow us to switch engines.
#E Since we know we're using Terraform we use the Terraform Version for our default.
#F Since we know we're using OpenTofu we use the OpenTofu Version for our default.
#G If the CI environment variable is not set, we'll use tenv to switch Terraform versions.
#H If we're in a CI environment, we'll skip the tenv command.
#I This allows us to pass options through to Terraform.
#J This will either be a command to switch versions or a no-op.
#K This target will test the root module.
#L This will either be a command to switch versions or a no-op.
#M This will run all of our tests.
#N Depend on the examples and our root test so all of them run when the terraform_test target is invoked.
```

**Chalanay ka tareeqa:** Project root mein `.terraform-version` aur `.opentofu-version` files honi chahiye, aur `#A`-`#N` inline annotations shell lines se hata kar aap command line se apna engine aur version de kar chala sakte hain:

```bash
make terraform_test
make terraform_test TF_ENGINE=opentofu TF_VERSION=1.8.0
make terraform_test_root
```

*(Zaroori technical yaad-dihani: line `#B` par writer ke haath se copy-paste ki wajah se `TOFU_VERSION:=$(shell cat .terraform-version)` likha reh gaya hai, jabke comment `#B` ke mutabiq wahan **`.opentofu-version`** hona chahiye—asli `Makefile` mein usay sahi kar lena zaroori hai!)*

Is Makefile ki har ek line ka aasan matlab samjhein:

* `TERRAFORM_VERSION:=$(shell cat .terraform-version) #A`: `.terraform-version` file padh kar default Terraform version nikalta hai (comment `#A`).
* `TOFU_VERSION:=$(shell cat .terraform-version) #B`: Comment `#B` ke mutabiq iska maqsad `.opentofu-version` file se OpenTofu ka default version padhna hai.
* `TF_ENGINE:=terraform #C`: Default engine pehle ki tarah `terraform` set kiya gaya hai (comment `#C`).
* `ifeq ($(TF_ENGINE), terraform) #D` ... `TF_BINARY:=terraform` ... `TF_VERSION:=$(TERRAFORM_VERSION) #E`: Agar engine `terraform` ho toh binary `terraform` aur default version `TERRAFORM_VERSION` rakho (comments `#D` aur `#E`).
* `else ifeq ($(TF_ENGINE), opentofu)` ... `TF_BINARY:=tofu` ... `TF_VERSION:=$(TOFU_VERSION) #F`: Agar engine `opentofu` ho toh binary `tofu` aur default version `TOFU_VERSION` rakho (comment `#F`).
* `ifeq ($(CI), ) #G` / `TF_ENV_COMMAND:=tenv use $(TF_BINARY) $(TF_VERSION)`: Agar `CI` environment variable khaali ho (matlab hum apne local computer par hain), toh `tenv use` chala kar sahi version activate karo (comment `#G`).
* `else #H` / `TF_ENV_COMMAND:=echo "skipping tenv use in CI"`: Agar CI ke andar chal raha ho, toh `tenv` skip kar ke sirf message print (no-op) kar do (comment `#H`).
* `TERRAFORM_EXAMPLES:=$(wildcard examples/*)` aur `TF_TEST_OPTS:= #I`: Example folders aur user ke custom flags (comment `#I`).
* `$(TERRAFORM_EXAMPLES):` target aur `$(TF_ENV_COMMAND) && \ #J`: Har example directory mein pehle `TF_ENV_COMMAND` (version switch ya skip), phir `init -backend=false`, aur phir `test` chalta hai (comment `#J`).
* `.PHONY: terraform_test_root` / `terraform_test_root: #K` / `$(TF_ENV_COMMAND) && \ #L`: Root module ko alag se test karne ke liye ek khaas alag target banaya gaya hai (comments `#K` aur `#L`).
* `.PHONY: terraform_test #M` / `terraform_test: $(TERRAFORM_EXAMPLES) terraform_test_root #N`: Ab `make terraform_test` chalane par pehle saari examples aur phir root module—sab kuch ek saath chal jayega (comments `#M` aur `#N`).

**Tight coupling ka bada nuqsan:**
Jab hum built-in testing framework use karte hain, toh humein ek aisa masla pesh aata hai jo Terratest ke saath nahi hota:

* Aap **Terraform v1.5** ko is framework se test kar hi nahi sakte (kyunki tab yeh framework aaya hi nahi tha!).
* Agar aap apne tests mein **mocks** (jo v1.7 mein aaye) use kar rahe hain, toh ab aap **v1.6** ko bhi test nahi kar sakte!
* Yaani aap hamesha **apne support kiye jane wale sab se purane (lowest) Terraform version ke features mein bandh (locked in)** ho jate hain.

Chhoti companies ke liye shayad yeh bada masla na ho kyunki wahan sab ke liye naye versions par rehna aasan hota hai. Magar **badi companies** mein jahan shared modules kai alag teams use kar rahi hoti hain, yeh bohot badi pabandi ban sakti hai—kyunki aap har team se yeh bharosa nahi kar sakte ke woh aap ki marzi ke schedule par upgrade kar lengi.

## 9.4.6 Testing With CI

Apne native tests ko CI (Continuous Integration) par chalana bilkul Terratest jaisa hi hai, aur chapter 7 wale validation step se bhi aur zyada milta-julta hai.

#### Listing 9.30 Terraform Testing With GitHub Actions

Yeh workflow file aap ko repository ke andar **`.github/workflows/`** directory mein banani hai (maslan `.github/workflows/terraform-test.yml`).

```yaml
name: Terraform Tests

on:
  push:
  pull_request:

jobs:
  terraform_test:
    strategy:
      matrix: #A
        engine: ["opentofu", "terraform"]
        version: ["1.7"] #B
        experimental: [false]
        include:
- version: "1.8"
            engine: "opentofu"
            experimental: true
- version: "1.8"
            engine: "terraform"
            experimental: false

    continue-on-error: ${{ matrix.experimental }}
    runs-on: ubuntu-latest
    steps:
- uses: actions/checkout@v4

- name: Install Terraform
        uses: hashicorp/setup-terraform@v3
        if: ${{ matrix.engine == 'terraform' }}
        with:
          terraform_version: ${{ matrix.version }}

- name: Install OpenTofu
        uses: opentofu/setup-opentofu@v1
        if: ${{ matrix.engine == 'opentofu' }}
        with:
          tofu_version: ${{ matrix.version }}

- name: Run Terraform Test Framework
        run: make terraform_test TF_ENGINE=${{matrix.engine}} #C

#A We want to test both Terraform and OpenTofu, and we want to test multiple versions of each.
#B Mocks were introduced in 1.7 so we can't test earlier versions and use them.
#C Just like in our other make commands, we pass the engine through to switch between OpenTofu and Terratest.
```

**Chalanay ka tareeqa:** File ko `.github/workflows/terraform-test.yml` mein save, commit, aur push kar dein (asli YAML file mein `- version:`, `- uses:`, aur `- name:` lines ko `include:` aur `steps:` ke neeche 2 spaces andar sahi indent karna laazmi hai). Har `push` aur `pull_request` par yeh khud chal padegi.

Is workflow ki har line ka matlab samjhein:

* `name: Terraform Tests` aur `on:` (`push:`, `pull_request:`): Workflow ka naam aur chalne ke mauqe.
* `matrix: #A`: Terraform aur OpenTofu dono ke kai versions par tests chalane ke liye matrix (comment `#A`).
* `version: ["1.7"] #B`: Comment `#B` ke mutabiq kyunki **mocks Terraform v1.7 mein aaye**, hum is se purane versions (jaise 1.6) ko mocks ke saath test nahi kar sakte. *(Chhoti si 2026 technical note: OpenTofu mein mock providers v1.8 mein aaye the, is liye OpenTofu 1.7 par mock tests fail honge.)*
* `include:` blocks: OpenTofu `1.8` (`experimental: true`) aur Terraform `1.8` (`experimental: false`) ko alag se joda gaya hai.
* `continue-on-error: ${{ matrix.experimental }}`, `runs-on: ubuntu-latest`, checkout, aur Terraform/OpenTofu install steps: Bilkul Listing 9.15 ki tarah.
* `Run Terraform Test Framework` / `run: make terraform_test TF_ENGINE=${{matrix.engine}} #C`: Hamari Makefile ka `terraform_test` target engine pass kar ke chala deta hai (comment `#C` mein writer ne aakhir mein ghalti se "Terratest" likh diya hai, jabke murad "Terraform" hai).

**Parallel chalane ki zaroorat:**
Terratest CI section ki tarah hum aksar apne tests ko ek ke baad ek (back to back) ke bajaye **ek hi waqt mein saath-saath (parallel)** chalana chahte hain. Writer batate hain ke Terraform testing framework ke saath yeh aur bhi zaroori hai kyunki yeh ek waqt mein sirf ek hi test chalata hai. *(Chhoti si 2026 update: Terraform **v1.13.0** mein `-run-parallelism` flag shamil hua hai jo ek test file ke andar `run` blocks ko parallel chala sakta hai aur is ka default 10 hai, lekin mukhtalif test files ko alag-alag jobs mein baatna abhi bhi CI logs saaf rakhne ke liye behtareen tareeqa hai.)*

Is ke liye hum wahi Terratest wala tareeqa apna sakte hain: **strategy matrix** ke zariye custom flags (writer text mein **`-filter`** flag ka hawala dete hain, jo aaj bhi `terraform test` aur `tofu test` dono mein specific test files chalane ke liye maujood hai) ya alag-alag Make targets pass karein!

#### Listing 9.31 Terraform Testing With GitHub Actions Strategy Matrix

Yeh usi **`.github/workflows/terraform-test.yml`** file ka parallel matrix version hai.

```yaml
name: Terraform Tests

on:
  push:
  pull_request:

jobs:
  terraform_test:
    strategy:
      matrix:
        engine: ["opentofu", "terraform"]
        version: ["1.7", "1.8"]
        experimental: [false]
        test: #A
- "examples/basic" #B
- "terraform_test_root" #C

        include:
- version: "1.9"
            engine: "terraform"
            experimental: false
            test: #D
- "examples/basic"
- "terraform_test_root"

- version: "1.10"
            engine: "terraform"
            experimental: true #E
            test: #F
- "examples/basic"
- "terraform_test_root"

    continue-on-error: ${{ matrix.experimental }}
    runs-on: ubuntu-latest
    steps:
- uses: actions/checkout@v4

- name: Install Terraform
        uses: hashicorp/setup-terraform@v3
        if: ${{ matrix.engine == 'terraform' }}
        with:
          terraform_version: ${{ matrix.version }}

- name: Install OpenTofu
        uses: opentofu/setup-opentofu@v1
        if: ${{ matrix.engine == 'opentofu' }}
        with:
          tofu_version: ${{ matrix.version }}

- name: Run Terraform Test Framework
        run: make ${{matrix.test}} TF_ENGINE=${{matrix.engine}}” #G

#A Terratest uses the files themselves for filtering, so we add them here.
#B Since our example folders are targets in our makefile that run our tests we can include that here.
#C We don't want to forget any root level tests.
#D We have a bit of duplication here.
#E This one we allow to fail.
#F We have a bit of duplication here.
#G Now we pass the test cases through to our make command.
```

**Chalanay ka tareeqa:** File ko `.github/workflows/terraform-test.yml` mein save aur GitHub par push karein. *(Do ahem syntax checks asli workflow mein daalne se pehle: (1) YAML indentation `- "examples/basic"`, `- "terraform_test_root"`, `- version:`, `- uses:`, aur `- name:` ke liye 2 spaces andar sahi karein; (2) `run:` line ke aakhir mein `${{matrix.engine}}` ke foran baad ek faltu curly quote `”` chhap gaya hai—usay hata dena zaroori hai warna shell error dega!)*

Is updated workflow ki har khaas line ka matlab samjhein:

* `version: ["1.7", "1.8"]`: `1.7` aur `1.8` dono par matrix chal raha hai.
* `test: #A`: Comment `#A` mein writer ne phir zaban phisalne se "Terratest" likha hai (murad Terraform testing framework hai)—yahan alag-alag Make targets/folders ko matrix item bana diya gaya hai taake har ek apne alag job mein chale.
* `- "examples/basic" #B`: Kyunki hamari Makefile mein example folders khud Make targets hain (Listing 9.28/9.29), hum seedha `"examples/basic"` yahan de sakte hain (comment `#B`).
* `- "terraform_test_root" #C`: Root level ke tests ko bhi bhoolna nahi hai (comment `#C`).
* `include:` ke dono blocks (`1.9` aur `1.10`, `#D`, `#E`, `#F`): Terraform `1.9` ko zaroori (`experimental: false`) aur `1.10` ko fail hone ki ijazat (`experimental: true`, `#E`) ke saath joda gaya hai; comments `#D` aur `#F` batate hain ke yahan `test` list thodi duplicate karni padti hai.
* `run: make ${{matrix.test}} TF_ENGINE=${{matrix.engine}}” #G`: Ab `make terraform_test` ke bajaye seedha us khaas matrix item (maslan `make examples/basic` ya `make terraform_test_root`) ko engine ke saath chalaya jata hai (comment `#G`).

Aakhir mein writer phir yaad dilate hain ke yahan ek aisi pabandi (limitation) hai jo Terratest mein nahi dikhti: Terraform aur us ke testing framework ke beech mazboot jurrao (tight coupling) ki wajah se humein **versions ki range ko Terratest ke muqable mein bohot zyada mehdood** rakhna padta hai. Jab yeh framework mazeed mustahkam (stabilize) ho jayega aur purane versions ki support khatam hoti jayegi, toh yeh fikar kam hoti jayegi.

## 9.4.7 Terraform Testing Framework And Copilot

Book likhte waqt **Terraform testing framework** bohot naya tha. Is ka matlab yeh hai ke zyadatar AI models ko Terraform testing framework ke code par train hi nahi kiya gaya tha—ya agar kiya bhi gaya tha, toh us mein zyada examples shamil nahi thin. Usi waqt yeh framework lagatar badal (evolve) bhi raha tha aur har release mein naye features aa rahe the.

Writer ke waqt (**at the time of writing**), **Copilot** ko Terraform testing framework ka bilkul ilm nahi tha! Agar aap us se test likhne ko kehte, toh woh jawab mein ulta aap ko Terratest istemal karne ka kehta:

> `Terraform doesn’t support traditional unit tests like other programming languages. However, you can use a tool like terratest to write tests.`

Writer ka andaza tha ke halaanke waqt ke saath yeh baat badalne ka poora imkan hai, lekin qareebi mustaqbil (near future) mein Copilot jaise tools Terraform testing framework ke tests generate karne mein behtareen kaam nahi kar payenge. Us waqt ke hisab se aap ke liye yeh behtar tha ke ya toh aap woh tests **khud haath se likhein**, ya agar waqai AI se automatically tests banwana chahte hain toh **Terratest** par bharosa karein. Writer baat is par khatam karte hain ke yeh technology bohot tezi se badal rahi hai aur yeh mashwara shayad door nahi ke badal jaye—magar filhaal, Copilot jaise LLM-based systems ki ek saaf kamzori hoti hai **bilkul naye features aur functionality** ke ird-gird.

---

# 9.5 Refactoring

Testing aap ke modules ko ek mazboot **stability** (mustahkami) aur **safety net** (hifazati jaal) deti hai. Testing ke zariye aap is baat ka pakka yaqeen kar sakte hain ke aap apne modules mein jo bhi tabdeeliyan (changes) kar rahe hain, un se pehle se chalne wala koi kaam (**existing functionality**) nahi toot raha.

Yahi safety aap ko **azaadi (freedom)** deti hai — is se aap is kam khatre ke saath code badal sakte hain ke kahin koi **breaking change** (purana kaam todne wali tabdeeli) ghalti se na aa jaye. Ek baar jab aap ke paas mazboot test suite maujood ho, toh aap bina zyada dar ke apna code **refactor** (andar se sudharna aur saaf karna) karne ki taqat hasil kar lete hain.

Writer ek bohot sachhi baat kehte hain: agar koi bhi insaan — chahe woh bilkul naya seekhne wala (**beginner**) ho ya bohot bada maahir (**expert**) — aaj apni zindagi ka sab se behtareen module likh de, toh is baat ka poora imkan hai ke agar woh **ek saal baad** usi module ko dekhega, toh us ka dil karega ke is ka **aadha hissa dobara likh de**! Is ki kai wajuhaat aapas mein mil jati hain:

* **Insaan waqt ke saath seekhte hain:** Tajurbe se naye aur behtar tareeqe samajh aate hain.
* **Software standards khud badal jate hain:** Industry ke rules aur best practices lagatar evolve hoti rehti hain.
* **Upstream dependencies badalti hain:** Maslan jin cloud providers (AWS, Azure wagaira) par aap ka module chal raha hai, un ke naye versions aa jate hain.
* **Khud Terraform naye features seekhta hai:** Naye features kaam ko pehle se kahin zyada aasan aur saaf bana dete hain.

**Real-world misal — `validation` blocks:** Ek zamana tha jab Terraform variables ke andar **`validation` blocks** support nahi karta tha. Zahir si baat hai ke us daur mein bana har module un ke baghair hi hota tha. Ab aage badh kar aaj ke waqt ko dekhein jab `validation` blocks ek aam standard ban chuke hain: ab woh purana code dekhne mein laaparwah aur ganda (**sloppy**) lagta hai — chahe apne waqt mein woh ek bilkul perfect module raha ho! Code mein ek akshar bhi nahi badla, phir bhi waqt ke saath us ki **quality gir gayi**.

Isi tarah jab aap modules banate rahenge, toh upar batayi gayi wajuhaat mein se kisi ki bhi wajah se aap ki yeh raaye badlegi ke unhein kaise kaam karna chahiye. Jab aisa ho, toh aap apne code ko refactor karna chahenge.

## 9.5.1 Refactoring Vs. Development

**Refactoring** us amal ko kehte hain jis mein code ke dhanchay ko dobara organize (**restructure**) ya dobara likha (**rewrite**) jata hai taake usay sambhalna (**maintain**) aur aage badhana (**extend**) aasan ho sake. Is ka feature development se buniyadi farq yeh hai:

* **Feature development:** Yeh aam taur par project ke **users** par markooz hoti hai (chahe Terraform modules ke maamle mein woh users doosre developers hi kyun na hon).
* **Refactoring:** Yeh buniyadi taur par project ke **apne developers** ke liye project ko develop karna aasan banane par focus karti hai.

Bohot si companies aur organizations mein feature development ke muqable mein refactoring ko aksar taala (**delay**) ya peeche dhakel (**push back**) diya jata hai. Wajah seedhi hai: aakhirkar naye features hi users ko purjosh karte hain aur products ko banne aur bikne mein madad dete hain. Lekin is zehniyat (mentality) ka **dohra nuqsan** hota hai:

* Ek toh zaroori refactoring latak jati hai.
* Doosra yeh developers ko **shortcuts** lene par bhi uksati hai — jaise testing kam kar dena, validation na lagana, ya kisi feature ko banane se pehle zyada gehrai se na sochna — aur aakhirkar is sab se **mustaqbil mein pehle se kahin zyada kaam** badh jata hai.

Aham functionality chhod dene ya zaroori tabdeeliyon ko taalte rehne ko developers aksar **"technical debt"** (takneeki qarz) kehte hain. Waqt ke saath yeh qarz jama ho kar ek bada masla ban sakta hai:

* **Behtareen halat (at its best):** Yeh qarz team ki raftar ko dheema kar deta hai.
* **Badtareen halat (at its worst):** Yeh bade bugs ya system band hone (**outages**) ka sabab bhi ban sakta hai.

**Kitna waqt refactoring par lagana chahiye?** Halaanke is ka koi sakht qanoon (**hard rule**) nahi hai, lekin ek pakke (**mature**) magar musalsal chalte (**active**) codebase ke liye aap andazan apna **20% waqt** refactoring aur code quality par kharch karne ki umeed rakh sakte hain. Agar kisi project par pehle hi dher saara technical debt jama ho chuka hai, toh usay chukane (**pay down** karne) ke liye aap ko is se zyada waqt refactoring par lagana pad sakta hai — warna aap ka codebase lagatar kharab (**decay**) hota rahega.

## 9.5.2 Internal Vs. External Refactoring

Lafz refactoring ke bilkul sakht aur asli matlab ke mutabiq, refactoring ka matlab hai **code ka structure badalna bina project ke bahari bartao (external behavior) ko badle**. Is tareef ke lihaz se saari refactoring sirf **internal** (androoni) honi chahiye: yani tabdeeli program ya module ke andar hi ho aur system ke bahari interfaces ya istemal ke tareeqe par koi asar na dale.

Lekin aam bol-chal ki zaban kaafi badalti aur behki hui (**fickle**) hoti hai. Agar aap Google par **"API refactoring"** search karein, toh hazaron results nikal aayenge — halanke API ka maqsad hi **external interface** hona hai! Is liye programmers ka breaking changes ke saath applications "refactor" karne ki baat karna koi anokhi baat nahi hai.

Isi uljhan se bachne ke liye writer refactoring ki **do qismein** alag karte hain:

* **Internal refactoring:** Yeh aap ke users ke liye zyada tar **nazar na aane wali (mostly invisible)** honi chahiye.
* **External refactoring:** Yeh aisi tabdeeliyan karti hai jo aap ke users ko **saaf nazar aati hain (notice karte hain)**.

**Dono mein farq pehchanne ka sab se aasan tareeqa:** Apne module ke **inputs** (`variables`) aur **outputs** ko ghaur se dekhein, kyunki yehi aap ke module ke external interfaces hote hain:

* Agar aap ne koi mojooda input variable ya mojooda output badal diya, toh aap ne **external change** kiya hai.
* Agar aap ne aisi tabdeeliyan ki hain jin se in dono mein se kisi par asar nahi pada, toh bohot zyada imkan hai ke aap ne **internal change** kiya hai.

> **NOTE:** Aap ka test suite aap ko us waqt ghalti se external changes karne se bachata hai jab aap ka irada sirf internal changes karne ka ho. Internal refactoring se aap ke tests **kabhi bhi tootne nahi chahiye**, aur agar woh toot jate hain, toh yeh saaf ishara hai ke aap ki tabdeeliyon ke **ghair-mutawaqqa nateeje (unintended consequences)** nikle hain. Isi wajah se ek mazboot test suite refactoring ko bohot aasan bana deta hai.

Kyunki internal refactoring user par seedha asar nahi dalti, is liye jab bhi zaroorat mehsoos ho, aap befikar ho kar refactor kar sakte hain. Lekin external refactoring mein kahin zyada baaton ka khayal rakhna padta hai. Section **9.5** ke baaqi hisse mein hum sirf **internal refactoring** par tawajjoh denge, aur agle section (**9.6**) mein external refactoring aur breaking changes ko manage karne ka tareeqa seekhenge.

## 9.5.3 Reorganizing Your Project

Apne project ko refactor karne ke sab se aasan tareeqon mein se ek yeh hai ke resources aur modules ko **dobara tarteeb (reorganize)** de diya jaye taake cheezein dhoondhna aasan ho jaye. Is maamle mein Terraform bohot zyada asani deta hai:

* Terraform ko is baat se koi farq nahi padta ke aap resources **kis order (tarteeb)** mein likhte hain, aur na is se ke woh **kis file** ke andar likhe gaye hain.
* Terraform resources banane ya badalne ki tarteeb ek **graph (dependency graph)** bana kar khud tay karta hai (graph dobara yaad karne ke liye kitab ka **chapter 5** dekh sakte hain).
* Agar aap sirf resources ko ek jagah se doosri jagah move kar rahe hain — chahe is dauran nayi files banayein aur purani delete kar dein — tab bhi plan chalane par Terraform ko **koi bhi tabdeeli (change) detect nahi karni chahiye**.

Zyadatar modules standard module structure apnate hain aur un ke logic ke liye **teen buniyadi files** hoti hain: `outputs.tf`, `variables.tf`, aur `main.tf`. Aam usool ke taur par aap ko apne outputs `outputs.tf` mein aur inputs `variables.tf` mein hi rehne dene chahiye — lekin aapas mein jude hue (related) variables ko ikatha group karne ke liye un ki tarteeb badal sakte hain aur alag-alag groups ke upar **header comments** laga sakte hain.

#### Listing 9.32 Variable File With Group Headers

Yeh code aap ko apne **module ki root directory** mein maujood **`variables.tf`** file ke andar likhna aur organize karna hai.

```hcl
#########################
# Networking
#########################

variable "vpc_id" {
  type        = string
  description = "The ID of the VPC to deploy the resources into."
}

variable "subnet_ids" {
  type        = list(string)
  description = "A list of subnet IDs to deploy the resources into."
}

#########################
# Load Balancing
#########################

variable "acm_certificate_arn" {
  type        = string
  description = "The ARN of the ACM certificate to use for the load balancer."
}

#########################
# Logging
#########################

variable "cloudwatch_log_group_name" {
  type        = string
  description = "The name of the CloudWatch log group to send logs to."
}
```

**Chalanay aur tasdeeq karne ka tareeqa:** Yeh file `variables.tf` mein save karne ke baad module ki root directory mein neeche di gayi commands chala kar verify karein ke syntax sahi hai aur restructuring se koi unexpected plan change nahi bana:

```bash
terraform fmt
terraform validate
terraform plan
```

Is `variables.tf` file ke har hisse ko samjhein:

* `#########################` / `# Networking` / `#########################`: Yeh ek saaf-suthra header comment block hai jo aankhon ko foran batata hai ke is ke neeche network se jude variables rakhe gaye hain.
* `variable "vpc_id"`: String type ka variable jo batata hai ke resources kis VPC ki ID mein deploy honge.
* `variable "subnet_ids"`: Strings ki list (`list(string)`) jo un subnet IDs ko leti hai jin ke andar resources deploy honge.
* `# Load Balancing` header block: Load balancer se mutalliq settings ko alag dikhane wala comment section.
* `variable "acm_certificate_arn"`: String variable jo load balancer ke HTTPS/TLS ke liye ACM certificate ka ARN leta hai.
* `# Logging` header block: Logs se jude variables ka alag section.
* `variable "cloudwatch_log_group_name"`: String variable jo us CloudWatch log group ka naam leta hai jahan logs bhejne hain.

**`main.tf` badi ho jaye toh kya karein?**
Waqt ke saath aap ki `main.tf` file kaafi lambi aur badi ho sakti hai, jis se developers ke liye matlooba resource dhoondhna mushkil ho jata hai. Jab aisa ho, toh aap ke paas **do options** hain:

1. Resources ko group kar ke bilkul variables ki tarah **`main.tf` ke andar hi headers** laga dein.
2. Resources ko **mukhtalif alag files** mein baant (split kar) dein.

In dono mein se kaun sa option chunna hai, yeh **100% aap par hai** — logic ke aitbaar se Terraform ke kaam karne par is se bilkul koi farq nahi padta. Writer apna tajurba batate hain:

* Jo teams apna zyada kaam **terminal** ke andar karti hain, woh aam taur par ek hi ache se organized **`main.tf`** file ko pasand karti hain.
* Jo teams **IDEs (jaise VSCode)** ke saath kaam karti hain, woh zyada tar **multiple files** ko tarjeeh deti hain.

> **TIP:** **Consistency is key** (yaksaniyat sab se aham cheez hai). Chahe aap ek `main.tf` pasand karein ya kai alag files ka majmua, apne tamaam modules ke darmiyan ek hi standard par qayam rahein. Team mil kar ek tareeqa chunein aur usi par chalein taake ek project se doosre project par switch karna aasan ho sake.

Modules ko kis buniyaad par baantna hai, yeh bhi aap ki marzi hai; sab se aam tareeqa **functionality** (kaam ki qism) par baantna hai:

* **Web services module ki misal:** Aap isay load balancing, networking, logging, aur container orchestrator ke liye alag-alag files mein tod sakte hain.
* **Bade application module ki misal:** Aap isay us application ke andar chalne wali alag-alag services ke hisab se alag files mein baant sakte hain.

## 9.5.4 Renaming Resources And Modules

Kisi bhi resource ka naam bohot ahmiyat rakhta hai: yeh doosre developers ko us resource ka **maqsad (purpose)** batata hai aur usi type ke doosre resources ya modules se usay alag pehchan deta hai. Apne code ko behtar banane ka ek aam magar bilkul seedha tareeqa usay pehle se **behtar naam** de dena hai.

Chapter 6 mein writer ne **`moved` block** se mutaarif karaya tha, jo Terraform ka naam badalne ka khaas tareeqa hai. Yeh block Terraform ko batata hai ke ek resource jo pehle ek purane naam se maujood tha, ab us ka naya naam hai. **Agar yeh block na lagaya jaye:** Toh Terraform purane resource ko **destroy (mita)** kar dega aur naye naam ke neeche ek bilkul naya resource create kar dega! *(Writer ke jumle mein "under the same name" chhap gaya hai, lekin asal kaam yahi hai ke Terraform state mein purane address ko hatata aur naye address ko joda hua samajh kar asli cloud resource ko destroy kar ke naya bana deta hai.)*

`moved` block add karna bina users ko pareshan kiye tabdeeli karne ka shandaar tareeqa hai — **lekin ek bada khatra yaad rakhein**: pehle se lage kisi **`moved` block ko hata (remove kar) dena** aap ke module ki backward compatibility ko tod dega!

* Wajah: Ek baar jab `moved` block delete ho gaya, aur agar aap ke module ke purane version par baithe users naye version par migrate karein, toh Terraform us purane rename ko pehchan hi nahi payega.
* **Rule:** Ek baar jab `moved` block ban jaye, toh aap usay sirf **major upgrade** release karte waqt hi delete kar sakte hain — aur **tab bhi is baat par ghaur karna chahiye ke unhein wahin laga rehne dein**, kyunki woh wahan pade reh kar koi nuqsan nahi pahunchate.

## 9.5.5 Renaming Variables

Kisi input variable ka naam badalna kafi pechida (**tricky**) hota hai. Pehli nazar mein aisa lagta hai ke is se compatibility khud-ba-khud toot jayegi. Lekin ek zabardast trick hai — jisay **"parallel change"** ya **"expand and contract"** (pehle dono options rakho, baad mein purana hata do) kehte hain — jis ki madad se aap bina apne users ka kaam tode variable ka naam badal sakte hain!

Is trick ka **step-by-step tareeqa**:

1. **Duplicate banayein:** Jab aap kisi input variable ka naam badalna chahein, toh sab se pehle usay copy karein aur naye naam se ek duplicate version bana dein. Ab aap ke paas bilkul ek jaisi `description` aur `validation` rules wale do alag inputs honge.
2. **Purane variable ko deprecated mark karein:** Apne asli (purane) variable ki `description` badal kar us mein saaf likh dein ke yeh **deprecated** hai (aur aage khatam hone wala hai), aur us ki `default` value ko hata kar **`null`** kar dein.
3. **`local` variable lagayein:** Aakhri qadam ke taur par ek `local` variable banayein jo yeh value chuney: agar purana variable set kiya gaya ho toh purane ki value istemal karo, warna naye variable ki value istemal karo.

#### Listing 9.33 Renaming Variables

Yeh code aap ko apne **module ki root directory** mein **`variables.tf`** (aur `locals`/`output` ko `main.tf` ya `outputs.tf` mein, ya chhote test ke liye ek hi **`main.tf`** file mein) rakhna hai.

```hcl
variable "my_old_variable" {
  type    = string
  default = null #A
}

variable "my_new_variable" {
  type    = string
  default = "my_fancy_default" #B
}

locals {
  use_this_variable = var.my_old_variable != null ? var.my_old_variable : var.my_new_variable #C
}

output "my_output" {
  value = local.use_this_variable #D
}

#A Set the old variable to null so you can detect when it isn't used.
#B Set your new variable to the real default value.
#C Use the old variable if it's not null, otherwise use the new variable.
#D Instead of referring to the input variable refer to the local variable.
```

**Chalanay aur test karne ka tareeqa:** File save karne ke baad module directory mein `terraform init` aur `terraform plan` / `terraform apply` (ya alag values ke saath `-var` flags de kar) check kar sakte hain:

```bash
terraform init
terraform plan
terraform apply -auto-approve
terraform apply -auto-approve -var="my_old_variable=purani_value"
terraform apply -auto-approve -var="my_new_variable=nayi_value"
terraform destroy -auto-approve
```

Is code ki har ek line ko bacchon ki tarah aasan kar ke samjhein:

* `variable "my_old_variable"`: Purana input variable jise aahista-aahista khatam karna hai.
* `type = string`: String (text) qism ki value lega.
* `default = null #A`: Comment `#A` batata hai ke purane variable ko jaan-bujh kar `null` (khaali/unset) set kiya gaya hai taake hum pakad sakein ke user ne isay istemal kiya hai ya nahi!
* `variable "my_new_variable"`: Naya aur behtar naam wala input variable.
* `type = string`: String value lega.
* `default = "my_fancy_default" #B`: Comment `#B` ke mutabiq asli default value ab **naye variable** par rakhi gayi hai.
* `locals {`: Local (androoni) variables ka block shuru.
* `use_this_variable = var.my_old_variable != null ? var.my_old_variable : var.my_new_variable #C`: Yeh **ternary conditional operator** hai (matlab chhota sa `if/else` sawal). Comment `#C` ke mutabiq yeh poochta hai: *"Kya `var.my_old_variable` `null` nahi hai (`!= null`)?"*
* Agar **Haan** (matlab user ne abhi bhi purana variable pass kiya hai): toh `var.my_old_variable` ki value utha lo.
* Agar **Nahi** (matlab user ne purana nahi diya aur woh `null` hai): toh `var.my_new_variable` ki value utha lo (aur agar user ne naya bhi nahi diya toh us ka default `"my_fancy_default"` khud mil jayega!).


* `output "my_output"` aur `value = local.use_this_variable #D`: Comment `#D` ke mutabiq ab module ke andar aur outputs mein seedha input variable (`var.*`) lene ke bajaye har jagah **`local.use_this_variable`** istemal karna hai.
* `#A` se `#D`: Writer ki mukhtasar notes.

**Fayda aur aakhri marhala:** Halaanke is tareeqe se code mein thodi **duplication** (dohraao) zaroor hoti hai, lekin is ka sab se bada faida yeh hai ke aap ke users bina module upgrade rukwaye waqt ke saath aaram se naye variable naam par switch kar sakte hain. Jab naam badalne se koi asli faida ho — maslan **kai alag modules mein ek hi standard naam** rakhna — toh yeh tareeqa bina kisi tod-phod (disruption) ke users ko value deta hai. Aur phir aap ki **agli major release** mein aap un saare deprecated variables ko aaram se delete kar sakte hain!

---

# 9.6 External Refactoring

Writer khud muskurate hue kehte hain ke **"external refactoring"** ka khayal apne aap mein ek **oxymoron** (ek aisi baat jis ke do hisse aapas mein khud takraate hon) hai. Kyunki refactoring ka asli matlab hi yeh hai ke module ke andar tabdeeliyan karo bina bahari kaam (external functionality) badle — is lihaz se external refactoring technically "namumkin" honi chahiye.

Is ke bawajood, refactoring ke faide sirf project ke andar tak mehdood nahi rehte. Jaise-jaise aap aur doosre developers apne banaye modules ko asliyat mein istemal karte hain, aap ko system aur us ke istemal ke tareeqon ke baare mein nayi cheezein samajh aati hain. Is se khud-ba-khud aise khayal aate hain ke aap apne **interfaces** ko alag tarah design kar sakte the taake unhein istemal karna kahin zyada aasan ho jata.

**Chhoti magar aham real-world misal:** Jab teams bohot saare modules banati hain, toh shuru mein woh variable names par zyada dhyan nahi deti. Farz karein ek hi organization mein do alag modules hain aur dono ko subnet IDs ki list chahiye — ek module mein variable ka naam **`subnets`** hai aur doosre mein **`subnet_ids`**! Yeh sunne mein ek chhota sa usability masla lagta hai, magar aisi chhoti cheezein mil kar jama ho jati hain — aur bar-bar documentation khol kar variable naam check karne se developer ka kaam karne ka **flow toot jata hai**.

## 9.6.1 When To Break Compatibility

**Backward compatibility todna** shayad woh sab se zyada gussa dilane wala (**annoying**) kaam hai jo ek developer doosron ke liye kar sakta hai. Is se module ke users ko apne code mein tabdeeliyan karni padti hain, jabke unhein us ke badle foran koi faida nahi milta (ya na ke barabar milta hai). Developers ko faltu **maintenance se nafrat** hoti hai — isi liye is kitab mein itne saare chores automate karne wale tools bataye gaye hain — toh humein doosron ke liye extra kaam kam se kam rakhna chahiye.

Afsos ke kai baar aisa waqt aa jata hai jab backward compatibility todne ke ilawa koi chara nahi bachta. Is ki **chaar sab se aam wajuhaat**:

* **Ghair-mehfooz settings (insecure settings):** Aisi security kamzori milna jisay theek karne ke liye naya behavior ya naye default values zaroori hon.
* **Developer usability changes:** Wazahat (clarity) ya yaksaniyat (consistency) ke liye variable ka naam badalna wagaira.
* **Provider releases:** Aisi provider updates jo khud backward compatibility todti hon.
* **Nayi functionality:** Aisa naya feature jisay sahi chalne ke liye interface ya purane tareeqe mein tabdeeliyan chahiye hon.

Yeh wajuhaat mukammal list nahi hain, magar sab se zyada yehi samne aati hain.

**Breaking change ka pata chalne par usay kaise sambhalein?**

* **Aam usool:** Jitni kam ho sakein utni kam breaking releases nikalein. Agar aap baar-baar breaking changes wali releases nikalenge — chahe woh chhoti hi kyun na hon — toh users ko bohat koft aur pareshani hogi. Is se unhein bina fori faide ke code badalna padta hai, aur jab tak woh changes na kar lein, woh upgrade kar hi nahi sakte.
* **Sab ko ek saath ikatha release karein:** Agar bas mein ho, toh backward compatibility todne wale changes ko aage **push forward** (rok kar jama) karein aur sab ko ek hi major release mein ikatha nikaal dein.
* **Behtareen mauqa — upstream provider ka major upgrade:** Jab koi upstream provider apna naya major version nikale (maslan **`v3` se `v4`**), toh woh khud apne breaking changes saath lata hai. Yeh changes provider se neeche aap ke module mein **cascade** (behte hue) aa jate hain aur aksar module ko apna user interface badalne par majboor kar dete hain — jaise ho sakta hai ke ab provider pehle se zyada maloomat maange ya koi purana deprecated feature hata de jo aap ka module istemal kar raha tha. Kyunki provider ke changes aap ke qabu se bahar hain magar unhein fix karna zaroori hai, is liye wohi waqt us baqi refactoring ko bhi saath niptaane ka **behtareen mauqa** ban jata hai jisay aap taalte aa rahe the.
* **Security wala aham exception:** Haan, har breaking change intezar nahi kar sakta! Agar aap ke paas kisi **asli security concern** ki misal ho, toh us par baith kar kisi sahulat wale waqt ka intezar mat karein — balkay jitni jaldi aap ki team ke liye mumkin ho, us ka update release kar dein.

## 9.6.2 Planning Your Next Major Version

Ab hamare samne **do aise maqsad** aa khade hue hain jo aapas mein takraate (**conflict**) hain:

* Ek taraf hum hamesha **behtareen mumkin code** chahte hain — aisa module jo users ke liye use karne mein aur developers ke liye maintain aur expand karne mein aasan ho.
* Doosri taraf hum **backward compatibility breaks ko kam se kam** rakhna chahte hain.

Is tawaazun (balance) ko sambhalna thoda challenge hai. Is mein ek tareeqa bohot madad karta hai: **refactoring ideas ki ek wishlist** bana kar rakhein!

* Isay aap apne ticket tracking system (jaise **Jira** ya **GitHub Issues**) mein manage kar sakte hain, ya phir seedha apni repository mein rakhe kisi shared document (jaise ek **markdown file**) mein likh sakte hain.
* Jaise-jaise naye khayal ya sujhao aayein, team pehle yeh soche ke *"kya yeh idea bina compatibility tode poora kiya ja sakta hai?"* — aur agar jawab **nahi** ho, toh usay is wishlist mein add kar dein.
* Is list ke items ka size bohot mukhtalif ho sakta hai: koi chhota kaam (jaise kisi variable ka naam badalna) ya koi bohot bada kaam (jaise kisi poore feature ko hi hata dena). In sab mein ek baat mushtarka hoti hai: inhein badalne se aap ke users ka kaam mutasir (disrupt) hoga.

## 9.6.3 Building Your Next Major Version

Aakhirkar woh waqt aa hi jata hai jab aap ko naye major version par sochna padta hai — shayad aap ke provider ka naya upgrade aa gaya ho, ya shayad pichle major upgrade ko kaafi waqt guzar gaya ho (writer mashwara dete hain ke **ek saal mein ek se zyada major upgrade karne se bachein**) aur aap ki wishlist project ko faida dene wali tabdeeliyon se bhar chuki ho.

Ek baar jab team is release ke liye features chun le, toh ab unhein banane ki baari aati hai:

* Agar aap ki wishlist mein **ek se zyada features** hon (sirf akele provider version upgrade ke ilawa), toh us development ke liye **ek alag branch** banayein.
* Is se poori team apne-apne features aur Pull Requests ke zariye is nayi branch par mil kar kaam kar sakti hai, jabke aap ki **`main` branch** bilkul chalti hui aur official bani rehti hai.

Is poore tareeqe ko samjhane ke liye writer **Figure 9.2 (Major Release Git Branching)** dikhate hain.

**Figure 9.2 (Major Release Git Branching) Ki Step-By-Step Tashreeh:**
Tasveer mein do parallel horizontal lines (Git branches) dikhayi gayi hain — upar halka gray rang **`main`** branch ka hai, aur neeche gehra kala/dark gray rang **`v2`** branch ka hai:

<div align="center">
  <img src="./images/9.2.png" width="600"/>
</div>

1. **Shuruaat (`main` branch par `0-d63b7d4` aur `1-ac1024e`):** `main` branch par pehla commit `0-d63b7d4` hai, aur us ke baad agla commit `1-ac1024e` hai jise **`v1.7.9`** release tag laga hua hai (yeh is waqt ki official chalne wali purani release hai).
2. **`v2` branch ka janam:** Bilkul `1-ac1024e` (`v1.7.9`) commit se ek dark gray line neeche ki taraf mud kar **`v2`** naam ki alag branch bana leti hai taake major version ka kaam azaadi se ho sake.
3. **`v2` par naye features (`2-30212d4`, `3-bc515fe`, `4-4b64b60`):** Developers `v2` branch par breaking changes dalte rehte hain — commit `2-30212d4`, phir `3-bc515fe`, aur phir `4-4b64b60` jis par **`v2.0.0-alpha`** pre-release tag lagaya gaya hai taake test kiya ja sake.
4. **Isi dauran `main` branch bhi zinda rehti hai (`5-6d7f415` aur `6-650ea4b`):** Jab `v2` par kaam chal raha hota hai, ussi waqt `main` branch ruki nahi rehti! Us par purani series ke zaroori fixes (maslan commit `5-6d7f415` aur `6-650ea4b`) aate hain, aur `6-650ea4b` par **`v1.7.10`** tag release hota hai.
5. **`v2` ki beta testing (`7-dbbed99`):** Agli taraf `v2` branch par commit `7-dbbed99` banta hai aur usay **`v2.0.0-beta`** tag lagta hai (final release se pehle aakhri azmaish).
6. **Wapas `main` mein merge aur official release (`v2.0.0`):** Jab saare features mukammal ho jate hain, toh `v2` branch seedhi upar ghoom kar wapas **`main`** branch ke andar merge ho jati hai (safed/hollow gole nishan par), aur wahin final official **`v2.0.0`** tag lagta hai! (Is ke aage `main` par dotted line dikhati hai ke ab project ka future `v2.0.0` se aage badhega.)



**Upgrade notes likhna (`UPGRADE.md` ya `CHANGELOG.md`):**
Halaanke yeh lazmi nahi hai, magar aap ko **upgrade notes** likhne par zaroor ghaur karna chahiye. Yeh riwayati taur par repository ke andar **`UPGRADE.md`** ya **`CHANGELOG.md`** file mein rakhi jati hain. Jaise-jaise developers breaking changes add karein, unhein usi file ko users ke liye wazeh hidayat (instructions) ke saath update karna chahiye — maslan agar kisi ne variable ka naam badla hai, toh usay wahan likhein taake users woh tabdeeli dekh kar apne module ka istemal us ke mutabiq update kar sakein.

Jab aap khush aur mutmain hon aur saare features mukammal ho jayein, toh is branch ko wapas apni **`main` branch mein merge** kar dein aur naya release tag laga dein.

## 9.6.4 Maintaining Your Previous Major Version

Naya major version release kar dene ke baad aap foran purane version se haath nahi jhaad (**wash your hands of**) sakte! Halaanke purane module versions mein **naye features** daalne se inkar karna bilkul aam baat hai, lekin kai baar **bug fixes** dena zaroori ho jata hai.

* Tamaam teams ek hi din mein naye major release par shift nahi hotin.
* **Semantic versioning** istemal karne ke faidon mein se ek yehi hai ke unhein zabardasti foran shift nahi hona padta!
* Yeh baat khaas taur par tab aur sachi hoti hai jab aap ke module ko upgrade karne mein badi mehnat lagti ho ya usay naye provider version ki zaroorat ho.

Agar users aap ke paas purane version ka koi bug lekar aayein, toh usay fix karna ya na karna aap ki marzi hai — halaanke aisa karna apne users ka **bharosa (trust)** jeetne ka bohot behtareen tareeqa hai. Purane version ko update karne ka exact tareeqa aap ke Git repository ke structure par depend kar sakta hai, lekin aam taur par jis version ko patch karna ho, us ke **tag se ek nayi branch** bana kar usay agli release ki buniyaad ke taur par istemal kiya ja sakta hai.

**Kitab ke doosre hisse (Part 2) ka ikhtitam:**
Ab jab hum ne testing aur refactoring dono ko cover kar liya hai, hum is kitab ke doosre hisse ko band karne ke liye tayar hain. Ab aap ke paas Terraform likhne ka ilm, high-quality modules maintain karne ki salahiyat, aur us sab ko production mein le jane ke liye zaroori skills aa chuke hain. Is kitab ka baaqi hissa **advanced Terraform topics** par focus karega — mukhtalif maslon ke **design patterns** se shuru kar ke **apna khud ka provider develop karne** tak!

---

### Summary

* **Safety net aur psychological safety:** Apne modules ki testing karna aap ke systems ko ek mazboot safety net deta hai aur aap ke users/team ko **psychological safety** (zehni sukoon aur bharosa) deta hai.
* **PR review aur breaking changes:** Automated test suites developers ke liye Pull Requests review karna aur breaking changes ko pehchanna aasan bana dete hain.
* **IaC testing ke challenges:** Jab testing ki baat aati hai toh IaC ke saamne kai challenges aate hain, jaise lamba chalne wala waqt (longer run time) aur laawaris reh jane wale resources (orphaned resources).
* **Terratest:** Yeh Terraform ke liye sab se pakka (mature) aur qabil testing framework hai, lekin yeh **Go** zaban mein likha jata hai.
* **Terraform testing framework:** Yeh naya hai, lekin developers ko ek mukammal **Terraform-centric** (seedha HCL aur native) tajurbe ka waada karta hai.
* **Refactoring aur technical debt:** Jaise-jaise projects pakke (mature) hote jate hain, technical debt kam karne aur feature development behtar banane ke liye unhein aksar refactor karne ki zaroorat padti hai.
* **Backward compatibility ki hifazat:** Jo tabdeeliyan backward compatibility todti hon, unhein nihayat ehtiyat aur samajhdari se manage karna chahiye.