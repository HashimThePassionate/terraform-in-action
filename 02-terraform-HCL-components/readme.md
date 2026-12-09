# 1. Terraform HCL Components

Is chapter mein hum neeche diye gaye bunyadi mauzuaat ko tafseel se seekhein ge:

* Ek Terraform workspace aur us ke providers ko configure karne ka tareeqa.
* `terraform` blocks ka bunyadi syntax aur structure.
* `data` sources ki madad se cloud se maloomat look up (dhoondhne) karne ka tareeqa.
* `resource` blocks ke zariye asli infrastructure ko banane aur manage karne ka amal.
* Meta-arguments ka istemal karte hue resources ke kaam karne ke behavior ko tabdeel karna.
* Reusable (dobara istemal hone wale) components banane ke liye modules ka istemal.

Pichle chapter mein hum ne Terraform aur **declarative languages** ke bare mein baat ki thi. Terraform ki declarative language mein aap sirf yeh likhte hain ke aap ka system aakhir mein kaisa dikhna chahiye, aur phir Terraform us tehreer ki buniyad par aap ka system khud banata aur update karta hai. Is concept ko samajhne ke liye ek behtareen real-world misal **construction (taameerati kaam)** ki hai: ek **architect** imarat ka naqsha (plan) banata hai, aur phir ek **construction team** us naqshe ko dekh kar asli imarat khadi karti hai. Bilkul isi tarah, is scenario mein aap **systems architect** hain aur Terraform aap ki **construction crew** hai.

Is chapter mein hum yeh seekhein ge ke un plans (naqshon) ko likha kaise jata hai. Jis tarah taameerati mazdooron aur engineers ko samajhne ke liye ek khaas engineering drawing hoti hai, usi tarah Terraform ki apni ek programming zuban hai jisay **HCL (HashiCorp Configuration Language)** kehte hain. Terraform is zuban ko padhta aur samajhta hai taake cheezon ko taameer kar sake.

Farq sirf itna hai ke yahan hum eent-pathar ki imaratein nahi bana rahe, balkay cloud providers jaise **AWS**, **GCP**, ya **Azure** par aapas mein jude hue (interconnected) resources ka ek mukammal nizam bana rahe hain. Waqt ke saath jab aap ka system badhta aur evolve hota hai, aap sirf apne code ke blueprints ko update karte hain. Is ke baad Terraform khud-ba-khud aap ke chalte hue live system ko upgrade karta hai jab tak ke woh naye blueprint ke bilkul barabar na ho jaye.

Infrastructure ko Terraform ki zuban mein likhne ke bohot se fayde hain, sirf yeh nahi ke is se Terraform ko pata chalta hai ke kya banana hai:

* **Single Source of Truth:** Yeh aap ke tamaam design decisions ka ek pakka aur mustanad record ban jata hai.
* **Team Collaboration:** Doosre developers code ko dekh kar foran samajh sakte hain ke system mein kya banaya ja raha hai. Chahe kisi developer ne pehle un cloud components par kaam na bhi kiya ho, phir bhi woh Terraform ki zuban ko padh kar unhein aasani se pehchan sakta hai.

Yeh chapter Terraform language ke bunyadi components par markooz hai—khaas taur par woh hissay jo aap ko asli infrastructure launch aur update karne ki ijazat dete hain. Hum ek chhoti si misal se shuru karein ge jis mein ek Terraform module ke zariye sirf ek single AWS virtual machine (instance) launch ki jayegi. Phir wahin se hum is language ke mukhtalif hisson ko tod kar dekhein ge ke har hissa kya kaam karta hai aur woh aapas mein kaise mil kar chalte hain. Agle do chapters mein hum isi buniyad par mazeed advanced features seekhein ge.

---

# 2.1 Hello World

Agarche is kitab ka asli markaz Terraform hai, lekin infrastructure aur systems ko samjhe baghair Terraform par baat karna namumkin hai. Terraform darasal infrastructure ko control aur manage karne ka ek framework hai. Ek developer ke taur par aap Terraform ko is liye istemal karte hain taake aap apne dimagh ke infrastructure design ko code ki shakal mein dhaal sakein. Aap is pooray nizam ke architect hain jo mukhtalif tukdon (components) ko aapas mein jod kar ek mukammal system banate hain.

Apne sab se pehle project mein hum mil kar AWS cloud par ek virtual machine launch karein ge. Hum seedha ek asli aur mukammal Terraform project likhne se shuruat karein ge, aur phir baqi poore chapter mein us program ke har ek tukde ka tafseeli post-mortem karein ge.

## 2.1.1 Research and Design

Code likhne ka aaghaz karne se pehle humein thori tehqeeq (research) karni hoti hai. Humein yeh jan-na zaroori hai ke hum kaunsa infrastructure launch karna chahte hain aur usay chalne ke liye kin doosri cheezon par inhisar (depend) karna padega. Research shuru karne ke teen behtareen zariye hain:

* **AWS Official Documentation:** Kyunke hum AWS instance (AWS Cloud mein chalne wali ek virtual machine) launch karna chahte hain, is liye hum seedha AWS ki official website par ja kar asli documentation padh sakte hain.
* **Web Console aur ClickOps:** Zyada tar cloud services ke paas ek web console (browser interface) hota hai jahan aap buttons daba kar haath se (manually) resources bana sakte hain. Haath se resources banane ke is amal ko **ClickOps** kaha jata hai. ClickOps bade aur asli production systems mein scale nahi ho sakta (kyunke is mein waqt zyada lagta hai aur insani ghalti ka khatra rehta hai), lekin nayi cheezein seekhne ke liye yeh ek behtareen tareeqa hai.
* **Terraform Provider Documentation:** Mukhtalif cloud systems ke bare mein seekhne ke liye Terraform ki apni provider documentation ek shandar jagah hai. AWS instance resource ki documentation ([https://mng.bz/VVqr](https://mng.bz/VVqr)) dekh kar humein pata chal jata hai ke kaunse parameters mojood hain aur un mein se kaunse lazmi (required) hain.

Documentation (khaas taur par Terraform resource documentation) ko padhne ke baad humein yeh pata chalta hai ke ek AWS instance launch karne ke liye kam az kam teen cheezon (parameters) ki zaroorat hoti hai:

* **`ami`:** Yeh parameter **Amazon Machine Image** ke liye hota hai. Yeh ek tayyar-shuda template hota hai jis mein operating system (jaise Ubuntu ya Windows) aur bunyadi software shamil hota hai. Jab AWS koi nayi virtual machine banata hai toh woh isi template ki copy istemal karta hai.
* **`instance_type`:** Yeh parameter AWS ko batata hai ke humein kis qism aur taqat ki machine chalani hai. AWS ke paas sainkron (hundreds) mukhtalif instance types hain, aur har type mein CPUs ki tadaad, RAM (memory) ki miqdar, aur izafi features alag-alag hote hain.
* **`subnet_id`:** Yeh aakhri parameter AWS ko batata hai ke instance ko kis network (subnet) ke andar launch karna hai. Technically machine launch karne ke liye yeh lazmi nahi hai, lekin agar hum khud subnet nahi batate toh AWS hamari machine ko apne **default subnet** mein launch kar deta hai—jo shayad security ya network design ke lihaz se hamari pasandida jagah na ho.

Humein apni machine launch karne ke liye yeh teeno values chahiye, lekin sawal yeh hai ke yeh values aayein gi kahan se? Kuch cases mein in values ko ek khaas pattern ya sharton (parameters) ki buniyad par code ke zariye khud-ba-khud dhoondha (dynamically look up) ja sakta hai. Amazon Machine Image (AMI) ki value isi tareeqay se nikalna aam baat hai. Doosre cases mein yeh configuration user khud deta hai—jis par hum Chapter 3 mein tafseel se baat karein ge.

## 2.1.2 Creating the Project

Agle chand hisson mein, aur is poori kitab ke dauran, hum apni commands ek terminal ke andar chalayein ge. Agar aap Windows operating system istemal kar rahe hain, toh aap ko **Windows Subsystem for Linux (WSL)** install kar lena chahiye, kyunke Terraform ke liye banaye gaye zyada tar tools WSL (Linux mahol) ke andar sab se behtareen kaam karte hain.

Sab se pehla kaam humein apna naya project folder banana hai. Terminal mein hum ek naya folder banayein ge aur us ke andar ek **Git repository** initialize karein ge taake jaise-jaise hamara code aage badhe, hum apni tabdeeliyon ko mehfooz (save) rakh sakein. Aage chal kar hum dekhein ge ke pehle se bane hue templates se naye projects kaise shuru kiye jate hain, lekin abhi ke liye hum ek bilkul khali Git repository se shuruat karein ge taake file structure saaf nazar aaye:

```bash
mkdir terraform_aws_modules
cd terraform_aws_modules
git init
```

In teeno commands ka kaam line-by-line samajhein:

* `mkdir terraform_aws_modules`: Yeh command aap ke mojooda folder ke andar `terraform_aws_modules` ke naam se ek nayi directory (folder) banati hai.
* `cd terraform_aws_modules`: Yeh command terminal ko aap ke naye banaye gaye folder ke andar le jati hai.
* `git init`: Yeh command is folder ko ek Git repository mein tabdeel kar deti hai taake code ke versions ka hisab rakha ja sake.

Ab is folder ke andar hum teen Terraform files banayein ge: `main.tf`, `lookups.tf`, aur `providers.tf`. Aap in files ka naam kuch bhi rakh sakte hain, bas shart yeh hai ke un ke aakhir mein `.tf` extension laga ho. `.tf` extension Terraform ko batata hai ke plan banate waqt in files ko padhna hai. Is ke bawajood, files ko aise naam dena ek achi aadat hai jin se saaf pata chale ke un ke andar kya likha hai—is se doosre logon ke liye aap ke code par kaam karna aasan ho jata hai:

* **`providers.tf`:** Is file mein hum apne provider ki bunyadi settings rakhein ge, jaise ke hum provider ka kaunsa version istemal karna chahte hain.
* **`lookups.tf`:** Is file mein hum kuch `data` sources likhein ge taake cloud se zaroori configuration values ko apne code mein mangwa sakein.
* **`main.tf`:** Is file mein hamari asli infrastructure logic (jaise virtual machine banana) likhi jayegi.

Terminal mein hum `touch` command ki madad se yeh teeno files ek hi saath bana sakte hain (ya aap apne pasandida code editor/IDE se bhi bana sakte hain):

```bash
touch {main,lookups,providers}.tf
```

* `{main,lookups,providers}.tf` Bash shell ka ek shortcut hai jo ek hi waqt mein teen khali files (`main.tf`, `lookups.tf`, aur `providers.tf`) bana deta hai.
* Agar aap Windows par PowerShell istemal kar rahe hain toh `touch` ki jagah `New-Item main.tf, lookups.tf, providers.tf` command chalayein.

Ab jab ke hamari Terraform files ban chuki hain, hum apna program likhna shuru kar sakte hain.

## 2.1.3 Setup Providers

Sab se pehle humein Terraform ko yeh batana hoga ke hum kaunse **providers** istemal karna chahte hain. Kyunke hamara yeh pehla project AWS par ek virtual machine launch karne ke liye hai, is liye humein **AWS provider** ki zaroorat hogi jo Terraform ko AWS ke resources tak rasai (access) dega. Is ke liye humein apna pehla Terraform code likhna hoga.

Pichle chapter mein hum ne Terraform aur **HashiCorp Configuration Language (HCL)** par thori baat ki thi. Terraform HCL tamaam settings ko **blocks** ki shakal mein ikatha karta hai, aur mukhtalif kaamon ke liye mukhtalif qism ke blocks istemal hote hain. Yahan hum **`terraform` block** istemal karein ge, jo khud Terraform ki apni settings configure karne ke liye hota hai. Yeh bilkul waisa hi hai jaise JavaScript projects mein `package.json` file hoti hai ya Python projects mein `projects.toml` (`pyproject.toml`) file hoti hai.

Jis tarah JavaScript ya Python apni un files mein likhte hain ke project ko kaunsi libraries ya dependencies chahiye, bilkul usi tarah hum `terraform` block ke andar apni zaroori dependencies likhte hain. Hum `terraform` block ke andar ek chhota block (subblock) banayein ge jis ka naam **`required_providers`** hai, jo Terraform ko batayega ke AWS provider plugin install karna hai. Is ke saath hum ek alag **`provider` block** bhi likhein ge jo AWS provider ko batayega ke machine banate waqt kis AWS region mein login karna hai. Hum chapter mein aage chal kar `required_providers` aur `provider` block ke darmiyan gehre farq ko dekhein ge, lekin abhi ke liye itna samajh lein ke `required_providers` Terraform ko batata hai ke **kya install karna hai**, jabke `provider` block us install kiye gaye provider ko **configure** karta hai.

**Listing 2.1 Configuring Required Providers** (`providers.tf`)

```hcl
terraform { #A
  required_providers { #B
    aws = { #C
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" { #D
  region = "us-east-1" #E
}

#A Terraform Settings Block defines workspace settings.
#B This subblock tells Terraform which providers to install.
#C This project uses the AWS Provider.
#D Provider blocks are used to configure providers.
#E This is typically set as a variable, not hard coded.
```

Is code ki har ek line ko detail se samajhein:

1. `terraform {`: Yeh **Terraform Settings Block** (`#A`) shuru karta hai jo poore workspace ke bunyadi rules aur dependencies tay karta hai.
2. `required_providers {`: Yeh ek subblock (`#B`) hai jo Terraform ko batata hai ke internet (Terraform Registry) se kaunse provider plugins download aur install karne hain.
3. `aws = {`: Yahan hum is provider ko apni marzi ka ek mukhtasar local naam `aws` (`#C`) de rahe hain taake baqi code mein isay pehchana ja sake.
4. `source = "hashicorp/aws"`: Yeh Terraform ko batata hai ke yeh plugin HashiCorp ke official namespace (`hashicorp`) se `aws` ke naam se download karna hai.
5. `version = "~> 5.0"`: Yeh version constraint hai. `~>` (pessimistic constraint operator) ka matlab hai ke AWS provider ka version `5.0` ya us se bada koi bhi minor version (jaise `5.1`, `5.85`) install karo, lekin version `6.0` par mat jana kyunke bade version mein breaking changes ho sakte hain.
6. `}` aur `}`: Pehle `aws` map band hota hai, phir `required_providers` subblock, aur phir `terraform` block band hota hai.
7. `provider "aws" {`: Yeh asli **Provider Block** (`#D`) hai jo download kiye gaye AWS provider ko kaam karne ki settings deta hai.
8. `region = "us-east-1"`: Yeh batata hai ke hamare saare AWS resources North Virginia (`us-east-1`) region mein banayein jayein. Real projects mein isay hardcode karne ke bajaye variable (`#E`) ke zariye diya jata hai.
9. `}`: Provider block band hota hai.

Ek ahem baat: Agar aap HashiCorp ke official namespace wale providers istemal kar rahe hain toh `required_providers` block ko chhora (skip) bhi ja sakta hai, kyunke Terraform code mein likhe resources ko dekh kar khud pehchan leta hai aur sahi provider install kar leta hai. Lekin aisa karna **achi practice nahi hai**. Agar aap wazeh taur par provider define nahi karein ge toh aap us ka version fix nahi kar sakein ge—aur agar kal ko provider ka koi naya version aa gaya toh aap ka purana code toot sakta hai.


| Code ka Hissa | Kis Ki Taraf Se Hai? (Category) | Tafseel (Why & How) |
| --- | --- | --- |
| `terraform` | **Terraform Built-in Keyword** | Terraform ki apni language (HCL) ka reserve word. Aap iska naam change nahi kar sakte. |
| `required_providers` | **Terraform Built-in Keyword** | Terraform ka fix sub-block jo sirf `terraform { }` ke andar hi likha ja sakta hai. |
| `source` | **Terraform Built-in Argument** | Terraform ko plugin ka address batane ke liye fix keyword. |
| `version` | **Terraform Built-in Argument** | Terraform ko plugin ka version batane ke liye fix keyword. |
| `provider` | **Terraform Built-in Keyword** | Kisi bhi cloud (AWS, Azure, GCP) ko configure karne ke liye Terraform ka fix keyword. |
| `aws` (in `aws = {`) | **User-Defined (Local Name)** | Yeh aap khud rakhte hain (magar standard `aws` hi rakha jata hai). |
| `"hashicorp/aws"` | **Terraform Registry Identifier** | Terraform ke official store (Registry) par majood AWS plugin ka official path. |
| `"~> 5.0"` | **Terraform Version Syntax** | `~>` Terraform ka apna operator hai, aur `5.0` HashiCorp ke AWS plugin ka release version hai. |
| `"aws"` (in `provider "aws"`) | **Reference to Local Name** | Yeh upar wale `aws = {` se match hona zaroori hai. |
| `region` | **AWS Provider Schema Argument** | Yeh Terraform ka keyword **nahi** hai; yeh AWS ke plugin ne define kiya hai. (Maslan Docker provider mein `region` nahi hota, wahan `host` hota hai). |
| `"us-east-1"` | **AWS Official Value** | Yeh khalis **Amazon Web Services (AWS)** ka official region code hai. |


Ab jab ke hum ne Terraform ko AWS provider ([https://mng.bz/xKJq](https://mng.bz/xKJq)) istemal karne ka keh diya hai, humein AWS ke tamaam resources aur data sources mil gaye hain.

## 2.1.4 Getting Our Configuration Values

Apni research ke dauran hum ne seekha tha ke AWS instance resource ko teen parameters chahiye: ek **AMI**, ek **instance type**, aur ikhtiyari taur par ek **subnet**.

In teeno mein sab se aasan `instance_type` hai. Abhi hum sirf development (seekhne ke marhale) mein hain, is liye hum isay ek sasti instance family par hardcode kar sakte hain. **`t3.micro`** ek acha intekhab hai kyunke is ki qeemat bohot kam hoti hai. Aam taur par code mein values hardcode karna achi aadat nahi hai, aur agle chapter mein hum **input variables** seekhein ge jin ki madad se developers khud apni marzi ki value de sakein ge.

Baqi do parameters (`ami` aur `subnet_id`) thore pechida hain:

* **AMI ko hardcode kyun nahi karna chahiye?** Yeh bohot zaroori hai ke hum hamesha taza-tareen (newest) AMI ke saath machine launch karein, kyunke nayi machine images mein zaroori bug fixes aur security updates shamil hote hain. Agar hum AMI ID ko hardcode kar dein toh har baar naya security update aane par humein apne code ka naya version likh kar publish karna padega. Infrastructure as Code ki sab se badi khoobi yahi hai ke hum hardcoding ke bajaye in values ko dynamically look up (dhoondh) sakte hain.
* **Subnet ko hardcode kyun nahi karna chahiye?** Agar hum subnet ki ID hardcode kar dein toh hamara yeh code sirf usi ek AWS account mein chal sakega jis mein woh khaas subnet mojood hai—is ka matlab hamara code reusable nahi rahega. Asool yeh hai ke humein hamesha apne code ko **portable** (har jagah chalne ke qabil) banana chahiye.

In dono maslon ka hal Terraform humein **data sources** ki shakal mein deta hai. Data sources aise khaas blocks hain jo sirf maloomat dhoondhne (look up) ke liye istemal hote hain. Yeh sirf **read-only** hote hain aur cloud mein kabhi bhi koi tabdeeli nahi kar sakte—yeh sirf bahar se data padh kar aap ke program mein istemal karne ke liye pesh karte hain.

Sab se pehle hum apni AMI dhoondhne ke liye **`aws_ami` data source** banayein ge. Is ke liye humein kuch shartein (parameters) lagani hon gi taake yeh bilkul sahi AMI dhoondh kar laye:

* **`owners`:** Yeh un AWS accounts ki list hoti hai jin ki banayi hui AMIs hum dhoondhna chahte hain. Writer ko Ubuntu operating system pasand hai, is liye unhon ne Ubuntu banane wali company (**Canonical**) ka official AWS account ID (`099720109477`) dhoondh kar yahan likha taake sirf unhi ki official public AMIs uthayi jayein (kisi ajnabi ki banayi hui image nahi).
* **`most_recent`:** Yeh filter ko batata hai ke humein woh AMI chahiye jo sab se aakhir mein (latest) publish hui hai, taake humein taza-tareen bug fixes aur security patches milein. Kyunke hum ne isay `true` rakha hai, jab bhi Ubuntu ki nayi image aayegi, yeh data source khud-ba-khud nayi AMI wapas karega.
* **`filter`:** Yeh ek subblock hai, jis ka matlab hai ke hum ek hi object par aik se zyada filters laga sakte hain. Pehla filter Terraform ko batata hai ke sirf woh images uthao jo hamare AWS EC2 infrastructure (`hvm` virtualization) par chal sakti hain. Doosra filter sirf un images ko chunta hai jin ka naam hamare bataye gaye pattern se match karta hai (har publisher ke naam rakhne ka apna khaas format hota hai).

In saare parameters ke milne se humein ek single aur bilkul sahi AMI mil jati hai jis se hum apni virtual machine launch kar sakte hain.

Is ke baad humein apni **subnet ID** bhi look up karni hai. Subnet ID dhoondhne ke liye hum **`aws_subnets` data source** istemal kar sakte hain. Lekin yahan hum ek chhoti si uljhan mein phans jate hain: subnet dhoondhne ke liye humein pehle ek **Virtual Private Cloud (VPC)** batana padta hai. Yeh is baat ki ek behtareen misal hai ke infrastructure banate waqt cheezein kaise ek doosre se judi hoti hain (**cascading dependency**)—resource **A** banane ke liye aap ko **B** chahiye hota hai, aur **B** hasil karne ke liye **C** dhoondhna padta hai. Abhi ke liye hum **`aws_vpc` data source** ki madad se us region ka default VPC dhoondhein ge aur phir us ki ID ko apne `aws_subnets` data source ke hawale kar dein ge.

Hum yeh saare data sources apni pehle banayi gayi `lookups.tf` file mein rakhein ge.

**Listing 2.2 Using Terraform to Look Up Data** (`lookups.tf`)

```hcl
data "aws_vpc" "default" { #A
  default = true
}

data "aws_subnets" "default" {
  filter { #B
    name   = "vpc-id"
    values = [data.aws_vpc.default.id] #C
  }
}

data "aws_ami" "ubuntu" {
  owners      = ["099720109477"] #D
  most_recent = true

  filter { #E
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }
}

#A Data Sources are read only lookups.
#B This data block uses filter subblocks to restrict which subnets get returned.
#C The id attribute is computed from the aws_vpc data lookup.
#D This is the AWS Account for Cannonical, the makers of Ubuntu.
#E Blocks can have subblocks.
```

Is code ki har ek line ko tafseel se samajhein:

1. `data "aws_vpc" "default" {`: Yeh ek read-only data source (`#A`) shuru karta hai jo AWS se VPC dhoondhe ga. `aws_vpc` is ki qism hai aur `default` is ka local naam hai.
2. `default = true`: Yeh AWS ko batata hai ke is region ka default VPC dhoondh kar lao.
3. `}`: `aws_vpc` data block band hota hai.
4. `data "aws_subnets" "default" {`: Yeh doosra data source hai jo subnet IDs ki list dhoondhe ga.
5. `filter {`: Yeh ek filter subblock (`#B`) hai jo batata hai ke kaunse subnets wapas lane hain.
6. `name = "vpc-id"`: Hum subnet ko us ke VPC ID ki buniyad par filter kar rahe hain.
7. `values = [data.aws_vpc.default.id]`: Yahan hum upar wale data source se nikali gayi default VPC ki `id` (`#C`) pass kar rahe hain. Note karein ke reference karne ka formula `data.<TYPE>.<NAME>.<ATTRIBUTE>` hai.
8. `}` aur `}`: Filter subblock aur `aws_subnets` block band hote hain.
9. `data "aws_ami" "ubuntu" {`: Yeh teesra data source hai jo Ubuntu ki AMI dhoondhe ga.
10. `owners = ["099720109477"]`: Sirf Canonical (`#D`, Ubuntu banane wali company) ke official AWS account ki images talash karo.
11. `most_recent = true`: Agar ek se zyada images milein toh sab se taza-tareen image chuno.
12. `filter {` se `}` tak: Pehla filter subblock (`#E`) jo `virtualization-type` ko `hvm` (Hardware Virtual Machine) tak mehdood karta hai.
13. Doosra `filter {` se `}` tak: Yeh `name` ko `ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*` pattern se match karta hai, jahan `*` ka matlab hai ke aakhir mein koi bhi date ya build number ho sakta hai.
14. `}`: `aws_ami` data block band hota hai.


| Code ka Hissa | Kis Ki Taraf Se Hai? | Tafseel |
| --- | --- | --- |
| `data` | **Terraform Built-in Block Keyword** | Terraform HCL ka fix keyword jo existing data read karne ke liye use hota hai. |
| `filter` | **AWS Provider Sub-block** | `aws_vpc`, `aws_subnets`, aur `aws_ami` jaise AWS data sources mein define kiya gaya filter sub-block. |
| `name` aur `values` (inside `filter`) | **AWS Provider Arguments** | `filter` block ke andar required arguments hain. |
| `data.<TYPE>.<LABEL>.<ATTR>` | **Terraform Reference Syntax** | Terraform ka expression rule jis se data source ke attributes (jaise `.id`) parhe jaate hain. |
| `aws_vpc`, `aws_subnets`, `aws_ami` | **AWS Provider Data Source Types** | HashiCorp ke AWS provider ke defined types hain, Terraform core ke nahi. |
| `"default"` aur `"ubuntu"` | **User-Defined Local Labels** | Yeh labels aap khud likhte hain (inhein change bhi kar sakte hain, bas reference wahi rakhna hoga). |
| `default` (argument in `aws_vpc`) | **AWS Provider Argument** | `aws_vpc` data source ka argument jo default VPC check karta hai. |
| `owners` aur `most_recent` | **AWS Provider Arguments** | `aws_ami` data source ke arguments hain jo owner aur latest image selection control karte hain. |
| `"vpc-id"`, `"virtualization-type"`, `"hvm"`, `"ubuntu/images/..."` | **AWS EC2 / AMI API Filter Names & Values** | Yeh AWS EC2 API filters (`describe-subnets` / `describe-images`) aur Ubuntu AMI naming ke values hain. |
| `"099720109477"` | **AWS Account ID (Canonical)** | Yeh AWS account identifier hai jo Ubuntu images ke owner ko represent karta hai. |

## 2.1.5 Creating an Instance

Ab asli jadoo ka waqt hai—hum Terraform ke **`resource` block** ka istemal karte hue apna `aws_instance` banayein ge aur us mein apne data lookups se hasil ki gayi values lagayein ge. Apni `main.tf` file mein humein ek `resource` block likhna hoga jo `aws_instance` ki numaindagi karega, aur phir data sources ke attributes ko is resource block ke parameters ke saath jodna hoga.

* **`ami` parameter:** Yeh value seedha `aws_ami` data source ([https://mng.bz/AQ2E](https://mng.bz/AQ2E)) se aati hai. Hum us data source ke `id` attribute ko yahan pass karte hain.
* **`subnet_id` parameter:** Yeh thora sa mukhtalif hai. Jo data source (`aws_subnets`) hum ne istemal kiya hai, woh kisi ek subnet ki ID nahi balkay **subnet IDs ki ek poori list** wapas karta hai. Hum us list mein se pehla subnet utha kar `subnet_id` ko dein ge. Bade aur pechida networks mein (jahan public aur private subnets alag hote hain) wahan tags par filter lagana ek aam pattern hai.
* **`instance_type` parameter:** Aakhir mein hum is field ko testing ke liye sab se sasti machine (`t3.micro`) par hardcode karte hain. Kyunke Terraform asli infrastructure banata hai aur cloud infrastructure par asli paise kharch hote hain, is liye apni pasand ke bare mein **price-conscious (kharch ke muamle mein mohtat)** rehna bohot zaroori hai. Default taur par kam taqatwar machine rakhne ka matlab yeh hai ke koi shakhs ghalti se aap ka code chala kar apni tawaqqu se zyada paise kharch na kar baithe. Chapter 3 mein hum seekhein ge ke users ko yeh ikhtiyar kaise diya jaye ke woh apni marzi se zyada taqatwar machines bhi chun sakein.

**Listing 2.3 Defining an AWS Instance with Code** (`main.tf`)

```hcl
resource "aws_instance" "hello_world" { #A
  ami           = data.aws_ami.ubuntu.id
  subnet_id     = data.aws_subnets.default.ids[0]
  instance_type = "t3.micro" #B
}

#A Resource blocks map to specific infrastructure.
#B This is typically set as a variable, not hard coded.
```

Is code ki har ek line ko tafseel se samajhein:

1. `resource "aws_instance" "hello_world" {`: Yeh ek **Resource Block** (`#A`) hai jo AWS cloud mein ek asli EC2 virtual machine banata hai. `aws_instance` resource ki qism hai aur `hello_world` is ka local naam hai jo hum ne rakha hai.
2. `ami = data.aws_ami.ubuntu.id`: Yeh `lookups.tf` mein dhoondhi gayi Ubuntu AMI ki ID is machine ko deta hai.
3. `subnet_id = data.aws_subnets.default.ids[0]`: `data.aws_subnets.default.ids` ek list hai, aur `[0]` likhne se programming ke zero-based index ke mutabiq us list ka pehla subnet select hota hai.
4. `instance_type = "t3.micro"`: Machine ka size `t3.micro` rakha gaya hai (`#B`, jisay aam taur par variable banaya jata hai).
5. `}`: Resource block band hota hai.

Is ke saath hi hamara AWS instance code ki shakal mein mukammal taur par define ho chuka hai aur launch hone ke liye tayyar hai.

| Code ka Hissa | Kis Ki Taraf Se Hai? | Tafseel (Why & How) |
| --- | --- | --- |
| `resource` | **Terraform Built-in Block Keyword** | Terraform HCL ka fix keyword jo naya infrastructure banane ke liye use hota hai. |
| `data.<TYPE>.<LABEL>.<ATTR>` | **Terraform Reference Syntax** | Terraform ka expression rule jis ke zariye ek block ka output doosre block mein pass hota hai. |
| `[0]` (List Indexing) | **Terraform HCL Expression Syntax** | Terraform ki apni language (HCL) ka syntax jo kisi list ka pehla item (index 0) nikalta hai. |
| `"aws_instance"` | **AWS Provider Resource Type** | HashiCorp ke AWS plugin ka defined resource type (Terraform core ko khud se nahi pata ke `aws_instance` kya hota hai, yeh AWS provider batata hai). |
| `"hello_world"` | **User-Defined Local Label** | Yeh naam aapne khud rakha hai. Aap iski jagah `"my_server"` ya `"web_1"` bhi likh sakte hain. |
| `ami`, `subnet_id`, `instance_type` | **AWS Provider Arguments** | Yeh `aws_instance` resource ke schema mein define kiye gaye AWS-specific arguments hain. |
| `ids` (in `.ids[0]`) | **AWS Provider Exported Attribute** | `aws_subnets` data source jo output list wapas karta hai, us attribute ka naam AWS provider ne `ids` rakha hai. |
| `"t3.micro"` | **AWS Official Value** | Yeh khalis **Amazon Web Services (AWS)** ka official EC2 instance type code hai. |


## 2.1.6 Running Terraform

Ab hum waqai apna code chalana aur apna AWS instance launch karna chahte hain!

Shuru karne se pehle humein yeh yaqeeni banana hoga ke Terraform hamare AWS account tak rasai (access) hasil kar sake. Terraform ke mukhtalif providers ke paas authentication ka koi ek mushtarka (standard) tareeqa nahi hota, balkay har provider apna login nizam khud tay karta hai. Is ka matlab hai ke humein AWS provider documentation ([https://mng.bz/ZlZj](https://mng.bz/ZlZj)) dekhni hogi ke woh credentials kaise leta hai. Khush-qismati se AWS Terraform provider bilkul wohi standard configuration istemal karta hai jo doosre AWS tools jaise **Boto3** (Python library) ya **AWS Command-Line Interface (CLI)** istemal karte hain. Lehaza hum AWS CLI install karke terminal mein `aws configure` command chala sakte hain aur apni AWS Access Key aur Secret Key wahan darj kar sakte hain.

Jab credentials set ho jayein, toh sab se pehle humein apne workspace ko **initialize** karna hota hai. Yeh woh marhala hai jab Terraform hamare code mein likhe gaye tamaam providers aur modules ko internet se download karta hai. Is ke liye hum terminal mein `terraform init` command chalate hain.

**Listing 2.4 Terraform Initializing with the CLI**

```text
Initializing the backend...

Initializing provider plugins...
- Finding hashicorp/aws versions matching "~> 5.0"...
- Installing hashicorp/aws v5.51.0...
- Installed hashicorp/aws v5.51.0 (signed by HashiCorp)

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
```

*(Note: Writer ne Listing 2.1 mein `~> 5.0` dikhaya hai jabke kitab ke is console output mein purani run ka `~> 5.0` aur `v5.51.0` dikhaya gaya hai.)*

Is console output ki har ek line ka matlab samajhein:

* `Initializing the backend...`: Terraform check karta hai ke state file kahan mehfooz karni hai (default taur par aap ke apne computer ke folder mein).
* `Initializing provider plugins...`: Ab Terraform `required_providers` block mein likhe plugins ko talash karna shuru karta hai.
* `- Finding hashicorp/aws versions matching "~> 5.0"...`: Terraform Registry par `hashicorp/aws` ke mutabiq versions dhoondhe ja rahe hain.
* `- Installing hashicorp/aws v5.51.0...`: Mutabiq version (`v5.51.0`) download aur install kiya ja raha hai.
* `- Installed hashicorp/aws v5.51.0 (signed by HashiCorp)`: Plugin install ho gaya hai aur HashiCorp ke cryptographic signature se is ki tasdeeq bhi ho chuki hai ke file asli hai.
* `Terraform has created a lock file .terraform.lock.hcl...`: Terraform ne ek `.terraform.lock.hcl` file banayi hai jis mein exact provider version aur us ke security hashes likhe hain. Output humein mashwara deta hai ke is file ko apne Git repository mein zaroor commit karein taake aap ki team ka har member aur CI/CD pipeline bilkul wohi exact provider version istemal kare.
* `Terraform has been successfully initialized!`: Initialization kamyabi se mukammal ho gayi, aur ab aap `terraform plan` chala sakte hain.
* `If you ever set or change modules or backend configuration...`: Agar aap mustaqbil mein naye modules ya backend settings badlein toh `terraform init` dobara chalana hoga.

Initialization ke baad hum apna **`terraform plan`** chalate hain taake tasdeeq kar sakein ke Terraform bilkul wohi kaam karne ja raha hai jis ki hum ne tawaqqu ki thi. Khaas taur par hum yeh dekhna chahte hain ke Terraform hamare liye sirf ek single resource—yani ek AWS instance—create karne ja raha hai.

**Listing 2.5 Terraform Planning with the CLI**

```text
data.aws_vpc.default: Reading...
data.aws_ami.ubuntu: Reading...
data.aws_ami.ubuntu: Read complete after 0s [id=ami-0cb81cb395fc2e305]
data.aws_vpc.default: Read complete after 0s [id=vpc-cc5449a4]
data.aws_subnets.default: Reading...
data.aws_subnets.default: Read complete after 0s [id=us-east-2]

Terraform used the selected providers to generate the following execution
plan. Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # aws_instance.hello_world will be created
  + resource "aws_instance" "hello_world" {
      + ami                                  = "ami-0cb81cb394fc2e305"
      + arn                                  = (known after apply)
      + associate_public_ip_address          = (known after apply)
      + availability_zone                    = (known after apply)
      + cpu_core_count                       = (known after apply)
      + cpu_threads_per_core                 = (known after apply)
      + disable_api_stop                     = (known after apply)
      + disable_api_termination              = (known after apply)
      + ebs_optimized                        = (known after apply)
      + get_password_data                    = false
      + host_id                              = (known after apply)
      + host_resource_group_arn              = (known after apply)
      + id                                   = (known after apply)
      + instance_initiated_shutdown_behavior = (known after apply)
      + instance_state                       = (known after apply)
      + instance_type                        = "t3.micro"
      + ipv6_address_count                   = (known after apply)
      + ipv6_addresses                       = (known after apply)
      + key_name                             = (known after apply)
      + monitoring                           = (known after apply)
      + outpost_arn                          = (known after apply)
      + password_data                        = (known after apply)
      + placement_group                      = (known after apply)
      + placement_partition_number           = (known after apply)
      + primary_network_interface_id         = (known after apply)
      + private_dns                          = (known after apply)
      + private_ip                           = (known after apply)
      + public_dns                           = (known after apply)
      + public_ip                            = (known after apply)
      + secondary_private_ips                = (known after apply)
      + security_groups                      = (known after apply)
      + source_dest_check                    = true
      + subnet_id                            = "subnet-b96b6ed1"
      + tags                                 = {
          + "CreatedBy" = "terraform"
        }
      + tags_all                             = {
          + "CreatedBy" = "terraform"
        }
      + tenancy                              = (known after apply)
      + user_data                            = (known after apply)
      + user_data_base64                     = (known after apply)
      + user_data_replace_on_change          = false
      + vpc_security_group_ids               = (known after apply)

      + capacity_reservation_specification {
          + capacity_reservation_preference = (known after apply)

          + capacity_reservation_target {
              + capacity_reservation_id                 = (known after apply)
              + capacity_reservation_resource_group_arn = (known after apply)
            }
        }

      + ebs_block_device {
          + delete_on_termination = (known after apply)
          + device_name           = (known after apply)
          + encrypted             = (known after apply)
          + iops                  = (known after apply)
          + kms_key_id            = (known after apply)
          + snapshot_id           = (known after apply)
          + tags                  = (known after apply)
          + throughput            = (known after apply)
          + volume_id             = (known after apply)
          + volume_size           = (known after apply)
          + volume_type           = (known after apply)
        }

      + enclave_options {
          + enabled = (known after apply)
        }

      + ephemeral_block_device {
          + device_name  = (known after apply)
          + no_device    = (known after apply)
          + virtual_name = (known after apply)
        }

      + maintenance_options {
          + auto_recovery = (known after apply)
        }

      + metadata_options {
          + http_endpoint               = (known after apply)
          + http_put_response_hop_limit = (known after apply)
          + http_tokens                 = (known after apply)
          + instance_metadata_tags      = (known after apply)
        }

      + network_interface {
          + delete_on_termination = (known after apply)
          + device_index          = (known after apply)
          + network_card_index    = (known after apply)
          + network_interface_id  = (known after apply)
        }

      + private_dns_name_options {
          + enable_resource_name_dns_a_record    = (known after apply)
          + enable_resource_name_dns_aaaa_record = (known after apply)
          + hostname_type                        = (known after apply)
        }

      + root_block_device {
          + delete_on_termination = (known after apply)
          + device_name           = (known after apply)
          + encrypted             = (known after apply)
          + iops                  = (known after apply)
          + kms_key_id            = (known after apply)
          + tags                  = (known after apply)
          + throughput            = (known after apply)
          + volume_id             = (known after apply)
          + volume_size           = (known after apply)
          + volume_type           = (known after apply)
        }
    }

Plan: 1 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + aws_instance_arn = (known after apply)

─────────────────────────────────────────────────────────────────────────────

Saved the plan to: plan.tfplan

To perform exactly these actions, run the following command to apply:
    terraform apply "plan.tfplan"
```

Is `terraform plan` output ko step-by-step aur line-by-line samajhein:

* **Data Sources ka Read Hona (Lines 1-6):**
* `data.aws_vpc.default: Reading...` aur `data.aws_ami.ubuntu: Reading...`: Yeh dono data sources kisi cheez par depend nahi karte, is liye Terraform ne inhein ek saath (parallel) padhna shuru kiya aur `0s` mein AMI (`id=ami-0cb81cb394fc2e305`) aur default VPC (`id=vpc-cc5449a4`) dhoondh liya.
* `data.aws_subnets.default: Reading...`: Kyunke `aws_subnets` ko `aws_vpc` ki ID chahiye thi, is liye yeh VPC milne ke baad chala aur us ne subnets ki list nikal li.


* **Action Symbol (`+ create`):**
* Sabz rang ka `+` nishan batata hai ke yeh resource cloud mein pehle se mojood nahi hai aur ab naya banaya jayega.


* **Known Values vs. `(known after apply)`:**
* Jo values hum ne di hain ya data sources ne nikal li hain, woh saaf nazar aa rahi hain: `ami = "ami-0cb81cb394fc2e305"`, `instance_type = "t3.micro"`, aur `subnet_id = "subnet-b96b6ed1"`.
* Jin attributes ke aage `(known after apply)` likha hai (jaise `id`, `arn`, `public_ip`, `private_ip`, `availability_zone`), un ki values abhi Terraform ko maloom nahi hain kyunke woh AWS cloud par machine banne ke baad AWS khud assign karega.
* `tags` aur `tags_all` mein `"CreatedBy" = "terraform"` aur niche `Outputs` mein `aws_instance_arn` dikh raha hai (jo provider ke `default_tags` aur `output` block se aata hai).


* **Nested Configuration Blocks:**
* `capacity_reservation_specification`, `ebs_block_device`, `enclave_options`, `ephemeral_block_device`, `maintenance_options`, `metadata_options`, `network_interface`, `private_dns_name_options`, aur `root_block_device` EC2 instance ki andarooni storage aur network settings hain jin ki details machine banne ke baad tay hon gi.


* **Plan Summary aur Saved Plan File:**
* `Plan: 1 to add, 0 to change, 0 to destroy.`: Poora khulasa ke sirf 1 nayi cheez banegi, 0 tabdeel hon gi, aur 0 delete hon gi.
* `Saved the plan to: plan.tfplan`: Kyunke yeh plan `terraform plan -out=plan.tfplan` ke zariye save kiya gaya tha, is liye Terraform keh raha hai ke bilkul yahi actions chalane ke liye `terraform apply "plan.tfplan"` run karein.



Yeh plan humein dikhata hai ke Terraform kya karne ka irada rakhta hai. Is case mein hum sirf ek single resource bana rahe hain, aur kyunke yeh hamari pehli run hai, hum kisi mojooda resource ko tabdeel ya tabah (destroy) nahi kar rahe. Kyunke plan mein koi error nahi hai aur yeh bilkul hamari marzi ki configuration dikha raha hai, hum aage badh kar isay apply kar sakte hain **`terraform apply`**.

**Listing 2.6 Terraform Apply with the CLI**

```text
aws_instance.hello_world: Creating...
aws_instance.hello_world: Still creating... [10s elapsed]
aws_instance.hello_world: Creation complete after 12s [id=i-01792587739c8e453]

Apply complete! Resources: 1 added, 0 changed, 0 destroyed.
```

Is `terraform apply` output ki har line ko samajhein:

* `aws_instance.hello_world: Creating...`: Terraform ne AWS API ko request bhej kar EC2 instance banana shuru kar diya hai.
* `aws_instance.hello_world: Still creating... [10s elapsed]`: 10 second guzar chuke hain aur AWS machine ko boot aur tayyar kar raha hai.
* `aws_instance.hello_world: Creation complete after 12s [id=i-01792587739c8e453]`: 12 second ke baad machine mukammal taur par ban gayi aur AWS ne usay ek unique ID (`i-01792587739c8e453`) de di.
* `Apply complete! Resources: 1 added, 0 changed, 0 destroyed.`: Aakhri tasdeeq ke poora amal kamyab raha aur 1 resource cloud mein shamil ho gaya hai.

Kamyabi! Hamare program ne ek single resource yani ek AWS instance (ID: `i-01792587739c8e453`) bana diya hai.

Yeh Terraform ki ek bohot hi saada misal hai, lekin is ke peeche chhupi taqat bohot badi hai. Isi code ko baghair kisi tabdeeli ke mukhtalif AWS regions aur mukhtalif AWS accounts mein chalaya ja sakta hai. Chahe kitne hi developers hon, har developer isay apne AWS account mein chala sakta hai: likha ek shakhs ne, lekin sainkron log is se apna infrastructure launch kar sakte hain. Aur agar hum `instance_type` ko ek variable bana dein toh developers baghair code badle apni marzi ki taqatwar ya chhoti machine bhi chun sakte hain.

Ek single instance ke liye yeh dilchasp lagta hai, lekin jab baat ek poore **software stack** ki ho toh yeh kisi bhi developer ke toolbox ka sab se qeemti hathiyar ban jata hai. Ek single instance launch karne aur ek aisa bada system launch karne mein jis mein **multiple containerized services, ek API gateway, streaming queues, ek content delivery network (CDN), aur ek database** shamil hon—sirf itna hi farq hai ke aap us bade system ko Terraform code mein likhne par kitna waqt lagate hain. Ek baar code likh liya gaya, toh phir us poore bade system ko bhi bilkul isi single instance script ki tarah baar-baar ek command par launch kiya ja sakta hai.

Chapter ke baqi hisson mein hum is script mein istemal hone wale tamaam components ko—block syntax se le kar har alag block type tak—tafseel se samjhein ge.

### Modern Standards Ke Mutabiq Mukammal Runnable Project Structure

Writer ne kitab mein code ke hissay alag-alag listings mein dikhaye hain aur Listing 2.5 ke output mein `default_tags` aur `aws_instance_arn` output bhi nazar aa raha hai. Agar aap is project ko apne computer par **modern Terraform standards** ke mutabiq mukammal taur par chalana chahein, toh apni `terraform_aws_modules/` directory ke andar yeh 4 files is tarah tarteeb dein:

#### 1. File Path: `terraform_aws_modules/providers.tf`

```hcl
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      CreatedBy = "terraform"
    }
  }
}
```

* `required_version = ">= 1.5.0"`: Modern standard ke mutabiq Terraform CLI ka kam az kam version lock karta hai.
* `default_tags`: Yeh AWS provider ki modern sahulat hai jo is provider se banne wale har resource par khud-ba-khud `"CreatedBy" = "terraform"` tag laga deti hai (bilkul waisa hi jaisa Listing 2.5 ke output mein dikha tha).


| Code ka Hissa | Kis Ki Taraf Se Hai? | Tafseel (Why & How) |
| --- | --- | --- |
| `required_version` | **Terraform Built-in Argument** | Terraform CLI ka apna version check karne ke liye fix argument. |
| `default_tags` | **AWS Provider Sub-block** | Yeh AWS provider ka apna feature sub-block hai (har cloud provider mein yeh same naam se nahi hota). |
| `tags` | **AWS Provider Argument** | `default_tags` ke andar tags ka map pass karne ke liye AWS plugin ka argument. |
| `CreatedBy = "terraform"` | **User-Defined Key & Value** | Yeh key (`CreatedBy`) aur value (`"terraform"`) aapne khud apni marzi se likhi hai; aap yahan `Environment = "Dev"` ya `Owner = "Hashim"` bhi likh sakte hain. |


#### 2. File Path: `terraform_aws_modules/lookups.tf`

```hcl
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
  owners      = ["099720109477"]
  most_recent = true

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}
```

* Modern AWS regions mein Ubuntu 24.04 LTS (`noble`) ka image path `hvm-ssd-gp3` storage ke saath aata hai, is liye latest OS ke liye yeh filter behtareen kaam karta hai.

#### 3. File Path: `terraform_aws_modules/main.tf`

```hcl
resource "aws_instance" "hello_world" {
  ami           = data.aws_ami.ubuntu.id
  subnet_id     = data.aws_subnets.default.ids[0]
  instance_type = "t3.micro"
}
```

* Yeh `lookups.tf` se nikali gayi AMI aur Subnet ID ko jor kar `t3.micro` virtual machine banata hai.

#### 4. File Path: `terraform_aws_modules/outputs.tf`

```hcl
output "aws_instance_arn" {
  description = "ARN of the launched EC2 instance"
  value       = aws_instance.hello_world.arn
}
```

* Yeh block machine banne ke baad us ka Amazon Resource Name (`arn`) terminal par dikhata hai (jaisa Listing 2.5 ke `Changes to Outputs` mein nazar aaya tha).


* **`output`:** Yeh Terraform ka built-in top-level block keyword hai jo batata hai ke hum kisi resource ki koi value bahar expose (print/return) karna chahte hain.
* **`"aws_instance_arn"`:** Yeh aapka diya hua **local label (output ka naam)** hai. Jab aap `terraform apply` chalayenge to terminal par isi naam ke samne value print hogi, aur aap `terraform output aws_instance_arn` command chala kar bhi sirf isi ki value dekh sakte hain.
* **`description`:** Yeh `output` block ka optional argument hai jo insani samajh (documentation) ke liye likha jata hai taake aap ya aapki team ko pata rahe ke yeh output kya return kar raha hai.
* **`"ARN of the launched EC2 instance"`:** Yeh aapki apni likhi hui text string hai.
* **`value`:** Yeh `output` block ka sab se zaroori (required) argument hai jo tay karta hai ke asal mein kaun si maloomat dikhani hai.
* **`aws_instance.hello_world.arn`:** Yeh ek **reference expression** hai jo pichle step mein banaye gaye EC2 server se uska ARN utha kar laata hai:
* `aws_instance` = Resource ka type (AWS provider ki taraf se).
* `hello_world` = Aapka diya hua resource ka local naam.
* `.arn` = **Amazon Resource Name (ARN)** — yeh AWS ka ek unique global identifier hota hai jo AWS cloud ke andar har resource ki mukammal pehchan banata hai (maslan IAM policies mein permission dene ke liye ARN istemal hota hai).


| Code ka Hissa | Kis Ki Taraf Se Hai? | Tafseel (Why & How) |
| --- | --- | --- |
| `output` | **Terraform Built-in Block Keyword** | Terraform HCL ka fix keyword jo kisi value ko CLI, state file, ya parent module mein expose karne ke liye use hota hai. |
| `description` | **Terraform Built-in Argument** | `output` block ke andar documentation likhne ke liye Terraform ka fix optional argument. |
| `value` | **Terraform Built-in Argument** | `output` block ke andar return expression dene ke liye Terraform ka fix required argument. |
| `<TYPE>.<NAME>.<ATTR>` | **Terraform Reference Syntax** | Terraform ka expression rule jis ke zariye ek resource ka attribute doosri jagah parha jata hai (`aws_instance.hello_world.arn`). |
| `"aws_instance_arn"` | **User-Defined Local Label** | Yeh naam aapne khud rakha hai. Aap iski jagah `"server_arn"` ya `"my_ec2_arn"` bhi likh sakte hain. |
| `"ARN of the launched EC2 instance"` | **User-Defined String** | Yeh wazahat aapne apni marzi ke alfaz mein likhi hai. |
| `aws_instance` | **AWS Provider Resource Type** | HashiCorp ke AWS plugin ka define kiya hua resource type. |
| `hello_world` | **User-Defined Resource Label** | Yeh wahi local naam hai jo aapne `resource "aws_instance" "hello_world"` banate waqt khud rakha tha. |
| `arn` (in `.arn`) | **AWS Provider Exported Attribute** | Server create hone ke baad AWS jo unique **Amazon Resource Name** banata hai, AWS provider usay `.arn` attribute ke naam se export karta hai. |


#### Project Ko Run Aur Clean Up Karne Ka Tareeqa

Apne terminal mein `terraform_aws_modules/` directory ke andar ja kar yeh commands tarteeb se chalayein:

```bash
aws configure
terraform init
terraform plan -out=plan.tfplan
terraform apply "plan.tfplan"
terraform destroy

# Local stack Terraform
lstk terraform init
lstk terraform plan
lstk terraform apply -auto-approve
lstk terraform destroy -auto-approve
```

* `aws configure`: Apne AWS account ki Access Key, Secret Key, aur region set karne ke liye.
* `terraform init`: AWS provider download karne aur `.terraform.lock.hcl` banane ke liye.
* `terraform plan -out=plan.tfplan`: Execution plan check karne aur usay `plan.tfplan` file mein mehfooz karne ke liye.
* `terraform apply "plan.tfplan"`: Mehfooz kiye gaye plan ke mutabiq AWS cloud par asli instance launch karne ke liye.
* `terraform destroy`: Practice mukammal hone ke baad instance ko delete karne ke liye taake AWS ka koi izafi bill na bane.

---


# 2.2 Block Syntax

Terraform ki language (**HCL**) jis bunyadi dhanchay par khadi hai usay **blocks** kaha jata hai. Pichli misal mein hum ne kayi qism ke blocks dekhe thay:

* `terraform` settings block
* `provider` block
* `data` source block
* `resource` block

Jis tarah JavaScript, Python, ya Bash scripting mein **statements** (hidayat ki satrein) bunyadi ikai hoti hain, bilkul usi tarah Terraform mein **blocks** bunyadi language construct hain. Jab bhi aap Terraform HCL mein code likhein ge, aap ya toh ek naya block bana rahe hon ge ya kisi pehle se mojood block ke andar likh rahe hon ge.

Isay samajhne ka ek bohot hi aasan aur mufeed tareeqa yeh hai ke aap **blocks ko Terraform language ke "Nouns" (Ism / Cheezon ke naam)** samjhein. Yeh thos cheezon (concrete items) ki numaindagi karte hain, jaise ke koi configuration ya koi asli infrastructure. Yeh baat dobara **declarative languages** ke bunyadi usool se judti hai—jahan hum yeh nahi batate ke "kya action lena hai", balkay yeh batate hain ke "hamari cheez aakhir mein kaisi dikhni chahiye". Terraform mein aap ka zyada tar waqt naye nouns (blocks) banane aur phir un nouns ki khasoosiyat bayan karne ya unhein aapas mein jodne mein guzrega.

Yeh poora chapter darasal Terraform ke mukhtalif block types aur language mein un ke kirdar par behas hai. Chahe koi block kuch bhi kaam karta ho, tamaam blocks ek hi bunyadi structure (dhanchay) ki pairwi karte hain. Is structure mein ek bahari hissa hota hai jo batata hai ke yeh block kya hai, aur andar **arguments** aur **subblocks** hote hain jo is block ke kaam karne ke tareeqay ko tabdeel karte hain.

**Listing 2.7 HCL Block Components**

```hcl
type "label" { #A
  parameter1 = "value" #B
  parameter2 = "value" #C
  parameter3 = true #D
  parameter4 = 12 #E
  parameter5 = { #F
    key = "value"
  }

  parameter6 = null #G

  subblock { #H
    sub_parameter1 = "value"
    sub_parameter2 = "value"
    sub_parameter3 = "value"
  }

  subblock { #I
    sub_parameter1 = "value"
    sub_parameter2 = "value"
    sub_parameter3 = "value"
  }
}

#A The type and the labels form an identifier.
#B Parameters can be a variety of types
#C including strings
#D Booleons
#E Numbers
#F And Objects.
#G Parameters can also be set to the Null type.
#H Blocks can have sub blocks.
#I It's possible to have multiple subblocks of the same type.
```

Is code ki har ek line ko tafseel se samajhein:

1. `type "label" {`: Block ka pehla lafz `type` (block ki qism) hota hai jo Terraform ko batata hai ke is block ke andar likhi har cheez ka kya matlab lena hai. Us ke foran baad double quotes `""` mein `"label"` aata hai. `type` aur `label` mil kar is block ki pehchan (`#A`) banate hain, aur `{` se block ka andarooni hissa shuru hota hai.
2. `parameter1 = "value"` aur `parameter2 = "value"`: Parameters mein mukhtalif data types (`#B`) aa sakti hain, jin mein **strings** (`#C` — double quotes mein likha gaya text) sab se aam hain.
3. `parameter3 = true`: Yahan parameter ko **Boolean** (`#D` — `true` ya `false`) value di gayi hai.
4. `parameter4 = 12`: Yahan parameter ko **Number** (`#E` — adad) value di gayi hai.
5. `parameter5 = { key = "value" }`: Yahan parameter ko ek **Object / Map** (`#F`) diya gaya hai, jo curly braces `{}` ke andar `key = value` ke jode rakhta hai.
6. `parameter6 = null`: Parameters ko **`null` type** (`#G`) bhi diya ja sakta hai. Jab aap kisi parameter ko `null` set karte hain toh Terraform usay aise samajhta hai jaise aap ne woh parameter likha hi nahi (yani woh default behavior ikhtiyar karta hai).
7. `subblock { ... }`: Ek block ke andar chhote andarooni blocks ho sakte hain jinhein **subblocks** (`#H`) kehte hain, aur un ke andar apne `sub_parameter` hote hain.
8. Doosra `subblock { ... }`: Ek hi block ke andar ek hi qism ke aik se zyada subblocks (`#I`) bhi likhe ja sakte hain.
9. `}`: Aakhir mein curly bracket band ho kar poore block ko mukammal karti hai.

Block shuru karne wala pehla lafz **block type** hota hai, jo tay karta hai ke baqi har cheez ka matlab kya nikala jayega. Us ke baad quotes mein **label** aata hai. Baqi poora block curly brackets `{}` mein band hota hai aur us mein arguments aur subblocks shamil hote hain. Is ke ilawa blocks ke paas alag se **attributes** bhi hote hain jinhein doosre blocks apne code mein refer (istemal) kar sakte hain.

**Listing 2.8 HCL Example with Real Resources**

```hcl
data "aws_subnets" "main" { #A
  filter { #B
    name   = "vpc-id"
    values = ["vpc-9ba9b5c6db85a9918"] #C
  }
}

resource "aws_instance" "hello_world" { #D
  ami       = "ami-0eeb7197a00865f8a" #E
  subnet_id = data.aws_subnets.main.ids[0] #F
}

#A Data Sources have two labels.
#B Data sources regularly use sub blocks for filters.
#C This would typically be a variable, which we'll discuss later.
#D Resources also have two labels.
#E This would also typically be a variable.
#F This parameter is set from the data attribute.
```

Is asli misal ki har line ko samajhein:

1. `data "aws_subnets" "main" {`: Yeh ek `data` block hai jis ke **do labels** (`#A`) hain. Pehla label `"aws_subnets"` is ki subtype batata hai (ke AWS se subnets dhoondhne hain) aur doosra label `"main"` is ka apna munfarid naam (unique identifier) hai.
2. `filter {`: Data sources mein aksar maloomat chhan-ne ke liye `filter` subblocks (`#B`) istemal hote hain.
3. `name = "vpc-id"` aur `values = ["vpc-9ba9b5c6db85a9918"]`: Yeh filter ke andar arguments hain jo batate hain ke is khaas VPC ID ke subnets lao (real code mein is VPC ID ko variable `#C` banaya jata hai).
4. `}` aur `}`: Filter subblock aur `data` block band hote hain.
5. `resource "aws_instance" "hello_world" {`: Yeh ek `resource` block hai jis ke bhi **do labels** (`#D`) hain: pehla subtype `"aws_instance"` aur doosra unique identifier `"hello_world"`.
6. `ami = "ami-0eeb7197a00865f8a"`: Machine ki image ID di gayi hai (aam taur par isay bhi variable `#E` rakha jata hai).
7. `subnet_id = data.aws_subnets.main.ids[0]`: Yahan `subnet_id` parameter ko upar wale data source ke exported attribute `data.aws_subnets.main.ids` ki pehli value (`[0]`) (`#F`) se joda gaya hai.
8. `}`: Resource block band hota hai.

Yeh ek real-world misal hai jis mein upar bataye gaye saare hissay shamil hain. Yahan do mukhtalif blocks hain: ek `data` block aur ek `resource` block. Dono ke paas do labels hain—pehla Terraform ko block ki subtype batata hai aur doosra usay ek unique pehchan deta hai. `data.aws_subnets.main` block ke andar `filter` qism ka ek subblock hai jis mein arguments likhe hain. Jabke `resource.aws_instance.hello_world` block mein sirf arguments hain, jahan `subnet_id` parameter apni value `data.aws_subnets.main.ids` attribute se hasil kar raha hai.

| Code ka Hissa | Kis Ki Taraf Se Hai? | Tafseel (Why & How) |
| --- | --- | --- |
| `data` | **Terraform Built-in Block Keyword** | Existing cloud data ko read karne ke liye Terraform HCL ka fix keyword. |
| `resource` | **Terraform Built-in Block Keyword** | Naya cloud resource create aur manage karne ke liye Terraform HCL ka fix keyword. |
| `data.<TYPE>.<NAME>.<ATTR>` | **Terraform Reference Syntax** | Ek block ke attribute ko doosre block mein istemal karne ka Terraform expression rule. |
| `[...]` aur `[0]` | **Terraform HCL List & Index Syntax** | List banane (`["..."]`) aur uska pehla item (`[0]`) nikalne ka Terraform language syntax. |
| `#` (Comments) | **Terraform HCL Comment Syntax** | Code mein wazahat likhne ke liye Terraform ka single-line comment symbol (execution mein ignore hota hai). |
| `"aws_subnets"` | **AWS Provider Data Source Type** | HashiCorp ke AWS plugin ka defined data source type (Terraform core ka apna keyword nahi). |
| `"aws_instance"` | **AWS Provider Resource Type** | HashiCorp ke AWS plugin ka defined resource type jo EC2 instance banata hai. |
| `filter` | **AWS Provider Sub-block** | `aws_subnets` data source ke schema mein define kiya gaya repeatable filter sub-block. |
| `name` aur `values` (inside `filter`) | **AWS Provider Arguments** | `filter` sub-block ke andar required arguments jo AWS provider ne define kiye hain. |
| `ami` aur `subnet_id` | **AWS Provider Arguments** | `aws_instance` resource ke andar server ki configuration ke liye AWS provider ke arguments. |
| `.ids` (in `.ids[0]`) | **AWS Provider Exported Attribute** | `aws_subnets` data source jo subnet IDs ki list wapas karta hai, us attribute ka naam AWS provider ne `ids` rakha hai. |
| `"vpc-id"` | **AWS EC2 API Filter Name** | Yeh woh exact filter key hai jo Amazon VPC/EC2 API (`DescribeSubnets`) samajhti hai. |
| `"vpc-9ba9b5c6db85a9918"` aur `"ami-0eeb7197a00865f8a"` | **AWS Resource Identifiers (Values)** | Yeh AWS cloud par maujood asli VPC aur AMI ke unique IDs hain. |
| `"main"` aur `"hello_world"` | **User-Defined Local Labels** | Yeh dono labels aapne khud rakhe hain; aap inhein apni marzi se change kar sakte hain (bas reference mein wahi naam likhna hoga). |

## 2.2.1 Block Types

Block mein sab se ahem cheez **block type** hoti hai, kyunke yahi block ka maqsad tay karti hai aur batati hai ke baqi andar likhi cheezon ka kya matlab lena hai.

Agar aap ko Chapter 1 se yaad ho toh Terraform **HCL (HashiCorp Configuration Language)** par bana hai. Lekin Terraform akela tool nahi hai jo HCL par chalta hai. Yeh kitab sirf **Terraform HCL** par markooz hai, magar yeh yaad rakhna bohot zaroori hai ke HashiCorp ki doosri products mein bhi HCL ke mukhtalif andaz (flavors) istemal hote hain: jaise **Packer, Consul, aur Nomad** bhi HashiCorp ke banaye hue programs hain jo HCL istemal karte hain, lekin un ke HCL ke andaaz un ke apne maqsad ke mutabiq bilkul mukhtalif hain. Misal ke taur par **Packer**, jo machine images (bilkul waisi hi AMI jaisi hum ne Hello World mein istemal ki thi) banane ka ek configuration management tool hai, us ke paas Terraform se bilkul mukhtalif block types hote hain.

Terraform istemal karne ke liye aap ko in doosre tools ke bare mein kuch jan-ne ki zaroorat nahi hai, aur yeh kitab bhi sirf Terraform HCL par baat karti hai. Bas itna samajhna zaroori hai ke Terraform ke blocks sirf Terraform ke andar hi kaam karte hain—agar aap kabhi Packer, Consul, ya Nomad istemal karein toh aap ko un ke apne khaas HCL flavors padhne hon ge.

Is kitab ke likhe jane ke waqt, Terraform HCL mein kul **12 mukhtalif block types** mojood hain, aur har ek ka apna khaas maqsad hai:

* **`terraform`:** Yeh khud Terraform ki apni settings aur mojooda workspace ko configure karne ke liye istemal hota hai.
* **`provider`:** Yeh kisi khaas cloud vendor (jaise AWS, GCP, Azure) ki makhsoos settings (jaise region ya credentials) dene ke liye istemal hota hai.
* **`resource`:** Yeh cloud mein kisi asli infrastructure ke tukde ko banata aur update karta hai. In blocks ki apni subtypes hoti hain jo providers ki taraf se aati hain, aur mumkinah taur par laakhon (hundreds of thousands) resource subtypes mojood hain.
* **`data`:** Yeh dikhne mein resource jaisa hi hota hai lekin bilkul **read-only** hota hai—yeh koi nayi cheez nahi banata balkay pehle se mojood infrastructure components ki maloomat dhoondh kar lata hai. Resources ki tarah in ki subtypes bhi providers se aati hain.
* **`variable`:** Yeh bahar se program ya module ke andar inputs (values) bhejne ki ijazat deta hai.
* **`locals`:** Is mein module ke andar istemal hone wale andarooni variables (internal variables) rakhe jate hain jo sirf usi module tak mehdood (scoped) hote hain.
* **`module`:** Yeh ek aisi abstraction (dhancha) hai jis ki madad se HCL code ko baar-baar dobara istemal (reuse) kiya ja sakta hai.
* **`import`:** Yeh kisi aise infrastructure ko jo pehle se cloud mein bana hua hai (magar Terraform se nahi bana tha) usay Terraform ke control mein lane ka tareeqa hai.
* **`moved`:** Yeh code ki safai aur tarteeb (refactoring) ka ek tool hai jo aap ko kisi resource ka naam tabdeel karne ki ijazat deta hai (bina usay delete aur dobara banaye).
* **`removed`:** Yeh logon ko ijazat deta hai ke woh kisi item ko Terraform ki state se hata dein, bina is ke ke woh item asli cloud mein tabah (destroy) ho jaye.
* **`check`:** Yeh deploy kiye gaye infrastructure ki sehat aur durustagi ko check (validate) karne ke liye istemal hota hai.
* **`output`:** Yeh kisi module ke andar ki maloomat ko bahar doosre modules ya workspaces ke saath share karne ka zariya hai.
* **`ephemeral`:** Yeh aarzee (temporary) secrets ya short-lived data (jaise passwords ya tokens) ko run ke dauran istemal karne ke liye hota hai taake woh state ya plan files mein save na hon.
* **`action`:** Yeh provider ke zariye aise kaam (operations) chalata hai jo CRUD resources nahi hotay—jaise Lambda function invoke karna ya cache clear karna—aur ise CLI (`-invoke`) ya `action_trigger` se chala sakte hain.
* **`list`:** Yeh `.tfquery.hcl` files mein istemal hota hai taake mojooda cloud resources ko dhoondha (search) ja sake aur zaroorat parne par unhein import kiya ja sake.
* **`run`:** Yeh `.tftest.hcl` test files mein istemal hota hai taake `terraform test` ke dauran sequential steps (`plan` ya `apply`) aur `assert` checks chala kar module ya configuration ko test kiya ja sake.
* **`lifecycle` (nested block):** Yeh kisi `resource` ya `ephemeral` block ke andar lagaya jata hai taake create, replace, delete, ya drift/validation behavior ko bariki se control kiya ja sake.
* **`provisioner` (nested block):** Yeh kisi `resource` block ke andar creation ya destruction ke waqt custom commands ya scripts chalane ka aakhri/fallback tareeqa hota hai (jab native resource ya `action` kaafi na ho).
* **`dynamic` (nested block):** Yeh kisi collection (list ya map) par loop chala kar andarooni (nested) blocks khud-ba-khud generate karne ke liye istemal hota hai taake code repeat na ho.
* **`validation` (nested block):** Yeh `variable` block ke andar likha jata hai taake input value ke liye custom rules/conditions check ki ja sakein.

Naya project shuru karte waqt aam taur par sab se pehle `terraform` aur `provider` blocks set kiye jate hain—yeh bunyadi taur par Terraform ko batate hain ke aap kin vendors (providers) ke saath kaam karne ja rahe hain aur project ki bunyadi settings kya hain. Is ke baad **`resource` blocks** Terraform ka sab se ahem hissa hain, kyunke yahi woh blocks hain jo haqeeqat mein aap ka infrastructure banate aur update karte hain. Baqi tamaam 11 blocks darasal `resource` blocks ki madad karne ke liye kaam karte hain—ya toh woh infrastructure banane ke liye zaroori configuration values faraham karte hain, ya phir `resource` blocks ko reusable hisson mein munazzam (organize) karte hain.

## 2.2.2 Labels and Subtypes

Jab aap kisi block ka ek instance banate hain, toh aap ko usay pukarne (refer karne) ka ek tareeqa chahiye hota hai. Yeh is liye zaroori hai kyunke ek block ke attributes ya outputs ko doosre blocks ke arguments mein istemal kiya jata hai. Misal ke taur par, agar aap **Section 2.1** ki tarah ek `data` block se AMI dhoondh rahe hain, toh aap ko us `data` block ka naam pata hona chahiye taake aap us ki AMI value ko agle `resource` block mein pass kar sakein. Isi wajah se har block ki pehchan (identity) **unique (munfarid)** hona lazmi hai, taake Terraform ko bilkul theek pata ho ke kis block ki baat ho rahi hai.

Terraform ke mukhtalif blocks apne labels define karne ke liye mukhtalif tareeqay istemal karte hain. Blocks ke darmiyan sab se bada farq un ke labels se hi shuru hota hai—mukhtalif block types labels ke saath mukhtalif sulook karte hain. Block labels ke liye teen bunyadi hikmat-e-amliyan (strategies) istemal hoti hain:

#### No Labels

`terraform` settings block un do blocks mein se ek hai jo koi bhi label istemal nahi karta. Kyunke har module mein sirf ek hi `terraform` settings block hota hai, is liye un ke darmiyan farq karne ki zaroorat hi nahi padti. Doosra block jo koi label istemal nahi karta woh **`locals` block** hai, jis par hum agle chapter mein baat karein ge.

**Listing 2.9 Terraform Block Without Label**

```hcl
terraform { #A
  required_providers {
    aws = { #B
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

#A This block doesn't have any labels.
#B The label in provider blocks will match the key in the required_providers block.
```

Is code ki har line ko samajhein:

1. `terraform {`: Is block ke aage koi `"label"` nahi likha (`#A`), seedha curly bracket `{` shuru hota hai.
2. `required_providers {`: Andarooni subblock jo providers ki list batata hai.
3. `aws = {`: Yahan `aws` ek key hai (`#B`). Aage chal kar `provider` block ka label bilkul isi key (`"aws"`) se match karna chahiye.
4. `source = "hashicorp/aws"` aur `version = "~> 5.0"`: Provider ka address aur version batate hain.

#### Single Label

`variable`, `provider`, `output`, aur `module` blocks ke liye sirf **ek label** hota hai. `provider` block ko chhor kar, baqi teeno (`variable`, `output`, `module`) mein user apni marzi ka koi bhi naam rakh sakta hai. Lekin `provider` block ka label lazmi taur par `terraform` block ke andar `required_providers` mein likhe gaye provider ke naam se match karna chahiye.

**Listing 2.10 Terraform Block with Single Label**

```hcl
provider "aws" { #A
  region = "us-east-1"
}

#A This block only has one label.
```

Is code ki har line ko samajhein:

1. `provider "aws" {`: Is block mein sirf ek label `"aws"` (`#A`) hai, jo Listing 2.9 ke `required_providers` mein mojood `aws` key se judta hai.
2. `region = "us-east-1"`: AWS provider ko region bataya ja raha hai.

#### Subtype and Label

`data` aur `resource` blocks ke paas **do labels** hote hain: pehla label **subtype** ke taur par kaam karta hai aur doosra ek **identifier (munfarid naam)** hota hai. Pehla label yani **subtype** intehai ahem hota hai aur bar-bar samne aayega; yeh Terraform ko batata hai ke yeh `data` ya `resource` block kis provider se talluq rakhta hai aur cloud par kya kaam karne wala hai. Aam bol-chaal mein inhein **resource type** aur **data source type** kaha jata hai.

**Listing 2.11 Terraform Blocks with Subtype and Label**

```hcl
resource "aws_instance" "hello_world" { #A
  ami           = data.aws_ami.ubuntu.id
  subnet_id     = data.aws_subnets.main.ids[0]
  instance_type = var.instance_type
}

data "aws_vpc" "default" { #B
  default = true
}

#A Resources have a subtype and a label.
#B Data sources also have a subtype and a label.
```

Is code ki har line ko samajhein:

1. `resource "aws_instance" "hello_world" {`: Yahan `"aws_instance"` pehla label yani **subtype** (`#A`) hai (jo AWS provider se aata hai), aur `"hello_world"` doosra label yani aap ka diya hua **local identifier** hai.
2. `ami`, `subnet_id`, `instance_type`: Resource ke parameters hain.
3. `data "aws_vpc" "default" {`: Yahan `"aws_vpc"` data source ki **subtype** (`#B`) hai, aur `"default"` aap ka diya hua **local identifier** hai.

Block type aur labels ko aapas mein milane se us khaas block ke liye ek **unique reference string (munfarid pata)** banta hai. Yeh reference string poore module ke andar unique honi chahiye kyunke yeh kisi ek khaas block ki taraf ishara karti hai. Isay doosri jagahon par us block ko pukarne ke liye istemal kiya jata hai—khaas taur par tab jab ek block ke attributes ko doosre block ke argument ke taur par dena ho (neeche Table 2.1 dekhein).

**Table 2.1 Examples of Blocks and Their Reference Strings**

| Block type | First label or subtype | Second label | Full reference |
| --- | --- | --- | --- |
| resource | aws_instance | hello_world | resource.aws_instance.hello_world |
| data | aws_vpc | default | data.aws_vpc.default |
| variable | instance_type |  | var.instance_type |

Is table ko aasan alfaz mein samajhein:

* **Pehli Row (`resource`):** Block type `resource` hai, pehla label (subtype) `aws_instance` hai, aur doosra label `hello_world` hai. In teeno ko dots (`.`) se jodne par mukammal reference `resource.aws_instance.hello_world` banta hai (halanke aam expressions mein `resource.` ko chhor kar seedha `aws_instance.hello_world` bhi likha jata hai).
* **Doosri Row (`data`):** Block type `data` hai, subtype `aws_vpc` hai, aur doosra label `default` hai. Mukammal reference `data.aws_vpc.default` banta hai.
* **Teesri Row (`variable`):** Block type `variable` hai, is ka sirf ek hi label `instance_type` hota hai (doosra label khali hai), aur code mein isay `var.instance_type` likh kar pukara jata hai.

Kuch cases mein reference string ka pehla hissa—yani block type (`resource.`)—hata diya jata hai. Aisa un arguments mein hota hai jo sirf kisi ek khaas block type ko hi qabool karte hain. Is ki misal hum aage is chapter mein `depends_on` argument (aur `lifecycle` meta-argument) ke saath dekhein ge, jo doosre blocks ke references ki ek list leta hai.

## 2.2.3 Arguments and Subblocks

Agar **blocks ko nouns (cheezon ke naam)** samjha jaye, toh **arguments aur subblocks adjectives (sifat / khasoosiyat)** kehlayein ge. Har block ke paas apne khaas arguments aur subblocks hote hain jo us ke behavior ko tabdeel karte hain.

**Arguments** ko assignments ki shakal mein likha jata hai, jahan har argument ka ek naam aur ek value (`name = value`) hoti hai. Kisi ek block ke andar ek hi argument ka naam sirf **ek hi baar** istemal ho sakta hai—yani aap ek hi block mein ek hi argument ko do baar define nahi kar sakte. Argument ki value koi bhi Terraform expression ho sakti hai: is chapter ki misalon mein hum saada assignment expressions istemal kar rahe hain, jabke pechida expressions par hum Chapter 4 mein tafseel se baat karein ge.

**Listing 2.12 Terraform Resource with Arguments**

```hcl
resource "aws_instance" "hello_world" {
  ami           = data.aws_ami.ubuntu.id #A
  subnet_id     = data.aws_subnets.default.ids[0] #A
  instance_type = var.instance_type #A
}

#A These arguments are specific to the aws_instance type.
```

Is code ki har line ko samajhein:

1. `resource "aws_instance" "hello_world" {`: EC2 machine ka block shuru hota hai.
2. `ami = ...`, `subnet_id = ...`, `instance_type = ...`: Yeh teeno arguments khaas taur par `aws_instance` resource type (`#A`) ke liye hain. Har argument sirf ek baar likha gaya hai.

**Subblocks** woh blocks hote hain jo kisi doosre block ke andar bane hote hain (nested). In ke koi labels nahi hote, aur arguments ke bar-aks, subblocks ko aam taur par **aik se zyada baar (multiple times)** istemal kiya ja sakta hai. Data blocks mein is ka istemal aksar mutaddid (dynamic) filters lagane ke liye hota hai, kyunke sahi natija nikalne ke liye kayi filters ko ek ke upar ek rakhna padta hai.

Ek baat jo kabhi-kabhi uljhan paida kar sakti hai woh yeh hai ke subblocks dikhne mein un parameters jaise lag sakte hain jin ki value ek object (`{ ... }`) hoti hai. In dono mein bada farq yeh hai:

* **Object Parameter:** Is mein naam aur value ke darmiyan barabar ka nishan (`=`) hota hai, aur yeh ek block mein sirf **ek hi baar** likha ja sakta hai.
* **Subblock:** Is mein koi assignment character (`=`) **nahi** hota, aur isay ek hi block mein **bar-baar (repeatedly)** likha ja sakta hai.

**Listing 2.13 Terraform Data Source with Multiple Subblocks**

```hcl
data "aws_ami" "ubuntu" {
  owners      = ["099720109477"] #A
  most_recent = true

  filter {
    name   = "virtualization-type" #B
    values = ["hvm"] #B
  }

  filter { #C
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }
}

#A Arguments can live alongside Subblocks.
#B Subblocks can have their own arguments and Subblocks.
#C Subblocks, unlike Arguments, can be called multiple times.
```

Is code ki har line ko samajhein:

1. `owners = ["099720109477"]` aur `most_recent = true`: Yeh aam arguments hain jo subblocks ke saath ek hi block mein reh sakte hain (`#A`).
2. `filter { name = "virtualization-type" values = ["hvm"] }`: Pehla subblock jis ke andar apne arguments (`#B`) mojood hain. Note karein ke `filter` ke baad `=` nahi hai.
3. Doosra `filter { ... }`: Arguments ke bar-aks, subblocks ko ek hi block mein dobara (`#C`) likha ja sakta hai taake doosri shart bhi lagayi ja sake.

Kuch resources bhi subblocks ka faida uthate hain taake developers saaf-suthre andaaz mein ek hi qism ki kayi configurations shamil kar sakein. Misal ke taur par, agar koi team **GCP (Google Cloud Platform)** par kaam kar rahi hai aur apni virtual machine ke liye ek **firewall** banana chahti hai, toh woh GCP provider install karke **`google_compute_firewall` resource** istemal karegi. Yeh resource subblocks ka istemal karta hai taake developers apni firewall mein jitne chahein utne firewall rules shamil kar sakein. Doosri taraf, kuch blocks—jaise ke resource ka **`lifecycle` block**—subblocks ko ek **namespace** ke taur par istemal karte hain taake milti-julti settings ek jagah jama rahein aur mustaqbil mein agar provider koi naya argument shamil kare toh naam aapas mein na takrayein.

**Listing 2.14 A GCP Firewall Using Multiple Subblocks**

```hcl
resource "google_compute_network" "example" { #A
  name = "example-network"
}

resource "google_compute_firewall" "example" {
  name    = "example-firewall"
  network = google_compute_network.example.name #B

  allow { #C
    protocol = "icmp"
  }

  allow { #D
    protocol = "tcp"
    ports    = ["80", "443"]
  }

  allow { #E
    protocol = "udp"
    ports    = ["53"]
  }

  source_ranges = ["0.0.0.0/0"]
}

#A This block creates a network.
#B Here we reference the network created above.
#C This rule allows the server to be pinged.
#D This second rule allows HTTP traffic.
#E This third rule allows UDP based DNS traffic.
```

Is GCP firewall code ki har line ko samajhein:

1. `resource "google_compute_network" "example" { name = "example-network" }`: Yeh block Google Cloud mein ek naya VPC network (`#A`) banata hai.
2. `resource "google_compute_firewall" "example" {`: Yeh firewall resource shuru karta hai.
3. `name = "example-firewall"`: Firewall ka naam tay karta hai.
4. `network = google_compute_network.example.name`: Yeh upar banaye gaye network ke naam ko refer (`#B`) karke is firewall ko us network ke saath jodta hai.
5. Pehla `allow { protocol = "icmp" }`: Yeh pehla subblock hai jo ICMP protocol ki ijazat deta hai taake server ko `ping` (`#C`) kiya ja sake.
6. Doosra `allow { protocol = "tcp" ports = ["80", "443"] }`: Yeh doosra subblock hai jo web traffic (HTTP port 80 aur HTTPS port 443) (`#D`) ko aane ki ijazat deta hai.
7. Teesra `allow { protocol = "udp" ports = ["53"] }`: Yeh teesra subblock hai jo DNS queries ke liye UDP port 53 (`#E`) kholta hai.
8. `source_ranges = ["0.0.0.0/0"]`: Yeh argument batata hai ke yeh traffic poori duniya ke kisi bhi IP address se aa sakta hai.

Aakhir mein yeh yaad rakhein ke `resource` aur `data` blocks ko un ke arguments aur subblocks un ke **providers** (jaise AWS ya GCP) se milte hain, jabke `module` blocks ke arguments khud **module banane wala developer** tay karta hai (jis par Chapter 3 mein baat hogi). Is ke ilawa jo blocks khud Terraform ke andar bane hote hain (jaise `terraform` ya `variable`), un ke arguments hamesha ek jaise aur mustaqil (consistent) rehte hain.

## 2.2.4 Attributes

Blocks sirf bahar se arguments lete hi nahi hain, balkay bahar ki duniya ko **attributes** bhi faraham (export) karte hain. Yahi woh khasoosiyat hai jis ki wajah se ek block apna data doosre block ko khila sakta hai—jaise ek `data` source subnet ID dhoondh kar `aws_instance` resource ko deta hai taake woh machine bilkul usi khaas subnet ke andar launch ho.

Zyada tar blocks, jin mein `data` aur `resource` blocks shamil hain, apne tamaam **arguments ko khud-ba-khud attributes ke taur par bhi zahir (expose) karte hain**. Is ke ilawa blocks ke paas kuch izafi **read-only attributes** bhi hote hain jinhein woh export karte hain. Yeh read-only attributes aam taur par tab paida hote hain jab Terraform `plan` ya `apply` chalata hai aur neeche mojood cloud provider (vendor) us resource ko bana kar us ki details wapas bhejta hai.

Is amal ko **Figure 2.1** ke zariye step-by-step break down karke samajhein:

<div align="center">
  <img src="./images/2.1.png" width="600"/>
</div>

* **Upar Bayein Janib (Arguments Box):** Is mein `String ami` aur `String instance_type` likha hai. In ke neeche arrow par **"User Defined"** likha hai, jis ka matlab hai ke yeh woh values hain jo user ne khud code mein likh kar resource ko di hain.
* **Upar Dayein Janib (Computed Box):** Is mein `String arn` aur `String instance_state` likha hai. In ke neeche arrow par **"Computed by Vender"** likha hai, jis ka matlab hai ke yeh values user ne nahi likhin balkay cloud vendor (AWS) ne machine banane ke baad khud tayyar (compute) ki hain.
* **Neeche Darmiyan Mein (Attributes Box):** Dono arrows neeche aa kar **Attributes** box mein milte hain, jis mein ab chaaron cheezein (`String arn`, `String instance_state`, `String ami`, aur `String instance_type`) mojood hain. Is se sabit hota hai ke machine banne ke baad aap ke paas user-defined arguments aur cloud-computed values dono ek saath بطور attributes dastiyab hoti hain jinhein aap kisi doosre block mein istemal kar sakte hain.

Ek intehai ahem usool yaad rakhein: **Arguments toh attributes ban kar aage pass ho jate hain, lekin subblocks aisa nahi karte.** Kisi subblock ke andar likhi gayi kisi bhi cheez ko direct attribute ke taur par access nahi kiya ja sakta.

## 2.2.5 Ordering

Pehle chapter mein hum ne Terraform plans par thori baat ki thi. Yeh plans darasal woh tarteeb (order) hote hain jis mein Terraform apne kaam (actions) anjam deta hai. Kisi bhi aam programming language (jaise Python, JavaScript, ya Bash) mein code bilkul usi tarteeb se chalta hai jis tarteeb se woh file mein upar se neeche likha gaya ho—ek line ke baad doosri line chalti hai.

Lekin Terraform mein **blocks ke likhe jane ki tarteeb (order) bilkul be-maani hoti hai**. Aap blocks ko kisi bhi tarteeb mein likhein, is se execution plan par koi asar nahi padega. Hamari Hello World misal mein, agar hum `output` block ko file ke sab se upar likh dein ya kisi bilkul alag file mein rakh dein, tab bhi Terraform bilkul waisa hi kaam karega. Code ko mukhtalif files mein baant kar rakhna ek bohot aam aur achi aadat hai, jis par hum modules ko gehrai se padhte waqt baat karein ge.

Jab Terraform `plan` marhale se guzarta hai, toh woh tamaam resources ka ek **Directed Acyclic Graph (DAG)** banata hai—woh yeh dekh kar graph tayyar karta hai ke kis resource ke attributes ko doosre resource ke arguments mein istemal kiya gaya hai.

**Listing 2.15 A Data Source Being Referenced by Another Data Source**

```hcl
data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" { #A
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id] #B
  }
}

#A This block depends on the above block because it uses an attribute from it.
#B The argument for this resource is an attribute from data.aws_vpc.default.
```

Is code ki har line ko samajhein:

1. `data "aws_vpc" "default" { default = true }`: Yeh default VPC dhoondhne wala block hai.
2. `data "aws_subnets" "default" {`: Yeh subnets dhoondhne wala block hai jo upar wale block par munhasir (`#A`) hai.
3. `values = [data.aws_vpc.default.id]`: Kyunke is filter argument mein `data.aws_vpc.default` ka `id` attribute (`#B`) istemal hua hai, is liye Terraform ko pata chal jata hai ke pehle VPC dhoondhna lazmi hai.

Hello World ki misal mein hum ne `data.aws_subnets.default` ko banane ke liye `data.aws_vpc.default` block ka attribute istemal kiya. Agarchay yeh dekhne mein bohot saada lagta hai, lekin parde ke peeche bohot kuch ho raha hota hai. Andar hi andar Terraform in dono blocks ke darmiyan **dependency (inhisar)** ko pehchan leta hai: woh is rishte ka naqsha banata hai aur samajh jata hai ke usay pehle `data.aws_vpc.default` block ko load karna hoga, aur sirf us ke load hone ke baad hi woh us ka `id` attribute le kar `data.aws_subnets.default` block ko dhoondh sakta hai. Yeh **automatic dependency mapping** Terraform ke sab se taqatwar hisson mein se ek hai, khaas taur par tab jab aap ek saath sainkron resources manage kar rahe hon. Is ke ilawa Terraform ke paas **`depends_on` meta-parameter** ke zariye is rishte ko khud (manually) control karne ka tareeqa bhi mojood hai, jis par hum aage is chapter mein baat karein ge.

## 2.2.6 Style

Terraform apne blocks ke andar cheezon ko sajane (style karne) ke bare mein bohot wazeh hidayat deta hai:

1. **Meta-arguments** (jin par hum aage is chapter mein baat karein ge) sab se **upar** aate hain.
2. **Block-specific arguments** us ke **baad** aate hain. Aapas mein milte-julte arguments ko ek group mein ikatha rakha ja sakta hai, aur do groups ke darmiyan ek khali line (empty line) chhori jati hai.
3. **Block-specific subblocks** un ke **baad** aate hain.
4. Aakhir mein, koi bhi **meta-argument subblock** (jaise `lifecycle`) sab se **end** par aata hai.

Is ke ilawa, ek saath likhe gaye arguments ke barabar ke nishan (`=`) hamesha ek hi seedh (vertical line) mein hone chahiye taake saari values ek tarteeb mein nazar aayein.

**Listing 2.16 Terraform Block Style**

```hcl
resource "resource_type" "unique_resource_name" {
  provider = aws.dns #A

  string_parameter  = "value" #B
  integer_parameter = 134
  boolean_parameter = true

  object_arguments = { #Anno Arguments can be separated by empty lines.
    key1 : "value" #C
    key2 = "value" #D
    key3 = "value"
  }

  subblock { #E
    subargument  = "value"
    subargument2 = "another_value"
  }

  lifecycle { #F
    ignore_changes = [object_arguments]
  }
}

#A Meta Arguments go at the top.
#B Arguments come next, and all equal signs should be aligned.
#C Both colons and equal signs are valid.
#D The equal sign is considered best practice though.
#E Resource or Data specific subblocks come next.
#F Meta Argument Subblocks are always at the end.
```

Is code ki har line ko samajhein:

1. `provider = aws.dns`: Yeh ek meta-argument hai is liye block ke bilkul shuru (`#A`) mein likha gaya hai.
2. `string_parameter`, `integer_parameter`, `boolean_parameter`: Yeh block ke apne arguments hain aur dekhein in teeno ke `=` nishan bilkul ek seedh (`#B`) mein aligned hain.
3. Ek khali line ke baad `object_arguments = { ... }`: Arguments ke groups ko alag karne ke liye khali line di gayi hai. Object map ke andar `key1 : "value"` (`#C`) aur `key2 = "value"` (`#D`) dono sahi hain, lekin barabar ka nishan (`=`) istemal karna best practice samjha jata hai.
4. `subblock { ... }`: Resource ya data source ke apne subblocks (`#E`) arguments ke baad aate hain.
5. `lifecycle { ignore_changes = [object_arguments] }`: Meta-argument subblocks hamesha block ke bilkul aakhir (`#F`) mein likhe jate hain.

Agarchay Terraform ki apni ek tajweez-karda style guide ([https://mng.bz/RVGn](https://mng.bz/RVGn)) mojood hai, lekin execution plan banate waqt Terraform khud in formatting rules ko nazar-andaz kar deta hai—yani agar aap ne formatting theek nahi bhi ki toh aap ka code rukega nahi aur kaam karta rahega. Magar jab code in mayarat ke mutabiq saaf-suthra likha ho toh naye team members ke liye project ko samajhna aur us mein kaam karna bohot aasan ho jata hai. Terraform CLI ke saath ek command **`terraform fmt`** bhi aati hai jo khud-ba-khud aap ki files par Terraform ke formatting rules lagu kar deti hai (yad rahe ke `terraform fmt` spacing aur `=` ki alignment toh theek kar deta hai, lekin arguments ki upar-neeche tarteeb khud nahi badalta).

### Modern Standards Ke Mutabiq Mukammal Runnable Project (GCP Firewall Example)

Writer ne Listing 2.14 mein Google Cloud (GCP) network aur firewall ka ek shandar code snippet dikhaya hai. Agar aap isay **modern Terraform standards** ke mutabiq apne computer par ek mukammal project ke taur par likhna, format karna, aur validate karna chahein, toh ek nayi directory `gcp_firewall_demo/` banayein aur us mein yeh 2 files rakhein:

#### 1. File Path: `gcp_firewall_demo/providers.tf`

```hcl
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

provider "google" {
  project = "my-gcp-project-id"
  region  = "us-central1"
}
```

* `required_version = ">= 1.5.0"`: Modern Terraform CLI version ki shart lagata hai.
* `hashicorp/google` (`~> 6.0`): Official Google Cloud provider ka modern version 6 install karta hai.
* `provider "google"`: GCP project ID aur default region configure karta hai.

#### 2. File Path: `gcp_firewall_demo/main.tf`

```hcl
resource "google_compute_network" "example" {
  name                    = "example-network"
  auto_create_subnetworks = true
}

resource "google_compute_firewall" "example" {
  name    = "example-firewall"
  network = google_compute_network.example.name

  allow {
    protocol = "icmp"
  }

  allow {
    protocol = "tcp"
    ports    = ["80", "443"]
  }

  allow {
    protocol = "udp"
    ports    = ["53"]
  }

  source_ranges = ["0.0.0.0/0"]
}
```

* `auto_create_subnetworks = true`: Modern GCP networks mein wazeh taur par batana behtar hota hai ke har region mein subnets khud ban jayein.
* `google_compute_firewall`: Bilkul Listing 2.14 ki tarah teen `allow` subblocks ke zariye ICMP (ping), TCP (HTTP/HTTPS), aur UDP (DNS) traffic kholta hai.

#### Project Ko Format, Validate Aur Run Karne Ka Tareeqa

Terminal mein `gcp_firewall_demo/` folder ke andar ja kar neeche di gayi commands chalayein:

```bash
mkdir gcp_firewall_demo && cd gcp_firewall_demo
terraform fmt -recursive
terraform init
terraform validate
terraform plan
```

* `terraform fmt -recursive`: Tamam `.tf` files ke spaces aur `=` signs ko Terraform ke official style guide ke mutabiq khud-ba-khud align karta hai.
* `terraform init`: Google Cloud provider plugin download karta hai aur `.terraform.lock.hcl` banata hai.
* `terraform validate`: Bina kisi cloud account se connect kiye aap ke HCL syntax, block types, aur attributes ki durustagi check karta hai.
* `terraform plan`: GCP credentials configure hone ke baad yeh dikhata hai ke network aur firewall rules kaise banayein jayein ge.


---

# 2.3 Terraform Settings

`terraform` settings block darasal Terraform ki apni khaas settings rakhne ka ek dabba (container) hai. Jis tarah kisi machine ko chalane se pehle us ke main control panel par bunyadi buttons aur rules set kiye jate hain, bilkul usi tarah yeh block Terraform ke chalne ke bunyadi usool tay karta hai. Is block ke andar paanch mukhtalif qism ki ahem settings rakhi ja sakti hain:

* **Required Providers (`required_providers`):** Jisay hum ne apni Hello World misal mein dekha tha, yeh bunyadi taur par project ki dependencies (zaroori plugins) ki ek list hoti hai.
* **Backend aur Cloud Configurations (`backend` aur `cloud`):** Yeh un projects ke liye istemal hoti hain jin ke workspaces ke liye ek markazi (centralized) backend hota hai. Is ki madad se mukhtalif developers ek hi waqt mein ek hi infrastructure par mil kar kaam kar sakte hain.
* **Experimental Language Features (`experiments`):** Yeh aise naye features hote hain jin par Terraform ki team abhi tajurba kar rahi hoti hai. Aap ko in ki fikar sirf tab karni chahiye jab aap un naye features ko test karna chahein. Kyunke yeh features har naye version ke saath tezi se badalte hain, is liye yeh default taur par band hote hain aur aap ko khud inhein on (opt-in) karna padta hai.
* **Terraform Version Requirements (`required_version`):** Is ki madad se aap wazeh taur par tay kar sakte hain ke aap ka script Terraform CLI ke kin versions par chalega. Is se yeh faida hota hai ke aap ka code ghalti se kisi aise purane Terraform version par nahi chalta jis mein zaroori features mojood hi na hon.
* **Provider Metadata (`provider_meta`):** Yeh aam taur par sirf un logon ko chahiye hota hai jo khud providers banate aur doosron mein taqseem (distribute) karte hain. Ek aam Terraform user ke taur par aap ka is se shayad hi kabhi wasta pade.

**Listing 2.17 Terraform Settings Block**

```hcl
terraform {
  experiments = [example] #A

  required_providers { #B
    aws = {
      version = "~> 5.0.0"
      source  = "hashicorp/aws"
    }
  }

  cloud { #C
    organization = "example_corp"
    hostname     = "app.terraform.io"

    workspaces {
      tags = ["my-app"]
    }
  }

  backend "s3" { #D
    bucket = "mybucket"
    key    = "path/to/my/key"
    region = "us-east-1"
  }
}

#A Enable optional experiments for the module.
#B Requires Providers for the module. Discussed further in 2.4.2
#C Terraform Cloud configuration.
#D Backend configuration. Note that only one of backend or cloud should be used.
```

Is code ki har ek line ko detail se samajhein:

1. `terraform {`: Yeh main settings block shuru karta hai (is ka koi label nahi hota).
2. `experiments = [example]`: Yeh line module ke andar ikhtiyari tajurbati features (`#A`) ko chalu karne ke liye hai.
3. `required_providers { ... }`: Yeh subblock module ke liye zaroori cloud providers (`#B`) ki list deta hai—yahan `hashicorp/aws` ka version `~> 5.0.0` (yani `5.0.0` se le kar `5.0.x` tak) manga gaya hai. Is par hum Section 2.4.2 mein mazeed baat karein ge.
4. `cloud { ... }`: Yeh **Terraform Cloud** (HCP Terraform) ki configuration (`#C`) hai:
* `organization = "example_corp"`: Aap ki company ya team ki organization ka naam.
* `hostname = "app.terraform.io"`: Terraform Cloud ka server address (agar aap apna private Terraform Enterprise server chala rahe hon toh yahan us ka domain aayega).
* `workspaces { tags = ["my-app"] }`: Yeh batata hai ke is code ko un workspaces se joda jaye jin par `"my-app"` ka tag laga hai.


5. `backend "s3" { ... }`: Yeh standard remote backend ki configuration (`#D`) hai jo state file ko AWS S3 bucket (`mybucket`) ke andar `path/to/my/key` par `us-east-1` region mein mehfooz karti hai.
6. **Intehai Ahem Note (`#D`):** Asli code mein aap aik hi `terraform` block ke andar `cloud` aur `backend` dono ko ek saath nahi likh sakte. Ya toh aap `cloud` istemal karein ge ya phir `backend`—dono mein se sirf ek ko hi chuna jata hai (writer ne yahan sirf dono ka syntax ek hi jagah dikhane ke liye ikatha likha hai).

## 2.3.1 Backend and Cloud Blocks

Terraform aap ke infrastructure ka mukammal hisab-kitab ek khaas record mein rakhta hai jisay **State** (`terraform.tfstate`) kehte hain. Terraform is state ko mehfooz karne ke liye **backends** ka istemal karta hai taake poori team ek hi workspace mein mil kar kaam kar sake, bhale hi team ke members duniya ke mukhtalif hisson mein baith kar alag-alag computers istemal kar rahe hon. `terraform` settings block ke andar do aise blocks hain jo is kaam ko sambhalte hain: **`backend`** aur **`cloud`**.

Agar aap in dono mein se kisi bhi block ko apne code mein nahi likhte, toh Terraform khud-ba-khud **local backend** istemal karta hai. Local backend aap ki state ko ek saada **JSON file** (`terraform.tfstate`) ki shakal mein aap ke apne computer ke folder mein save kar deta hai. Yeh tareeqa apne laptop par seekhne aur local development ke liye toh bohot acha hai, lekin **asli production systems mein isay kabhi istemal nahi karna chahiye**. Is ki teen badi wajoohaat hain:

* **File Khone ka Khatra:** Agar aap ka laptop kharab ho jaye ya file ghalti se delete ho jaye, toh Terraform ko pata hi nahi rahega ke cloud mein kya bana hua hai.
* **Team Collision (Takrao):** Agar do developers ek hi waqt mein `terraform apply` chala dein toh dono ki local files alag ho jayein gi aur cloud infrastructure tabah ho sakta hai. Remote backends mein **State Locking** hoti hai jo ek waqt mein sirf ek shakhs ko tabdeeli karne deti hai.
* **Security:** State file ke andar database passwords aur secret keys plain text (khule alfaz) mein likhe ho sakte hain, jo kisi ke laptop par mehfooz nahi hote.

Ab in dono blocks ke farq aur khoobiyon ko samajhein:

* **`backend` Block:** Yeh woh standard block hai jo Terraform mein barso se istemal ho raha hai. Yeh mukhtalif cloud storage systems ko support karta hai: masalan **S3** (AWS ke liye), **GCS** (Google Cloud Storage ke liye), **AzureRM** (Microsoft Azure ke liye), aur **Consul** waghera. Is ke ilawa is ke paas ek aisa backend bhi hai jisay HashiCorp **"enhanced" backend** kehta hai, jis ka naam **`remote`** hai. Yeh `remote` backend sirf state file mehfooz karne ke ilawa izafi sahuliyat (jaise Terraform ke commands ko remote server par chalana) bhi faraham karta hai. Hum Chapter 6 mein jab State par gehrai se baat karein ge toh isay mazeed dekhein ge.
* **`cloud` Block:** Jo log **Terraform Cloud** (HCP Terraform) istemal karte hain, un ke liye ek khaas configuration mojood hai jisay `cloud` kaha jata hai. Yeh block `backend` block ki jagah (instead of `backend`) istemal hota hai, aur filhal sirf Terraform Cloud product ke saath hi kaam karta hai. `cloud` ek naya block hai jo khaas taur par Terraform Cloud aur self-hosted **Terraform Enterprise** instances ko support karne ke liye banaya gaya hai. Mojooda waqt mein yeh block sirf Terraform Cloud ke sarifeen (customers) hi istemal kar sakte hain, lekin mumkin hai ke mustaqbil mein doosre platforms bhi isay apna lein.

Har backend ke apne makhsoos arguments aur configuration shartein hoti hain. Is liye aap jo bhi backend istemal karein, us ki official documentation (`[https://mng.bz/6egy](https://mng.bz/6egy)`) zaroor padhein.

**Ek Ahem Architectural Nuqta (Providers vs. Backends):**
Providers ke bar-aks (jo alag plugins hote hain aur jinhein koi bhi developer bana kar registry par daal sakta hai), **backends seedha Terraform ke apne program (binary) ke andar hardcoded hote hain**. Is ka matlab hai ke aap direct apna koi naya backend plugin nahi likh sakte. Taham, Terraform mein ek **`http` backend** (`[https://mng.bz/1X7Z](https://mng.bz/1X7Z)`) mojood hai jis ki madad se developers ek saada **REST API** (jaise `GET`, `POST`, `DELETE`, `LOCK`, `UNLOCK` endpoints) bana kar apna khud ka custom state storage backend tayyar kar sakte hain. Agarchay ek aam Terraform user ko kabhi bhi apna custom backend banane ki zaroorat pesh nahi aati.

## 2.3.2 Experiments

Terraform aur OpenTofu ke developers naye features par community se raye (feedback) lene ke liye baqaidagi se mukhtalif tareeqay apnate hain, aur un mein se ek ahem tareeqa **experiments** ka istemal hai.

Ek **experiment** darasal Terraform language ka ek aisa naya feature hota hai jo abhi aam production systems mein istemal ke liye poori tarah tayyar (mature) nahi hota. Yeh features Terraform ke naye versions ke saath hi release kiye jate hain, lekin inhein **default taur par band (disabled)** rakha jata hai taake koi developer ghalti se aur anjane mein inhein istemal na kar baithe. `terraform` block ke andar mojood **`experiments` argument** Terraform users ko ijazat deta hai ke woh khud in tajurbati features ko on (opt-in) karke aazma sakein.

**Listing 2.18 Enabling Experimental Features**

```hcl
terraform {
  experiments = [
    module_variable_optional_attrs #A
  ]
}

#A This experiment is no longer active.
```

Is code ki har ek line ko detail se samajhein:

1. `terraform {`: Terraform settings block shuru hota hai.
2. `experiments = [`: Yeh ek list (`[]`) leta hai jis mein aap un experiments ke naam likhte hain jinhein aap on karna chahte hain.
3. `module_variable_optional_attrs`: Yeh ek purana experiment tha jo module variables ke andar optional attributes dene ke liye banaya gaya tha.
4. **Note (`#A`):** Yeh experiment ab active nahi raha—kyunke community ki behtareen feedback ke baad yeh feature kamyab hua aur Terraform 1.3 mein `optional()` function ke naam se ek mustaqil aur official feature ban kar language mein shamil ho gaya!

**Experiments Istemal Karne Ke Khatrat aur Trade-offs:**
Experiments ko samajhne ke liye in zaroori baaton ko hamesha zehan mein rakhein:

* **Ghair Mustahkam (Unstable):** Experiments mustahkam nahi hote. In ke APIs aur likhne ke tareeqay (syntax) har naye version ke darmiyan tabdeel ho sakte hain, ya phir inhein mukammal taur par khatam bhi kiya ja sakta hai.
* **Mukhtasar Umar (Short-Lived):** Experiments ki umar aam taur par bohot chhoti hoti hai—ya toh woh kamyab ho kar Terraform ke official feature ban jate hain, ya phir unhein rad (discard) karke nikal diya jata hai.
* **Final Version Mein Tabdeeli:** Agar koi experiment kamyab ho kar official feature ban bhi jaye, tab bhi is baat ka imkaan rehta hai ke us ke aakhri aur mustaqil version ke likhne ke tareeqay mein tabdeeli kar di jaye (yani aap ko apna purana code badalna padega).
* **Warning Messages:** Jab bhi kisi module mein experiments on hon, Terraform har baar `plan` ya `apply` chalate waqt screen par ek wazeh **warning** dikhata hai.
* **Version Lock-in:** Is ka matlab yeh hai ke jo project kisi experiment ka istemal karta hai, woh bunyadi taur par Terraform ke ek **bohot hi makhsoos version ke saath bandh (lock) jata hai**, aur aap usay khud-ba-khud (automatically) naye version par mehfooz tareeqay se upgrade nahi kar sakte.

Experiments is baat ke liye toh ek shandar zariya hain ke aap mustaqbil mein aane wale naye features se pehle se waqif ho jayein aur HashiCorp ya OpenTofu ki team ko bata sakein ke yeh features amli taur par kaise kaam kar rahe hain. Lekin **zyada tar production projects mein in se bachna (avoid karna) chahiye**. Aap jo bhi Terraform version istemal kar rahe hain, us ka **changelog** padh kar aap dekh sakte hain ke is waqt kaunse experiments dastiyab hain.

### Modern Standards Ke Mutabiq Mukammal Runnable Configurations

Writer ne Listing 2.17 mein `cloud` aur `backend "s3"` ko ek hi block mein dikhaya hai, jabke haqeeqat mein dono mein se sirf ek istemal hota hai. Neeche dono tareeqon ke **modern Terraform standards** ke mutabiq alag-alag aur mukammal runnable examples diye gaye hain:

#### Option 1: AWS S3 Remote Backend (Production Standard)

Apni project directory `terraform_s3_backend/` ke andar `providers.tf` file banayein:

```hcl
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket       = "my-company-terraform-state-bucket"
    key          = "prod/network/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = "us-east-1"
}
```

Is modern S3 backend code ki har line ko samajhein:

* `required_version = ">= 1.5.0"`: Yeh yaqeeni banata hai ke developer ke paas kam az kam Terraform 1.5.0 ya us se naya version install ho.
* `bucket = "my-company-terraform-state-bucket"`: Woh AWS S3 bucket jahan state file mehfooz hogi (yeh bucket pehle se bani honi chahiye).
* `key = "prod/network/terraform.tfstate"`: Bucket ke andar folder path aur state file ka naam.
* `encrypt = true`: State file ko S3 server par mehfooz rakhte waqt encrypt karta hai taake secrets chhupe rahein.
* `use_lockfile = true`: Modern Terraform versions (1.10+) mein ab DynamoDB table ke baghair bhi seedha S3 ke andar `.tflock` file ke zariye state locking ho jati hai.

#### Option 2: HCP Terraform / Terraform Cloud Block

Agar aap Terraform Cloud istemal kar rahe hain toh `terraform_cloud_demo/` directory ke andar `providers.tf` file banayein:

```hcl
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  cloud {
    organization = "example_corp"
    hostname     = "app.terraform.io"

    workspaces {
      tags = ["my-app"]
    }
  }
}

provider "aws" {
  region = "us-east-1"
}
```

#### Run Karne Ka Tareeqa

Apni project directory ke andar terminal khol kar yeh commands chalayein:

```bash
terraform init
terraform validate
```

* `terraform init`: Yeh aap ke S3 bucket ya Terraform Cloud se rabta qaim karega aur state backend ko initialize karega.
* `terraform validate`: Yeh tasdeeq karega ke aap ke `terraform` settings block mein koi syntax error ya mutazad (conflicting) settings mojood nahi hain.

---

## 2.4 Providers

Terraform akela (apne aap mein) bunyadi taur par sirf ek **engine** hai jis ka kaam sirf yeh hisab lagana hai ke mukhtalif components ko kis tarteeb (order) mein banana ya update karna hai—lekin Terraform ko khud yeh bilkul nahi pata hota ke woh components darasal hain kya. Is kaam ke liye Terraform mukammal taur par **providers** par inhisar (rely) karta hai.

Terraform mein **providers** bilkul waisay hi hote hain jaise doosri programming languages mein kisi vendor ke **Software Development Kits (SDKs)** hote hain. Misal ke taur par, agar aap **Java** ya **Python** jaisi kisi programming language mein ek aisa script likhna chahein jo AWS par ek virtual machine (instance) launch kare, toh aap ko sab se pehle kisi registry (jaise PyPI ya Maven) se **AWS SDK** download aur install karna padega. Us ke baad aap ko yeh check karna hoga ke SDK ka sahi version chal raha hai ya nahi, phir aap ko us mein apni AWS credentials configure karni hon gi, aur aakhir mein aap ko us SDK ke functions aur objects ko samajhna padega taake aap unhein apne code mein istemal kar sakein.

Terraform providers bhi bilkul isi tarah kaam karte hain:

* Aap ko pehle Terraform ko batana hota hai ke aap ko kaunse providers aur un ke kaunse versions install karne hain (`required_providers`).
* Phir aap ko us provider mein apni login credentials configure karni hoti hain (`provider` block), bilkul waisay hi jaise aap kisi SDK ko configure karte hain.
* Is ke ilawa aap kuch izafi settings bhi chala sakte hain, ya phir ek hi cloud service ke saath aik se zyada connections bana sakte hain—bilkul waisay hi jaise ek SDK aap ko aik se zyada clients (connections) banane ki ijazat deta hai, Terraform bhi aap ko apne ek hi provider ke multiple instances configure karne deta hai (neeche Table 2.2 dekhein).

**Table 2.2 Examples of Blocks and Their Reference Strings** *(Note: Kitab mein publisher ki ghalti se is table ka unwan Table 2.1 wala hi chap gaya hai, jabke is table mein darasal mukhtalif cloud vendors ke Terraform providers aur un ke Python/Java SDKs ka mawazna dikhaya gaya hai)*

| Vendor | Terraform | Python | Java |
| --- | --- | --- | --- |
| AWS | [AWS provider](https://mng.bz/Pd82) | [Boto3](https://mng.bz/qxBK) | [AWS SDK](https://aws.amazon.com/sdk-for-java/) |
| GCP | [Google provider](https://mng.bz/JY8p) | [Libraries](https://mng.bz/7pex) | [Cloud SDK](https://cloud.google.com/sdk/) |
| DataDog | [DataDog provider](https://mng.bz/wJE7) | [DataDogPy](https://github.com/DataDog/datadogpy) | [API Client](https://github.com/DataDog/datadog-api-client-java) |

Is table ko aasan alfaz mein samajhein:

* **AWS (Amazon Web Services):** Jis tarah Python mein AWS ko control karne ke liye **Boto3** aur Java mein **AWS SDK** istemal hota hai, bilkul usi tarah Terraform mein **AWS provider** istemal hota hai.
* **GCP (Google Cloud Platform):** Jis tarah Python aur Java mein Google Cloud ke liye **Google Cloud SDK / Libraries** istemal hoti hain, Terraform mein us ke liye **Google provider** istemal hota hai.
* **DataDog (Monitoring Service):** Jis tarah Python mein **DataDogPy** aur Java mein **API Client** hota hai, Terraform mein us ke liye **DataDog provider** istemal hota hai.

Har provider kisi ek khaas vendor ya system type ke saath juda hota hai. Masalan ek AWS provider hai, ek GCP provider hai, aur isi tarah hazaron doosre providers mojood hain. Har provider do bunyadi cheezon par mushtamil hota hai: **resources** aur **data sources**, jo aam taur par vendor ke infrastructure components ke saath **one-to-one (ek ke badle ek)** jude hote hain. Kayi mayinon mein ek provider ko ek **library** samjha ja sakta hai, lekin farq sirf itna hai ke doosri programming languages ki libraries aap ko functions ya classes deti hain, jabke Terraform provider ki library aap ko **infrastructure components** deti hai.

Jab koi developer Terraform ka istemal karke koi naya system banata hai, toh sab se pehli jagah jahan woh jata hai woh un vendors ki **provider documentation** hoti hai jinhein woh istemal kar raha hai. Kayi asli projects mein aik se zyada vendors istemal hote hain aur is liye aik se zyada providers ki zaroorat padti hai. Misal ke taur par, agar koi shakhs ek aisa system bana raha hai jis mein:

1. Virtual machines **Linode** par chal rahi hain,
2. Data **Wasabi** (cloud storage) par rakha ja raha hai, aur
3. Domain hosting ke liye **DNSMadeEasy** istemal ho raha hai,

toh is poore system ko Terraform ke zariye manage karne ke liye usay **Linode, Wasabi, aur DNSMadeEasy** teeno ke providers apne code mein shamil karne hon ge.

Duniya mein hazaron providers mojood hain aur har roz naye providers shamil ho rahe hain. Mashhoor vendors ke providers ko baqaidagi se update kiya jata hai taake woh vendor ke har naye feature ko support kar sakein. Terraform ka har ek `data` source aur `resource` kisi na kisi makhsoos provider se juda hota hai. Aam taur par aap sirf resource ka naam dekh kar hi pehchan sakte hain ke woh kis provider ka hai, kyunke Terraform mein ek bohot mazboot riwayat (convention) hai ke har resource aur data source ke naam ke shuru mein us ke provider ka naam (prefix) lagaya jata hai—masalan **`aws_instance`** saaf batata hai ke yeh **AWS provider** ka hissa hai, jabke **`linode_instance`** ishara karta hai ke is ka provider **Linode** hai.

## 2.4.1 Provider Registry

Tamaam public Terraform providers **Terraform Registry** ([https://registry.terraform.io/browse/providers](https://registry.terraform.io/browse/providers)) par mehfooz (hosted) hote hain. Jab aap terminal mein `terraform init` command chalate hain, toh Terraform aap ke workspace ke liye zaroori providers ko isi registry se download karta hai aur aap ke computer par istemal ke liye tayyar (configure) karta hai.

Terraform Registry par providers ke saath-saath un ki **mukammal documentation** bhi mojood hoti hai, jo zyada tar providers ke liye intehai tafseeli hoti hai. Haqeeqat mein, writer apna tajurba batate hain ke jab woh koi aisi nayi cloud service seekh rahe hotay hain jisay unhon ne pehle kabhi istemal nahi kiya hota, toh woh aksar sab se pehle us ki Terraform provider documentation dekhte hain. Sirf un resources ki list dekh lene se hi—jo woh provider samne rakhta hai—insan ke dimagh mein ek behtareen **mental model (khaka)** ban jata hai ke woh cloud service andar se kaise kaam karti hai.

## 2.4.2 Required Providers

Terraform ke paas `terraform` settings block ke andar ek khaas subblock hota hai jisay **`required_providers`** kehte hain, jo Terraform ko batata hai ke is project ko chalane ke liye kaunse providers ki zaroorat hai.

**Listing 2.19 Requiring the AWS Provider**

```hcl
terraform { #A
  required_providers { #B
    aws = { #C
      source  = "hashicorp/aws" #D
      version = "~> 4.0" #E
    }
  }
}

#A Terraform Settings Block defines workspace settings.
#B This subblock tells Terraform which providers to install.
#C This project uses the AWS Provider.
#D The AWS provider comes from the public registry and the Hashicorp vendor.
#E We want the latest in the version 4 line.
```

Is code ki har ek line ko tafseel se samajhein:

1. `terraform {`: Yeh **Terraform Settings Block** (`#A`) shuru karta hai jo workspace ki bunyadi settings tay karta hai.
2. `required_providers {`: Yeh subblock (`#B`) Terraform ko batata hai ke kaunse providers install karne hain.
3. `aws = {`: Yahan hum is provider ko apni marzi ka ek local naam `aws` (`#C`) de rahe hain taake aage code mein isay pehchana ja sake.
4. `source = "hashicorp/aws"`: Yeh batata hai ke AWS provider public Terraform Registry se aur **HashiCorp** (`#D`) vendor ke namespace se download karna hai.
5. `version = "~> 4.0"`: Yeh version constraint hai (`#E`), jo kehta hai ke humein version 4 ki line ka sab se taza-tareen minor version (jaise `4.67.0`) chahiye, lekin version `5.0` par nahi jana.
6. `}`, `}`, `}`: Teeno blocks tarteeb se band hote hain.

**Implicit Provider Inference (Jab Aap `required_providers` Nahi Likhte):**
Agar Terraform code mein koi aisa `resource` ya `data` source dekhta hai jis ka provider `required_providers` block mein darj nahi hai, toh Terraform resource ke naam se khud andaza lagane (**infer** karne) ki koshish karta hai. Jab woh aisa karta hai, toh woh maan leta hai ke resource type ka pehla lafz hi us provider ka local naam hai. Aur kyunke Terraform default taur par provider ka namespace `hashicorp` samajhta hai, is liye woh `hashicorp/<localname>` farz kar leta hai. Misal ke taur par:

* `resource.random_id` ko dekh kar Terraform khud farz kar leta hai ke yeh **`hashicorp/random`** provider se aaya hai.
* `resource.aws_instance` ko dekh kar woh farz kar leta hai ke yeh **`hashicorp/aws`** provider se aaya hai.

Lekin jaisa ke pehle bhi zikr hua, **hamesha `required_providers` block istemal karna aur apne providers ko wazeh taur par likhna hi behtareen practice hai** (taake version lock rahe aur third-party providers bhi sahi se download ho sakein).

## 2.4.3 Provider Configuration

Agarchay providers ki zaroorat (`required_providers`) ko `terraform` block ke andar likha jata hai, lekin provider ki asli **configuration** ek bilkul alag **`provider` block** mein likhi jati hai. Providers ke paas beshumar configurations aur settings hoti hain, aur yeh is baat par munhasir hai ke aap kaunsa provider istemal kar rahe hain. Is ke bawajood, provider configuration ke do sab se ahem maqsad hote hain: **Authentication (Tasdeeq)** aur **Scoping (Had-bandi / Daira-e-kar)**.

1. **Authentication:** Terraform ko kisi vendor (jaise AWS ya Cloudflare) se rabta karne aur commands bhejne ke liye pehle apni pehchan sabit (authenticate) karni hoti hai, aur har vendor ka apna alag authentication tareeqa hota hai. Providers us authentication nizam ko users ke samne late hain, aur is ka ek tareeqa yeh hai ke woh `provider` block ke andar credentials dene ki jagah faraham karte hain.

**Listing 2.20 Using the Provider Block to Configure Cloudflare Authentication**

```hcl
variable "cloudflare_api_token" { #A

}

provider "cloudflare" {
  api_token = var.cloudflare_api_token #B
}

#A Variables are discussed in the next chapter.
#B Cloudflare needs an API Token to connect.
```

Is code ki har ek line ko samajhein:

1. `variable "cloudflare_api_token" { }`: Yeh ek input variable (`#A`) hai jis mein bahar se Cloudflare ka secret token liya jayega (variables par agle chapter mein baat hogi).
2. `provider "cloudflare" {`: Yeh Cloudflare provider block shuru karta hai.
3. `api_token = var.cloudflare_api_token`: Cloudflare ko connect karne ke liye ek API Token (`#B`) chahiye hota hai, jo yahan variable ke zariye diya gaya hai (taake secret password code mein khula na likha jaye).
4. `}`: Provider block band hota hai.

Kayi providers aap ko yeh sahulat bhi dete hain ke aap configuration settings ko alag files ya **environment variables** ke zariye set kar sakein. Yeh cheez Terraform ke control mein nahi hoti balkay us provider ke apne SDK par munhasir hoti hai, is liye jab bhi aap koi naya provider pehli baar istemal karein toh us ki provider documentation zaroor padhein.

2. **Scoping:** Agarchay `provider` block bunyadi taur par credentials batane ke liye istemal hota hai, lekin isay provider ko izafi maloomat (context) dene ke liye bhi istemal kiya jata hai ke **usay kahan aur kis tarah kaam karna hai**. Masalan AWS isay yeh tay karne ke liye istemal karta hai ke kis **region** mein kaam karna hai, jabke GCP (jo apne provider ka naam `google` rakhta hai) ko **project** aur **region** dono batane padte hain.

**Listing 2.21 Using the Provider Block to Configure AWS and GCP**

```hcl
provider "aws" { #A
  region = "us-west-2" #B
}

provider "google" {
  project = "example_project" #C
  region  = "us-central1" #D
}

#A AWS gets its Account ID from a configuration file.
#B The AWS Provider needs to know what region to operate in.
#C The Google Provider needs to know what project to work on.
#D Google also needs a region.
```

Is code ki har ek line ko samajhein:

1. `provider "aws" {`: AWS provider block shuru hota hai. AWS apna Account ID aur secret keys bahar ki configuration file (`~/.aws/credentials`) ya environment variables (`#A`) se utha leta hai.
2. `region = "us-west-2"`: AWS provider ko yahan bataya gaya hai ke usay Oregon (`us-west-2`) region (`#B`) mein kaam karna hai.
3. `provider "google" {`: Google Cloud provider block shuru hota hai.
4. `project = "example_project"`: Google provider ko bataya gaya hai ke usay kis GCP project (`#C`) ke andar resources banane hain.
5. `region = "us-central1"`: Saath hi Google ko default region (`#D`) bhi bataya gaya hai.

Har provider ka apna alag configuration nizam hota hai. Providers aam taur par apne tamaam options `provider` block ke zariye samne rakhte hain, lekin kayi providers environment variables bhi qabool karte hain. Hamari Hello World misal bhi AWS provider par munhasir thi aur credentials ke liye environment variables ya AWS ki configuration files (`~/.aws/credentials`) istemal karti thi, jabke region hum ne program ke andar `provider` block mein set kiya tha.

**Kab `provider` Block Skip Kiya Ja Sakta Hai?**
Kyunke zyada tar providers ke paas configure hone ke mukhtalif tareeqay hote hain, is liye har baar `provider` block likhna lazmi nahi hota. Kayi providers apni saari settings makhsoos files ya environment variables (jaise `AWS_REGION` aur `AWS_ACCESS_KEY_ID`) se khud padh lete hain. Aise cases mein khali `provider` block likhne ka koi faida nahi hota aur usay mehfooz tareeqay se **skip** kiya ja sakta hai.

**Intehai Ahem Architectural Rule (Root-Level Module):**
`provider` blocks ko **sirf aur sirf root-level module** mein hi likha ja sakta hai, kyunke providers poore workspace ke liye sab se upari satah (root level) par configure kiye jate hain. Doosre alfaz mein, aap `provider` blocks sirf unhi `.tf` files mein likh sakte hain jo usi folder (directory) mein mojood hain jahan aap khade ho kar `terraform` ya `tofu` commands chala rahe hain (reusable sub-modules ke andar `provider` block nahi likhna chahiye).

## 2.4.4 Provider Aliases

Pichli misal mein shayad aap ne ek masla mehsoos kiya hoga: kya hoga agar aap ek hi Terraform program se **aik se zyada AWS regions** mein connect karna chahein, ya aap ke paas **aik se zyada Cloudflare accounts** hon jinhein aap manage karna chahte hain? Abhi tak hum ne sirf aisi misal dekhi hai jahan hum ek **default provider** set karte hain, lekin **provider aliases** ka istemal karte hue ek hi provider ke multiple blocks banana bilkul mumkin hai.

**Provider alias** ki madad se aap har connection ke liye ek alag `provider` block banate hain. Yeh bilkul waisa hi hai jaise kisi SDK mein alag-alag client objects banana—har "alias" ki apni alag settings (jaise alag region ya alag AWS account credentials) hon gi. Is ke baad hum kisi bhi `data` ya `resource` block ko keh sakte hain ke woh default provider ke bajaye hamare khaas alias ko istemal kare.

Apni purani misal ko aage badhate hue sochain: kya ho agar hum kisi **doosre AWS region** mein ek doosri EC2 virtual machine banana chahein? Yeh koi anokhi baat nahi hai, balkay production mein **multi-region deployments** aksar is liye banaye jate hain taake agar primary region (masalan `us-east-1`) kisi wajah se down ho jaye toh doosra region (`us-west-2`) **backup (disaster recovery)** ke taur par kaam sambhal le. Aisa karne ke liye humein ek alias banana padega aur phir us alias ki madad se doosre region ke VPC aur subnets ko dobara look up karna hoga.

**Listing 2.22 Using Multiple Providers and Aliases**

```hcl
provider "aws" { #A
  region = "us-east-1"
}

provider "aws" {
  alias  = "west" #B
  region = "us-west-2"
}

# Default Subnet Lookup

data "aws_vpc" "default" { #C
  default = true
}

data "aws_subnets" "default" { #D
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

# Secondary Subnet Lookup

data "aws_vpc" "backup" {
  provider = aws.west #E
  default  = true
}

data "aws_subnets" "backup" {
  provider = aws.west #F

  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.defabackupult.id]
  }
}

#A This provider block does not have an Alias, so it is the default.
#B This provider block does have an Alias, so it is only used when specified.
#C No provider is specified, so the default "us-east-1" is used.
#D No provider is specified, so the default "us-east-1" is used.
#E The AWS Provider that points to "us-west-2" is used.
#F The AWS Provider that points to "us-west-2" is used.
```

*(Note: Kitab ke chapai (publishing) marhale mein aakhri data block ke andar `data.aws_vpc.backup.id` ki jagah typo ho kar `data.aws_vpc.defabackupult.id` chap gaya hai—hum ne upar code bilkul kitab ke mutabiq as-it-is dikhaya hai, lekin asli code mein isay `data.aws_vpc.backup.id` likhna chahiye).*

Is code ki har ek line ko tafseel se samajhein:

1. `provider "aws" { region = "us-east-1" }`: Is `provider` block mein koi `alias` nahi likha gaya, is liye yeh hamara **default provider** (`#A`) hai. Jis block ke saath koi provider nahi bataya jayega woh khud-ba-khud `us-east-1` mein jayega.
2. `provider "aws" { alias = "west" region = "us-west-2" }`: Is doosre `provider` block mein `alias = "west"` (`#B`) lagaya gaya hai. Yeh sirf tabhi istemal hoga jab koi resource ya data source khaas taur par is ka naam le kar pukarega.
3. `data "aws_vpc" "default" { default = true }`: Yahan koi `provider` argument nahi diya gaya, is liye yeh default provider yani **`us-east-1`** (`#C`) ka default VPC dhoondhe ga.
4. `data "aws_subnets" "default" { ... }`: Yahan bhi koi `provider` nahi bataya gaya, is liye yeh bhi **`us-east-1`** (`#D`) ke default VPC ke subnets dhoondhe ga.
5. `data "aws_vpc" "backup" { provider = aws.west default = true }`: Yahan `provider = aws.west` (`#E`) meta-argument likha gaya hai (note karein ke `aws.west` ke gird double quotes `""` nahi lagte). Is wajah se yeh data source `us-east-1` ke bajaye **`us-west-2`** region ka default VPC dhoondhe ga.
6. `data "aws_subnets" "backup" { provider = aws.west ... }`: Yahan bhi `provider = aws.west` (`#F`) likha gaya hai, is liye yeh **`us-west-2`** ke backup VPC ke subnets dhoondhe ga (asli code mein `values = [data.aws_vpc.backup.id]` likhein).

Yeh misal hamare Hello World wale jaane-pehchane setup se shuru hoti hai, lekin phir ek doosra `provider` block banati hai jo ek mukhtalif region ki taraf ishara karta hai. Us ke baad hum do izafi `data` blocks shamil karte hain taake hum doosre region ke default VPC ko look up kar sakein aur wahan ke subnets nikal sakein. Is misal mein **`provider` meta-argument** ki ek jhalak bhi shamil hai, jis ke zariye hum ne un do naye `data` blocks ko bataya ke woh hamare provider alias ko istemal karein.

### Modern Standards Ke Mutabiq Mukammal Runnable Multi-Region Project

Agar aap Listing 2.22 ke concept ko **modern Terraform standards** ke mutabiq mukammal taur par apne computer par chala kar dekhna chahte hain (jahan `us-east-1` mein primary server aur `us-west-2` mein backup server ek hi `terraform apply` par launch ho), toh ek nayi directory `terraform_multiregion_demo/` banayein aur us mein yeh 4 files rakhein:

#### 1. File Path: `terraform_multiregion_demo/providers.tf`

```hcl
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Environment = "Primary"
      ManagedBy   = "Terraform"
    }
  }
}

provider "aws" {
  alias  = "west"
  region = "us-west-2"

  default_tags {
    tags = {
      Environment = "Backup-DR"
      ManagedBy   = "Terraform"
    }
  }
}
```

* Yahan default provider `us-east-1` mein har resource par `"Environment" = "Primary"` tag lagayega, jabke `aws.west` alias `us-west-2` mein har resource par `"Environment" = "Backup-DR"` tag lagayega.

#### 2. File Path: `terraform_multiregion_demo/lookups.tf`

```hcl
# Primary Region (us-east-1) Lookups
data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

data "aws_ami" "ubuntu_east" {
  owners      = ["099720109477"]
  most_recent = true

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

# Secondary Backup Region (us-west-2) Lookups
data "aws_vpc" "backup" {
  provider = aws.west
  default  = true
}

data "aws_subnets" "backup" {
  provider = aws.west

  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.backup.id]
  }
}

data "aws_ami" "ubuntu_west" {
  provider    = aws.west
  owners      = ["099720109477"]
  most_recent = true

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}
```

* **Ahem Architectural Nuqta:** AWS mein har region ki AMI IDs alag hoti hain! Is liye `us-west-2` mein machine launch karne ke liye humein `aws_ami` bhi `provider = aws.west` ke saath look up karni padti hai. Saath hi `data.aws_vpc.backup.id` ka sahi naam istemal kiya gaya hai.

#### 3. File Path: `terraform_multiregion_demo/main.tf`

```hcl
resource "aws_instance" "primary_server" {
  ami           = data.aws_ami.ubuntu_east.id
  subnet_id     = data.aws_subnets.default.ids[0]
  instance_type = "t3.micro"
}

resource "aws_instance" "backup_server" {
  provider = aws.west

  ami           = data.aws_ami.ubuntu_west.id
  subnet_id     = data.aws_subnets.backup.ids[0]
  instance_type = "t3.micro"
}
```

* `primary_server` bina `provider` argument ke default region (`us-east-1`) mein banega, jabke `backup_server` mein sab se upar `provider = aws.west` meta-argument likha gaya hai jis se woh `us-west-2` mein banega.

#### 4. File Path: `terraform_multiregion_demo/outputs.tf`

```hcl
output "primary_instance_id" {
  description = "Primary EC2 instance ID in us-east-1"
  value       = aws_instance.primary_server.id
}

output "backup_instance_id" {
  description = "Backup EC2 instance ID in us-west-2"
  value       = aws_instance.backup_server.id
}
```

#### Project Ko Run Aur Clean Up Karne Ka Tareeqa

Apne terminal mein `terraform_multiregion_demo/` directory ke andar ja kar yeh commands chalayein:

```bash
terraform fmt
terraform init
terraform validate
terraform plan -out=plan.tfplan
terraform apply "plan.tfplan"
terraform destroy
```

* `terraform init`: Ek hi baar AWS provider download karega (kyunke `aws` aur `aws.west` dono ek hi `hashicorp/aws` plugin ke do alag connections hain).
* `terraform plan -out=plan.tfplan`: Aap ko dikhayega ke 2 EC2 instances banne ja rahe hain—ek `us-east-1` mein aur doosra `us-west-2` mein.
* `terraform apply "plan.tfplan"`: Dono regions mein ek hi waqt (parallel) mein machines launch kar dega.
* `terraform destroy`: Practice ke baad dono regions se machines ko khatam kar dega.

---

# 2.5 Resources

Terraform ke wajood ka poora maqsad sirf ek hi hai: **infrastructure ko code ke zariye define karna aur manage karna**. Is ke ilawa HCL mein jitni bhi doosri cheezein hain (jaise variables, data sources, outputs, ya locals), woh sab sirf is bunyadi kaam ko aasan banane ke liye banayi gayi hain. Asli infrastructure ko cloud par khada karne ka kaam **`resource` block** ke zariye hota hai. Developer jo bhi `resource` block banata hai, woh haqeeqat mein infrastructure ke ek asli tukde (component) ki numaindagi karta hai jisay woh Terraform ke zariye launch aur control karna chahta hai.

Har `resource` block ki apni ek makhsoos **type (qism)** hoti hai. Yeh resource type apne **provider** ke zariye peeche mojood kisi khaas infrastructure component se judi hoti hai. Mukhtalif vendors ke providers mein yeh resources un ke kaam ke mutabiq hote hain:

* **DNS Provider ki Misal:** Agar aap kisi aise vendor ka provider istemal kar rahe hain jo DNS manage karta hai, toh us mein ek resource poore **domain** ko represent karne ke liye hoga aur doosra resource ek **DNS record** (jaise `A` ya `CNAME` record) banane ke liye hoga.
* **Git Host Provider ki Misal:** Agar aap kisi Git hosting platform (jaise GitHub ya GitLab) ka provider istemal karein, toh us mein **organizations**, **repositories**, **problems (issues)**, aur **pull requests** ko code ke zariye banane aur manage karne ke liye alag-alag resources mojood hon ge.
* **Bade Cloud Vendors ki Misal:** Bade cloud providers (jaise AWS, GCP, ya Azure) ke paas hazaron resources hote hain jo cloud vendor ki taraf se pesh kiye jane wale har asli infrastructure component (jaise virtual machines, databases, load balancers, aur networks) ki numaindagi karte hain.

Kuch mayinon mein yeh tadaad ghabrahat paida kar sakti hai: kyunke tamaam providers ko mila kar laakhon (hundreds of thousands) resources mojood hain. Lekin agar aap ko yeh pata ho ke aap kaunse vendors istemal karne ja rahe hain aur aap ke zehan mein ek khaka ho ke aap kis qism ka system launch karne wale hain, toh us lambi list ko chhota karna bohot aasan ho jata hai. Bilkul usi tarah jaise kisi bhi aam software project mein asli code likhne se pehle yeh sochna zaroori hota hai ke kya banaya ja raha hai—Terraform mein code likhne se pehle bhi apne system ka **architecture (naqsha)** tayyar kar lena behad madadgar sabit hota hai.

## 2.5.1 Resource Usage

Har resource teen bunyadi cheezon par mushtamil hota hai:

1. **Type:** Yeh batata hai ke yeh kis qism ka resource hai (jaise `aws_instance`).
2. **Identifier (Naam):** Yeh aap ka diya hua munfarid naam hai (jaise `hello_world`).
3. **Arguments:** Yeh woh settings hain jo khaas taur par us resource type ke liye bani hoti hain.

**Listing 2.23 Resource Block Structure**

```hcl
resource "resource_type" "unique_resource_name" {
  string_argument  = "value" #A
  integer_argument = 134
  boolean_argument = true
  object_argument = { #B
    "key" = "value"
  }

  lifecyle { #C
    create_before_destroy = true #D
  }
}

#A Each argument will have a type and a value.
#B Objects can be defined inline.
#C Resources can also have sub blocks, including the lifecycle block that exists on all resources.
#D This meta argument is present on every resource.
```

*(Note: Kitab ki is listing mein `lifecycle` ke spelling mein printing ki ghalti se `lifecyle` chap gaya hai—hum ne upar code bilkul kitab ke mutabiq as-it-is dikhaya hai, lekin asli code mein isay sahi spelling `lifecycle` likhna zaroori hai warna Terraform syntax error dega).*

Is code ki har ek line ko detail se samajhein:

1. `resource "resource_type" "unique_resource_name" {`: Yeh resource block ka aaghaz hai jahan pehla label `"resource_type"` provider se aane wali qism batata hai aur doosra label `"unique_resource_name"` aap ka rakha hua munfarid naam hai.
2. `string_argument = "value"`: Har argument ki apni ek data type aur value (`#A`) hoti hai; yahan text yani **string** value di gayi hai.
3. `integer_argument = 134`: Yahan adad yani **integer (number)** value di gayi hai.
4. `boolean_argument = true`: Yahan **boolean** (`true` ya `false`) value di gayi hai.
5. `object_argument = { "key" = "value" }`: Yahan curly braces `{}` ke andar inline **object/map** (`#B`) diya gaya hai jis mein key-value pairs rakhe jate hain.
6. `lifecyle { ... }`: Resources ke andar **subblocks** (`#C`) bhi ho sakte hain. `lifecycle` ek aisa khaas meta-argument subblock hai jo Terraform ke har resource par mojood hota hai (chahe woh kisi bhi provider ka ho).
7. `create_before_destroy = true`: Yeh `lifecycle` subblock ke andar mojood ek meta-argument (`#D`) hai jo har resource mein dastiyab hota hai. Yeh Terraform ko hidayat deta hai ke agar is resource ko tabdeel karne ke liye purana resource delete karna zaroori ho, toh pehle naya resource banao aur us ke tayyar hone ke baad purane ko delete karo (taake system down na ho).

**Munfarid Pehchan (Uniqueness) Ka Ahem Usool:**
Resource ki **type** aur us ka **naam** aapas mein mil kar kisi module ya workspace ke andar us resource ke liye ek **unique identifier (munfarid pata)** banate hain. Is usool ke do ahem nateejay nikalte hain:

* **Ek hi type ke do resources ka ek naam nahi ho sakta:** Aap ek hi module mein do `aws_instance` resources ka naam `"web_server"` nahi rakh sakte, kyunke dono ka pata `resource.aws_instance.web_server` ban jayega aur Terraform ulajh jayega.
* **Mukhtalif types ke do resources ka ek naam ho sakta hai:** Do alag-alag resource types ka local naam bilkul ek jaisa rakha ja sakta hai. Masalan ek **`aws_instance`** ka naam `"main"` aur ek **`aws_vpc`** ka naam bhi `"main"` rakhna bilkul jaiz hai, kyunke ek ka pata `resource.aws_instance.main` hoga aur doosre ka `resource.aws_vpc.main`—dono bilkul alag hain.

Misal ke taur par, AWS par ek EC2 virtual machine banane ke liye HCL mein resource block neeche di gayi listing jaisa dikhta hai:

**Listing 2.24 Example Resource Block**

```hcl
resource "aws_instance" "hello_world" {
  ami           = data.aws_ami.ubuntu.id
  subnet_id     = data.aws_subnet_ids.main.ids[0]
  instance_type = var.instance_type
}
```

Is code ki har ek line ko tafseel se samajhein:

1. `resource "aws_instance" "hello_world" {`: Yahan hum ek resource bana rahe hain jis ki type `aws_instance` hai aur naam `hello_world` hai. Yeh dono mil kar is ka munfarid pata **`resource.aws_instance.hello_world`** banate hain.
2. `ami = data.aws_ami.ubuntu.id`: Yeh machine ke operating system ki image ID us `data` source se le raha hai jo hum ne Ubuntu AMI dhoondhne ke liye banaya tha.
3. `subnet_id = data.aws_subnet_ids.main.ids[0]`: Yeh `subnet_id` parameter apne `data` source (jis par hum agle section mein baat karein ge) se nikali gayi subnet IDs ki list ka pehla hissa (`[0]`) le raha hai. *(Note: AWS provider ke naye versions mein `aws_subnet_ids` ko purana kar ke us ki jagah `aws_subnets` laya gaya hai).*
4. `instance_type = var.instance_type`: Yahan machine ka size hardcode karne ke bajaye ek **input variable** (`var.instance_type`) se liya ja raha hai taake user bahar se apni marzi ki value de sake.
5. `}`: Resource block mukammal ho kar band hota hai.

### Modern Standards Ke Mutabiq Mukammal Runnable Project

Writer ne Listing 2.24 mein `var.instance_type` aur data sources ka hawala diya hai. Agar aap is `aws_instance` resource ko **modern Terraform standards** ke mutabiq apne computer par ek mukammal runnable workspace ke taur par chalana chahein (jahan deprecated `aws_subnet_ids` ki jagah modern `aws_subnets` aur sahi spelling wala `lifecycle` block bhi shamil ho), toh ek nayi directory `terraform_resource_demo/` banayein aur us mein yeh 5 files rakhein:

#### 1. File Path: `terraform_resource_demo/providers.tf`

```hcl
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}
```

* `required_version = ">= 1.5.0"`: Terraform CLI ka modern minimum version tay karta hai.
* `hashicorp/aws` (`~> 5.0`): Official AWS provider ka modern version 5 install karta hai.

#### 2. File Path: `terraform_resource_demo/variables.tf`

```hcl
variable "instance_type" {
  description = "EC2 instance type for the Hello World server"
  type        = string
  default     = "t3.micro"
}
```

* `variable "instance_type"`: Yeh woh input variable hai jisay Listing 2.24 mein `var.instance_type` ke zariye pukara gaya tha. Agar user koi value na de toh yeh default taur par sasti `t3.micro` machine chunega.

#### 3. File Path: `terraform_resource_demo/lookups.tf`

```hcl
data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "main" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

data "aws_ami" "ubuntu" {
  owners      = ["099720109477"]
  most_recent = true

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}
```

* Modern AWS provider mein purane `data "aws_subnet_ids"` ki jagah **`data "aws_subnets"`** istemal hota hai jo zyada behtar filtering aur performance deta hai.

#### 4. File Path: `terraform_resource_demo/main.tf`

```hcl
resource "aws_instance" "hello_world" {
  ami           = data.aws_ami.ubuntu.id
  subnet_id     = data.aws_subnets.main.ids[0]
  instance_type = var.instance_type

  tags = {
    Name = "HelloWorld-Instance"
  }

  lifecycle {
    create_before_destroy = true
  }
}
```

* `ami`, `subnet_id`, aur `instance_type`: Bilkul Listing 2.24 ki tarah data sources aur variable se jude hue hain.
* `lifecycle`: Sahi spelling ke saath block ke bilkul aakhir mein (Terraform style guide ke mutabiq) rakha gaya hai taake tabdeeli ke waqt zero-downtime replacement ho.

#### 5. File Path: `terraform_resource_demo/outputs.tf`

```hcl
output "instance_id" {
  description = "Unique ID of the created EC2 instance"
  value       = aws_instance.hello_world.id
}

output "public_ip" {
  description = "Public IP address assigned to the EC2 instance"
  value       = aws_instance.hello_world.public_ip
}
```

#### Project Ko Run Aur Clean Up Karne Ka Tareeqa

Apne terminal mein `terraform_resource_demo/` folder ke andar ja kar neeche di gayi commands chalayein:

```bash
terraform fmt
terraform init
terraform validate
terraform plan -out=plan.tfplan
terraform apply "plan.tfplan"
terraform destroy
```

* `terraform fmt`: Saari files ki spacing aur alignment ko standard banata hai.
* `terraform init`: AWS provider download karke workspace tayyar karta hai.
* `terraform validate`: Syntax aur types ki durustagi check karta hai.
* `terraform plan -out=plan.tfplan`: Execution plan tayyar karke `plan.tfplan` mein mehfooz karta hai.
* `terraform apply "plan.tfplan"`: Mehfooz kiye gaye plan ke mutabiq AWS cloud par asli machine launch karta hai.
* `terraform destroy`: Practice mukammal hone par resource delete kar deta hai.

---

# 2.6 Data Sources

Terraform aap ko sirf naye resources banane ki sahulat hi nahi deta, balkay aap ek doosri qism ke object—jisay **`data` source** kehte hain—ka istemal karke Terraform se bahar (cloud provider ke paas pehle se mojood) maloomat bhi apne code ke andar khench (pull) kar la sakte hain.

Dikhne mein `data` sources bilkul `resource` blocks jaise hi lagte hain. Jis tarah resources ke paas un ki **types**, **identifiers (naam)**, **arguments**, aur **attributes** hote hain, bilkul usi tarah `data` sources ke paas bhi yeh chaaron cheezein hoti hain. In dono ke darmiyan sab se bada aur bunyadi farq yeh hai ke **`data` sources cloud mein koi nayi cheez nahi banate aur na hi kisi pehle se bani hui cheez mein koi tabdeeli (modify) karte hain**—yeh sirf **read-only** hote hain. Yeh apne arguments ko istemal karte hue cloud provider se data talash (search) aur chhan-been (filter) karte hain, aur phir us hasil ki gayi maloomat ko baqi poore Terraform program ke istemal ke liye dastiyab (available) kar dete hain.

Hamari Hello World misal mein teen `data` sources istemal kiye gaye hain. Un mein se pehle do `data` sources us network (subnet) ko dhoondhne ke liye istemal hote hain jis ke andar hum apni virtual machine (instance) launch karna chahte hain.

**Listing 2.25 Data Sources for AWS VPC and Subnets**

```hcl
data "aws_vpc" "default" {
  default = true #A
}

data "aws_subnets" "default" {
  filter { #B
    name   = "vpc-id" #C
    values = [data.aws_vpc.default.id] #D
  }
}

#A AWS creates a default VPC in each region, and we want our data source to use that.
#B The AWS Provider uses the filter field, but other providers will have a different parameters.
#C We want to filter the subnets by the VPC ID.
#D Now we can get all of the subnets for the default VPC.
```

Is code ki har ek line ko tafseel se samajhein:

1. `data "aws_vpc" "default" {`: Yeh pehla `data` block shuru hota hai. Is mein `data` block type hai, `"aws_vpc"` data source ki subtype hai (jo AWS se VPC ki maloomat padhti hai), aur `"default"` aap ka rakha hua local naam hai.
2. `default = true`: Jab koi user apna naya AWS account banata hai, toh AWS har region mein khud-ba-khud ek **default VPC** bana deta hai. Yeh argument (`#A`) Terraform ko batata hai ke humein usi default VPC ko dhoondh kar lana hai.
3. `}`: Pehla `data` block band hota hai.
4. `data "aws_subnets" "default" {`: Yeh doosra `data` block hai jo subnets dhoondhe ga. Note karein ke is ki subtype `"aws_subnets"` (jama/plural) hai kyunke ek VPC mein aik se zyada subnets hote hain.
5. `filter {`: AWS provider data ko chhan-ne ke liye `filter` subblock (`#B`) ka istemal karta hai (yaad rahe ke doosre cloud providers jaise GCP ya Azure mein filter karne ke liye mukhtalif parameters aur tareeqay ho sakte hain).
6. `name = "vpc-id"`: Hum AWS ko bata rahe hain ke hum subnets ko un ke **VPC ID** (`#C`) ki buniyad par filter karna chahte hain.
7. `values = [data.aws_vpc.default.id]`: Yahan hum upar wale `data.aws_vpc.default` block se nikali gayi `id` pass kar rahe hain. Is tarah humein is default VPC ke andar mojood tamaam subnets (`#D`) mil jayein ge.
8. `}` aur `}`: Filter subblock aur `aws_subnets` block band hote hain.

Is code mein `data.aws_vpc.default` object `default = true` parameter ka istemal karke yeh wazeh karta hai ke humein is region ka default VPC chahiye, jo user ke account banate waqt AWS khud tayyar karta hai. Us ke baad `data.aws_subnets.default` block apni talash ke liye `data.aws_vpc.default` se hasil hone wali `vpc-id` ko istemal karta hai.

Yeh dono `data` sources apna matlooba data chun-ne ke liye bohot hi saada arguments istemal karte hain. Lekin kuch `data` sources zyada pechida hote hain aur unhein sahi natija nikalne ke liye mazeed gehri filtering ki zaroorat padti hai. Hamara teesra `data` source is baat ki ek behtareen misal hai.

**Listing 2.26 Data Source with Filters for AWS AMI**

```hcl
data "aws_ami" "ubuntu" {
  most_recent = true

  filter { #A
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }

  filter { #B
    name   = "virtualization-type"
    values = ["hvm"]
  }

  # AWS Account for Canonical, makers of Ubuntu.
  owners = ["099720109477"]
}

#A Since this is a block, not an argument, it can be repeated.
#B Note that the filter block is unique to this resource type.
```

Is code ki har ek line ko tafseel se samajhein:

1. `data "aws_ami" "ubuntu" {`: Yeh `aws_ami` data source shuru karta hai jo AWS par mojood hazaron Amazon Machine Images (AMIs) mein se hamari matlooba Ubuntu image dhoondhe ga.
2. `most_recent = true`: Kyunke Ubuntu har chand hafton baad security updates ke saath nayi AMI release karta hai, is liye yeh argument Terraform ko kehta hai ke saari milti-julti images mein se **sab se taza-tareen (latest)** image chuno.
3. Pehla `filter { ... }`: Kyunke `filter` ek subblock hai (`#A`) na ke koi aam argument, is liye hum isay ek hi block mein baar-baar (repeat) likh sakte hain. Pehla filter image ke `name` ko `"ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"` pattern se match karta hai (jahan `*` ka matlab hai ke aakhir mein release ki koi bhi tareekh ya number ho sakta hai).
4. Doosra `filter { ... }`: Yeh doosra subblock (`#B` — yaad rahe ke `filter` block khaas taur par AWS ke is data source type ka hissa hai) sirf un images ko rakhta hai jin ki `virtualization-type` modern **`hvm`** (Hardware Virtual Machine) ho.
5. `# AWS Account for Canonical, makers of Ubuntu.`: Yeh ek comment hai jo code padhne wale ko batata hai ke neeche likha number kis ka hai.
6. `owners = ["099720109477"]`: AWS par koi bhi aam user apni banayi hui public AMI upload kar sakta hai (jis mein virus ya malware bhi ho sakta hai). Security ke liye hum `owners` argument mein sirf **Canonical** (Ubuntu banane wali asli company) ka official AWS Account ID (`099720109477`) dete hain taake kisi ghair-mustanad shakhs ki image ghalti se select na ho jaye.
7. `}`: `aws_ami` data block band hota hai.

`aws_ami` data source—jisay hum apne `aws_instance` ke arguments ke liye taza-tareen AMI hasil karne ke liye istemal karte hain—ek izafi `filter` subblock rakhta hai jis ki madad se resources ke ek bohot bade samandar mein se chhan-been karke matlooba cheez nikali ja sakti hai. Hum in filters ko kuch standard arguments (`most_recent` aur `owners`) ke saath milate hain taake humein seedha Ubuntu banane wali company ki taraf se sab se nayi Ubuntu AMI mil sake.

### Jab Data Source Ko Koi Matching Resource Na Mile Toh Kya Hota Hai? (Architectural Behavior)

Ek ahem sawal jo aap ke zehan mein aa sakta hai woh yeh hai: **Kya hoga agar kisi `data` source ko cloud mein apne filters se match karta hua koi resource na mile?**

Is sawal ka jawab is baat par munhasir hai ke aap kaunsa khaas `data` source istemal kar rahe hain. Terraform mein `data` sources do bunyadi kirdar (behaviors) dikhate hain:

1. **Singular Data Sources (Jinhein Lazmi Ek Result Chahiye — Masalan `aws_ami`):**
Zyada tar `data` sources—jaise ke hamara `aws_ami` data source—kisi ek makhsoos cheez ko dhoondhne ke liye banaye jate hain. Aise `data` sources mein agar aap ke filters se match karta hua **koi bhi result na mile (0 matches)**, ya phir **aik se zyada results mil jayein** (aur aap ne `most_recent = true` na lagaya ho), toh Terraform foran ek **error (khata)** de deta hai aur execution plan ko wahin rok deta hai (yani aage nahi badhne deta). Is ki wajah yeh hai ke machine launch karne ke liye ek AMI ka hona lazmi hai—agar AMI hi nahi mili toh aage badhne ka koi faida nahi.
2. **Plural / Dynamic Data Sources (Jo Khali List Bhi Qabool Karte Hain — Masalan `aws_subnets`):**
Doosri taraf, kuch aise `data` sources bhi hote hain jo nakami (zero matches) ko bardasht kar lete hain aur error nahi dete. Aam taur par woh `data` sources jo **resources ki ek dynamic tadaad (list)** talash karte hain, woh zero results bhi wapas kar sakte hain. Hamara **`aws_subnets`** data source is ki ek behtareen misal hai: agar kisi VPC mein abhi tak koi subnet na bana ho, toh `data.aws_subnets.default` error nahi dega balkay us ka `ids` attribute ek **khali list (`[]`)** wapas karega. (Albatta, agar baad mein aap ka koi resource `data.aws_subnets.default.ids[0]` likh kar us khali list ka pehla hissa mangega, toh phir index out-of-range ka error aayega).

### Modern Standards Ke Mutabiq Mukammal Runnable Project (Data Sources Inspection)

Agar aap in teeno `data` sources ko **modern Terraform standards** ke mutabiq apne computer par chala kar dekhna chahte hain ke AWS se kya values nikal kar aati hain (bina kisi paid EC2 server ko launch kiye), toh ek nayi directory `terraform_datasources_demo/` banayein aur us mein yeh 3 files rakhein:

#### 1. File Path: `terraform_datasources_demo/providers.tf`

```hcl
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}
```

* `required_version = ">= 1.5.0"`: Modern Terraform CLI version ki shart lagata hai.
* `hashicorp/aws` (`~> 5.0`): Official AWS provider ka version 5 install karta hai.

#### 2. File Path: `terraform_datasources_demo/lookups.tf`

```hcl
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
  owners      = ["099720109477"]
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}
```

* `ubuntu-noble-24.04-amd64-server-*`: Modern Ubuntu 24.04 LTS release ke mutabiq AMI filter update kiya gaya hai.

#### 3. File Path: `terraform_datasources_demo/outputs.tf`

```hcl
output "default_vpc_id" {
  description = "Looked up Default VPC ID"
  value       = data.aws_vpc.default.id
}

output "default_subnet_ids" {
  description = "List of all Subnet IDs in the Default VPC"
  value       = data.aws_subnets.default.ids
}

output "latest_ubuntu_ami_id" {
  description = "Most recent official Ubuntu 24.04 AMI ID"
  value       = data.aws_ami.ubuntu.id
}

output "latest_ubuntu_ami_name" {
  description = "Full image name of the selected Ubuntu AMI"
  value       = data.aws_ami.ubuntu.name
}
```

* Yeh outputs aap ko terminal par saaf dikha dein ge ke teeno `data` sources ne AWS se kya exact maloomat nikali hai.

#### Project Ko Run Karne Ka Tareeqa

Apne terminal mein `terraform_datasources_demo/` folder ke andar ja kar neeche di gayi commands chalayein:

```bash
terraform fmt
terraform init
terraform apply -auto-approve
```

* `terraform init`: AWS provider download karta hai.
* `terraform apply -auto-approve`: Kyunke is code mein koi `resource` block nahi hai sirf `data` sources aur `output` blocks hain, is liye yeh command AWS par **0 resources** banayegi (yani zero bill aayega) aur foran aap ko VPC ID, tamam Subnet IDs ki list, aur taza-tareen Ubuntu AMI ki ID aur poora naam screen par dikha degi.

----

# 2.7 Meta Arguments

`data`, `resource`, aur `module` blocks ke paas apne makhsoos (unique) arguments hote hain. Misal ke taur par, ek AWS instance ke liye yeh `instance_type` ho sakta hai, aur ek AMI lookup ke liye operating system ka naam ho sakta hai. Yeh arguments us khaas infrastructure ke liye hote hain jisay manage kiya ja raha hai, aur yeh khud us infrastructure ki settings ko tabdeel karte hain—yani yeh cloud vendor ke asli configuration fields ke saath judte hain.

Lekin baaz auqat developers yeh tabdeel karna chahte hain ke **khud Terraform us block ko kaise process kare**. Is maqsad ke liye Terraform ke paas **meta-arguments** mojood hain.

Meta-arguments woh khaas arguments hain jo har `data` ya `resource` block ke paas hamesha mojood hote hain. Yeh kisi bhi block type ke liye **universal (har jagah ek jaise)** hote hain, chahe neeche mojood cloud provider koi bhi ho aur kuch bhi kar raha ho. Yeh seedha Terraform HCL language ke andar banaye gaye hain, aur in ka wahid maqsad Terraform ko us waqt izafi hidayat dena hai jab woh execution plan bana raha ho. In hidayat mein yeh shamil ho sakta hai:

* Terraform ko batana ke jab kuch makhsoos values tabdeel hon toh unhein **nazar-andaz (ignore)** kar de.
* Resources ke banne aur delete hone ki **tarteeb (order)** tabdeel karna.
* Kisi ek resource ke tabdeel hone par kisi doosre resource ko zabardasti **replace** karwana.

### Real-World Misal: EC2 Instance Aur Latest AMI

Jab hum Hello World ki misal ki tarah koi EC2 instance launch karte hain, toh taza-tareen (latest) AMI version look up karna aur usay machine ki image ke taur par istemal karna ek aam riwayat hai. Lekin kyunke Ubuntu ya AWS ki taraf se nayi AMIs aksar release hoti rehti hain, is ka nateeja yeh nikal sakta hai ke har nayi AMI release ke baad Terraform aap ke pehle se chalte hue instance ko delete karke naya instance (replace) bana de.

Is masle se bachne ke liye ek aam practice yeh hai ke Terraform ko kaha jaye ke jab AMI tabdeel ho toh usay **ignore** kare—is ka faida yeh hota hai ke mustaqbil mein banne wale naye instances toh hamesha taza-tareen image ke saath launch hon ge, lekin pehle se chal rahe live instances be-wajah dobara recreate nahi hon ge. EC2 instances ke saath ek aur aam tareeqa yeh hai ke Terraform ko bataya jaye ke purane instance ko destroy karne se pehle naya replacement instance bana le—is se downtime bohot kam ho jata hai kyunke traffic aur services aasani se purane se naye instance par muntaqil (roll) ho jati hain. Is poore section mein hum un tamaam meta-arguments ko dekhein ge jo yeh sab mumkin banate hain.

### Planning Cycle Ka Intehai Ahem Usool

Kyunke meta-arguments is baat par asar dalte hain ke Terraform plan kaise tayyar karta hai, is liye inhein planning cycle ke **bohot shuru mein (very early)** process kiya jata hai. Is wajah se in par do sakht pabandiyan lagu hoti hain:

1. **Literal Values Ki Shart:** In mein se kayi fields mein **literal values** (seedhi aur saaf hardcoded values) dena lazmi hota hai, warna Terraform error de dega. Misal ke taur par, agar koi argument `true` ya `false` leta hai, toh wahan literal `true` ya `false` hi likhna hoga—koi aisa pechida expression nahi likha ja sakta jo calculate ho kar `true` ya `false` bane.
2. **Planning Time Par Maloom Hona:** Doosri fields ke liye yeh zaroori hai ke un mein jo bhi value istemal ho, woh **planning time par pehle se maloom (known at planning time)** ho. Is ka matlab hai ke aap meta-arguments mein aisi values nahi de sakte jo kisi aise resource ke attributes par depend karti hon jin ka pata machine banne ke baad (`known after apply`) chalega.


## 2.7.1 Providers

Providers wale section mein hum ne dekha tha ke **provider aliases** ka istemal karte hue ek hi vendor ke saath alag-alag settings par aik se zyada connections kaise banaye jate hain (jahan hum ne `data` blocks mein `provider` argument diya tha).

`provider` meta-argument developers ki us waqt madad karta hai jab woh ek hi provider type ke liye multiple provider configurations istemal kar rahe hon. Bunyadi taur par, agar aap ke paas multiple GCP projects ya multiple AWS accounts hain jo alag-alag provider aliases ke taur par configure kiye gaye hain, toh aap ko Terraform ko batana padta hai ke resources banate waqt kaunsa alias istemal karna hai.

Kyunke Terraform ke paas har provider type ka ek default provider hamesha mojood hota hai, is liye yeh field **optional (ikhtiyari)** hai—yeh haqeeqat mein sirf tabhi kaam aati hai jab aap ko ek hi vendor ke saath multiple connections manage karne hon.

## 2.7.2 Lifecycle

`lifecycle` subblock ek container (dabbe) ke taur par kaam karta hai jis mein kayi aise arguments hote hain jo is baat par asar dalte hain ke Terraform resources ko kaise manage karta hai.

**Architectural Design Decision:** Jaise-jaise Terraform waqt ke saath behtar aur jadid (evolve) hua hai, is block mein mazeed naye arguments shamil kiye gaye hain. In arguments ko ek alag `lifecycle` subblock ke andar rakh kar Terraform ne apni language ko is qabil banaya hai ke mustaqbil ke versions mein naye features shamil kiye ja sakein, bina is khauf ke ke Terraform ke naye arguments kisi cloud vendor (jaise AWS ya GCP) ke apne resource arguments ke naamon se takra jayein (naming conflict na ho).

Har block jo isay istemal karta hai, woh `lifecycle` subblock ko **sirf ek hi baar** define kar sakta hai—ek hi resource ya data source ke liye isay aik se zyada baar nahi likha ja sakta. Ab hum is block ke chaar sab se aam parameters ko tafseel se dekhein ge (aur mazeed advanced options par kitab mein aage baat karein ge).

*(Note: Kitab ke PDF layout mein chapai ki ghalti ki wajah se Listings 2.27 se 2.31 ke code blocks ek-ek heading neeche khisak gaye hain. Neeche hum kitab ke exact code blocks as-it-is dikhane ke saath-saath har parameter ka bilkul sahi aur mukammal code aur us ki line-by-line wazahat bhi de rahe hain).*

#### `create_before_destroy`

Jab Terraform yeh faisla karta hai ke kisi mojooda object ko replace (tabdeel) karne ki zaroorat hai, toh woh default taur par pehle mojooda (purane) object ko **destroy** karta hai aur phir naya object **create** karta hai.

Yeh default behavior darasal bohot acha hai, kyunke purane resource ko destroy karne se pehle naya resource banana aksar khatarnak aur errors ka bais ban sakta hai. Bohot se infrastructure components ke paas aise unique identifiers ya resources hote hain jinhein do objects ek hi waqt mein share nahi kar sakte:

* **IAM Roles Ki Misal:** Aam taur par do alag Identity and Access Management (IAM) roles ka ek hi naam nahi ho sakta. Agar Terraform purana role mitane se pehle usi naam ka naya role banane ki koshish karega toh AWS error de dega.
* **Elastic IP Ki Misal:** Aap ek hi Elastic IP address ko do alag AWS instances ke saath ek hi waqt mein share nahi kar sakte.

In dono aur is tarah ki beshumar doosri misalon mein `create_before_destroy` errors paida karega.

Lekin kuch auqat aise hote hain jab yeh default behavior pasandida nahi hota—khaas taur par **high-availability environments** mein jahan kisi resource ka chand lamhon ke liye bhi band hona (downtime) bada masla khada kar sakta hai. `create_before_destroy` argument developers ko yeh taqat deta hai ke woh is default behavior ko badal dein aur purane resources ko destroy karne se pehle naye resources bana kar tayyar kar lein.

**Listing 2.27 `create_before_destroy` Example** *(Kitab ke print layout mein is ka code Listing 2.28 ke neeche chala gaya tha, jo yahan as-it-is dikhaya ja raha hai)*

```hcl
resource "aws_instance" "hello_world" {
  ami           = data.aws_ami.ubuntu.id
  subnet_id     = data.aws_subnets.default.ids[0]
  instance_type = var.instance_type

  lifecycle {
    create_before_destroy = true #A
  }
}

#A If a replacement is needed it will be created before the old instance is removed.
```

Is code ki har ek line ko detail se samajhein:

1. `resource "aws_instance" "hello_world" {`: Yeh EC2 virtual machine ka resource block shuru karta hai.
2. `ami`, `subnet_id`, `instance_type`: Yeh machine ki bunyadi configuration values hain.
3. `lifecycle {`: Resource ka lifecycle meta-argument subblock shuru hota hai.
4. `create_before_destroy = true`: Yeh Terraform ko hidayat deta hai (`#A`) ke agar kabhi is instance ko replace karne ki zaroorat pade (masalan AMI badalne par), toh pehle nayi EC2 machine banao aur jab woh tayyar ho jaye toh us ke baad purani machine ko delete karo.
5. `}` aur `}`: Lifecycle subblock aur resource block band hote hain.

#### `prevent_destroy`

`prevent_destroy` argument pehli nazar mein bilkul seedha aur aasan lagta hai—jab isay `true` set kiya jata hai, toh banaya gaya resource kisi bhi aise Terraform plan ko khud-ba-khud fail (nakam) kar deta hai jo us resource ko destroy karne ki koshish kare.

Lekin is argument ko **bohot hi kam (exceedingly rarely)** istemal karna chahiye kyunke yeh teen bade masail paida karta hai:

* **Sirf Literal Values:** Baqi lifecycle rules ki tarah yeh bhi sirf literal (yani hardcoded) values hi qabool karta hai. Is ka matlab hai ke aap isay production environments ke liye `true` aur development environments ke liye `false` (variable ke zariye dynamically) nahi kar sakte.
* **Temporary Environments Mein Rukawat:** Yeh destroy plans ko kamyab hone se rok deta hai, jis ki wajah se Terraform ke zariye aarzi (temporary) development ya testing environments bana kar kaam khatam hone par unhein delete karna mushkil ho jata hai.
* **Resource Block Delete Karne Par Asar Khatam:** Kisi resource ko destroy karne ka sab se aam tareeqa code se us ka `resource` block delete karna hota hai—lekin jab aap code se woh block hi hata dete hain, toh us ke saath likhi `prevent_destroy = true` ki setting bhi khatam ho jati hai! Kyunke block hatne se us ke arguments bhi hat jate hain, is liye Terraform isay ab `prevent_destroy` laga hua nahi samajhta aur resource ko destroy kar deta hai.

**Listing 2.28 `prevent_destroy` Example** *(Kitab ke print layout mein is ka code Listing 2.29 ke neeche chala gaya tha, jo yahan as-it-is dikhaya ja raha hai)*

```hcl
resource "aws_instance" "hello_world" {
  ami           = data.aws_ami.ubuntu.id
  subnet_id     = data.aws_subnets.default.ids[0]
  instance_type = var.instance_type

  lifecycle {
    prevent_destroy = true #A
  }
}

#A It is now impossible to destroy this resource.
```

Is code ki har ek line ko detail se samajhein:

1. `resource "aws_instance" "hello_world" { ... }`: EC2 machine ki configuration.
2. `lifecycle {`: Lifecycle subblock shuru hota hai.
3. `prevent_destroy = true`: Ab jab tak yeh block code mein mojood hai, koi bhi `terraform destroy` ya replacement plan is resource ko tabah nahi kar sakega (`#A`) aur Terraform foran error de kar ruk jayega.

Agarchay kuch makhsoos cases mein yeh field mufeed ho sakti hai (misal ke taur par, qanooni ya compliance wajoohaat ki bina par aap kuch ahem logs ya production database ko ghalti se delete hone se bachana chahte hon), lekin aam taur par kisi resource ko ghalti se tabah hone se bachane ke liye **`ignore_changes`** field ka istemal karna zyada behtar hota hai.

#### `ignore_changes`

`ignore_changes` argument Terraform ko batata hai ke agar kisi resource mein sirf woh attributes tabdeel hue hain jo is list mein darj hain, toh us resource ko update ya replace mat karo. Yeh argument argument names ki ek list (`[...]`) leta hai aur Terraform ko hidayat deta hai ke resource banne ke baad in makhsoos fields mein hone wali kisi bhi tabdeeli ko mukammal taur par nazar-andaz kar de.

Amli zindagi (practice) mein shayad yeh **sab se zyada istemal hone wala `lifecycle` block** hai kyunke is ki zaroorat kayi jagahon par pesh aati hai:

* **Be-Wajah Replacement Se Bachao:** Kuch attributes tabdeel hone par update hone ke bajaye poore resource ko replace karne par majboor karte hain (jaise EC2 instance ki AMI badalna), jo hum nahi chahte.
* **Bahari Systems (EKS / ECS) Ke Tags:** Kayi external orchestration systems—jaise **AWS Elastic Kubernetes Service (EKS)** ya **Elastic Container Service (ECS)**—khud-ba-khud cloud resources par tags lagate aur hatate rehte hain. `ignore_changes = [tags]` laga kar hum Terraform ko un bahari tabdeeliyon ko nazar-andaz karne ka kehte hain taake be-wajah errors aur updates se bacha ja sake.

**Listing 2.29 Ignoring Changes for a Specific Attribute** *(Kitab ke print layout mein is ka code Listing 2.30 ke neeche chala gaya tha, jo yahan as-it-is dikhaya ja raha hai)*

```hcl
resource "aws_instance" "hello_world" {
  ami           = data.aws_ami.ubuntu.id
  subnet_id     = data.aws_subnets.default.ids[0]
  instance_type = var.instance_type

  lifecycle {
    ignore_changes = [ami] #A
  }
}

#A If the AMI changes this resource will not be replaced.
```

Is code ki har ek line ko detail se samajhein:

1. `resource "aws_instance" "hello_world" { ... }`: EC2 instance ka block.
2. `lifecycle {`: Lifecycle subblock shuru hota hai.
3. `ignore_changes = [ami]`: Agar Ubuntu ki koi nayi AMI release hoti hai aur `data.aws_ami.ubuntu.id` ki value badal jati hai, tab bhi Terraform is chalte hue instance ko replace nahi karega (`#A`).

**`all` Keyword Ka Istemal:**
Yeh argument ek khaas value **`all`** bhi le sakta hai, jo Terraform ko batata hai ke is resource mein kisi bhi qism ki tabdeeli ko ignore kar de. Is ka matlab hai ke Terraform resource ko sirf ek baar launch karega aur phir kabhi usay update ya tabdeel nahi karega. Terraform phir bhi us resource ki values padhta rahega taake doosre blocks ke liye attributes tayyar kar sake, lekin launch hone ke baad woh resource bunyadi taur par **read-only** ban jata hai.

**Listing 2.30 Ignoring All Changes Example** *(Kitab ke print layout mein is ka code Listing 2.31 ke neeche chala gaya tha, jo yahan as-it-is dikhaya ja raha hai)*

```hcl
resource "aws_instance" "hello_world" {
  ami           = data.aws_ami.ubuntu.id
  subnet_id     = data.aws_subnets.default.ids[0]
  instance_type = var.instance_type

  lifecycle {
    ignore_changes = all #A
  }
}

#A This resource will never be changed. Note that the all keyword is not in brackets.
```

Is code ki har ek line ko detail se samajhein:

1. `ignore_changes = all`: Yeh resource banne ke baad kabhi bhi update ya change nahi kiya jayega (`#A`). Khaas taur par ghaur karein ke `all` ek keyword hai is liye is ke gird square brackets `[]` **nahi** lagaye jate.

`ignore_changes` field aksar kisi resource ko replace hone se bachane ke liye istemal hoti hai. Kyunke sirf kuch hi fields replacement ka taqaza karti hain (misalan aap AWS instance ki AMI ko machine replace kiye baghair tabdeel nahi kar sakte), un makhsoos fields ko `ignore_changes` mein daal dene se resource replace hone se bach jata hai jabke baqi fields (jaise security groups ya volume size) phir bhi update ho sakti hain. Isay `prevent_destroy` par tarjeeh di jati hai kyunke yeh zaroorat padne par `terraform destroy` plan ko ban-ne se nahi rokta.

#### `replace_triggered_by`

`replace_triggered_by` argument aap ko yeh ikhtiyar deta hai ke jab koi doosra resource tabdeel ho, toh aap apne resource ko zabardasti replace karwa sakein. Yeh argument resource attributes ya poore resource references ki ek list (`[...]`) ki tawaqqu karta hai:

* **Attribute Reference:** Agar aap ne list mein kisi makhsoos **attribute** ka naam diya hai, toh aap ka resource sirf tabhi replace hoga jab woh khaas attribute tabdeel hoga.
* **Resource Reference:** Agar aap ne poore **resource** ka hawala diya hai, toh us triggering resource mein kisi bhi qism ki tabdeeli aane par aap ka yeh resource replace ho jayega.

**Real-World Misal (`instance_type` Badalne Par):**
Hamari Hello World misal mein hum ne `instance_type` ko ek variable ke taur par rakha tha. Jab kisi `aws_instance` ki `instance_type` (masalan `t3.micro` se `t3.small`) tabdeel ki jati hai, toh AWS default taur par usay **update in-place** karta hai—yani mojooda machine ko band (shut down) karta hai, us ka hardware size badalta hai, aur phir usi purani machine ko dobara on kar deta hai. Lekin agar hum chahein ke `instance_type` tabdeel hone par purani machine ko update karne ke bajaye bilkul nayi machine banayi jaye (replace), toh hum `replace_triggered_by` field ka istemal kar sakte hain.

**Listing 2.31 Triggering a Replacement** *(Kitab ki chapai mein is listing ka code block PDF shift ki wajah se reh gaya tha—neeche mukammal aur durust HCL code diya ja raha hai)*

```hcl
resource "null_resource" "instance_type_tracker" { #A
  triggers = {
    instance_type = var.instance_type
  }
}

resource "aws_instance" "hello_world" {
  ami           = data.aws_ami.ubuntu.id
  subnet_id     = data.aws_subnets.default.ids[0]
  instance_type = var.instance_type

  lifecycle {
    replace_triggered_by = [ #B
      null_resource.instance_type_tracker
    ]
  }
}

#A Tracks changes to the instance_type variable as a resource.
#B Forces aws_instance to be replaced instead of updated in-place when the tracker changes.
```

*(Note: `replace_triggered_by` mein sirf managed resources ya un ke attributes diye ja sakte hain, seedha `var.` nahi diya ja sakta—is liye variable ki tabdeeli par replacement trigger karne ke liye `null_resource` ya `terraform_data` tracker istemal hota hai).*

Is code ki har ek line ko detail se samajhein:

1. `resource "null_resource" "instance_type_tracker" { triggers = { instance_type = var.instance_type } }`: Yeh ek tracker resource (`#A`) hai jo `var.instance_type` ki value par nazar rakhta hai.
2. `replace_triggered_by = [ null_resource.instance_type_tracker ]`: Jaise hi `var.instance_type` badlegi, tracker resource update hoga aur us ki wajah se `aws_instance.hello_world` in-place update hone ke bajaye mukammal taur par **replace** (`#B`) ho jayega.

`replace_triggered_by` Terraform language mein shamil hone wale naye features mein se ek hai. Pehle kayi providers aise resources pesh karte thay jin mein isi maqsad ke liye provider-specific arguments hote thay: masalan **`random` provider** mein **`keepers`** argument hota hai, aur **`null` provider** mein **`triggers`** argument hota hai (in dono providers par hum Chapter 8 mein baat karein ge). Yeh is baat ki ek behtareen misal hai ke jo functionality pehle sirf makhsoos providers mein mojood thi, woh baad mein khud Terraform language ka hissa ban gayi taake har resource usay istemal kar sake.

## 2.7.3 Explicit Dependencies

Ab tak hum ne dekha hai ke Terraform mukhtalif blocks ke darmiyan dependencies ka naqsha khud-ba-khud bana leta hai jab un ke attributes aur arguments aapas mein jude hon. Inhein **implicit dependency links** kehte hain—kyunke Terraform khud un attributes aur arguments ki buniyad par un ka andaza (infer) lagata hai.

Lekin `depends_on` meta-argument ki madad se aap wazeh taur par (**explicitly**) bhi dependencies define kar sakte hain.

**Listing 2.32 An Explicit Dependency Between Two Resources**

```hcl
resource "aws_internet_gateway" "main" { #A
  vpc_id = aws_vpc.main.id
}

resource "aws_nat_gateway" "example" {
  subnet_id = aws_subnet.example.id

 #B

  depends_on = [ #C
    aws_internet_gateway.main #D
  ]
}

#A This resource doesn't export anything needed by the Nat Gateway.
#B There are no arguments that take in attributes from `resource.aws_internet_gateway.main`. However, the NAT Gateway will not work until the Internet Gateway is up.
#C depends_on takes the block reference itself an argument, not an attribute.
#D Only resource blocks can be depended on so the `resource` part of the block reference is dropped.
```

Is code ki har ek line ko tafseel se samajhein:

1. `resource "aws_internet_gateway" "main" { vpc_id = aws_vpc.main.id }`: Yeh resource VPC ke liye ek Internet Gateway banata hai. Yeh aisa koi attribute export nahi karta jisay NAT Gateway apne arguments mein le sake (`#A`).
2. `resource "aws_nat_gateway" "example" {`: Yeh private subnets ko internet dene ke liye NAT Gateway banata hai.
3. `subnet_id = aws_subnet.example.id`: NAT Gateway sirf subnet ki ID leta hai; is ke paas Internet Gateway ki ID lene ke liye koi parameter mojood hi nahi hai (`#B`).
4. `depends_on = [`: Yeh explicit dependency list (`#C`) shuru karta hai. Note karein ke `depends_on` kisi attribute ke bajaye seedha poore block ka reference leta hai.
5. `aws_internet_gateway.main`: Yahan `resource.` ka lafz shuru se hata diya gaya hai (`#D`), kyunke sirf resource ya data blocks par hi depend kiya ja sakta hai.
6. `]` aur `}`: Dependency list aur resource block band hote hain.

### Real-World Misal: AWS Internet Gateway Aur NAT Gateway

Jab do resources ke darmiyan rishta (dependency) toh mojood ho, lekin unhein ek doosre se koi data (attribute) lene ki zaroorat na ho, toh wahid rasta **`depends_on`** argument hota hai. Is ki ek shandar misal **AWS Internet Gateway** aur **AWS Network Address Translation (NAT) Gateway** hain:

* Yeh dono resources mil kar private subnets mein mojood servers ko bahari internet tak rasai dete hain.
* Lekin kyunke ek VPC ke liye hamesha sirf **ek hi Internet Gateway** ho sakta hai, is liye NAT Gateway ke paas Internet Gateway batane ke liye koi argument nahi hota—kyunke chun-ne ke liye sirf ek hi Internet Gateway mojood hai, is liye AWS khud usi ko istemal karne ki koshish karta hai.
* Asli masla yeh hai ke NAT Gateway tab tak launch nahi ho sakta jab tak Internet Gateway cloud par mukammal taur par ban kar tayyar na ho jaye. Agar Terraform ne dono ko ek hi waqt par ya pehle NAT Gateway banane ki koshish ki, toh AWS error de dega.
* `depends_on` argument developers ko in dono resources ke darmiyan wazeh dependency tay karne ki ijazat de kar is masle ko hamesha ke liye hal kar deta hai.

**Module Par `depends_on` Ka Asar:**
Jab `depends_on` argument ko kisi **`module` block** mein istemal kiya jata hai, toh woh dependency us module ke andar mojood **tamaam resources** par khud-ba-khud lagu ho jati hai (yani module ka koi bhi resource tab tak nahi banega jab tak `depends_on` mein likhi cheez mukammal na ho jaye).

### Modern Standards Ke Mutabiq Mukammal Runnable Project (Lifecycle Aur Explicit Dependencies)

Agar aap Section 2.7 ke tamaam meta-arguments (`lifecycle` rules + `terraform_data` tracker + `depends_on` ke saath VPC, Internet Gateway, aur NAT Gateway) ko **modern Terraform standards** (Terraform 1.5+ mein `null_resource` ki jagah built-in `terraform_data` istemal hota hai) ke mutabiq apne computer par test aur validate karna chahein, toh ek nayi directory `terraform_meta_arguments_demo/` banayein aur us mein yeh 3 files rakhein:

#### 1. File Path: `terraform_meta_arguments_demo/providers.tf`

```hcl
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}
```

#### 2. File Path: `terraform_meta_arguments_demo/network.tf`

```hcl
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "main-vpc"
  }
}

resource "aws_subnet" "example" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true

  tags = {
    Name = "public-subnet"
  }
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "main-igw"
  }
}

resource "aws_eip" "nat" {
  domain = "vpc"

  depends_on = [aws_internet_gateway.main]
}

resource "aws_nat_gateway" "example" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.example.id

  tags = {
    Name = "example-nat-gw"
  }

  depends_on = [
    aws_internet_gateway.main
  ]
}
```

* Modern AWS provider mein `aws_nat_gateway` ke liye `allocation_id` (Elastic IP) aur `subnet_id` dena lazmi hota hai, aur `depends_on = [aws_internet_gateway.main]` is baat ki zamanat deta hai ke pehle Internet Gateway mukammal banega aur phir NAT Gateway launch hoga.

#### 3. File Path: `terraform_meta_arguments_demo/compute.tf`

```hcl
variable "instance_type" {
  description = "EC2 instance size"
  type        = string
  default     = "t3.micro"
}

data "aws_ami" "ubuntu" {
  owners      = ["099720109477"]
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "terraform_data" "instance_type_tracker" {
  input = var.instance_type
}

resource "aws_instance" "hello_world" {
  ami           = data.aws_ami.ubuntu.id
  subnet_id     = aws_subnet.example.id
  instance_type = var.instance_type

  lifecycle {
    create_before_destroy = true
    ignore_changes        = [ami]

    replace_triggered_by = [
      terraform_data.instance_type_tracker
    ]
  }
}
```

* `terraform_data`: Yeh modern Terraform (1.4+) ka built-in resource hai jo alag se `null` provider install kiye baghair `null_resource` wala kaam karta hai.
* `lifecycle`: Is ek hi block mein `create_before_destroy`, `ignore_changes = [ami]`, aur `replace_triggered_by` ko ek saath modern style mein tarteeb diya gaya hai.

#### Project Ko Validate Aur Test Karne Ka Tareeqa

Apne terminal mein `terraform_meta_arguments_demo/` folder ke andar ja kar yeh commands chalayein:

```bash
terraform fmt
terraform init
terraform validate
terraform plan
```

* `terraform fmt`: Saari files ko standard formatting mein align karta hai.
* `terraform init`: AWS provider download karta hai (note karein ke `terraform_data` ke liye kisi extra provider ki zaroorat nahi padti).
* `terraform validate`: Tasdeeq karta hai ke `lifecycle` aur `depends_on` ka syntax bilkul durust hai.
* `terraform plan`: Aap ko dependency graph ki tarteeb (pehle VPC, phir Subnet aur Internet Gateway, aur sab ke baad NAT Gateway) saaf dikhayega. *(Note: NAT Gateway aur Elastic IP par AWS mein ghante ke hisab se charges lagte hain, is liye sirf `plan` tak check karein ya agar `apply` karein toh foran `terraform destroy` chala dein).*

---

# 2.8 Modules

**Modules** woh bunyadi zariya hain jin ki madad se Terraform developers ko apna code doosron ke saath share karne aur baar-baar dobara istemal (**reuse**) karne ki ijazat deta hai. Modules ek nihayat hi gehra aur pechida (complex) mauzoo hain jis par hum Chapter 3 mein poori tafseel se baat karein ge. Abhi ke liye hum sirf mukhtasaran yeh dekhein ge ke **`module` block** ko likha aur istemal kaise kiya jata hai.

Jis tarah resources ke liye `resource` block hota hai, bilkul usi tarah modules ka bhi apna ek alag block type (`module`) hota hai jo us module ke andar mojood tamaam resources ko ek saath banane ke liye istemal hota hai. Dikhne mein `module` block bilkul `resource` block jaisa hi lagta hai aur yeh kuch wahi meta-arguments (jaise `depends_on`, `count`, aur `for_each`) bhi qabool karta hai jo resources mein hote hain. Lekin in dono mein ek bunyadi farq hai: `resource` blocks kisi cloud provider plugin (jaise AWS ya GCP) se aate hain, jabke **modules khud developers ne Terraform HCL code likh kar banaye hote hain**.

`module` blocks ke paas teen aise naye **meta-arguments** hote hain jo kisi doosre block type mein istemal nahi hote:

* **`source` (Lazmi / Required Argument):** Yeh Terraform ko batata hai ke yeh module kahan se utha kar lana hai, aur isay likhna lazmi hota hai. `source` ki value teen mukhtalif jagahon ka pata ho sakti hai:
1. **Hosted Registry URL:** Kisi public ya private Terraform Registry (jaise Terraform Public Registry) mein rakhe gaye module ka address (masalan `"tedivm/dev-vpn/aws"`).
2. **Local Filesystem Path:** Aap ke apne computer ke folder mein rakhe gaye module ka rasta (masalan `"./modules/network"`).
3. **Git Repository Reference:** Kisi local ya remote Git repository (jaise GitHub ya GitLab) ka link (masalan `"git::[https://github.com/example/vpc-module.git?ref=v1.0.0](https://github.com/example/vpc-module.git?ref=v1.0.0)"`).


* **`version`:** Yeh Terraform ko batata hai ke is module ke kaunse versions istemal karne ki ijazat hai. Yeh argument sirf tab istemal hota hai jab `source` kisi **registry** ki taraf ishara kar raha ho (local folders ya raw Git links par `version` kaam nahi karta). Is ki madad se developer apne module ko ek makhsoos version range mein lock kar sakta hai. Is ka faida yeh hai ke developer khud control kar sakta hai ke us ka module kab update ho, taake kisi naye update mein aane wali tabdeeliyan achanak us ke chalte hue system ko tod (break) na dein.
* **`providers`:** Yeh developer ko ijazat deta hai ke woh bahar wale (root/calling) module mein banaye gaye **provider aliases** ko andar wale (called/child) module ke hawale kar sake (masalan `providers = { aws = aws.west }`), taake child module kisi doosre region ya account mein resources bana sake.

### Real-World Misal: Apne VPC Mein VPN Service Shamil Karna

Farz karein hum apne AWS VPC mein ek **Virtual Private Network (VPN)** service shamil karna chahte hain taake hum apne laptop se mehfooz tareeqay se apne AWS account ke andar private resources se connect ho sakein.

Ab hamare paas do raste hain: ya toh hum khud baith kar VPN server, security groups, routing tables, aur certificates ka saara code zero se likhein, ya phir hum kisi doosre developer ka pehle se banaya hua aur aazmaya hua module istemal kar lein! Terraform Public Registry par aise hazaron modules mojood hain—hum wahan se ek ready-made VPN module utha sakte hain jo hamare liye poora virtual private network khud bana dega. *(Dilchasp baat yeh hai ke neeche di gayi misal mein `tedivm/dev-vpn/aws` khud is kitab ke writer Robert Hafner ka banaya hua official module hai).*

**Listing 2.33 Module Example**

```hcl
module "vpn" {
  source  = "tedivm/dev-vpn/aws" #A
  version = "~> 1.0" #B

  identifier = "my-vpn" #C
  subnet_ids = data.aws_subnets.default.ids #D
}

#A This tells Terraform to download the tedivm/dev-vpn/aws module from the public registry.
#B Modules can have version specifications, just like Providers.
#C Modules have their own arguments, in this case a user provided identifier.
#D This module also needs a list of subnets to attach to.
```

Is code ki har ek line ko tafseel se samajhein:

1. `module "vpn" {`: Yeh `module` block shuru karta hai jis ka local naam `"vpn"` rakha gaya hai.
2. `source = "tedivm/dev-vpn/aws"`: Yeh Terraform ko batata hai (`#A`) ke public Terraform Registry se `tedivm` user ka banaya hua `dev-vpn` module (jo `aws` ke liye hai) download kare.
3. `version = "~> 1.0"`: Bilkul providers ki tarah, modules par bhi version ki shart (`#B`) lagayi ja sakti hai—yahan `1.0` ya us se upar ka koi bhi minor version (`1.x`) chalega, lekin `2.0` nahi.
4. `identifier = "my-vpn"`: Jis tarah resources ke apne arguments hote hain, usi tarah modules ke bhi apne custom arguments (`#C`) hote hain jo module banane wale ne tay kiye hote hain; yahan user apni VPN ka naam `"my-vpn"` de raha hai.
5. `subnet_ids = data.aws_subnets.default.ids`: Is VPN module ko chalne ke liye subnets ki ek list chahiye taake woh un se jud sake (`#D`), jo hum apne `data` source se pass kar rahe hain.
6. `}`: Module block band hota hai.

**Module Ka Andarooni Nizam (Inputs aur Outputs):**
Ek module bahar ki duniya se do darwazon ke zariye baat karta hai: woh apne **arguments (inputs)** apne andar likhe **`variable` blocks** ke zariye wasool karta hai, aur apne **attributes (outputs)** ko apne andar likhe **`output` blocks** ke zariye bahar bhejta hai. Modules ke is pooray nizam par hum Chapter 3 mein bohot zyada gehrai se baat karein ge.

---

# 2.9 Import, Moved, and Removed

Infrastructure ko code ke zariye manage karte waqt aksar humein apne code ki tarteeb badalni padti hai ya pehle se bani hui cheezon ko Terraform mein lana padta hai—is amal ko **Refactoring** kehte hain.

* Terraform ke **v1.5.0** release mein refactoring ko aasan banane ke liye do naye blocks shamil kiye gaye: **`import`** aur **`moved`** blocks.
* Us ke baad Terraform ke **v1.7.0** release mein ek teesra block **`removed`** bhi shamil kiya gaya.

In teeno blocks ke alag-alag kaam samajhein:

* **`import` Block:** Yeh logon ki madad karta hai ke woh kisi aise resource ko—jo pehle se cloud mein bana hua hai (masalan kisi ne AWS web console par ClickOps ke zariye haath se banaya tha)—Terraform ke control mein le aayein, ya phir ek Terraform project se doosre Terraform project mein muntaqil (move) karein, **bina us resource ko delete aur dobara recreate kiye**.
* **`moved` Block:** Yeh developers ko ijazat deta hai ke woh ek hi Terraform project ke andar resources ki jagah badal sakein (masalan kisi resource ka naam tabdeel karein ya usay utha kar kisi module ke andar rakh dein), bina usay destroy aur recreate kiye.
* **`removed` Block:** Yeh kisi resource ko asli cloud par tabah (destroy) kiye baghair sirf Terraform ki state file (record) se nikalne ke liye istemal hota hai.

Hum in teeno blocks par Chapter 9 mein mazeed tafseel se baat karein ge.

### `import` Block Kyun Banaya Gaya Aur Yeh Kaise Kaam Karta Hai?

Asal mein `import` block ko purane **`terraform import` terminal command** ki kamzoriyon aur mehdoodiyat (limitations) ko door karne ke liye shamil kiya gaya tha. Purane command mein masla yeh tha ke woh seedha state file ko badal deta tha aur aap ko pehle se preview (`plan`) dikhane ka koi rasta nahi tha.

`import` statements ko seedha HCL code mein likhne ke do bade fayde hain:

1. **Plan Phase Mein Review:** Ab `terraform plan` chalate waqt aap ki team saaf dekh sakti hai ke kaunsa cloud resource Terraform ke andar import hone ja raha hai, aur GitHub Pull Request mein is ka code review ho sakta hai.
2. **Multiple Environments Mein Automation:** Agar aap kisi bade project ko Terraform par muntaqil (migrate) kar rahe hain aur aap ke paas **staging** aur **production** environments hain, toh `import` block aap ko ijazat deta hai ke aap import hone wale resources ko code ki shakal dein. Khaas baat yeh hai ke **Terraform v1.5** mein `id` ko hardcode (seedha text likhna) karna lazmi tha, lekin **Terraform v1.6** se shuru ho kar ab aap `id` mein **variables** ya **data sources** bhi istemal kar sakte hain taake har environment mein alag-alag resource IDs khud-ba-khud pehchani ja sakein.

**Import Mukammal Hone Ke Baad `import` Block Ka Kya Karein?**
Jab aap ke matlooba tamaam resources kamyabi se Terraform mein import ho jayein, toh aap code se `import` blocks ko delete (remove) kar sakte hain. Aap ko unhein foran hatane ki jaldi nahi hoti kyunke ek baar resource import ho kar state file mein mehfooz ho jaye toh Terraform agli baar un `import` blocks ko khud-ba-khud ignore kar deta hai. Lekin **unhein code mein hamesha ke liye chhor dena nuqsandeh ho sakta hai**, kyunke agar aap us code ko kisi bilkul naye environment mein chalayein ge jahan woh purani resource IDs mojood hi nahi hain, toh aap ka code wahan dobara istemal (reuse) nahi ho sakega aur error dega.

**Listing 2.34 `import` Block**

```hcl
import {
  to = aws_instance.main #A
  id = "i-1234567890abcdef0" #B
}

resource "aws_instance" "main" {
  # Required Arguments
}

#A The to argument should point to a resource block.
#B In v1.5 the ID had to be hardcoded, but v1.6 allows variables and attributes.
```

Is code ki har ek line ko tafseel se samajhein:

1. `import {`: Yeh `import` block shuru karta hai (is ka koi label nahi hota).
2. `to = aws_instance.main`: Yeh argument Terraform ko batata hai (`#A`) ke import hone ke baad is cloud resource ko code ke kis `resource` block se jodna hai.
3. `id = "i-1234567890abcdef0"`: Yeh AWS cloud par pehle se chal rahi us asli machine ki unique ID hai jisay hum Terraform mein la rahe hain (`#B` — v1.5 mein yeh hardcoded hoti thi, v1.6+ mein yahan variable ya data source bhi aa sakta hai).
4. `}`: `import` block band hota hai.
5. `resource "aws_instance" "main" { # Required Arguments }`: Yeh woh `resource` block hai jis mein aap ko us machine ki mojooda settings (jaise `ami` aur `instance_type`) likhni hoti hain taake woh asli machine se match karein.

### `moved` Block Aur Is Ki Sab Se Badi Khoobi

**`moved` block** is liye mojood hai taake Terraform ko bataya ja sake ke koi resource ab aap ke code mein apni purani jagah par nahi raha balkay nayi jagah chala gaya hai. Aisa do wajoohaat se ho sakta hai:

* Jab aap kisi resource ke code ko utha kar kisi **module** ke andar dalte hain, ya
* Jab developers code ko saaf karne ke liye kisi resource ya module block ka **naam tabdeel (rename)** karne ka faisla karte hain.

`moved` block Terraform ko batata hai ke woh pehle se cloud par chal rahe asli resource ko naye code address ke saath jod de, **bina usay destroy aur dobara create kiye**.

**`import` vs `moved` Block Ka Sab Se Bada Architectural Farq:**
`import` block ke bar-aks, **`moved` block ko run hone ke baad bhi code mein hamesha ke liye chhor dene ka koi nuqsan (downside) nahi hai!** Is ki wajah yeh hai ke agar Terraform kisi bilkul naye project ya naye environment mein chale aur usay apni state file mein purana resource (`from`) na mile, toh woh koi error nahi deta balkay chup-chaap naya resource (`to`) bana deta hai. Is wajah se `moved` block ko naye projects mein baghair kisi takrao (conflict) ke istemal kiya ja sakta hai. Nateeja yeh hai ke yeh block **published aur reusable modules ke andar rakhne ke liye nihayat mehfooz** hai—taake agar module banane wala kisi resource ka naam badal de, toh us module ko istemal karne wale hazaron users ke servers tabah na hon balkay khud-ba-khud naye naam par muntaqil ho jayein.

**Listing 2.35 `moved` Block**

```hcl
moved {
  from = module.bad_unclear_name #A
  to   = module.better_name #B
}

module "better_name" {

}

#A The from argument should be the old resource or module location.
#B The to argument should point to the new resource location.
```

Is code ki har ek line ko tafseel se samajhein:

1. `moved {`: Yeh `moved` block shuru karta hai (is ka bhi koi label nahi hota).
2. `from = module.bad_unclear_name`: Yeh argument purane resource ya module ka pata (`#A`) batata hai jo pehle state file mein darj tha.
3. `to = module.better_name`: Yeh argument naye resource ya module ka pata (`#B`) batata hai jahan ab code mojood hai.
4. `}`: `moved` block band hota hai.
5. `module "better_name" { }`: Yeh naye naam wala module block hai jahan purana infrastructure ab muntaqil ho chuka hai.

Is maqam par hum ne ek Terraform program ki tamaam bunyadi cheezon ko mukammal kar liya hai—apni pehli Hello World misal se shuru karke language ke har core component tak. Is ilm ke saath ab aap Terraform ka istemal karte hue apna infrastructure define karna shuru kar sakte hain. Agle chapter (Chapter 3) mein hum **variables** par baat karein ge aur dekhein ge ke woh modules ko istemal karte waqt behtareen customization ki sahulat kaise dete hain.

---

## Summary

Is chapter mein hum ne jo kuch seekha us ka nichor yeh hai:

* **Blocks Bunyadi Ikai Hain:** Terraform language (HCL) ka poora dhancha zyada tar **blocks** ke gird ghoomta hai.
* **Workspace aur Provider Settings:** `terraform` settings block ka istemal providers aur workspace ki bunyadi settings (jaise backend aur version) configure karne ke liye hota hai.
* **Read-Only Maloomat:** `data` sources sirf read-only blocks hote hain jo cloud se pehle se mojood maloomat look up (dhoondhne) ke liye istemal hote hain.
* **Asli Infrastructure:** `resource` blocks hi woh bunyadi wajah hain jin ke liye Terraform ka wajood hai—yahi cloud par infrastructure banate aur manage karte hain.
* **Reusable Modules:** `data` sources aur `resource` blocks ko ikatha karke reusable **modules** ki shakal di ja sakti hai, jo bade aur pechida systems ki buniyadi eentein (building blocks) hain.
* **Lifecycle Control:** `lifecycle` meta-arguments (jaise `create_before_destroy`, `prevent_destroy`, `ignore_changes`, aur `replace_triggered_by`) is baat ko tabdeel kar sakte hain ke Terraform kisi resource ko kaise manage aur update karega.

---

### Modern Standards Ke Mutabiq Mukammal Runnable Examples (Modules aur Refactoring)

Agar aap Sections 2.8 aur 2.9 ke concepts (`module`, `import`, `moved`, aur `removed`) ko **modern Terraform standards** (Terraform v1.7+) ke mutabiq apne computer par chala kar dekhna chahte hain, toh ek nayi directory `terraform_ch2_refactoring/` banayein aur neeche diye gaye tareeqay se files rakhein:

#### 1. File Path: `terraform_ch2_refactoring/providers.tf`

```hcl
terraform {
  required_version = ">= 1.7.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

```

* `required_version = ">= 1.7.0"`: Yeh yaqeeni banata hai ke `import`, `moved`, aur `removed` teeno modern blocks support hon.

#### 2. File Path: `terraform_ch2_refactoring/main.tf`

```hcl
data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

# Example 1: Public Registry Module Usage
module "vpn" {
  source  = "tedivm/dev-vpn/aws"
  version = "~> 1.0"

  identifier = "my-vpn"
  subnet_ids = data.aws_subnets.default.ids
}

# Example 2: Safe Refactoring with moved block
moved {
  from = aws_security_group.old_web_sg
  to   = aws_security_group.web_firewall
}

resource "aws_security_group" "web_firewall" {
  name        = "web-firewall-sg"
  description = "Renamed cleanly without recreating the security group"
  vpc_id      = data.aws_vpc.default.id
}

```

* Yahan `module "vpn"` registry se module download karta hai, aur `moved` block dikhata hai ke kaise ek security group ka naam `old_web_sg` se badal kar `web_firewall` rakha gaya bina usay cloud par delete kiye.

#### 3. File Path: `terraform_ch2_refactoring/imports.tf` (Aarzi File — Import Ke Baad Delete Kar Dein)

```hcl
import {
  to = aws_instance.imported_server
  id = "i-1234567890abcdef0"
}

```

* **Modern Pro-Tip (Automatic Code Generation):** Agar aap ke paas AWS console par pehle se koi EC2 machine (`i-1234567890abcdef0`) bani hui hai aur aap us ka HCL code haath se nahi likhna chahte, toh sirf upar wala `import` block likhein aur terminal mein neeche di gayi command chalayein—Terraform khud-ba-khud us machine ki saari settings padh kar aap ke liye `generated.tf` file likh dega!

#### Commands Chalane Aur Validate Karne Ka Tareeqa

Apne terminal mein `terraform_ch2_refactoring/` folder ke andar ja kar yeh commands chalayein:

```bash
terraform init
terraform plan -generate-config-out=generated.tf
terraform validate

```

* `terraform init`: Public registry se `tedivm/dev-vpn/aws` module aur `hashicorp/aws` provider download karta hai.
* `terraform plan -generate-config-out=generated.tf`: `import` block ko padh kar mojooda AWS resource ka mukammal HCL code khud-ba-khud `generated.tf` mein bana deta hai.
* `terraform validate`: Poore workspace ke syntax, module inputs, aur `moved` block ki durustagi ki tasdeeq karta hai.

