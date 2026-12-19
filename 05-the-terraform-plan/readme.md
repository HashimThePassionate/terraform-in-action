# 5. The Terraform Plan

Is baab (chapter) mein yeh tamam aham mozooaat shamil hain:

* **DAG** (directed acyclic graph) data structure kya hota hai aur yeh kaise kaam karta hai.
* **Terraform** in graphs ko apne andar kaise istemal karta hai.
* **Terraform** ke banaye gaye graphs ko apni aankhon se naqshay ki shakal mein kaise dekha jata hai.
* **Terraform plans** kaise banaye jate hain.
* Command-line interface (**CLI**) ke flags aur **variables** ke zariye plans mein tabdeeli kaise ki jati hai.
* **Terraform apply** chalane ke tareeqay ko apni marzi ke mutabiq kaise badla jata hai.
* **Terraform** mein aam tor par aane wali kharabiyon ko pakadna aur theek karna (**debugging**).

Pichle chand abwaab mein saari tawajjah **Terraform** ki zuban par thi. Us mein hum ne zuban ke alag alag hissay dekhe thay, jaise **resources** aur **data sources**, woh **providers** jin ke zariye yeh cheezein milti hain, aur **functions** wa **expressions** ki madad se tarah tarah ki **configurations** likhna. Lekin **Terraform** sirf aik zuban nahi hai! Socho agar aap kisi mistri ko sirf naqsha do toh woh kuch nahi karega, lekin **Terraform** aik **engine** (chalne wali machine) bhi hai. Yeh aapka likha hua code uthata hai, usay aapke pehle se chal rahe **infrastructure** ki asli halat (**state**) se milata hai, aur phir aik mutaharrik (**dynamic**) mansooba (**plan**) tayyar karta hai. Is mansoobay ka maqsad yeh hota hai ke asli **infrastructure** ko badal kar bilkul aapke code jaisa bana diya jaye.

Musannif ne is khayal ka taaruf pehle baab mein karwaya tha jab **Terraform** ke kaam karne ke chakkar (development cycle) par baat hui thi. **Figure 5.1** is poore silsilay ko aasan naqshay mein dikhati hai:

<div align="center">
  <img src="./images/5.1.png" width="600"/>
</div>

* **Change Desired (Matlooba Tabdeeli):** Sab se pehla qadam yeh hai ke aap apne code mein tay karte hain ke aap apne **infrastructure** mein kya naya banana ya badalna chahte hain.
* **Init (Shuruat):** Yahan se teer **Init** ki taraf jata hai, yani `terraform init` chala kar zaroori **providers** aur tayyari mukammal ki jati hai.
* **Plan (Mansooba):** **Init** ke baad teer **Plan** par jata hai, jahan **Terraform** hisaab lagata hai ke kya banega, kya badlega, ya kya mitega.
* **Review (Jaiza):** **Plan** ke baad teer neeche **Review** box mein aata hai. Yahan aap mansoobay ko ghor se dekhte hain. Is box se do teer nikalte hain:
* Agar kuch ghalat lage ya mazeed tabdeeli chahiye ho, toh neeche baayein taraf wala teer wapas **Change Desired** par le jata hai taake aap code dobara theek kar sakein.
* Agar sab kuch sahih lage, toh daayein taraf se neeche jaane wala teer **Apply** ki taraf le jata hai.


* **Apply (Lagoo Karna):** Is marhalay mein **Terraform** asli duniya mein **infrastructure** par woh tabdeeliyan kar deta hai. Kaam khatam hone par **Apply** se neeche wala lamba teer wapas **Change Desired** par aa jata hai, yani jab agli baar koi nayi tabdeeli chahiye ho toh yahi chakkar phir se shuru hota hai.



Is baab mein sab se zyada zor is chakkar ke **plan** aur **apply** wale hisson par hai. Asal sawal yeh hai ke **Terraform** aapke likhe hue code ko asli duniya ke servers, networks, aur chabiyon ki tabdeeliyon mein kaise badalta hai.

**Terraform** ki sab se taqatwar khoobi aur aik chhupa hua faisla (**trade-off**) yeh hai ke aapko apne code ke aik version se doosre version tak jane ke liye alag se raaste ya **migrations** nahi likhne padte. Misal ke tor par, aapko yeh nahi batana padta ke "pehle purana server mitao, phir naya banao, phir yeh jodo". Aap sirf aakhri haalat bata dete hain aur baqi kaam **Terraform** khud karta hai. Is se engineers ki zindagi bohat aasan ho jati hai, lekin iska doosra pehlu yeh hai ke **Terraform** andar hi andar jo peecheedah (mushkil) kaam kar raha hota hai, woh hamari aankhon se chhup jata hai. Zyadatar waqt yeh peecheedgi chhupna bohat achhi baat hai, magar phir bhi yeh jaanna zaroori hai ke parde ke peeche kya chal raha hai — khaaskar us waqt jab koi cheez kharab ho jaye ya ghalti aa jaye.

Yeh baab kitab ke baqi abwaab ke muqablay mein thoda zyada nazariyati (theory wala) hai. Is mein hum **graph theory** par thodi baat kareinge, yeh samjheinge ke **Terraform** apne andar aapke code ko graph ki shakal mein kaise rakhta hai, aur un mukhtalif marahil ko dekheinge jin se guzar kar **Terraform** **infrastructure** chalata aur sambhalta hai. Jab aap ko andar ki machine samajh aa jati hai, toh masail pakadna (**debugging**) aur tez wa saaf code likhna bohat aasan ho jata hai.

---

## 5.1 Directed Acyclic Graphs

Yeh agla hissa poori kitab ka sab se zyada nazariyati (theory wala) hissa hai, kyunke yahan hum **directed acyclic graphs (DAGs)** par baat kar rahe hain. **DAGs** computer science mein data rakhne aur jodhne ka aik khaas tareeqa (**data structure**) hain jo waqtan fawaqtan samne aata rehta hai. Is ke peeche aik bohat saada magar behad taqatwar soch hai: hamara **infrastructure**, aur khaaskar uske alag alag hisson ke darmiyan jo rishte hote hain, unhein **DAGs** ki shakal mein dikhaya ja sakta hai. Isi aik soch ne **Infrastructure as Code (IaC)** tools ka wajood mumkin banaya.

Sirf **Terraform** hi akela **DAGs** istemal nahi karta. Zyadatar **declarative** zubanein (chahe woh **infrastructure** ki duniya mein hon ya us se bahar) **DAGs** ka sahara leti hain taake woh faisla kar sakein ke kaunsa kaam karna hai aur kis tarteeb mein karna hai. Iska faida uthane ke liye aapko **graph theory** ka bada mahir banne ki zaroorat nahi hai; bas agar aap graphs ki bunyadi saakht (structure) aur kaam karne ka tareeqa samajh lein, toh **Terraform plans** — khaaskar tab jab koi ghalti aa jaye — samajhna behad aasan ho jata hai.

### 5.1.1 DAGs

Computer science ki zuban mein aik **graph** kuch aur nahi balkay cheezon (jinhein **nodes** kaha jata hai) aur unke darmiyan joron/rishton (jinhein **edges** kaha jata hai) ka aik majmua hota hai. Bacchon ki tarah samjho: gol dayere ya dibbay **nodes** hain, aur unhein jodne wali lakeerein **edges** hain. Yeh rishte kisi bhi qism ke ho sakte hain. Haqeeqi duniya mein graphs har jagah milte hain — jaise khandani shajra (**family trees**), daftari ohdon ka naqsha (**corporate organization charts**), aur social media par aik doosre ko follow karne ka silsila (**social media followings**). Jab bhi kuch cheezon ke beech koi rishta ho, aap unhein graph ki shakal mein bana sakte hain.

**Figure 5.2** mein musannif ne haqeeqi duniya ke teen mukhtalif graphs dikhaye hain:

<div align="center">
  <img src="./images/5.2.png" width="600"/>
</div>

* **Social Chart (Social Media Ka Naqsha):** Oopar wale dibbay mein mukhtalif logon ke naam gol dayeron (**nodes**) mein likhe hain: **Enrique**, **Niel**, **Rose**, **Kevin**, **Kaylen**, **Klara**, **Annie**, **Doug**, aur **Wade**. Inke darmiyan seedhi lakeerein (**edges**) hain jin par koi teer nahi laga (kyunke dosti ya taluq dono taraf hota hai). Tasveer ke mutabiq:
* **Enrique** juda hai **Kevin**, **Kaylen**, aur **Rose** se.
* **Niel** juda hai **Rose** aur **Klara** se.
* **Rose** judi hai **Enrique**, **Niel**, **Kevin**, **Klara**, aur ek seedhi neeche mudne wali lakeer ke zariye **Annie** se.
* **Kevin** juda hai **Enrique**, **Rose**, aur **Annie** se.
* **Kaylen** judi hai **Enrique**, **Annie**, aur **Wade** se.
* **Klara** judi hai **Niel**, **Rose**, aur **Wade** se.
* **Annie** judi hai **Kevin**, **Kaylen**, **Rose**, **Doug**, aur **Wade** se.
* **Doug** juda hai **Annie** aur **Wade** se.
* **Wade** juda hai **Annie**, **Doug**, **Kaylen**, aur **Klara** se.


* **Org Chart (Daftari Tanzeemi Naqsha):** Darmiyan wale dibbay mein ohday mustateel dibbon (**nodes**) mein hain aur teer neeche ki taraf ishara kar rahe hain (uper se neeche hukam/taluq):
* **CEO** ke teer **CFO**, **COO**, aur **CMO** ki taraf ja rahe hain.
* **COO** ke teer **VP of Sales** aur **VP of Support** ki taraf ja rahe hain.
* **VP of Sales** ke teer **Director North America**, **Director Europe**, aur **Director South America** ki taraf ja rahe hain.
* **VP of Support** ke teer bhi apne **Director North America**, **Director Europe**, aur **Director South America** ki taraf ja rahe hain.


* **Family Tree (Khandani Shajra):** Sab se neeche wale dibbay mein nasab ka rishta teeron ke sath dikhaya gaya hai:
* **Maternal Grandmother** (nani) aur **Maternal Grandfather** (nana) ke teer **Mother** ki taraf jate hain.
* **Paternal Grandmother** (dadi) aur **Paternal Grandfather** (dada) ke teer **Father** ki taraf jate hain.
* **Mother** aur **Father** dono ke teer neeche **Root** (yani bache/asal shaks) ki taraf jate hain.





Do **nodes** ke darmiyan rishte ko **edge** kehte hain (isay **links** ya **connections** bhi kaha jata hai). In **edges** ki aik khaas **simt (direction)** bhi ho sakti hai:

* **Directed Graph:** Jis graph ke rishton mein teer ke zariye aik taraf ki simt batai gayi ho.
* **Undirected Graph:** Jis graph ke rishton mein koi simt na ho, sirf saada lakeer ho.

Teer ki simt ka matlab graph ke hisaab se badal sakta hai, lekin **IaC frameworks** (jaise **Terraform**) mein yeh aam tor par do **resources** ke darmiyan **inhisaar (dependency)** batata hai — yani kaunsi cheez kis cheez par munhasir hai. **Figure 5.3** is farq ko bilkul saaf dikhati hai:

<div align="center">
  <img src="./images/5.3.png" width="600"/>
</div>

* **Directed (Baayein Dibba):** Yahan chaar gol **nodes** hain: **1**, **2**, **3**, aur **4**, aur sab ke beech teer lage hain. Teer **1** se **2** ki taraf, **2** se **3** ki taraf, **3** se **4** ki taraf, aur **2** se seedha **4** ki taraf bhi jata hai. Yani aap sirf teer ki simt mein hi aage badh sakte hain, ulta nahi aa sakte.
* **Undirected (Daayein Dibba):** Yahan chaar gol **nodes** hain: **A**, **B**, **C**, aur **D**, lekin beech mein sirf saada lakeerein hain jin par koi teer nahi. **A** juda hai **B** se, **B** juda hai **C** se, **C** juda hai **D** se, aur **B** juda hai **D** se. Yahan se aap kisi bhi taraf aa ja sakte hain kyunke koi pabandi ya simt nahi hai.



Ab aik aur bohat aham khoobi dekhte hain: koi graph **acyclic** bhi ho sakta hai aur **cyclic** bhi:

* **Acyclic (Bina Chakkar Wala):** Aisa graph jis mein lakeeron par chalte hue aap kabhi bhi ghoom kar wapas us **node** par nahi aa sakte jahan se chale thay — yani koi gol ghera ya **circle** nahi banta.
* **Cyclic (Chakkar Wala):** Aisa graph jis mein **nodes** ke beech ke rishte aik gol chakkar (**circular relationship**) bana sakte hain.

Pichli **Figure 5.2** wali misalon ko dekhein toh **Org Chart** aur **Family Tree** dono **directed** aur **acyclic** thay (daada wapas pote ka beta nahi ban sakta aur **CEO** ke neeche wala mulazim **CEO** ka boss nahi ban sakta!). Jabke **Social Chart** aik **undirected** aur **cyclic** graph tha (jaise **Enrique - Rose - Kevin - Enrique** aik gol chakkar banate hain, aur **Annie - Doug - Wade - Annie** bhi!).

**Figure 5.4** mein **acyclic** aur **cyclic** ka farq seedha dikhaya gaya hai:

<div align="center">
  <img src="./images/5.4.png" width="600"/>
</div>

* **Acyclic (Baayein Dibba):** Yahan chaar **nodes** aik seedhi zanjeer mein hain: **1** se teer **2** par, **2** se **3** par, aur **3** se **4** par. Yahan se ghoom kar wapas peeche aane ka koi raasta nahi hai.
* **Cyclic (Daayein Dibba):** Yahan **1** se teer **2** par jata hai, **2** se **3** par, **3** se **4** par, aur phir **4** se aik teer wapas mud kar **2** par aa jata hai! Yani **2 -> 3 -> 4 -> 2** aik gol chakkar ban gaya hai. **Terraform** aise chakkar ki ijazat nahi deta kyunke phir usay samajh hi nahi aata ke pehle **2** banayein, **3** banayein, ya **4** banayein — yeh bilkul waisa hi uljhawa hai jaise "pehle murgi aayi ya anda".



### 5.1.2 A Transport Layer Security Example

**Infrastructure** ka aik **DAG** hona sirf koi tasawuri misal nahi hai jisay hum **Terraform** samajhne ke liye istemal karein, balkay yeh **Terraform** ke poore bunyadi nazariye mein seedha bana hua hai. Is kitab ka aik bar bar doharaya jane wala bunyadi nuqta yahi hai ke **Terraform** aapke **infrastructure** ke beech ke inhisaar (**dependencies**) khud-ba-khud samajh leta hai. Musannif ne is baat ka zikr sab se pehle baab 1 mein **declarative** zubanon ke waqt kiya tha, aur wahan aik naqsha dikhaya tha jo yahan **Figure 5.5** ke tor par dobara diya gaya hai:

<div align="center">
  <img src="./images/5.5.png" width="300"/>
</div>

* Is tasveer mein paanch gol **nodes** hain: **Cache**, **Database**, **Host**, **Application**, aur **DNS**.
* **Cache** se teer **Application** ki taraf jata hai.
* **Database** se teer **Application** ki taraf jata hai.
* **Host** se do teer nikalte hain: aik **Application** ki taraf jata hai aur doosra **DNS** ki taraf jata hai.
* Bacchon ki tarah samjho: is naqshay se foran pata chalta hai ke **Cache**, **Database**, aur **Host** kisi aur par munhasir nahi hain, lekin **Application** ko chalne ke liye in teeno ki zaroorat hai, aur **DNS** ko **Host** (yani uske IP ya patay) ki zaroorat hai. Isi tarah **Terraform** code ki tarteeb dekhe bina teeron ka naqsha khud bana leta hai.



Ab aik asli kaam ki misal lete hain. Module banate hue kisi na kisi mod par aapko **Transport Layer Security (TLS)** certificate ki zaroorat zaroor padegi. **TLS** aik aisa miyaar (standard) hai jo do services ke beech aane jaane wale data ko tala laga kar mehfooz (**encrypt**) karta hai. Jab bhi aap kisi website par jate hain, zyadatar aap **TLS** hi istemal kar rahe hote hain (taake beech mein koi chor aapka password ya data na padh sake). Web servers ke ilawa aur bhi beshumar services isay istemal karti hain.

**TLS** aik tareeqay par kaam karta hai jisay **asymmetric encryption** kehte hain. Is ke peeche jo mushkil riyazi (hisab-kitab) hoti hai usay samajhna bilkul zaroori nahi. Aapko sirf itna samajhna hai ke is mein do bunyadi cheezein hoti hain: **key pairs** (chabiyon ke joray) aur **certificates** (tasdeeqi sanadein):

* **Key Pair (Chabiyon Ka Joda):** Yeh raazdar chabiyon ka aik joda hota hai jis mein do chabiyan hoti hain:
  * **Private Key (Zaati Chabi):** Isay hamesha raaz (secret) aur mehfooz rakhna padta hai. Iska kaam dastavezon (documents) par apna pakka dastakhat (**sign**) karna hota hai.
  * **Public Key (Aam Chabi):** Yeh kisi ko bhi di ja sakti hai. Log is chabi se yeh jaanch sakte hain (**verify**) ke waqai dastakhat usi asli **private key** se kiye gaye hain ya nahi.


* **Certificate (Tasdeeqi Sanad):** Yeh kaise banta hai? Sab se pehle apni **private key** ki madad se aik darkhwast (**certificate request**) banai jati hai. Phir aik bharosay-mand idaara — jisay **Certificate Authority (CA)** kaha jata hai — apni **private key** se us darkhwast par dastakhat (**sign**) kar deta hai. Is ka faida yeh hota hai ke baad mein koi bhi banda us **CA** ki **public key** laga kar yeh tasdeeq (**validate**) kar sakta hai ke yeh certificate asli hai aur bharosay ke qabil hai.

**Figure 5.6** in tamam hisson ke aapsi talluq ko aik aasan naqshay mein dikhati hai:

<div align="center">
  <img src="./images/5.6.png" width="600"/>
</div>

* Oopar aik bada dibba **Certificate** ke naam se hai, jis ke andar teen cheezein rakhi hain: **Private Key**, **Public Key**, aur **Certificate Chain** (tasdeeq ki zanjeer).
* Neeche baayein taraf aik aur bada dibba **CA** ke naam se hai, jis ke andar bhi wohi teen cheezein hain: **Private Key**, **Public Key**, aur **Certificate Chain**.
* Darmiyan mein aik alag dibba **Certificate Request** ke naam se hai.
* Ab teeron ko dekhein:
* **Certificate** ke andar wali **Private Key** se aik teer nikal kar **Certificate Request** ki taraf jata hai.
* **CA** ke andar wali **Private Key** se bhi aik teer nikal kar **Certificate Request** ki taraf jata hai (yani dono chabiyan darkhwast banane aur us par dastakhat karne mein kaam aati hain).
* Phir **Certificate Request** se aik teer oopar ja kar **Certificate** wale dibbay ke **Certificate Chain** box ki taraf jata hai (yani dastakhat hone ke baad mukammal certificate ki zanjeer ban jati hai).





Aam tor par **Let's Encrypt** jaisi services ya cloud ke apne CAs (jaise **AWS ACM** service) ki madad se tasdeeq-shuda certificates lena bohat aasan hota hai. Lekin **development** aur tajurbaat ke dauran kai baar yeh zyada aasan rehta hai ke aap apna aik aarzi (temporary) **CA** khud hi bana lein. Musannif ne iski aik bohat aam haqeeqi misal di hai: aik **virtual private network (VPN)** service banana, jis ka GitHub link bhi diya gaya hai ([https://github.com/tedivm/terraform-aws-dev-vpn](https://github.com/tedivm/terraform-aws-dev-vpn)).

**Terraform** ke paas taqreeban har cheez ke liye **provider** mojood hai, aur **TLS** bhi is se mustasna nahi. **TLS provider** humein woh tamam **resources** deta hai jin ki madad se hum apne modules test karne ke liye apna **development CA** bana sakte hain.

#### Listing 5.1 Example TLS Module

**File Kahan Banani Hai Aur Kaise Chalani Hai:**

* Apne computer par aik naya khali folder banayein (misal ke tor par `tls-example/`).
* Us folder ke andar `main.tf` ke naam se file banayein aur neeche diya gaya musannif ka bilkul asli code us mein daal kar mehfooz (save) kar lein.
* Is misal ko chalane ke liye kisi cloud account ya alag se credentials ki zaroorat nahi padti kyunke **TLS** provider sab kuch aapke apne computer par hi banata hai.
* Terminal khol kar usi `tls-example/` folder mein jayein aur neeche di gayi commands tarteeb se chalayein:
* `terraform init` (yeh `tls_` resources ko dekh kar khud hi zaroori `tls` provider download kar lega).
* `terraform plan` (yeh aapko dikhayega ke **Terraform** kitne aur kaunse resources banane ja raha hai).
* `terraform apply` (yeh un tamam chabiyon aur certificates ko asal mein bana dega; agar bina pooche seedha apply karna ho toh `terraform apply -auto-approve` bhi chala sakte hain).



```hcl
variable "domains" {
  type = set(string)
  default = [ #A
    "example.com",
    "bravo.example.com",
    "charilie.example.com",
  ]
}

resource "tls_private_key" "ca_key" { #B
  algorithm = "ED25519"
}

resource "tls_self_signed_cert" "ca_cert" { #C
  private_key_pem   = tls_private_key.ca_key.private_key_pem
  is_ca_certificate = true #D

  subject {
    common_name  = "TiD CA"
    organization = "Terraform in Depth"
  }

  validity_period_hours = 24 #E

  allowed_uses = [ #F
    "digital_signature",
    "cert_signing",
    "crl_signing"
  ]
}

resource "tls_private_key" "child_key" {
  for_each  = var.domains #G
  algorithm = "ECDSA"
}

resource "tls_cert_request" "child_request" {
  for_each        = var.domains #H
  private_key_pem = tls_private_key.child_key[each.value].private_key_pem #I

  subject {
    common_name  = "example.com"
    organization = "Terraform in Depth"
  }
}

resource "tls_locally_signed_cert" "child_certificate" {
  for_each           = var.domains
  cert_request_pem   = tls_cert_request.child_request[each.value].cert_request_pem #J
  ca_private_key_pem = tls_private_key.ca_key.private_key_pem #K
  ca_cert_pem        = tls_self_signed_cert.ca_cert.cert_pem #L

  validity_period_hours = 12 #M

  allowed_uses = [
    "key_encipherment",
    "digital_signature",
    "server_auth",
  ]
}

#A In general we wouldn't set a default, but it makes for a nice self contained example.
#B Our Certificate Authority needs a Private Key.
#C The Private Key is used to create the Root Certificate.
#D We want this certificate to be a Certificate Authority.
#E Since this is just for development we give it a lower time to live.
#F These are the permissions needed for a certificate to be a CA.
#G We're creating a Private Key for each Domain
#H Each of the private keys needs a Certificate Request.
#I We are using the private keys created above.
#J We pass the Certificate Request for each domain.
#K The CA private key needs to be used. It will sign the Certificate Request.
#L The CA certificate is needed to build the certificate chain
#M Since this is just for development we give it a lower time to live.
```

**Is Code Ki Aik Aik Satar Aur Nishanat (#A Se #M) Ki Tafseeli Wazahat:**

* **Variable `domains` Block (`#A`):**
* `variable "domains" {`: Yeh aik input variable bana raha hai jis ka naam `domains` hai.
* `type = set(string)`: Yeh batata hai ke is mein strings (naamon) ka aik **set** jayega. **Set** ki khaasiyat yeh hoti hai ke us mein aik naam do baar nahi aa sakta aur is ki koi khaas ginti (0, 1, 2) nahi hoti.
* `default = [ #A`: Yahan teen domains ki pehle se tay-shuda (default) fehrist di gayi hai. Musannif ki wazahat (`#A`) ke mutabiq aam tor par hum default value nahi set karte (kyunke bahar se user apni value deta hai), lekin is misal ko apne aap mein mukammal aur aasan banane ke liye aisa kiya gaya hai.
* `"example.com",`, `"bravo.example.com",`, `"charilie.example.com",`: Yeh teen domains hain jin ke liye certificates banne hain. Note: teesre naam mein kitab ke code mein **`charilie.example.com`** (aik izafi `i` ke sath) likha hai — hum ne code bilkul waisa hi rakha hai jaisa kitab mein hai.
* `]` aur `}`: List aur block ko band kar rahe hain.


* **CA Ki Zaati Chabi `tls_private_key.ca_key` (`#B`):**
* `resource "tls_private_key" "ca_key" { #B`: **Terraform** ko hukum diya ja raha hai ke aik zaati chabi (**private key**) banayi jaye jis ka androoni naam `ca_key` hai. Musannif ki wazahat (`#B`): hamari **Certificate Authority (CA)** ko apni aik zaati chabi ki zaroorat hoti hai taake woh baqi certificates par dastakhat kar sake.
* `algorithm = "ED25519"`: Chabi banane ke riyaziati tareeqay (algorithm) ka intikhab — **ED25519** aik tez aur mazboot tareeqa hai.
* `}`: Block band.
* **Graph mein jagah:** Is resource ne kisi doosre resource ka hawala nahi diya, is liye yeh kisi par munhasir nahi hai aur **Terraform** isay shuru mein hi foran bana sakta hai.


* **CA Ka Khud-Dastakhat-Shuda Certificate `tls_self_signed_cert.ca_cert` (`#C`–`#F`):**
* `resource "tls_self_signed_cert" "ca_cert" { #C`: Yeh **root certificate** bana raha hai jis par **CA** khud apne hi haathon dastakhat karta hai (**self-signed**). Musannif ki wazahat (`#C`): oopar wali **private key** isi bunyadi certificate ko banane mein istemal hoti hai.
* `private_key_pem = tls_private_key.ca_key.private_key_pem`: Yahan `ca_key` resource ki `private_key_pem` khoobi uthai ja rahi hai. **Yehi woh jagah hai jahan DAG mein aik teer (edge) banta hai:** `ca_key` -> `ca_cert`! Jab tak `ca_key` ban nahi jati, **Terraform** `ca_cert` nahi banayega.
* `is_ca_certificate = true #D`: Musannif ki wazahat (`#D`): yeh **Terraform** ko batata hai ke yeh koi aam website certificate nahi balkay aik **Certificate Authority** ban'na chahta hai (yani isay doosron ke certificates par dastakhat karne ka haq ho).
* `subject { ... }`: Is andarooni block mein certificate ki pehchan likhi jati hai — `common_name = "TiD CA"` (yani **Terraform in Depth CA**) aur `organization = "Terraform in Depth"` (idaare ka naam).
* `validity_period_hours = 24 #E`: Certificate kitne ghante tak mo'tabar rahega — yahan **24** ghante (aik din). Musannif ki wazahat (`#E`): kyunke yeh sirf **development** aur tajurbaat ke liye hai, is liye iski umar (time to live / **TTL**) kam rakhi gayi hai.
* `allowed_uses = [ #F ... ]`: Musannif ki wazahat (`#F`): aik certificate ko **CA** ban'ne ke liye yeh khaas ijazatein zaroori hoti hain:
* `"digital_signature"`: Digital dastakhat karne ki ijazat.
* `"cert_signing"`: Doosre (bachon wale/child) certificates par dastakhat karke unhein asli banane ki ijazat.
* `"crl_signing"`: Mansookh kiye gaye certificates ki fehrist (Certificate Revocation List) par dastakhat karne ki ijazat.


* `}`: Block band.


* **Har Domain Ki Zaati Chabi `tls_private_key.child_key` (`#G`):**
* `resource "tls_private_key" "child_key" {`: Yeh bhi zaati chabi banata hai, lekin har domain ke liye alag.
* `for_each = var.domains #G`: Musannif ki wazahat (`#G`): yeh `var.domains` ke har naam par ghoomta hai aur teeno domains (`example.com`, `bravo.example.com`, `charilie.example.com`) ke liye teen alag **private keys** bana deta hai.
* `algorithm = "ECDSA"`: Yahan chabi banane ka tareeqa **ECDSA** rakha gaya hai (jabke **CA** ke liye **ED25519** tha).
* `}`: Block band.
* **Graph mein jagah:** Is ne bhi kisi resource ka zikr nahi kiya (sirf `var.domains` liya hai), is liye **Terraform** `ca_key` aur yeh teeno `child_key` resources aik hi waqt mein sath sath (mutawazi tareeqay se) bana sakta hai!


* **Har Domain Ki Certificate Request `tls_cert_request.child_request` (`#H`–`#I`):**
* `resource "tls_cert_request" "child_request" {`: Yeh **CA** ko bhejne wali darkhwast banata hai.
* `for_each = var.domains #H`: Musannif ki wazahat (`#H`): oopar banne wali har zaati chabi ko apni aik alag darkhwast chahiye, is liye yahan bhi teeno domains par loop chal raha hai.
* `private_key_pem = tls_private_key.child_key[each.value].private_key_pem #I`: Musannif ki wazahat (`#I`): hum oopar banayi gayi **private keys** istemal kar rahe hain. Kyunke `var.domains` aik **set** hai, is liye `each.value` (jaise `"bravo.example.com"`) se theek usi domain ki chabi nikal kar aati hai. **Yahan DAG ka aik aur teer banta hai:** har domain ki `child_key` -> usi domain ki `child_request`!
* `subject { ... }`: Darkhwast mein `common_name = "example.com"` aur `organization = "Terraform in Depth"` likha hai. Aik chhoti bareek baat: kitab ke code mein yahan `common_name` par sabit `"example.com"` likha hua hai halanke `for_each` teen mukhtalif domains ke liye chal raha hai (asli zindagi ke kaam mein aam tor par yahan `each.value` diya jata hai taake har certificate par uske apne domain ka naam likha ho).
* `}`: Block band.


* **Har Domain Ka Asli Signed Certificate `tls_locally_signed_cert.child_certificate` (`#J`–`#M`):**
* `resource "tls_locally_signed_cert" "child_certificate" {`: Yeh aakhri aur asal kaam karta hai — **CA** se har domain ki darkhwast par dastakhat karwa kar mukammal certificate banata hai.
* `for_each = var.domains`: Teeno domains ke liye aik aik signed certificate banta hai.
* `cert_request_pem = tls_cert_request.child_request[each.value].cert_request_pem #J`: Musannif ki wazahat (`#J`): hum har domain ki apni darkhwast (**Certificate Request**) yahan de rahe hain. Is se teer banta hai: `child_request` -> `child_certificate`.
* `ca_private_key_pem = tls_private_key.ca_key.private_key_pem #K`: Musannif ki wazahat (`#K`): **CA** ki zaati chabi dena zaroori hai kyunke yahi darkhwast par dastakhat karegi. Is se teer banta hai: `ca_key` -> `child_certificate`.
* `ca_cert_pem = tls_self_signed_cert.ca_cert.cert_pem #L`: Musannif ki wazahat (`#L`): **CA** ka certificate dena is liye zaroori hai taake certificate ki poori zanjeer (**certificate chain**) ban sake (jaisa **Figure 5.6** mein dekha tha!). Is se teer banta hai: `ca_cert` -> `child_certificate`.
* `validity_period_hours = 12 #M`: Musannif ki wazahat (`#M`): **development** ki wajah se iski umar bhi kam (**12** ghante) rakhi gayi hai — ghor karein ke yeh **CA** ke **24** ghante se kam hai, jo ke durust usool hai.
* `allowed_uses = [ ... ]`: Yeh batata hai ke yeh **child certificate** kis kaam aa sakta hai:
* `"key_encipherment"`: Chabiyon ko khufiya rakhne ke liye.
* `"digital_signature"`: Digital dastakhat karne ke liye.
* `"server_auth"`: Web server ki asliyat sabit karne ke liye (taake browser us par bharosa kare).


* `}`: Block band.



Is poore code ke peeche **Terraform** jo **DAG** khud banata hai usay aik nazar mein dekho: sab se pehle `ca_key` aur teeno `child_key` tayyar hoti hain; jaise hi `ca_key` banti hai `ca_cert` ban jata hai, aur jaise hi har `child_key` banti hai uski `child_request` ban jati hai; aur aakhir mein jab `child_request`, `ca_key`, aur `ca_cert` teeno tayyar ho jate hain, tab ja kar `child_certificate` bante hain. Koi gol chakkar nahi, sirf saaf seedhe teer!

## 5.2 The Terraform Resource Graph

Androoni tor par **Terraform** jis graph ko istemal karta hai, usay **resource graph** kaha jata hai (kitab mein is ka mazeed hawala `[https://mng.bz/pKBG](https://mng.bz/pKBG)` par diya gaya hai). Bilkul bacchon ki tarah samjho: yeh graph **Terraform** ki poori machine ka markazi dimaagh aur bunyadi data structure hai — **Terraform** ke tamam kaam isi aik graph ke gird ghoomte hain.

**Terraform state** asal mein isi graph mein mojood tamam **resources** ki aik kheench kar rakhi gayi tasveer (**snapshot**) hoti hai (yani kisi khaas waqt par graph ke andar kya kuch maujood tha aur uski haalat kya thi).

Jaisa ke pehle kai baar bataya gaya hai, yeh graphs do khaas usoolon par chalte hain:

* **Directed (Simt Wale):** Is ka matlab hai ke **inhisaar (dependencies)** ki aik khaas tarteeb hoti hai — teer batata hai ke kaunsi cheez kis cheez par munhasir hai.
* **Acyclic (Bina Chakkar Wale):** Is ka matlab hai ke yeh **inhisaar (dependencies)** kabhi bhi aik gol chakkar (**circular relationship**) nahi bana sakte.

Yeh **inhisaar (dependencies)** tay karte hain ke **Terraform** jin **resources** ko sambhal raha hai unka aapas mein kya rishta hai. **Terraform** isi rishte ko dekh kar tamam **resources** ko sahih tarteeb mein banata (**launch**) aur badalta (**modify**) hai. Mazay ki baat yeh hai ke aap khud hi apne code mein aik **resource** ke **attributes** aur **parameters** ko doosre **resource** ke sath jodh kar yeh rishte tay kar dete hain (alag se tarteeb likhne ki zaroorat nahi padti).

Lekin is **acyclic** fitrat ki aik pabandi (**limitation / trade-off**) bhi hai jis ka aapko bohat khayal rakhna padta hai: agar aap ghalti se do ya zyada **resources** ke beech koi **cyclic dependency** (gol chakkar wala rishta, jaise **A** ko **B** chahiye aur **B** ko **A** chahiye) daal dein, toh **Terraform** ulajh kar **error** ke sath nakam (**fail**) ho jayega.

---

### 5.2.1 Nodes

**Terraform** ke **resource graph** mein teen qism ke **nodes** (dibbay ya gol dayere) hote hain:

* **Resources:** Yeh seedhe aapke likhe hue code ke khaas **resources** ke sath milte (**map**) hain. In mein se har aik **node** sirf aik akelay **resource** ko zahir karta hai. Is ka matlab yeh hai ke agar aap apne code mein `count` ya `for_each` istemal kar rahe hain (taake aik hi qism ki kai cheezein ban sakein), toh har aik bani hui cheez (instance) graph mein apna alag **node** ban kar dikhayi degi. Aik aur zaroori bareek baat: halanke iska naam **Resources** hai, lekin is mein **data sources** jaisi cheezein bhi shamil ho sakti hain.
* **Provider Configuration Node:** Har **provider configuration** ke liye graph mein yeh sirf aik baar banta hai, aur har aik **resource** ka seedha **inhisaar (dependency)** kisi aik **provider** par zaroor hota hai (kyunke **provider** hi batata hai ke woh **resource** cloud ya local machine par kaise banega). Agar aap aik hi **provider** ki kai mukhtalif **configurations** bana dein — misal ke tor par agar aap **AWS provider** ki aik se zyada **configurations** istemal kar rahe hon taake alag alag **regions** se judh sakein — toh un mein se har aik ka apna alag **Provider Configuration Node** banega.
* **Resource Meta Node:** Yeh asal mein aik hi qism ke kai **resources** ka aik jhund (**group**) hota hai, aur yeh us waqt istemal hota hai jab `count` meta parameter ki qeemat `1` se zyada ho. Iska maqsad koi khaas technical pabandi nahi, balkay sirf aasani (**convenience**) aur graphs ko khoobsurat wa saaf shakal mein dikhana hai.

Ab aik zaroori baat yaad rakhein: yeh sab **Terraform** ki **androoni (internal)** banaawat hai. Aapko rozmarra ke kaam mein har waqt in **nodes** ke baray mein sochne ki zaroorat nahi padegi. Is liye agar yeh baat aapko rozmarra ke code likhne se thodi alag aur door lage toh bilkul pareshan na hon — woh waqai alag hai! Lekin is andar ki kahani ko samajhna us waqt bohat kaam aata hai jab aap mukhtalif masail ko pakad kar theek kar rahe hon (**debugging**), jin par isi baab mein aage baat ki jayegi.

---

### 5.2.2 `terraform graph` Command

**Terraform** ne aapke code se jo graph banaya hai usay samajhna **debugging** ke liye bohat mufeed sabit hota hai. Is se aap apni aankhon se dekh sakte hain ke **resources** ke beech kahan kahan **inhisaar (dependencies)** mojood hain — aur isi wajah se aapko samajh aata hai ke agar aap kisi aik **resource** ko badlein ge toh iska asar un doosre **resources** par kaise pad sakta hai jo oopar se dekhne mein seedhe jude hue nahi lagte. Is ke ilawa kuch khaas ghaltiyan, jaise **circular dependencies** (gol chakkar wale **inhisaar**), aisi hoti hain jinhein graph dekhe bina dhoondhna behad mushkil ho jata hai.

**Terraform** ke banaye hue graph ko dekhne aur samajhne ka sab se behtareen tareeqa `terraform graph` command hai. Aap is command ko **GraphViz** naam ke aik program ke sath mila kar aisi tasveerein (**visualizations**) bana sakte hain jinhein aap seedha khol kar dekh sakte hain. Yeh tasveerein command-line interface (**CLI**) ka sookha text padhne ke muqablay mein kahin zyada aasan aur wazeh hoti hain. Lekin `terraform graph` par mazeed baat karne se pehle **GraphViz** ko samajh lein.

**GraphViz** aik **open source** program hai jo khaas tor par graphs ko tasveer ki shakal mein dikhane ke liye banaya gaya hai. Is ka apna aik miyaari (**standard**) file format hai jisay bohat saare tools (jin mein `terraform graph` bhi shamil hai) graphs ki tasdeeqi ya naqsha shakal mehfooz (**save**) karne ke liye istemal karte hain. **Open source** hone ki wajah se yeh bilkul muft (**free**) hai aur taqreeban har us nizam par dastiyab hai jo aap istemal karte hain — chahe **MacOS** ho, **Windows** ho, ya **Linux** (isay `[https://graphviz.org/download/](https://graphviz.org/download/)` se download kiya ja sakta hai).

**GraphViz** install hone par sath mein `dot` naam ka aik **CLI tool** bhi install karta hai. `dot` ki madad se aap **GraphViz** ki files par kaam kar sakte hain aur unhein doosri shakal (jaise **SVG** ya **PNG** tasveer) mein badal (**convert**) sakte hain. Isi wajah se aam tor par **GraphViz** files ke naam ke aakhir mein `.dot` lagaya jata hai.

Jab aap `terraform graph` chalate hain, toh aap aam tor par **GraphViz** — aur khaas tor par `dot` tool — ke sath mila kar graph ko dekhna chahte hain. `terraform graph` seedha aik `.dot` format ka text nikalta hai, is liye aap uske **output** ko **pipe** (`|`) ke zariye seedha `dot` ke hawale kar sakte hain. Musannif ne iske liye **Table 5.1** di hai:

**Table 5.1 Outputting Graphs in Different Formats**

| File output | Command |
| --- | --- |
| GraphViz dot file | `terraform graph > graph.dot` |
| SVG | `terraform graph | dot -Tsvg > graph.svg` |
| PNG | `terraform graph | dot -Tpng > graph.png` |

**Is Table Ki Har Qataar Aur Command Ki Aasan Tafseel:**

* **Yeh commands kahan aur kaise chalani hain:** Usi folder (maslan `tls-example/`) ke andar terminal khol kar chalayein jahan aapka **Terraform** code (`main.tf`) rakha hai aur jahan aap `terraform init` pehle chala chuke hon. (Dosri aur teesri command ke liye zaroori hai ke aapke computer par **GraphViz** aur uska `dot` tool pehle se install ho.)
* **Pehli Qataar (`GraphViz dot file`):**
* `terraform graph`: Yeh **Terraform** se aapke code ka **resource graph** `.dot` text ki shakal mein nikalta hai.
* `>`: Yeh nishan us saare text ko screen par dikhane ke bajaye aik file mein bhej (**redirect**) deta hai.
* `graph.dot`: Yeh us file ka naam hai jis mein kacha graph text mehfooz ho jayega.


* **Doosri Qataar (`SVG`):**
* `terraform graph`: Graph ka `.dot` text banata hai.
* `|`: **Pipe** ka nishan — yeh baayein taraf wali command ka nateeja (text) utha kar seedha daayein taraf wali command ko input ke tor par de deta hai.
* `dot -Tsvg`: `dot` tool ko batata hai ke aanay wale `.dot` text ko **SVG** (vector tasveer jo zoom karne par phat'ti nahi) mein badal do (`-T` ka matlab **type/format** hota hai).
* `> graph.svg`: Tayyar shuda tasveer ko `graph.svg` file mein mehfooz kar deta hai.


* **Teesri Qataar (`PNG`):**
* `terraform graph`: Graph ka `.dot` text banata hai.
* `|`: Nateeja aage `dot` ko bhejta hai.
* `dot -Tpng`: Is text ko aam **PNG** tasveer mein badal deta hai.
* `> graph.png`: Tayyar shuda tasveer ko `graph.png` naam ki file mein mehfooz kar deta hai.



`terraform graph` command ke paas graphs banane ke kai alag alag tareeqay (**modes**) hote hain. `-type` flag ki madad se aap in chaar **modes** ke darmiyan badal sakte hain:

* `plan`: Yeh bunyadi (**default**) mode hai jo mansoobay ki saada aur mukhtasar shakal dikhata hai.
* `plan-refresh-only`: Sirf state ko asli **infrastructure** se taaza (**refresh**) karne wale mansoobay ka graph dikhata hai.
* `plan-destroy`: Cheezein mitane (**destroy**) wale mansoobay ka graph dikhata hai.
* `apply`: Yeh dikhata hai ke **Terraform** asal mein us mansoobay ko kis tarteeb aur kis har akelay **resource** ke sath lagoo (**apply**) karega.

Ab isay asli kaam mein dekhne ke liye hum apni **Listing 5.1** wali **TLS module** misal par wapas chalte hain. Jis directory (jaise `tls-example/`) mein woh code (`main.tf`) rakha hai, wahan ja kar yeh command chalane se:

```bash
terraform graph | dot -Tpng > graph.png

```

* `terraform graph` ne **default `plan` mode** mein graph text banaya, `|` ne usay `dot` ko bheja, `-Tpng` ne tasveer banayi, aur `> graph.png` ne usay file mein mehfooz kar diya.

Is se jo tasveer milti hai, woh **Figure 5.7** mein dikhayi gayi hai. *(Chhoti bareek baat: kitab mein Figure 5.7 ke neeche likhe hue unwan — caption — mein `5.1.3` likha hua hai, yani `Figure 5.7 A Terraform graph in plan mode of the TLS module from 5.1.3`, jabke is baab mein **TLS module** hum ne pichle hissay `5.1.2` ki **Listing 5.1** mein padha tha.)*

<div align="center">
  <img src="./images/5.7.png" width="600"/>
</div>

**Figure 5.7** ko oopar se neeche qadam-ba-qadam samjhein — aur aik bohat aham baat zehen mein rakhein ke `terraform graph` ki tasveeron mein teer ka matlab **"is par munhasir hai (depends on)"** hota hai, yani bunyadi cheezein neeche hoti hain aur banne ka amal neeche se oopar ki taraf chalta hai:

* **Sab se oopar (Baizwi / Oval):** `[root] root` — yeh poore graph ki markazi jadh (start point) hai. Yahan se aik teer neeche jata hai.
* **Doosri qataar (Lamba Baizwi / Oval):** `[root] provider["registry.terraform.io/hashicorp/tls"] (close)` — jab **tls** provider se banne wale saare resources apna kaam khatam kar lete hain, toh yeh node **provider** ko band (**close**) karne ka ishara deta hai. Is se aik teer neeche jata hai.
* **Teesri qataar (Mustateel / Rectangle):** `tls_locally_signed_cert.child_certificate` — ghor karein ke `for_each` ke bawajood `plan` mode mein yeh teeno domains ke liye alag alag nahi, balkay sirf **aik** baar dikh raha hai. Yahan se do teer neeche jate hain kyunke yeh signed certificate in dono cheezon par munhasir hai:
* **Baayein taraf:** `tls_cert_request.child_request` (rectangle) — certificate darkhwast.
* **Daayein taraf:** `tls_self_signed_cert.ca_cert` (rectangle) — **CA** ka bunyadi certificate.


* **Baayein shaakh (Branch):**
* `tls_cert_request.child_request` se aik teer neeche `tls_private_key.child_key` (rectangle) par jata hai (yani darkhwast apni chabi par munhasir hai).
* `tls_private_key.child_key` se do teer neeche nikalte hain:
* **Baayein teer:** aik kaghaz/note jaisi shakal wale box `var.domains` ki taraf (kyunke `for_each` ke zariye chabiyon ki taadad isi variable se aati hai).
* **Daayein teer:** neeche maujood bare heere (**diamond**) ki shakal wale box `provider["registry.terraform.io/hashicorp/tls"]` ki taraf (kyunke har resource apne **provider configuration node** par munhasir hota hai).




* **Daayein shaakh (Branch):**
* `tls_self_signed_cert.ca_cert` se aik teer neeche `tls_private_key.ca_key` (rectangle) par jata hai (yani **CA** certificate **CA** ki chabi par munhasir hai).
* `tls_private_key.ca_key` se aik teer neeche usi heere (**diamond**) ki shakal wale `provider["registry.terraform.io/hashicorp/tls"]` node par jata hai.





Ab baat karte hain **apply graphs** ki. `terraform graph` command se aap **apply** graphs bhi bana sakte hain. Lekin yahan aik **bug** (technical kharaabi) ka khayal rakhna behad zaroori hai: **apply** graphs banate waqt aapko hamesha aik **mehfooz shuda mansooba (saved plan file)** dena lazmi hota hai — warna us **bug** ki wajah se **Terraform** aapko aik bilkul khali (**empty**) graph dikha deta hai!

Apne **TLS module** ki aik bilkul nayi aur taaza copy wale folder (maslan `tls-example/` jahan pehle se kuch apply na hua ho) mein ja kar sab se pehle yeh command chalayein:

```bash
terraform plan -out create.tfplan

```

* `terraform plan`: Yeh aapke code ka jaiza le kar mansooba tayyar karta hai.
* `-out create.tfplan`: Yeh flag mansoobay ko sirf screen par dikhane ke bajaye `create.tfplan` naam ki file mein mehfooz kar deta hai taake agli command isay padh sake.

Uske baad **apply graph** banane ke liye usi folder mein yeh command chalayein:

```bash
terraform graph -type=apply -plan=create.tfplan | dot -T png > graph.png

```

* `terraform graph`: Graph ka `.dot` text nikalta hai.
* `-type=apply`: Yeh **Terraform** ko batata hai ke saada `plan` mode ke bajaye **`apply` mode** ka graph banao.
* `-plan=create.tfplan`: Yeh us **saved plan** file ka naam deta hai jo abhi pichle qadam mein banayi gayi hai (taake khali graph wala bug na aaye).
* `|`: Output aage `dot` ko bhejta hai.
* `dot -T png`: Tasveer ko **PNG** format mein badalta hai. *(Note: kitab mein yahan `-T` aur `png` ke beech space likhi hui hai — hum ne bilkul waisi hi dikhayi hai; **Table 5.1** mein bina space ke `-Tpng` bhi dikhaya gaya tha.)*
* `> graph.png`: Tayyar tasveer ko `graph.png` mein mehfooz kar deta hai.

Is command se **Terraform v1.7.0** aur uske baad wale versions mein jo tasveer milti hai, woh **Figure 5.8** (`Figure 5.8 A Terraform graph in apply mode after Terraform v1.7.0`) mein dikhayi gayi hai:

<div align="center">
  <img src="./images/5.8.png" width="600"/>
</div>

* **Sab se oopar (Oval):** `[root] root` se teer neeche `[root] provider["registry.terraform.io/hashicorp/tls"] (close)` oval par jata hai.
* **`(close)` oval se 3 teer neeche:** Ab `for_each` ke teeno domains (`example.com`, `bravo.example.com`, `charilie.example.com`) ke liye teen alag **rectangles** banay hue hain — teeno par `tls_locally_signed_cert.child_certificate` likha hai.
* **Saaf tarteeb wala markazi box (v1.7.0+ ki behtari):** Woh teeno alag `tls_locally_signed_cert.child_certificate` boxes mil kar neeche **aik** markazi `tls_locally_signed_cert.child_certificate` rectangle ki taraf teer bhejte hain (yeh un sab ko aik jagah jodh kar naqshay ko saaf suthra rakhta hai!).
* **Is markazi box se 4 teer neeche nikalte hain:**
* **3 teer baayein aur darmiyan mein:** Teen alag `tls_cert_request.child_request` boxes ki taraf.
* **1 teer daayein taraf:** Aik `tls_self_signed_cert.ca_cert` box ki taraf.


* **Baayein shaakh (`child_request` aur `child_key`):**
* Teeno `tls_cert_request.child_request` boxes ke teer neeche aik markazi `tls_cert_request.child_request` box par ikatthay hote hain.
* Is markazi box se 3 teer neeche teen alag `tls_private_key.child_key` boxes ki taraf jate hain.
* Woh teeno `tls_private_key.child_key` boxes mil kar neeche aik markazi `tls_private_key.child_key` box ki taraf teer bhejte hain.
* Is aakhri `tls_private_key.child_key` box se 2 teer neeche jate hain: baayein taraf note-shakal wale `var.domains` box ki taraf, aur daayein taraf bare diamond `provider["registry.terraform.io/hashicorp/tls"]` ki taraf.


* **Daayein shaakh (`ca_cert` aur `ca_key`):**
* Pehla `tls_self_signed_cert.ca_cert` box neeche doosre `tls_self_signed_cert.ca_cert` box par teer bhejta hai.
* Us se teer neeche pehle `tls_private_key.ca_key` box par, aur wahan se neeche doosre `tls_private_key.ca_key` box par jata hai.
* Aakhir mein wahan se teer neeche bare diamond `provider["registry.terraform.io/hashicorp/tls"]` par ja kar khatam hota hai.





Musannif batate hain ke **Terraform v1.7.0 se pehle** yahi command chalane par bohat hi uljha hua aur peecheedah graph milta tha, jaisa ke **Figure 5.9** (`Figure 5.9 A Terraform graph in apply mode using Terraform before v1.7.0`) mein dikhaya gaya hai:

<div align="center">
  <img src="./images/5.9.png" width="600"/>
</div>

* **Oopar ki 2 qatarein:** `[root] root` oval se teer `[root] provider["registry.terraform.io/hashicorp/tls"] (close)` oval par jata hai, aur wahan se 3 teer neeche teeno `tls_locally_signed_cert.child_certificate` boxes (baayein, darmiyan, daayein) par jate hain.
* **Ulajhne wala teeron ka jaal (Criss-crossing lines):** **Figure 5.8** ki tarah teeno boxes ko pehle aik markazi box mein jodhne ke bajaye, yahan har aik `tls_locally_signed_cert.child_certificate` box se teer seedhe agli qataar ke tamaam **5 boxes** (left se right: 3 `tls_cert_request.child_request` boxes, aik `tls_locally_signed_cert.child_certificate` box, aur aik `tls_self_signed_cert.ca_cert` box) ki taraf aik doosre ko kaat'te hue jate hain!
* **Teesri qataar (Phir se makri ka jaal):** Agli qataar mein bhi left se right 5 boxes hain: 3 `tls_private_key.child_key` boxes, 1 `tls_cert_request.child_request` box, aur 1 `tls_private_key.ca_key` box.
* Oopar ke teeno `tls_cert_request.child_request` boxes ke teer aapas mein kaat'te hue teeno `tls_private_key.child_key` boxes aur chauthe `tls_cert_request.child_request` box tak pahunchte hain.
* Doosri qataar ka chautha `tls_locally_signed_cert.child_certificate` box do lambe teer seedha neeche `var.domains` aur `provider["registry.terraform.io/hashicorp/tls"]` diamond ki taraf pheinkta hai.
* Doosri qataar ka paanchwan `tls_self_signed_cert.ca_cert` box apna aik teer `tls_private_key.ca_key` par aur doosra neeche chauthi qataar ke `tls_self_signed_cert.ca_cert` par bhejta hai.


* **Chauthi aur aakhri qataar:**
* Teeno `tls_private_key.child_key` boxes neeche aik `tls_private_key.child_key` box par jate hain (jo aage `var.domains` aur `provider["registry.terraform.io/hashicorp/tls"]` se judta hai).
* Teesri qataar ka chautha box `tls_cert_request.child_request` bhi seedha `var.domains` aur `provider["registry.terraform.io/hashicorp/tls"]` par do lambe teer bhejta hai.
* Daayein taraf chauthi qataar mein `tls_self_signed_cert.ca_cert` aur `tls_private_key.ca_key` dono seedhe `provider["registry.terraform.io/hashicorp/tls"]` diamond par teer bhejte hain.





*(Farq dekho: **v1.7.0** se pehle itni saari lakeerein aik doosre ko kaat'ti thin ke graph padhna mushkil tha; **v1.7.0** ke baad beech mein saaf markazi boxes laga kar isay bohat aasan aur khoobsurat bana diya gaya!)*

Jaisa ke aap **Figure 5.8** aur **Figure 5.9** dono mein dekh sakte hain, in mein `plan` mode (**Figure 5.7**) ke muqablay mein kahin zyada maloomat mojood hain. `plan` mode ke bar-aks yeh graphs har us **akelay (individual) resource** ko alag alag dikhate hain jo banne wala hai. Lekin aik bohat zaroori baat zehen mein rakhein: naam `apply` hone ke bawajood yeh abhi bhi **mansoobay (plan)** ka hi naqsha hai! Farq sirf itna hai ke `apply` mode yeh dikhata hai ke **Terraform** us command ko asal mein **lagoo (apply) kaise karega**, jabke bunyadi (`default`) `plan` mode usi mansoobay ki aik saada aur mukhtasar (**simplified**) shakal dikhata hai.

Yeh `terraform graph` command aur us se bani hui tasveerein aapke banaye hue systems ko aankhon se dekhne mein bohat madadgar sabit hoti hain. Yeh na sirf **debugging** ke liye kamal ki cheez hai, balkay mukhtalif teams ke beech apne system ki banaawat (**architecture**) share karne ke liye bhi kaam aati hai. Musannif ki asli duniya ki misal: agar aapko kisi bahari **security team** ko jaldi se aik naqsha (**diagram**) bana kar bhejna ho taake woh dekh sakein ke kya cheez kis se judi hai, toh aap `terraform graph` chala kar woh tasveer foran bana sakte hain.

---

### 5.2.3 Modules in the Graph

Jab aap oopar `5.2.1` mein **resource graph** ke **nodes** ki teeno qismein dekh rahe thay, toh shayad aap ne aik hairaan-kun baat mehsoos ki ho: un mein **module** ka koi tasawur ya wajood hi nahi hai! Halanke **modules** is baat ka bunyadi hissa hain ke **Terraform** mein code ki tarteeb (**structure**) kaise rakhi jati hai aur code ko dobara kaise istemal (**reuse**) kiya jata hai, lekin woh asli bunyadi data structure — yani **resource graph** — jo asal mein **Terraform** ko chalata hai, us ke andar **module** naam ki koi cheez mojood nahi hoti.

Is cheez ke bohat hi hairaan-kun aur aam soch ke khilaf (**counterintuitive**) nateeje nikal sakte hain, aur yeh un khaas baaton mein se aik hai jin mein naye **Terraform** users bohat ulajh jate hain. Bacchon ki tarah samjho: jin logon ne pehle doosri programming zubanon mein kaam kiya hai, unki aadat hoti hai ke **functions**, **modules**, ya **classes** (zuban ke mutabiq) aik band dibbay (**self-contained unit**) ki tarah hote hain — yani jab woh dibba chalta hai toh uska saara kaam aik hi kist (**chunk**) mein mukammal ho kar khatam hota hai.

**Terraform** bahar se dekhne mein **modules** ko bilkul waisa hi band dibba dikhata hai, lekin **parde ke peeche (under the hood)** **modules** ke darmiyan ki deewarein mukammal tor par gayab ho jati hain! Is ka seedha nateeja yeh nikalta hai ke agar **module B**, **module A** par munhasir (**depends**) bhi ho, tab bhi yeh **mumkin hai** ke **module B** ke kuch **resources**, **module A** ke **resources** se **pehle** ban jayein! Aisa is liye hota hai kyunke **Terraform** graph mein **modules** nahi, sirf unke andar wale **resources** dalta hai; aur agar **resources** ke aapsi bunyadi rishton ko dekh kar usay lagay ke kisi **resource** ko pehle banaya ja sakta hai (bina kisi dependency ko tode), toh woh usay jaldi bana deta hai.

## 5.3 Plan

**Terraform** ka `plan` marhala woh jagah hai jahan **Terraform** apna sab se aham kaam karta hai: aapke likhe hue code (`configuration`) ko aapke asli chal rahe **infrastructure** se milata hai, aur phir aik aisa mansooba (**plan**) banata hai jis se asli **infrastructure** aapke code ke bilkul barabar aur ham-aahang (**in sync**) ho jaye.

Bilkul bacchon ki tarah samjho ke **Terraform** yeh jaadui kaam teen qadmon mein karta hai:

1. **Androoni naqsha banana:** Sab se pehle aapke code ki aik androoni shakal — yani **resource graph** — banata hai.
2. **Graph par ghoom kar farq pakadna:** Phir woh us pooray graph ke har **node** par chalta hai (**walks the graph**) taake dekh sakay ke asli duniya mein kya pehle se maujood hai, kya naya chahiye, kya badla hai, aur kya mitana hai.
3. **Kaam ka naya graph banana:** Aakhir mein woh aik bilkul naya graph tayyar karta hai jis mein sirf woh **amaal (actions)** rakhe jate hain jo tabdeeli lane ke liye zaroori hote hain.

Sab se saada shakal mein `plan` chalane ke liye sirf `terraform plan` command likhi jati hai. Lekin asli rozmarra ke kaam mein zyada aam tareeqa yeh hota hai ke isay `-out` flag ke sath chalaya jaye taake tayyar mansooba aik file mein mehfooz ho sake aur baad mein usi ko **apply** kiya ja sake — jaise:

```bash
terraform plan -out=example.tfplan

```

Agar aap mansoobay ko kisi file mein mehfooz nahi karte, toh aap jo chala rahe hain usay aam tor par **speculative plan** (andaaza lagane wala ya jayeza lene wala mansooba) kaha jata hai. Yeh bas aik khoobsurat naam hai is baat ke liye ke aap sirf yeh dekhne ke liye plan chala rahe hain ke kya hoga, bina usay waqai **apply** karne ki niyat ke. **Development** aur **testing** ke dauran, khaas tor par jab mukhtalif teams mil kar kaam kar rahi hon, toh **speculative plans** bohat zyada aam hote hain. Is par baab 7 (**chapter 7**) mein mazeed tafseel se baat hogi.

Ab isay asli kaam mein dekhne ke liye hum apni **Listing 5.1** wali **TLS module** misal par `terraform plan` chalate hain.

#### Listing 5.2 Plan Execution

**Kahan Aur Kaise Chalani Hai:**

* Usi directory (misal ke tor par `tls-example/`) mein jayein jahan aap ne `main.tf` mein **Listing 5.1** ka code rakha hai.
* Pehle `terraform init` chala kar **tls provider** download kar chuke hon, aur abhi tak `terraform apply` na chalaya ho (taake yeh pehli run ho aur tamam 11 cheezein nayi ban'ni hon).
* Terminal mein `terraform plan` likh kar chala dein.

```text
$ terraform plan

Terraform used the selected providers to generate the following execution
plan. Resource actions are indicated with the following symbols:
  + create #A

Terraform will perform the following actions: #B

  # tls_cert_request.child_request["bravo.example.com"] will be created
  + resource "tls_cert_request" "child_request" {
      + key_algorithm    = (known after apply) #C
      + private_key_pem  = (sensitive value) #D

      + subject { #E
          + common_name  = "example.com" #E
          + organization = "Terraform in Depth" #E
        }

      + truncated attribute list #F
    }

  # tls_cert_request.child_request["charilie.example.com"] will be created
  + resource "tls_cert_request" "child_request" {
      + truncated attribute list
    }

  # tls_cert_request.child_request["example.com"] will be created
  + resource "tls_cert_request" "child_request" {
      + truncated attribute list
    }

  # tls_locally_signed_cert.child_certificate["bravo.example.com"] will be created
  + resource "tls_locally_signed_cert" "child_certificate" {
      + truncated attribute list
    }

  # tls_locally_signed_cert.child_certificate["charilie.example.com"] will be created
  + resource "tls_locally_signed_cert" "child_certificate" {
      + truncated attribute list
    }

  # tls_locally_signed_cert.child_certificate["example.com"] will be created
  + resource "tls_locally_signed_cert" "child_certificate" {
      + truncated attribute list
    }

  # tls_private_key.ca_key will be created
  + resource "tls_private_key" "ca_key" {
      + truncated attribute list
    }

  # tls_private_key.child_key["bravo.example.com"] will be created
  + resource "tls_private_key" "child_key" {
      + truncated attribute list
    }

  # tls_private_key.child_key["charilie.example.com"] will be created
  + resource "tls_private_key" "child_key" {
      + truncated attribute list
    }

  # tls_private_key.child_key["example.com"] will be created
  + resource "tls_private_key" "child_key" {
      + truncated attribute list
    }

  # tls_self_signed_cert.ca_cert will be created
  + resource "tls_self_signed_cert" "ca_cert" {
      + truncated attribute list
    }

Plan: 11 to add, 0 to change, 0 to destroy. #G

─────────────────────────────────────────────────────────────────────────────

Note: You didn't use the -out option to save this plan, so Terraform can't #H
guarantee to take exactly these actions if you run "terraform apply" now. #H

#A This plan only has creations since it is the first run.
#B For all plans, except destroy mode plans, the first actions listed will be the last ones executed.
#C Terraform will not know what this value is until after it is applied.
#D This value is hidden because it is sensitive.
#E These values are known at plan time and are not sensitive, so they are displayed.
#F To save space we're skipping a bunch of the listed attributed.
#G Terraform displays a summary once the plan is complete.
#H Terraform is giving us a warning because we did not save the plan to a file, so Terraform may not be able to replicate it perfectly.

```

**Is Command Aur Output Ki Har Satar Aur Nishanat (#A Se #H) Ki Tafseel:**

* **`$ terraform plan`:** Yeh woh command hai jo hum ne bina `-out` flag ke chalayi — yani yeh aik **speculative plan** hai.
* **`Terraform used the selected providers...` aur `+ create #A`:** Shuru mein **Terraform** nishanat ki chabi (legend) batata hai. Musannif ki wazahat (`#A`): kyunke yeh bilkul pehli baar chal raha hai aur pehle se koi **resource** mojood nahi, is liye is mansoobay mein sirf **`+ create`** (naya banane) ka nishan hai.
* **`Terraform will perform the following actions: #B`:** Is ke neeche tamam **resources** ki fehrist hai jo banne wale hain. Musannif ki aham wazahat (`#B`): `destroy` mode plans ke ilawa baqi tamam plans mein sab se **oopar** likha hua amal sab se **aakhir** mein chalega (aur neeche wala pehle).
* **Pehla resource `tls_cert_request.child_request["bravo.example.com"]`:**
* `+ resource "tls_cert_request" "child_request" {`: Shuru mein `+` batata hai ke yeh poora **resource** naya ban raha hai.
* `+ key_algorithm = (known after apply) #C`: Musannif ki wazahat (`#C`): **Terraform** ko abhi mansoobay ke waqt iski qeemat nahi pata; jab **apply** chal kar chabi aur darkhwast ban jayegi tabhi yeh qeemat samne aayegi.
* `+ private_key_pem = (sensitive value) #D`: Musannif ki wazahat (`#D`): yeh aik raazdar (**sensitive**) maloomat hai (kyunke yeh **private key** hai), is liye **Terraform** ne hifazat ke liye isay screen par chhupa diya hai.
* `+ subject { #E` ... `+ common_name = "example.com" #E` ... `+ organization = "Terraform in Depth" #E`: Musannif ki wazahat (`#E`): yeh qeematein mansoobay ke waqt (`plan time`) hi maloom hain aur raazdar (**sensitive**) bhi nahi hain, is liye yeh saaf saaf dikhayi ja rahi hain.
* `+ truncated attribute list #F`: Musannif ki wazahat (`#F`): kitab ke safhay aur jagah bachane ke liye baqi saare **attributes** yahan chhor diye gaye hain (asli terminal mein woh sab dikhai denge).


* **Baqi 10 resources:** Is fehrist mein kul **11 resources** gine ja sakte hain:
* 3 `tls_cert_request.child_request` (`bravo.example.com`, `charilie.example.com`, `example.com`)
* 3 `tls_locally_signed_cert.child_certificate` (`bravo.example.com`, `charilie.example.com`, `example.com`)
* 1 `tls_private_key.ca_key`
* 3 `tls_private_key.child_key` (`bravo.example.com`, `charilie.example.com`, `example.com`)
* 1 `tls_self_signed_cert.ca_cert`


* **`Plan: 11 to add, 0 to change, 0 to destroy. #G`:** Musannif ki wazahat (`#G`): jab poora mansooba ban jata hai toh aakhir mein **Terraform** khulasa (**summary**) dikhata hai — 11 cheezein naye sire se jori jayengi (`add`), 0 badli jayengi (`change`), aur 0 mitayi jayengi (`destroy`).
* **`─────────────────────────────────────────────────────────────────────────────`:** Yeh lambi lakeer khulasay ko neeche ki tanbeeh (**note**) se alag karti hai.
* **`Note: You didn't use the -out option... #H`:** Musannif ki wazahat (`#H`): kyunke hum ne `-out` flag de kar yeh plan file mein mehfooz nahi kiya, is liye **Terraform** khabardar kar raha hai ke agar aap abhi `terraform apply` chalayein ge toh yeh bilkul isi naqshay ki garantee nahi de sakta (kyunke beech ke chand second mein bhi cheezein badal sakti hain).

Halanke oopar se dekhne mein saaf maloom nahi hota, lekin musannif kehte hain ke is output ki aik tarteeb hoti hai. Agar aap terminal output ko **neeche se oopar** ki taraf padhein (jo **CLI** commands ka output padhne mein aam baat hai), toh aap ghor karein ge ke neeche woh **resources** hote hain jin ka kisi aur par koi **inhisaar (dependency)** nahi hota, aur oopar badhte hue woh aate hain jo **dependency** ke darakht mein gehre hote hain — yani neeche wale **resources** oopar walon se **pehle** banaye jate hain. *(Aik chhoti si bareek wazahat yaad rakhna faiday-mand hai: is chhapi hui misal mein `terraform` ne resources ko huroof-e-tahajji yani `a, b, c` ke hisaab se group karke dikhaya hai, is liye `tls_self_signed_cert.ca_cert` list mein `tls_private_key.ca_key` ke neeche chhapa hai; magar asli **DAG** tarteeb mein pehle `ca_key` aur teeno `child_key` banengi, phir `ca_cert` aur `child_request`, aur sab se aakhir mein `child_certificate`!)*

Aik bohat aham baat zehen mein rakhein: yeh jo text terminal par dikhta hai, yeh sirf mansoobay ki aik tasveer/jhalki (**representation**) hai. Jab aap mansoobay ko `.tfplan` file mein save karte hain ya seedha `terraform apply` marhalay ko bhejte hain, toh aap **mukammal (full) plan** mehfooz kar rahe hote hain. Lekin woh `.tfplan` file insaan ke padhne ke qabil nahi hoti: us ke andar sirf **binary data** (0 aur 1 wala machine code) bhara hota hai jisay sirf **Terraform** khud hi samajh sakta hai. Yehi wajah hai ke insaani aankhon se mansoobay ko padhne ke liye hum `terraform plan` ke output ke sath sath `terraform graph` aur `terraform show` jaisi commands par bharosa karte hain.

---

### 5.3.1 Planning Modes

**Terraform** mansoobay ke teen alag alag tareeqay (**planning modes**) hote hain:

* **`default`** (aam ya tay-shuda tareeqa)
* **`destroy`** (sab kuch mitane wala tareeqa)
* **`refresh-only`** (sirf **state** taaza karne wala tareeqa)

Yeh teeno modes alag alag qism ke mansoobay aur bilkul mukhtalif nateeje paida karte hain, halanke andar se kaam karne ka tareeqa taqreeban aik hi hota hai.

**`default` planning mode** (musannif mazaaq mein kehte hain ke isay koi zyada shandaar naam milna chahiye tha!) woh mode hai jisay aap zyadatar waqt istemal karein ge. Naam se hi zahir hai ke jab tak aap khud koi doosra mode na batayein, hamesha yahi chalta hai. Is poori kitab mein jab bhi planning ka zikr hota hai, toh aam tor par matlab yahi mode hota hai (jab tak alag se koi aur naam na liya jaye).

**`destroy` planning mode** aap tab chalate hain jab aap us khaas **Terraform configuration** ke zariye lagaye gaye tamam **infrastructure** ko gira kar khatam (`tear down`) karna chahte hon. Is mode ko chalane ke liye plan command ke sath `-destroy` flag lagaya jata hai, jaise:

```bash
terraform plan -out=destroy.tfplan -destroy

```

**Terraform** ke sab se bade faidon mein se aik yeh hai ke aap **development environments** bohat tezi se bana sakte hain — aur jaise jaise aap **Terraform** ke sath zyada kaam karein ge, aap apne development chakkar mein yeh **destroy plans** kaafi aksar chalate hue khud ko payein ge (taake test karne ke baad cheezein saaf ki ja sakein aur bill na bane).

Ab hum isay apne **TLS module** par chalte hue dekhte hain. Pichli misalon ki tarah yahan bhi safhay bachane ke liye attributes chhote (`truncate`) kiye gaye hain. *(Aik chhoti si baat: oopar wale paragraph mein musannif ne file ka naam `destroy.tfplan` likha tha, jabke neeche **Listing 5.3** ki command mein file ka naam `destroy.plan` likha hai — hum ne dono bilkul waise hi rakhe hain.)*

#### Listing 5.3 Destroy Plan Execution

**Kahan Aur Kaise Chalani Hai:**

* Usi `tls-example/` folder mein jayein jahan **Listing 5.1** ka `main.tf` rakha hai.
* Is se pehle `terraform apply` chala kar woh tamam 11 **resources** banaye ja chuke hon (tabhi aapki `state` file mein un ke IDs honge aur **Terraform** unhein refresh karke destroy karne ka plan bana sakega).
* Terminal mein neeche di gayi command chalayein.

```text
$ terraform plan -destroy -out=destroy.plan

tls_private_key.child_key["charilie.example.com"]: Refreshing state... [id=0338f1f23ab58b83e877d55b841552f13702f7b6] #A
tls_private_key.child_key["example.com"]: Refreshing state... [id=a2c8fa2c3a818ba5ef4d99a7a51f751e029cfd15] #B
tls_private_key.child_key["bravo.example.com"]: Refreshing state... [id=df0cff0803f57bf5eb1380531b6178eac6cb19ae]
tls_private_key.ca_key: Refreshing state... [id=95620e32b90ced2c05168a07a25ec75a0af0b983]
tls_self_signed_cert.ca_cert: Refreshing state... [id=117817192417241439818976748081836574055]
tls_cert_request.child_request["example.com"]: Refreshing state... [id=accc4eb462d733ff3bedb71a66f3777ce3492854]
tls_cert_request.child_request["bravo.example.com"]: Refreshing state... [id=dd2cee83947cd28e4ab196d2092e3ce7f83a4ee5]
tls_cert_request.child_request["charilie.example.com"]: Refreshing state... [id=033387e9bf462ef1e38144a86cf5db1ff5a1932b]
tls_locally_signed_cert.child_certificate["example.com"]: Refreshing state... [id=258074287008428441024989806985225872849]
tls_locally_signed_cert.child_certificate["charilie.example.com"]: Refreshing state... [id=217404218134389469028230247658658593694]
tls_locally_signed_cert.child_certificate["bravo.example.com"]: Refreshing state... [id=88882504996108895505660070803996339310]

Terraform used the selected providers to generate the following execution
plan. Resource actions are indicated with the following symbols:
- destroy #C

Terraform will perform the following actions:

  # tls_cert_request.child_request["bravo.example.com"] will be destroyed
- resource "tls_cert_request" "child_request" {
  - id               = "dd2cee83947cd28e4ab196d2092e3ce7f83a4ee5" -> null #D
  - key_algorithm    = "ECDSA" -> null #D
  - private_key_pem  = (sensitive value) -> null #D

- truncated attribute list #E
    }

  # tls_cert_request.child_request["charilie.example.com"] will be destroyed
- resource "tls_cert_request" "child_request" {
  - truncated attribute list
    }

  # tls_cert_request.child_request["example.com"] will be destroyed
- resource "tls_cert_request" "child_request" {
  - truncated attribute list
    }

  # tls_locally_signed_cert.child_certificate["bravo.example.com"] will be destroyed
- resource "tls_locally_signed_cert" "child_certificate" {
  - truncated attribute list
    }

  # tls_locally_signed_cert.child_certificate["charilie.example.com"] will be destroyed
- resource "tls_locally_signed_cert" "child_certificate" {
  - truncated attribute list
    }

  # tls_locally_signed_cert.child_certificate["example.com"] will be destroyed
- resource "tls_locally_signed_cert" "child_certificate" {
  - truncated attribute list
    }

  # tls_private_key.ca_key will be destroyed
- resource "tls_private_key" "ca_key" {
  - truncated attribute list
    }

  # tls_private_key.child_key["bravo.example.com"] will be destroyed
- resource "tls_private_key" "child_key" {
  - truncated attribute list
    }

  # tls_private_key.child_key["charilie.example.com"] will be destroyed
- resource "tls_private_key" "child_key" {
  - truncated attribute list
    }

  # tls_private_key.child_key["example.com"] will be destroyed
- resource "tls_private_key" "child_key" {
  - truncated attribute list
    }

  # tls_self_signed_cert.ca_cert will be destroyed
- resource "tls_self_signed_cert" "ca_cert" {
  - truncated attribute list
    }

Plan: 0 to add, 0 to change, 11 to destroy. #F


#A Plans start with a Refresh. This wasn't visible in the first plan we ran this chapter because there wasn't anything to refresh.
#B Refreshes look for changes in the resources that may have occurred outside of Terraform.
#C Since this is a destroy mode plan Terraform is only going to use the Destroy action.
#D Since Terraform is delete the resources it expects their values to be removed.
#E Just like in other examples, we're going to truncate the attribute lists for readability.
#F For this plan the summary only includes destroy actions.

```

**Is Command Aur Output Ki Har Satar Aur Nishanat (#A Se #F) Ki Tafseel:**

* **`$ terraform plan -destroy -out=destroy.plan`:** `-destroy` flag ne **Terraform** ko mitane wala mansooba banane ka hukum diya, aur `-out=destroy.plan` ne usay `destroy.plan` file mein mehfooz kar diya (isi liye aakhir mein `-out` wali warning nahi aayi!).
* **11 `Refreshing state...` lines (`#A` aur `#B`):**
* Musannif ki wazahat (`#A`): tamam plans pehle aik **Refresh** se shuru hote hain. **Listing 5.2** mein yeh is liye nahi dikha tha kyunke tab `state` khali thi aur refresh karne ke liye kuch maujood hi nahi tha.
* Musannif ki wazahat (`#B`): **Refresh** yeh check karta hai ke kahin **Terraform** ke bahar (haath se ya kisi aur tool se) un **resources** mein koi tabdeeli toh nahi ki gayi. Har satar ke aakhir mein `[id=...]` us asli **resource** ki munfarid pehchan (**ID**) dikha raha hai.


* **`- destroy #C`:** Musannif ki wazahat (`#C`): kyunke yeh `destroy` mode ka plan hai, is liye sirf minus (`-`) yani **`destroy`** ka nishan aur amal istemal ho raha hai.
* **`# tls_cert_request.child_request["bravo.example.com"] will be destroyed`:**
* `- resource "tls_cert_request" "child_request" {`: Minus (`-`) ka matlab yeh poora **resource** mitne wala hai.
* `- id = "dd2cee83947cd28e4ab196d2092e3ce7f83a4ee5" -> null #D`
* `- key_algorithm = "ECDSA" -> null #D`
* `- private_key_pem = (sensitive value) -> null #D`
* Musannif ki wazahat (`#D`): kyunke **Terraform** in **resources** ko mita raha hai, is liye teer (`->`) dikha raha hai ke un ki tamam qeematein khatam ho kar `null` (khali) ho jayengi.
* `- truncated attribute list #E`: Musannif ki wazahat (`#E`): padhne mein aasani ke liye baqi attributes chhor diye gaye hain.


* **Baqi 10 resources:** Isi tarah baqi 2 `child_request`, 3 `child_certificate`, `ca_key`, 3 `child_key`, aur `ca_cert` sab ke sab mitaye jane ke liye fehrist mein shamil hain.
* **`Plan: 0 to add, 0 to change, 11 to destroy. #F`:** Musannif ki wazahat (`#F`): is khulasay mein sirf **destroy** ke 11 kaam shamil hain — na kuch add hoga aur na kuch change.

Jaisa ke aap dekh sakte hain, yeh aam plan se bohat milta julta hai; sab se bada farq sirf yeh hai ke **resources** banne ke bajaye mitaye ja rahe hain. Shuru mein jo dher saari maloomat ki talash (`data lookups`) hui hai, woh asal mein **refresh** hai taake **Terraform** apni mehfooz **state** aur asli **infrastructure** ke darmiyan kisi bhi farq (ya **drift**) ko pehchan sakay.

Aam (`default`) planning mode ki tarah yahan bhi kam **inhisaar (dependencies)** wale **resources** neeche rakhe gaye hain. **Lekin farq yeh hai** ke mitate waqt **resources** banne wali tarteeb ke bilkul **ultay (opposite order)** mein mitaye jate hain! Bacchon ki tarah samjho: agar aap ne pehle neev (bunyaad) rakhi, phir deewarein banayin, phir chhat dali — toh todte waqt aap pehle neev nahi nikal sakte! Pehle chhat toote gi, phir deewarein, aur sab se aakhir mein neev. Isi liye musannif ne **AWS** ki haqeeqi misal di hai: agar aap kisi **resource** ko us cheez se pehle mita dein jo us par munhasir hai toh **error** aa jata hai — jaise aap kisi **AWS Virtual Private Cloud (VPC)** ko tab tak nahi mita sakte jab tak aap ne us ke andar mojood **subnets** ko pehle delete na kar diya ho.

Teesra mode **`refresh-only` planning mode** hai, jis ka istemal thoda khaas aur mehdood (`niche`) hai. Isay us waqt chalaya jata hai jab aap asli **infrastructure** mein koi tabdeeli kiye bina sirf apni **local state** ko update karna chahte hon. Is mode mein shuruati maloomat ki talash (`initial lookups` / refresh) zaroor hoti hai, magar uske baad koi aur tabdeeli nahi ki jati. Kyunke `default` aur `destroy` modes bhi khud refresh chalate hain, is liye taaza mansoobay banane ke liye is mode ki zaroorat nahi padti. Bara farq yahi hai ke yeh sirf refresh karke ruk jata hai aur aage koi tabdeeli nahi karta. Yeh tab kaam aata hai jab aapko pata ho ke kisi ne **infrastructure** mein haath se (`manual`) tabdeeliyan kar di hain ya jab aap **state drift** (state aur asli haalat ka farq) pakadna chahte hon — is par agle baab mein mazeed baat hogi.

---

### 5.3.2 Replace (Previously Known as Taint)

Kai baar aisa hota hai ke aapko **infrastructure** ke kisi aik hissay ko mita kar bilkul naya lagana (`replace`) padta hai. Misal ke tor par ho sakta hai aapka koi **database** kharab (**corrupted**) ho gaya ho, ya aap ne testing ke dauran (umeed hai **development environment** mein!) kisi **virtual machine** par haath se koi tabdeeliyan kar di hon aur ab us ki jagah aik bilkul taaza aur saaf **instance** lagana chahte hon. **Terraform** aapko yeh sahulat deta hai ke aap khaas **resources** ko nishana bana kar badalwa sakein taake aapko yeh kaam haath se na karna pade.

Iska sab se behtareen tareeqa yeh hai ke **`-replace`** flag ke sath aik naya plan banayein, aur **apply** karne se pehle us plan aur us se padne wale tamam asraat (**repercussions**) ko ghor se dekh lein. Aap aik hi plan mein jitni baar chahein `-replace` flag laga sakte hain, jis se aap aik hi baar mein kai saare **resources** badalwa sakte hain.

Yeh yaad rakhna bohat zaroori hai ke `-replace` flag shayad sirf aik **resource** ka naam le, lekin uski tabdeeli ke asraat aksar us aik **resource** se kahin aage doosre jude hue **resources** tak pahunch jate hain! Isay dikhane ke liye hum dekhte hain ke agar hum apne **TLS module** mein se aik **private key** ko replace karein toh kya hota hai. Aik chhota magar behad zaroori nuqta: command chalate waqt **resource address** ko hamesha **single quotes (`'...'`)** ke andar rakhein taake aapka **shell** (terminal) uske andar mojood brackets `[]` ya double quotes `""` ko ghalat na samajh le.

#### Listing 5.4 Replace Plan Execution

**Kahan Aur Kaise Chalani Hai:**

* Usi `tls-example/` directory mein jayein jahan **Listing 5.1** ka code rakha hai aur jahan `terraform apply` ke baad tamam 11 **resources** pehle se mojood hon.
* Terminal mein neeche di gayi command chalayein.

```text
$ terraform plan -replace 'tls_private_key.child_key["charilie.example.com"]' #A

tls_private_key.child_key["example.com"]: Refreshing state... [id=938ed55a0b4b79de19515e4786ef132bb74a0d61] #B
tls_private_key.child_key["charilie.example.com"]: Refreshing state... [id=c3aa6b04762e95df38fe3db11a844e3c5461dfa9] #B
tls_private_key.ca_key: Refreshing state... [id=044212e8419b555765ab31e0ba95a82618668b40] #B
tls_private_key.child_key["bravo.example.com"]: Refreshing state... [id=d0ab07eef6f7c558ac18ab7693221b9b628dc90d] #B
tls_self_signed_cert.ca_cert: Refreshing state... [id=69838284311976884473259975997369053150] #B
tls_cert_request.child_request["charilie.example.com"]: Refreshing state... [id=8e90ba484854ed7477646b4a15c3f1a56a1f66f2] #B
tls_cert_request.child_request["bravo.example.com"]: Refreshing state... [id=e5c98bec8c2df7f52f5d232d862b6ad16d492c96] #B
tls_cert_request.child_request["example.com"]: Refreshing state... [id=35c5f93644b2aa5c801319a3db024a3da11148e4] #B
tls_locally_signed_cert.child_certificate["bravo.example.com"]: Refreshing state... [id=294785322744421134703580347777726746148] #B
tls_locally_signed_cert.child_certificate["example.com"]: Refreshing state... [id=4660488490603684127476228986009749958] #B
tls_locally_signed_cert.child_certificate["charilie.example.com"]: Refreshing state... [id=24813774051315396104451485743251799830] #B

Terraform used the selected providers to generate the following execution
plan. Resource actions are indicated with the following symbols:
-/+ destroy and then create replacement #C

Terraform will perform the following actions:

  # tls_cert_request.child_request["charilie.example.com"] must be replaced #D
-/+ resource "tls_cert_request" "child_request" { #E
      ~ cert_request_pem = <<-EOT #F
            -----BEGIN CERTIFICATE REQUEST-----
            MIHaMIGKAgEAMDMxGzAZBgNVBAoTElRlcnJhZm9ybSBpbiBEZXB0aDEUMBIGA1UE
            AxMLZXhhbXBsZS5jb20wTjAQBgcqhkjOPQIBBgUrgQQAIQM6AASXBlt4uRJnsB6G
            cmmDisA8EcP/2XWMGJqTuD4kA/tzc9fpu7xnqTJl3jYD5AgxGizFdxsFhtIslKAA
            MAoGCCqGSM49BAMCAz8AMDwCHB59NX3D7M4JTazjlpOdjbcEmidilx2/01570oYC
            HCaps8M9e/vnlWgzKdXlhYpWddyvCG7upMiLMoo=
            -----END CERTIFICATE REQUEST-----
        EOT -> (known after apply)
      ~ id               = "8e90ba484854ed7477646b4a15c3f1a56a1f66f2" -> (known after apply)
      ~ key_algorithm    = "ECDSA" -> (known after apply)
      ~ private_key_pem  = (sensitive value) # forces replacement

        # (1 unchanged block hidden) #G
    }

  # tls_locally_signed_cert.child_certificate["charilie.example.com"] must be replaced
-/+ resource "tls_locally_signed_cert" "child_certificate" {
      ~ truncated attribute list
    }

  # tls_private_key.child_key["charilie.example.com"] will be replaced, as requested #H
-/+ resource "tls_private_key" "child_key" {
      ~ truncated attribute list
    }

Plan: 3 to add, 0 to change, 3 to destroy. #I

─────────────────────────────────────────────────────────────────────────────

Note: You didn't use the -out option to save this plan, so Terraform can't #J
guarantee to take exactly these actions if you run "terraform apply" now.

#A The replace flag lets us specify a resource to destroy and recreate.
#B Terraform is running the refresh here.
#C For this plan we have the recreate action.
#D Although this isn't the resource we specified it has to be replaced as part of our change.
#E The -/+ signifies that this resource is being recreated.
#F The tilde lets us know that this value is going to change.
#G Terraform hides anything that will remain the same. Since we aren't changing the subject block it gets hidden.
#H This is the resource we wanted to replace. It's at the bottom of the plan because it's the first action to take place.
#I The summary includes the resources erases and the ones created.
#J We didn't save this to disk so Terraform is giving us this warning again.

```

**Is Command Aur Output Ki Har Satar Aur Nishanat (#A Se #J) Ki Tafseel:**

* **`$ terraform plan -replace 'tls_private_key.child_key["charilie.example.com"]' #A`:** Musannif ki wazahat (`#A`): `-replace` flag humein aik makhsoos **resource** batane deta hai jisay pehle mita kar dobara banaya jaye. Ghor karein ke poora pata single quotes (`'...'`) mein band hai.
* **11 `Refreshing state...` lines (`#B`):** Musannif ki wazahat (`#B`): **Terraform** yahan tamam 11 **resources** ki taaza jaanch (**refresh**) chala raha hai.
* **`-/+ destroy and then create replacement #C`:** Musannif ki wazahat (`#C`): is mansoobay mein dobara banane (**recreate**) ka amal ho raha hai — yani pehle purani cheez mitayegi (`-`) aur phir uski jagah nayi banegi (`+`).
* **`# tls_cert_request.child_request["charilie.example.com"] must be replaced #D`:** Musannif ki wazahat (`#D`): halanke hum ne is **resource** ka naam command mein nahi diya tha, lekin kyunke yeh `child_key["charilie.example.com"]` par munhasir hai, is liye hamari tabdeeli ke nateeje mein isay bhi laazmi replace karna padega!
* **`-/+ resource "tls_cert_request" "child_request" { #E`:** Musannif ki wazahat (`#E`): `-/+` ka nishan zahir karta hai ke yeh **resource** mita kar dobara banaya ja raha hai.
* **`~ cert_request_pem = <<-EOT ... EOT -> (known after apply) #F`:**
* Musannif ki wazahat (`#F`): **`~` (tilde)** nishan batata hai ke yeh qeemat badalne wali hai.
* `<<-EOT` se `EOT` tak kai satron wali poori mojooda **certificate request** (PEM text) dikhayi gayi hai, aur `-> (known after apply)` batata hai ke nayi darkhwast **apply** hone ke baad hi maloom hogi.


* **`~ id = "8e90ba484854ed7477646b4a15c3f1a56a1f66f2" -> (known after apply)`:** Purani ID badal kar apply ke baad nayi banegi.
* **`~ key_algorithm = "ECDSA" -> (known after apply)`:** Nayi value apply ke baad tay hogi.
* **`~ private_key_pem = (sensitive value) # forces replacement`:** Yeh **attribute** raazdar hai is liye chhupa hai, aur aakhir ka comment `# forces replacement` saaf wajah bata raha hai ke isi **private key** ke badalne ne is poori darkhwast ko replace hone par majboor kiya!
* **`# (1 unchanged block hidden) #G`:** Musannif ki wazahat (`#G`): **Terraform** un cheezon ko chhupa deta hai jo bilkul nahi badal rahin. Kyunke hum `subject` block mein koi tabdeeli nahi kar rahe thay, is liye woh chhupa diya gaya.
* **`# tls_locally_signed_cert.child_certificate["charilie.example.com"] must be replaced`:** Yeh `child_request` par munhasir tha, is liye zanjeer mein yeh bhi replace hoga (baqi attributes `~ truncated attribute list` kar ke chhupaye gaye hain).
* **`# tls_private_key.child_key["charilie.example.com"] will be replaced, as requested #H`:** Musannif ki wazahat (`#H`): yeh wahi **resource** hai jisay hum ne command mein badalne ki darkhwast ki thi (`as requested`). Yeh mansoobay mein sab se **neeche** hai kyunke sab se **pehle** yahi kaam anjam payega!
* **`Plan: 3 to add, 0 to change, 3 to destroy. #I`:** Musannif ki wazahat (`#I`): khulasay mein mitaye jane wale aur naye banne wale dono **resources** gine jate hain — yani aik **private key** ko replace karne ki koshish mein kul **3 resources** mitein ge aur **3** naye banein ge!
* **`Note: You didn't use the -out option... #J`:** Musannif ki wazahat (`#J`): hum ne isay disk par save nahi kiya, is liye **Terraform** dobara wahi warning de raha hai.

Dekha aap ne? Sirf aik **private key** badalne se kul teen **resources** mita kar dobara banaye jate hain. Yahan **Terraform** bohat madadgari ke sath dikhata hai ke in **resources** ke **attributes** par kya asar padega — kuch waisi ki waisi rehti hain, jabke doosri is update ke hissay ke tor par badal jati hain.

**Purana tareeqa kyun chhor diya gaya:** Yeh `-replace` flag **Terraform v0.15.2** mein shamil kiya gaya tha. Us se pehle aapko `terraform taint` command chalani padti thi. Yeh `terraform taint` command abhi sirf purani mutabiqat (**backward compatibility**) ke liye mojood hai, lekin **deprecated** (matrook) ho chuki hai — jis ka matlab hai ke aane wale versions mein isay hata diya jayega.

**`terraform taint` ka bada nuqsaan (`trade-off`):** Iska masla yeh hai ke yeh aapko koi aisa plan dikhaye bina (jis se aap tabdeeli ke asraat dekh sakein) seedha aur foran aapki **`state`** badal deti hai! State badalne se pehle `terraform taint` ke nateeje test karna taqreeban namumkin hota hai. Is liye isay chalane ki koi achhi wajah nahi hai — hamesha `-replace` flag ke sath `terraform plan` hi istemal karna chahiye.

---

### 5.3.3 Resource Targeting

Musannif is hissay ka aaghaz aik sakht **tanbeeh (warning)** se karte hain: **resource targeting** sirf bohat hi ghair-mamooli (**exceptional**) halaat mein istemal honi chahiye, aur yeh koi aisi cheez nahi jis par aap rozmarra ke aam kaam mein bharosa karein. Aise **Terraform modules** jin ko chalane ke liye **resource targeting** ki zaroorat pade, aik bohat bada ghalat design (**massive antipattern**) hain — kyunke iska matlab hota hai ke aap us module ko baqi aam modules ki tarah seedha istemal nahi kar sakte. Musannif apna zati tajurba batate hain ke apne poore career mein **development** ke maqasid ke ilawa unhein kabhi isay istemal karne ki koi jaiz wajah nahi mili. Afsos ki baat yeh hai ke kabhi kabhar **Terraform** apne kuch **error messages** mein **resource targeting** ki maloomat dikha deta hai — lekin haqeeqat mein agar aapko woh message nazar aaye toh iska matlab hai ke aapke paas doosre asal masail hain jinhein hal karna hai, aur aapko un se bach nikalne ke liye **resource targeting** ka sahara nahi lena chahiye.

Is tanbeeh ke baad ab dekhte hain ke **resource targeting** hoti kya hai. Yeh **Terraform** ki aik aisi khoobi hai jo aapko yeh batane deti hai ke aik **Terraform plan** mein aap kin khaas **resources** par tawajjah dena chahte hain, taake **Terraform** sirf unhein badalne ke liye zaroori tabdeeliyan banaye. Misal ke tor par agar aapke paas koi aisa module hai jo aik **web service** banata hai, toh aap sirf **`load balancer`** ko tabdeeli ke liye target kar sakte hain. Agar **Terraform** ko **`load balancer`** ke kisi aur zaroori **dependent resource** ko badalna pada toh woh usay bhi badal dega, magar baqi kisi cheez ko nahi chhuyega.

**Iska bunyadi istemal:** Masail ko pakadna aur theek karna (**debugging**). Agar kisi ne **Terraform** ke bahar kisi **resource** mein haath se tabdeeli kar di ho, toh ho sakta hai aap aisi halat mein phans jayein jahan **Terraform** koi sahih plan na bana sake. Us waqt aap shayad sirf un badle hue **resources** ko target karke unhein wapas us halat mein la sakte hain jahan **Terraform** theek se chal sake.

**Aik aur aam istemal:** Jab kisi **developer** ko pata ho ke koi tabdeeli bohat zyada waqt legi, toh woh chhote hisson (**batches**) mein target karke kaam karta hai. Halanke yeh kuch had tak aam baat hai, magar yeh is baat ki nishani hai ke aapka project bohat zyada bada ho chuka hai aur usay chhote tukron mein baant dena chahiye. Is mozoo par **baab 9 (chapter 9)** mein mazeed baat hogi.

---

### 5.3.4 Disabling Refresh

**Terraform plan** banate waqt aapke paas yeh ikhtiyar hota hai ke **`-refresh=false`** flag de kar **refresh** marhalay ko chhor (**skip**) dein. Yeh taqreeban **`-refresh-only`** flag ka bilkul ulat (**opposite**) hai.

Musannif kehte hain ke is flag ko istemal karte waqt sath aik bohat bada **`DANGER` (khatra)** board laga hona chahiye! **State** ko refresh na karne ka matlab hai ke chalte waqt aapke mansoobay ke paas sab se taaza maloomat nahi hogi. Agar aap isay istemal karte hain, toh **`apply`** runs ke nakam (**fail**) hone ki poori umeed rakhein.

Sirf aik hi waqt aisa ho sakta hai jab yeh flag istemal karna jaiz lage: jab aap kisi **development environment** mein kaam kar rahe hon aur pakka jaante hon ke tabdeeliyan karne wale akele sirf aap hi hain. Us halat mein apna **development cycle** tez karne ke liye isay chalane ka dil kar sakta hai. Lekin musannif phir bhi **ehtiyat** ka mashwara dete hain — kyunke agar aap us mahaul mein kaam karne wale akele insaan hon tab bhi yeh mumkin hai ke jis system par aap kaam kar rahe hain us ki androoni **automation** aapki la-ilmi mein cheezein badal de!

---

### 5.3.5 `terraform refresh` Command

Aapke **infrastructure** mein koi bhi tabdeeli kiye bina **state file** ko update karne ke do tareeqon mein se aik tareeqa **`terraform refresh`** command hai. Yeh behad khatarnak command hai kyunke yeh aapki **state** update karne se pehle aapko tabdeeliyon ki tasdeeq (**validate**) karne ki ijazat nahi deti. **`terraform refresh`** command **deprecated** (matrook) ho chuki hai aur sirf purani mutabiqat (**backward compatibility**) ke liye mojood hai — lekin internet par **Terraform state** refresh karne ka tareeqa search karein toh aksar sab se pehla nateeja yahi command aati hai! **Terraform documentation** ki tamam tanbeehon ke bawajood log ab bhi isay istemal kar lete hain.

**Yeh command kaise tabahi macha sakti hai — aik asli misal:** Socho ke jis **provider** ke sath aap kaam kar rahe hain, us ke **credentials** (login chabiyan/password) ki muddat khatam (**expire**) ho jaye. Jab `terraform refresh` chalta hai aur **login (authenticate)** nahi kar pata, toh is baat ka imkaan hota hai ke **Terraform** us **provider** ke tamam **resources** ko gayab (**missing**) samajh le, aur unhein aapki **state** se hi nikal de! Us ke baad aane wali runs mein aapka code pehle se mojood **resources** ko update karne ke bajaye un ki jagah bilkul naye **resources** banane ki koshish karega.

**Behtar aur mehfooz tareeqa:** Agar aapko kabhi kisi **resource** ko chhue bina sirf apni **state** update karni ho, toh **`terraform apply –refresh-only`** chalayein. *(Chhoti si baat: kitab ke matan mein yahan lamba dash `–refresh-only` chhapa hai; terminal mein chalate waqt aam chhota dash `-refresh-only` likha jata hai.)* `terraform refresh` ke bar-aks, yeh command pehle aapko batati hai ke woh kya badalne wali hai aur aapki manzoori (**approval**) mangti hai. Is se aap un tabdeeliyon ki jaanch kar sakte hain aur kisi bhi **error** se pehle hi bach sakte hain.

Ab apni **TLS** misal par wapas chalte hain. Agar hum `main.tf` mein apne idaare (`organization`) ka naam `"Terraform in Depth"` se badal kar `"OpenTofu in Depth"` kar dein, toh is se aam mansoobay mein aik tabdeeli nazar aani chahiye. Lekin agar hum isay **`refresh-only`** mode mein chalayein, toh **Terraform** code ki us tabdeeli ko nazar-andaz kar deta hai.

#### Listing 5.5 Refresh-Only Plan

**Kahan Aur Kaise Chalani Hai:**

* Usi `tls-example/` directory mein jayein jahan 11 **resources** pehle se apply ho chuke hon aur `state` mein maujood hon.
* `main.tf` khol kar `organization` ki value `"Terraform in Depth"` se badal kar `"OpenTofu in Depth"` kar ke file save kar lein.
* Terminal mein neeche di gayi command chalayein.

```text
$ terraform plan -refresh-only #A

tls_private_key.ca_key: Refreshing state... [id=4c9b44687d30a59610287574ea4efccbfda02f52] #B
tls_private_key.child_key["bravo.example.com"]: Refreshing state... [id=8ec2521d90a08a519a726f138b19199d6ed6437a] #B
tls_private_key.child_key["charilie.example.com"]: Refreshing state... [id=435155292c21a131097fcceb9a766e665f2f8ebc] #B
tls_private_key.child_key["example.com"]: Refreshing state... [id=9d9c8317f875a36b5bc57e670fd47635492d2d68] #B
tls_cert_request.child_request["charilie.example.com"]: Refreshing state... [id=a2cf771109b74a9aac1f5e53e6315541b6f0ce87] #B
tls_self_signed_cert.ca_cert: Refreshing state... [id=12130143203772277739991525625097530930] #B
tls_cert_request.child_request["example.com"]: Refreshing state... [id=7167dd2d7a84a0e93649fe8da51d4a09242f41c1] #B
tls_cert_request.child_request["bravo.example.com"]: Refreshing state... [id=8a9ed6e21bdf631b6fa5eae4ee1a19054b18c83f] #B
tls_locally_signed_cert.child_certificate["charilie.example.com"]: Refreshing state... [id=261354429775196687330090384346558832041] #B
tls_locally_signed_cert.child_certificate["example.com"]: Refreshing state... [id=197151303769940224413374914269052138442] #B
tls_locally_signed_cert.child_certificate["bravo.example.com"]: Refreshing state... [id=69778434329272285339085853065384974027] #B

No changes. Your infrastructure still matches the configuration. #C

 #D

#A Run Terraform Plan in Refresh Only mode.
#B Terraform is checking to see if any resources have changed.
#C Terraform is letting us know there were no changes.
#D Terraform stops here. Even though we made changes to our code Terraform is ignoring them in this planning mode.

```

**Is Command Aur Output Ki Har Satar Aur Nishanat (#A Se #D) Ki Tafseel:**

* **`$ terraform plan -refresh-only #A`:** Musannif ki wazahat (`#A`): **Terraform Plan** ko **`Refresh Only`** mode mein chalaya gaya hai.
* **11 `Refreshing state...` lines (`#B`):** Musannif ki wazahat (`#B`): **Terraform** sabhi 11 **resources** (unke `[id=...]` ke zariye) ko check kar raha hai ke asli duniya mein un mein se kisi mein koi tabdeeli toh nahi hui.
* **`No changes. Your infrastructure still matches the configuration. #C`:** Musannif ki wazahat (`#C`): **Terraform** humein bata raha hai ke state ke muqablay mein bahar koi tabdeeli nahi mili.
* **Khali satar / rukawat (`#D`):** Musannif ki wazahat (`#D`): **Terraform** yahin ruk jata hai! Halanke hum ne apne code (`main.tf`) mein tabdeeli ki thi (`"OpenTofu in Depth"`), lekin is planning mode mein **Terraform** usay mukammal nazar-andaz kar deta hai kyunke us ka kaam sirf asli haalat ko `state` se milana hai.

Is sab ke bawajood hadsaat ho hi jate hain! Agle baab (**chapter 6**) mein hum baat karein ge ke apni **`state`** ko kaise sambhala aur mehfooz (**safeguard**) rakha jaye taake jab koi masla samne aaye toh aap wapas sab theek kar sakein.

---

### 5.3.6 Reviewing Plan Files With `terraform show`

**`terraform show`** aik bohat hi umdah aur chhoti si command hai jo aapko mehfooz ki gayi **Terraform plan** files ka jaiza lene deti hai. Yeh bilkul saada command hai aur sirf **plan file** ka raasta (**path**) apni daleel (**argument**) ke tor par leti hai. Misal ke tor par, usi folder mein jahan aapka code hai, agar aap pehle yeh command chalayein:

```bash
terraform plan -out test.tfplan

```

Aur us ke baad yeh command chalayein:

```bash
terraform show test.tfplan

```

* Pehli command `test.tfplan` naam ki **binary** plan file banati hai.
* Doosri command us file ko khol kar insaan ke padhne ke qabil aik saaf aur khoobsurat manzar (**human-readable display**) ki shakal mein screen par dikha deti hai.

Is command ka aik doosra faida bhi hai — jo shayad asli irade mein na tha magar bohat kaam ka hai: yeh **Terraform plan** files ko un ke **binary format** se **`JSON`** format mein badal sakti hai. Yeh us waqt behad mufeed sabit hota hai jab aap aise programs banana chahte hon jo **Terraform plans** ka khud jaiza lein, kyunke zyadatar programming zubanon mein **`JSON`** padhne ki sahulat pehle se mojood hoti hai. Yeh aik kaafi aala darjay (**advanced**) ka istemal hai jo rozmarra mein zyada samne nahi aata, magar agar kabhi aapko kisi program ke zariye khudkar tareeqay se **Terraform plans** check karne hon, toh yahi sab se aasan raasta hai.

## 5.4 Root-Level Module Input Variables

Kisi bhi **Terraform plan** ko badalne ka sab se aam tareeqa **root-level module input variables** ka istemal hai. Bilkul bacchon ki tarah samjho: jaise aapke paas cake banane ka aik hi saancha (code) ho, lekin kabhi us mein chocolate daal do aur kabhi vanilla — yeh **input variables** wahi alag alag ajza hain!

**Yeh kaam kaise karta hai (qadam-ba-qadam):**

1. Sab se pehle aapka code in **input variables** ko padhta hai.
2. Un ki wajah se banne wala **resource graph** badal jata hai (misal ke tor par agar aap ne `2` servers mangaaye hon toh graph mein 2 nodes banenge, agar `5` mangaaye hon toh 5).
3. Us ke baad **Terraform** us badle hue **resource graph** ko aapki **state** se milata hai aur usi ke mutabiq aik naya **plan** tayyar karta hai.

Yehi woh khoobi hai jis ki madad se **Terraform** bilkul **aik hi code** istemal karke mukhtalif mahaul (**environments**) — jaise `dev`, `staging`, aur `production` — bana sakta hai.

**Terraform modules** se yehi umeed rakhi jati hai ke unhein baar baar istemal karke alag alag **environments** banaye jayein ge. Is liye aapke **root-level module** ko aise **variables** bahar dikhane (**expose**) chahiyein jo **Terraform** ko batayein ke aik **environment** doosre se kaise mukhtalif hai. In mein aksar yeh cheezein shamil hoti hain:

* **Pehchan ki maloomat:** Jaise koi bunyadi domain (**base domain**) jisay **hostnames** banane ke liye istemal kiya jaye (maslan aik environment mein `dev.example.com` aur doosre mein `prod.example.com`).
* **Mukhtalif features ko chalu ya band karna:** Jab alag alag **environments** ko alag sahulatein chahiye hon.

**Haqeeqi duniya ki misal:** Musannif aik **SaaS company** ki misal dete hain jo apne gahakon (**customers**) ko apne software ke alag alag **clusters** bechti hai — bilkul jaise **Atlassian** company apne **Jira instances** bechti hai. Aisi company apne mukhtalif gahakon (**tenant environments**) ko sambhalne ke liye aik hi **Terraform module** istemal kar sakti hai. Us soorat mein **input variables** ki madad se kisi gahak ke liye koi feature **on** aur kisi ke liye **off** kiya jata hai.

**Root-level module** ke liye **input variables** set karne ke **Terraform** mein **chaar** alag tareeqay hain:

* **Interactive** (pooch kar value lena)
* **Command line flag** (`-var` laga kar dena)
* **Variable file** (alag file mein likh kar dena)
* **Environment variables** (system ke maholiyaati variables ke zariye)

---

### 5.4.1 Interactive

Jab aap `terraform plan` command chalate hain, toh **Terraform** ka bunyadi (**default**) rawaiya yeh hota hai ke jin **input variables** ka jawab usay kahin se nahi mila, woh un ke baray mein terminal par aap se seedha pooch leta hai. Is ka matlab yeh hai ke agar aap ne us **input variable** ko kisi aur tareeqay se set kar diya ho — yahan tak ke agar apne code mein hi us ki koi **default** value likh di ho — toh **Terraform** aap se us ka sawal nahi karega.

**Faida:** Testing ke dauran yeh rawaiya bohat mufeed ho sakta hai, khaas tor par us waqt jab aap qeematein baar baar badalne wale hon.

**Nuqsaan aur khatra:** Testing ke bahar (asli kaam mein) yeh tareeqa bohat masle khade kar sakta hai. Har baar deploy karte waqt insaanon par yeh bharosa karna ke woh kisi **environment** ki tamam values bina ghalti kiye theek type karein ge, aapki **pipeline** mein ghaltiyan daalne ka sab se aasan raasta hai! Aur **automated workflows** (jaise khudkar chalne wale **CI/CD** systems) mein toh yeh tareeqa bilkul mumkin hi nahi hota, kyunke wahan keyboard par baith kar type karne wala koi insaan nahi hota. Yahan tak ke testing mein bhi har baar baar wahi options type karna thaka dene wala aur uktahat bhara ho jata hai — is liye zyada aam tareeqa **variable files** ka istemal hai.

**Isay band kaise karein (aur kyun band karein):** **Interactive input** ko band karna mumkin hai, aur bohat se halaat mein musannif is ki sifarish bhi karte hain. Is ke liye `-input` flag ko `false` value ke sath diya jata hai:

```bash
terraform plan -input=false

```

* `terraform plan`: Mansooba banata hai.
* `-input=false`: **Terraform** ko sakhti se keh deta hai ke mujh se keyboard par koi sawal na poochna; agar koi zaroori **input** gayab ho toh ruk kar seedha **error** de do.

Yeh flag us waqt taqreeban lazmi hota hai jab aap **Terraform** ko **automated environments** ke andar chala rahe hon — is par **baab 7 (chapter 7)** mein mazeed tafseel se baat hogi.

---

### 5.4.2 Variable Flag

**Input variables** ko seedha **command line** par **`-var`** flag ke zariye bhi diya ja sakta hai. Aap jitne chahein utne variables dene ke liye is flag ko baar baar laga sakte hain. Musannif ki asli command:

```bash
terraform plan -var 'vpc=vpc-01234567890abcdef' -var 'num_instances=2'

```

**Yeh Command Kahan Aur Kaise Chalani Hai:**

* Apne us **Terraform** project wale folder mein jayein jahan aap ke code mein `vpc` aur `num_instances` naam ke do **input variables** pehle se banaye gaye hon (aur `terraform init` pehle chal chuka ho).
* Terminal mein oopar di gayi command chalayein.

**Is Command Ki Har Satar Aur Hissay Ki Aasan Tafseel:**

* `terraform plan`: Mansooba tayyar karne ka hukum.
* `-var 'vpc=vpc-01234567890abcdef'`: Pehla `-var` flag jo `vpc` naam ke variable ko `"vpc-01234567890abcdef"` value de raha hai. Yahan single quotes (`'...'`) is liye lagaye gaye hain taake shell usay seedha aik text ke tor par **Terraform** tak pahunchaye.
* `-var 'num_instances=2'`: Doosra `-var` flag jo `num_instances` variable ko `2` ki qeemat de raha hai.

**Faide:** Is tareeqay se aap poori command ko copy aur paste kar sakte hain ya apni **shell history** (purani commands ke record) se nikal kar jab chahein dobara chala sakte hain. Is se typing ki ghaltiyon (**typos**) ka imkaan kam ho jata hai aur command doosron ke sath share karna kahin zyada aasan ho jata hai.

**Nuqsaanat aur mushkilat:** Musannif batate hain ke `-var` flag mein kuch khaas khamiyan bhi hain:

* **Shell aur Terraform ke darmiyan takrao:** Kyunke aap yeh command aik **shell** (terminal) ke andar chala rahe hote hain, is liye aapko **shell** aur **Terraform** dono ki formatting ka khayal rakhna padta hai, jahan kabhi kabhar aapas mein takrao ho sakta hai.
* **Alag alag shells ka farq:** Agar aap **Linux** machine par kaam kar rahe hain aur apni command kisi **Windows** user ke sath share karein, toh aapko pata chalega ke dono jagah **quoting style** (single aur double quotes lagane ke tareeqay) alag hone ki wajah se command toot sakti hai ya rukawat dal sakti hai.
* **Sab se bada masla — peecheedah data types (`complex data types`):** `-var` flag **complex data types** (jaise bare objects, lists, ya maps) ko achhe se nahi sambhal pata! Aapko majbooran apni script mein **JSON objects** jaisa lamba text likhna padta hai, magar sath hi yeh fikar bhi karni padti hai ke sahih characters ko **escape** kaise karein (aur yeh **escape** karne ka tareeqa bhi **Windows** aur **Linux** par bilkul mukhtalif hota hai). Is ke ilawa aapko bina **syntax highlighting** (code editor ke rang-birange madadgar rangon) ke dher saara text type karna padta hai, jis se ghalti pakadna mushkil ho jata hai.

---

### 5.4.3 Variable Files

Apne **input variables** ki qeematein mehfooz rakhne ka sab se behtareen tareeqa **variable files** ka istemal hai. Yeh files **HashiCorp Configuration Language (HCL)** format ki aik thodi si mukhtalif shakal istemal karti hain. Ab tak aap ne jo **HCL** code dekha hai us ke bar-aks, in files mein koi **`blocks`** (jaise `resource { }` ya `variable { }`) nahi hote — balkay sirf saada **"key = value"** (naam barabar hai qeemat) ki satrein hoti hain.

**Aik aham pabandi:** In files mein aap sirf seedha aur sabit data (**literal data**) hi likh sakte hain — yani aap in ke andar koi **functions** ya data badalne wali koi **transformations** (jaise jorna, badalna, ya hisaab lagana) istemal nahi kar sakte. Is ke bajaye, aap kisi bhi **data type** (jaise **objects** aur **maps**) ko usi aam **syntax** mein likh sakte hain jis ke aap aadi hain, aur parameters ko **escape** karne ki bhi koi jhanjhat nahi hoti!

#### Listing 5.6 Variable File With HCL

**File Kahan Banani Hai Aur Kaise Chalani Hai:**

* Apne **Terraform** root module ke usi folder mein (jahan aapka `main.tf` aur `variables.tf` rakha ho) aik nayi file banayein, misal ke tor par `production.tfvars`.
* Neeche diya gaya code us file mein daal kar mehfooz kar lein. (Comment `#` **HCL** mein bilkul jaiz hai, is liye `#A` aur `#B` wale nishanat se bhi koi masla nahi hoga; chaho toh saaf rakhne ke liye sirf `# Production Data` rehne do.)
* Terminal mein us folder se `terraform plan -var-file=production.tfvars` chala kar is file ki qeematein load kar sakte hain.

```hcl
# Production Data #A
vpc           = "vpc-01234567890abcdef" #B
num_instances = 2

#A It's common to put a comment at the top of tfvar files.
#B Formatting, specifically indenting, is similar to other Terraform files.

```

**Is File Ki Har Satar Aur Nishanat (#A Aur #B) Ki Tafseel:**

* `# Production Data #A`: Yeh aik **comment** hai jo insaan ko samjhata hai ke yeh data `Production` mahaul ka hai. Musannif ki wazahat (`#A`): **tfvars** files ke bilkul oopar is tarah ka **comment** likhna aam riwaj hai (note: kitab ki comment mein `tfvar` likha hai).
* `vpc           = "vpc-01234567890abcdef" #B`: `vpc` variable ko aik **string** qeemat di ja rahi hai. Ghor karein ke `=` ke nishan ko neeche wali satar ke `=` ke bilkul seedh mein rakhne ke liye darmiyan mein izafi spaces dali gayi hain. Musannif ki wazahat (`#B`): is ki formatting — khaas kar barabar seedh (**indenting**) rakhna — bilkul doosri **Terraform** files jaisi hi hoti hai.
* `num_instances = 2`: `num_instances` variable ko aik **number** qeemat (`2`) di ja rahi hai, is liye is ke gird quotes nahi hain.

**JSON Format Mein Variable Files:** **Terraform** variable files ke liye sirf **HCL** tak mehdood nahi hai — yeh files **`JSON`** format mein bhi likhi ja sakti hain. Yeh us waqt khaas tor par mufeed hota hai jab aap variable files kisi **automation** ki madad se khud bana rahe hon — misal ke tor par kisi **database** se variables nikalna ya **Terraform** ko kisi aur naye system ke sath jodhna. Aisi soorat mein mukhtalif programming zubanon mein pehle se mojood beshumar **JSON parsers** isay aik behtareen intikhab bana dete hain. Is ke bawajood, insaanon ke sambhalne wali files ke liye **HCL** ke bohat faide hain, jaise apni variable files mein **comments** (wazahat) likhne ki azaadi.

**File Extension Ki Sakhti:** **Terraform** file ke naam ke aakhri hissay (**extension**) ko dekh kar pehchanta hai ke file kis format mein likhi gayi hai. Is wajah se **Terraform** extension ke mamlay mein kaafi sakht hai, kyunke usay file samajhne ke liye theek extension chahiye hoti hai:

* **HCL** ke liye: **`.tfvars`**
* **JSON** ke liye: **`.tfvars.json`**

#### Listing 5.7 Variable File With JSON

**File Kahan Banani Hai Aur Kaise Chalani Hai:**

* Apne **Terraform** root module ke folder mein aik file banayein, misal ke tor par `production.tfvars.json`.
* **Behad Zaroori Ehtiyat:** **JSON** mein `#` comments bilkul nahi chalte! Is liye file mein save karte waqt `#A`, `#B`, `#C` aur neeche wali teen wazahat ki satrein **lazmi hata dein**, warna **Terraform** syntax error de dega. Sirf `{ ... }` wala asli **JSON** hissa hi file mein rakhein.
* Us ke baad terminal mein `terraform plan -var-file=production.tfvars.json` chala kar isay load karein.

```json
{ #A
  "vpc": "vpc-01234567890abcdef", #B
  "num_instances": 2 #C
}

#A JSON files do not support comments.
#B There aren't any rules in Terraform on JSON formatting as long as it is valid.
#C JSON is not very forgiving: leaving a trailing comma will result in an error.

```

**Is File Ki Har Satar Aur Nishanat (#A Se #C) Ki Tafseel:**

* `{ #A`: **JSON** object ki shuruat. Musannif ki wazahat (`#A`): **JSON** files mein **comments** ki ijazat nahi hoti.
* `"vpc": "vpc-01234567890abcdef", #B`: `vpc` variable ki string qeemat; **JSON** mein variable ka naam aur text value dono double quotes `""` mein band hote hain aur `=` ki jagah colon (`:`) lagta hai. Musannif ki wazahat (`#B`): jab tak **JSON** durust (**valid**) ho, **Terraform** mein us ki formatting (spaces ya indentation) ke liye koi pabandi nahi hai.
* `"num_instances": 2 #C`: `num_instances` ki number qeemat (`2`). Ghor karein ke is ke aakhir mein **comma (`,`) nahi** laga! Musannif ki wazahat (`#C`): **JSON** bilkul narmi nahi dikhata — agar aap ne aakhri item ke baad ghalti se **trailing comma** (aakhri izafi comma) chhor diya, toh **error** aa jayega!
* `}`: **JSON** object ka ikhtitam.

**Variable File Load Karne Ke Tareeqay:** Kisi khaas file ko load karwane ke liye `-var-file` flag istemal hota hai, jaise:

```bash
terraform plan -var-file=production.tfvars

```

Aap is flag ko **aik se zyada baar** bhi laga sakte hain taake mukhtalif files shamil ki ja sakein.

Is ke ilawa kuch khaas naamon ke tareeqay (**file patterns**) bhi hain jinhein agar **Terraform** folder mein dekh le, toh bina `-var-file` flag diye **khud-ba-khud (automatically)** load kar leta hai — woh files jin ka naam `terraform` (`terraform.tfvars` ya `terraform.tfvars.json`) ho ya jin ke naam ke aakhir mein extension se pehle **`auto`** juda ho! Musannif ne **Table 5.2** mein in sab ko aik jagah ikattha dikhaya hai:

**Table 5.2 Terraform Variable Files**

| File extension | Format | Usage |
| --- | --- | --- |
| `*.tfvars` | HCL | `-var-file` flag |
| `*.auto.tfvars` | HCL | Automatically loads |
| `terraform.tfvars` | HCL | Automatically loads |
| `*.tfvars.json` | JSON | `-var-file` flag |
| `*.auto.tfvars.json` | JSON | Automatically loads |
| `terraform.tfvars.json` | JSON | Automatically loads |

**Is Table Ki Har Qataar Ka Aasan Matlab:**

* **`*.tfvars`:** Koi bhi naam (jaise `production.tfvars`) jo `.tfvars` par khatam ho — **HCL** format mein hoti hai aur isay `-var-file` flag laga kar chalana padta hai.
* **`*.auto.tfvars`:** Koi bhi naam (jaise `dev.auto.tfvars`) jo `.auto.tfvars` par khatam ho — **HCL** format mein hoti hai aur **Terraform** isay khud-ba-khud load kar leta hai.
* **`terraform.tfvars`:** Bilkul yahi fixed naam — **HCL** format mein hoti hai aur **Terraform** isay khud-ba-khud load kar leta hai.
* **`*.tfvars.json`:** Koi bhi naam jo `.tfvars.json` par khatam ho — **JSON** format mein hoti hai aur isay `-var-file` flag ke sath dena padta hai.
* **`*.auto.tfvars.json`:** Koi bhi naam jo `.auto.tfvars.json` par khatam ho — **JSON** format mein hoti hai aur **Terraform** isay khud-ba-khud load kar leta hai.
* **`terraform.tfvars.json`:** Bilkul yahi fixed naam — **JSON** format mein hoti hai aur **Terraform** isay khud-ba-khud load kar leta hai.

**Variable files ke faide:**

* Kyunke yeh asli files hoti hain, is liye aap inhein **version control** (jaise Git) mein mehfooz kar sakte hain aur dekh sakte hain ke waqt ke sath in mein kya tabdeeliyan aayin.
* Insaanon ke haath se typing ki ghaltiyan (**typos**) hone ka khatra bohat kam ho jata hai.
* Aap in par pabandiyan bhi laga sakte hain — jaise kisi bhi tabdeeli ko merge karne se pehle **pull request review** ki shart rakhna.

**Aik bohat badi ehtiyat:** Agar aap variable files istemal kar rahe hain, toh in mein **koi bhi raazdar ya hassas (`sensitive`) value** bilkul na rakhein — khaas tor par us waqt jab yeh files **source control** mein rakhi ja rahi hon! Kyunke jis kisi ke paas bhi un files tak rasayi (**access**) hogi, woh un raazon ko khol kar dekh sakega.

---

### 5.4.4 Environment Variables

**Input variables** set karne ka chautha aur aakhri tareeqa **environment variables** ka istemal hai. Is ke liye aapko aise **environment variables** banane hote hain jin ke shuru mein **`TF_VAR_`** likha ho aur us ke foran baad aapke variable ka asli naam aaye.

**Haroof ka khayal (`case sensitivity`):** **Environment variable** ka naam aapke **input variable** ke chhote-bade haroof se bilkul milna chahiye — misal ke tor par agar aapke variable ka naam `num_instances` hai, toh aapke **environment variable** ka naam bilkul **`TF_VAR_num_instances`** hona chahiye.

**Kab istemal karein aur kab nahi:** Zyadatar halaat mein variables dene ke liye baqi tareeqay (jaise variable files) is se behtar hote hain. **Environment variables** zyada tar **providers** ki settings (**configure**) karne mein istemal hote hain — khaas tor par **provider authentication** (login chabiyon/tokens) ke liye! Wajah bohat saaf hai:

* **Configuration data** woh cheez hoti hai jo poori team ko dikhni chahiye aur jisay track kiya jana chahiye.
* **Provider data** mein aksar aise raaz (**secrets**) hote hain jo poori team ke paas nahi hone chahiyein aur na hi woh **Terraform configuration** ka asal hissa hote hain.

Is liye **provider authentication** ki values aam tor par woh mushtarka systems sambhalte hain jo **Terraform** chalate hain — yani aapke **continuous integration / continuous delivery (CI/CD)** systems — aur woh inhein **environment variables** ki shakal mein andar bhej dete hain. Yeh aik kaafi peecheedah mozoo hai jis par **baab 7 (chapter 7)** mein tafseel se baat hogi; filhal sirf itna zehen mein rakhein ke zyadatar aam **input variables** sambhalne ke liye doosre tareeqay zyada aasan rehte hain.

---

### 5.4.5 Input Precedence

Oopar bataye gaye tamam tareeqay aik hi waqt mein mil kar bhi istemal kiye ja sakte hain. Ab sawal yeh uthta hai ke agar aik hi variable do ya teen jagahon se de diya jaye toh **Terraform** kis ki baat manega?

Bacchon ki tarah samjho: yeh aik qataar (tarjeeh / **precedence**) hai. Jab **Terraform** shuruati variables load karta hai, toh woh is fehrist mein se **sab se pehle milne wali** value chunta hai (oopar wala sab se zyada taqatwar hai):

1. **`-var` aur `-var-file` arguments:** In ki tarjeeh (**precedence**) sab se zyada hoti hai aur yeh hamesha baqi har tareeqay se pehle istemal honge. Agar aik hi variable command line par kai baar de diya jaye, toh command line mein **sab se aakhir** mein aane wale flag ki value istemal hogi.
2. **`auto.tfvars` aur `auto.tfvars.json` files (yani `*.auto.tfvars` aur `*.auto.tfvars.json`):** Agar command line flag na mila ho toh **Terraform** in files ko dekhta hai. Agar aik se zyada aisi files hon, toh unhein **"lexical order"** (huroof-e-tahajji ki computer tarteeb — bilkul wahi tarteeb jo terminal mein `ls -la` chalane par dikhti hai) ke mutabiq padha jata hai.
3. **`terraform.tfvars.json`:** Agar phir bhi value na mili aur `terraform.tfvars.json` mojood ho, toh usay check kiya jata hai.
4. **`terraform.tfvars`:** Agar **input** abhi tak na mila ho aur `terraform.tfvars` mojood ho, toh woh istemal hoti hai.
5. **Environment variables:** Agar oopar ke kisi tareeqay ne kaam na kiya ho, toh phir **Terraform** `TF_VAR_` wale **environment variables** ko dekhta hai.
6. **Aakhri marhala (Interactive ya Error):** Bil-aakhir agar variable in sab mein se kahin bhi na mila ho aur us ki koi **`default`** value bhi set na ho, toh **Terraform** user se terminal par pooch leta hai. Aur agar aap ne `-input=false` laga kar **interactive input** band kar rakha ho aur koi bhi bina **default** wala input khali reh jaye, toh **Terraform** seedha **error** de kar fail ho jayega.

**Yeh tarteeb yaad rakhna kyun zaroori hai:** Musannif kehte hain ke agar aap pareshani aur uljhawat se bachna chahte hain toh is tarjeeh (**precedence**) ko hamesha yaad rakhein. Yeh baat waqai bohat tang karne wali hoti hai jab aap aik jagah par variable ki value badlein lekin woh laagu hi na ho, sirf is liye ke kisi ziyada taqatwar (**higher precedence**) jagah par pehle se koi aur value likhi hui hai! Is se bachne ka sab se aasan tareeqa yeh hai ke koi **aik** tareeqa chunein — jaise hamesha **variable files** istemal karna — aur bas usi par qayam rahein.

---

### 5.4.6 A Note on Secrets and Inputs

Agar aap ka taluq **security** ke sho'bay se hai, toh shayad aap ne in tamam tareeqon ke baray mein aik pareshan-kun baat mehsoos kar li ho: taqreeban in mein se har aik tareeqay se raaz (**data**) bahar **leak** ho sakta hai!

* **`-var` flag:** Agar aap variables `-var` flag se dein, toh woh aapki **shell history** mein mehfooz reh jate hain aur har us shakhs tak pahunch jate hain jis ke sath aap command share karte hain.
* **Variable files:** Yeh bhi koi zyada mehfooz nahi hain, kyunke in mein likhi koi bhi cheez **version control** mein jane ka poora khatra rakhti hai.
* **Environment variables:** Yeh bhi **logs** ya kisi aur tareeqay se bahar **leak** ho sakte hain.
* **Interactive input:** Aik tarah se yeh sab se mehfooz hai, siwaye is ke ke isay **automate** nahi kiya ja sakta aur is mein raaz un logon se share karne padte hain jin se share nahi hone chahiyein.

Is maslay se nikalne ke **do tareeqay** hain:

**1. CI/CD Systems ki Secrets Support:**
Agar aap koi aam (**generic**) **CI/CD system** — jaise **GitHub Actions** — istemal kar rahe hain, ya koi **Terraform** ke liye khaas bana hua system — jaise **Spacelift**, **Scalr**, **Env0**, ya **Terraform Cloud** — toh un mein pehle se hi kisi na kisi qism ki **secret support** mojood hoti hai.

* Aam (**generic**) systems mein yeh raaz aksar **environment variables** ke zariye bheje jate hain.
* **Terraform-specific** systems mein har aik ka apna tareeqa hota hai ke woh variables ko bhej kar unhein **sensitive** ke tor par chhupayein (**mask**).
Dono sooraton mein yeh systems apni poori koshish karte hain ke un variables ki asal values screen par na dikhein aur na hi **logs** mein mehfooz hon.

**2. Secrets Manager par Bharosa (Musannif Ka Pasandeeda Tareeqa):**
Is ka doosra tareeqa — jo musannif ke pasandeeda tareeqon mein se aik hai — yeh hai ke aap apni raazdar qeematein kisi **`secrets manager`** (digital tijori) mein rakhein. Is ke liye mukhtalif tools mojood hain: **Hashicorp’s Vault** se le kar cloud ke apne systems tak, jaise **GCP Secret Manager**, **AWS Secret Manager**, ya **Azure Key Vault**.

In systems ke andarooni kaam karne ka tareeqa thoda mukhtalif ho sakta hai, lekin aam tor par yeh aapko aik raaz (**secret**) ko aik khaas **patay (path)** ke sath mehfooz karne dete hain jisay baad mein nikalne (**retrieve**) ke liye istemal kiya ja sakta hai.

**Asli trick (dimaaghi chalaki):** Bacchon ki tarah samjho — agar kisi variable ko bank ke locker ki asli chabi (secret) chahiye, toh usay chabi dene ke bajaye aap apna code aise badal dete hain ke woh sirf locker ka **pata (`path`)** le!

Is tareeqay ka aik bohat bada faida yeh hai ke bohat se systems seedha **secret managers** ke sath jodhne (**integrate**) ki salahiyat rakhte hain. Musannif ki misal: agar aap **Kubernetes** ya **ECS** jaisa koi **orchestration system** istemal kar rahe hon, toh aap sirf raaz ka **path** bata dete hain aur aapka **orchestrator** khud hi us raaz ko nikal kar seedha aapke **containers** ke andar rakh (**embed**) deta hai. Agar aap apna code is tareeqay se design karte hain, toh **Terraform** ko aapke raaz ki asli value ka **kabhi pata hi nahi chalta**, jo intehai hassas (**really sensitive**) data ke liye **security** ka aik izafi tah (**layer**) bana deta hai! Aur agar kisi wajah se aapko waqai woh value **Terraform** ke andar khinchni hi pade, toh aap tab bhi **data sources** ki madad se aisa kar sakte hain.

## 5.5 Apply

Aakhir kar woh lamha aa hi gaya jis ka sab ko intezar tha: ab waqt hai apne banaye hue mansoobay (**plan**) ko asliyat mein **lagoo (`apply`)** karne ka! Is marhalay mein **Terraform** us **graph** ke har aik **node** par chalta hai jo **`plan`** ke dauran banaya gaya tha, aur aapke **infrastructure** mein zaroori tabdeeliyan karta hai taake woh bilkul aapke code ke barabar aur ham-aahang ho jaye.

Bilkul bacchon ki tarah samjho: ab tak `plan` marhala sirf kaghaz par naqsha bana kar dikha raha tha — koi eent ya patthar nahi hila tha. Ab `apply` marhala asli mistri aur mazdoor le kar maidan mein utarta hai aur naqshay ke mutabiq asli cheezein (yahan chabiyan aur tasdeeqi sanadein) bana kar khadi kar deta hai.

Ab apne usi **Listing 5.1** wale **TLS module** ko istemal karke hum pehle aik mansooba banate hain aur phir us mansoobay ko `apply` command ke hawale kar dete hain.

#### Listing 5.8 Applying a Plan

**Kahan Aur Kaise Chalani Hai:**

* Apne computer par usi `tls-example/` directory mein jayein jahan aap ne `main.tf` mein **Listing 5.1** ka code rakha hai aur jahan `terraform init` pehle chal chuka ho (aur abhi woh 11 resources pehle se na banaye gaye hon).
* Terminal mein pehle mansoobay ki file banayein (jaise pichle hisson mein dekha tha: `terraform plan -out=example.tfplan` ya `terraform plan -out create.tfplan`).
* Phir wahi file `apply` command ko de kar chalayein (jaise `terraform apply example.tfplan` ya `terraform apply create.tfplan`).
* Us ke baad screen par neeche diya gaya bilkul asli output aayega.

```text
tls_private_key.child_key["example.com"]: Creating... #A
tls_private_key.child_key["charilie.example.com"]: Creating... #A
tls_private_key.ca_key: Creating... #A
tls_private_key.child_key["bravo.example.com"]: Creating... #A
tls_private_key.child_key["bravo.example.com"]: Creation complete after 0s [id=df0cff0803f57bf5eb1380531b6178eac6cb19ae] #B
tls_private_key.child_key["example.com"]: Creation complete after 0s [id=a2c8fa2c3a818ba5ef4d99a7a51f751e029cfd15] #B
tls_private_key.child_key["charilie.example.com"]: Creation complete after 0s [id=0338f1f23ab58b83e877d55b841552f13702f7b6] #B
tls_private_key.ca_key: Creation complete after 0s [id=95620e32b90ced2c05168a07a25ec75a0af0b983] #B
tls_cert_request.child_request["example.com"]: Creating... #C
tls_cert_request.child_request["charilie.example.com"]: Creating... #C
tls_cert_request.child_request["bravo.example.com"]: Creating... #C
tls_cert_request.child_request["example.com"]: Creation complete after 0s [id=accc4eb462d733ff3bedb71a66f3777ce3492854] #C
tls_self_signed_cert.ca_cert: Creating... #D
tls_cert_request.child_request["bravo.example.com"]: Creation complete after 0s [id=dd2cee83947cd28e4ab196d2092e3ce7f83a4ee5]
tls_cert_request.child_request["charilie.example.com"]: Creation complete after 0s [id=033387e9bf462ef1e38144a86cf5db1ff5a1932b]
tls_self_signed_cert.ca_cert: Creation complete after 0s [id=117817192417241439818976748081836574055]
tls_locally_signed_cert.child_certificate["charilie.example.com"]: Creating... #E
tls_locally_signed_cert.child_certificate["bravo.example.com"]: Creating... #E
tls_locally_signed_cert.child_certificate["example.com"]: Creating... #E
tls_locally_signed_cert.child_certificate["charilie.example.com"]: Creation complete after 0s [id=217404218134389469028230247658658593694] #E
tls_locally_signed_cert.child_certificate["bravo.example.com"]: Creation complete after 0s [id=88882504996108895505660070803996339310] #E
tls_locally_signed_cert.child_certificate["example.com"]: Creation complete after 0s [id=258074287008428441024989806985225872849] #E

Apply complete! Resources: 11 added, 0 changed, 0 destroyed. #F

#A The private keys have no dependencies, so they all get created at the same time.
#B The creation complete message includes the new ID for the resource. These IDs are created by the providers.
#C The Certificate Signing Request can be created now since the private keys are available.
#D The CA is using a different kind of resource to create its certificate.
#E Now that the CA Certificate is available the other certificates can all be created.
#F Terraform displays a summary message once it finished an apply.

```

**Is Output Ki Aik Aik Satar Aur Nishanat (`#A` Se `#F`) Ki Tafseeli Wazahat:**

* **Pehli Qist — Chaaron Zaati Chabiyon Ki Shuruat (`#A`):**
* `tls_private_key.child_key["example.com"]: Creating... #A`
* `tls_private_key.child_key["charilie.example.com"]: Creating... #A`
* `tls_private_key.ca_key: Creating... #A`
* `tls_private_key.child_key["bravo.example.com"]: Creating... #A`
* **Kya ho raha hai:** Musannif ki wazahat (`#A`) ke mutabiq in chaaron **private keys** ka kisi doosre resource par koi **inhisaar (`dependency`)** nahi hai, is liye **Terraform** ne in sab ko aik hi waqt mein sath sath banana shuru kar diya! Ghor karein ke **CA** ki chabi (`ca_key`) aur teeno domains ki chabiyan (`child_key`) sab barabar shuru hui hain.


* **Pehli Qist Ki Takmeel Aur Nayi Pehchan (`#B`):**
* `tls_private_key.child_key["bravo.example.com"]: Creation complete after 0s [id=df0cff0803f57bf5eb1380531b6178eac6cb19ae] #B`
* `tls_private_key.child_key["example.com"]: Creation complete after 0s [id=a2c8fa2c3a818ba5ef4d99a7a51f751e029cfd15] #B`
* `tls_private_key.child_key["charilie.example.com"]: Creation complete after 0s [id=0338f1f23ab58b83e877d55b841552f13702f7b6] #B`
* `tls_private_key.ca_key: Creation complete after 0s [id=95620e32b90ced2c05168a07a25ec75a0af0b983] #B`
* **Kya ho raha hai:** Charon chabiyan **0 second** (`0s`) mein ban gayin! Ghor karein ke jis tarteeb mein shuru hui thin, zaroori nahi usi tarteeb mein mukammal hon (`bravo` pehle khatam hua halanke shuru sab se aakhir mein hua tha). Musannif ki wazahat (`#B`): kaam poora hone ke paigham mein us resource ka naya **`id`** bhi dikhaya jata hai — aur yeh **`IDs`** **Terraform** khud nahi banata, balkay **provider** (yahan **`tls` provider**) bana kar deta hai.


* **Doosri Qist — Certificate Requests Aur CA Certificate (`#C` Aur `#D`):**
* `tls_cert_request.child_request["example.com"]: Creating... #C`
* `tls_cert_request.child_request["charilie.example.com"]: Creating... #C`
* `tls_cert_request.child_request["bravo.example.com"]: Creating... #C`
* `tls_cert_request.child_request["example.com"]: Creation complete after 0s [id=accc4eb462d733ff3bedb71a66f3777ce3492854] #C`
* `tls_self_signed_cert.ca_cert: Creating... #D`
* `tls_cert_request.child_request["bravo.example.com"]: Creation complete after 0s [id=dd2cee83947cd28e4ab196d2092e3ce7f83a4ee5]`
* `tls_cert_request.child_request["charilie.example.com"]: Creation complete after 0s [id=033387e9bf462ef1e38144a86cf5db1ff5a1932b]`
* `tls_self_signed_cert.ca_cert: Creation complete after 0s [id=117817192417241439818976748081836574055]`
* **Kya ho raha hai:** Musannif ki wazahat (`#C`): kyunke teeno domains ki zaati chabiyan (`child_key`) ab tayyar mil chuki hain, is liye un teeno ki **Certificate Signing Requests (`child_request`)** banni shuru ho gayin aur **0s** mein apni nayi IDs ke sath mukammal ho gayin.
* **Aik khoobsurat androoni baat (`#D`):** Musannif ki wazahat (`#D`): hamara **CA** apna bunyadi certificate banane ke liye aik mukhtalif qism ka resource (`tls_self_signed_cert`) istemal kar raha hai. Ghor se dekho ke `ca_cert: Creating...` ki satar **`child_request["example.com"]` khatam hone ke baad aur `bravo` wa `charilie` khatam hone se pehle** aayi hai! Aisa is liye hua kyunke **DAG** mein `ca_cert` ko sirf `ca_key` ki zaroorat thi — usay baqi domains ki `child_request` khatam hone ka intezar nahi tha! Jaise hi kisi cheez ke apne zaroori sathi ban jate hain, **Terraform** foran usay chala deta hai.


* **Teesri Qist — Signed Child Certificates (`#E`):**
* `tls_locally_signed_cert.child_certificate["charilie.example.com"]: Creating... #E`
* `tls_locally_signed_cert.child_certificate["bravo.example.com"]: Creating... #E`
* `tls_locally_signed_cert.child_certificate["example.com"]: Creating... #E`
* `tls_locally_signed_cert.child_certificate["charilie.example.com"]: Creation complete after 0s [id=217404218134389469028230247658658593694] #E`
* `tls_locally_signed_cert.child_certificate["bravo.example.com"]: Creation complete after 0s [id=88882504996108895505660070803996339310] #E`
* `tls_locally_signed_cert.child_certificate["example.com"]: Creation complete after 0s [id=258074287008428441024989806985225872849] #E`
* **Kya ho raha hai:** Musannif ki wazahat (`#E`): ab kyunke **CA** ka bunyadi certificate (`ca_cert`), **CA** ki chabi (`ca_key`), aur teeno darkhwastein (`child_request`) dastiyab ho chuki hain, is liye teeno domains ke aakhri dastakhat-shuda certificates aik hi waqt mein banna shuru hue aur **0s** mein apni apni IDs ke sath tayyar ho gaye!


* **Aakhri Khulasa (`#F`):**
* `Apply complete! Resources: 11 added, 0 changed, 0 destroyed. #F`
* **Kya ho raha hai:** Musannif ki wazahat (`#F`): jab poora `apply` kaam mukammal ho jata hai toh **Terraform** aakhir mein aik khulasay ka paigham dikhata hai — kul **11** naye resources jore gaye (`added`), **0** badle gaye (`changed`), aur **0** mitaye gaye (`destroyed`).



Yahan aap dekh sakte hain ke hum ne **11** mukhtalif resources bana liye hain. Kyunke **`TLS` provider** sab kuch aapke apne computer (**local**) par hi karta hai (kisi bahari internet server ya cloud par request nahi jati), is liye yeh saare resources behad tezi se (**0s** mein) ban gaye.

---

### 5.5.1 Plan and Apply in a Single Command

Agar **`terraform apply`** command ko bina kisi mehfooz kiye hue mansoobay ki file (**plan file**) ke chalaya jaye, toh **Terraform** khud hi aapke liye pehle aik **`plan`** chala deta hai. Yeh asal mein pehle file save karne aur phir us file ko doosri alag command mein load karne ki jhanjhat se bachne ka aik aasan chhota raasta (**shortcut**) hai.

**Tay-shuda (`default`) mehfooz rawaiya:** **Terraform** tayyar mansoobay ko lagoo karne se pehle khud-ba-khud aap se tasdeeq (**confirmation**) mangega, taake aage badhne se pehle aapko tamam tabdeeliyon ka jaiza lene ka mauqa zaroor mile.

**Flags ka istemal:** Agar aap bina plan file diye `terraform apply` chala rahe hon, toh aap bilkul wahi saare **flags** is ke sath bhi laga sakte hain jo `terraform plan` ke sath lagate thay:

* Pehle bataye gaye kisi bhi tareeqay se **input variables** de sakte hain (jaise `-var` ya `-var-file`).
* **Resource targeting** istemal kar sakte hain.
* Planning ke doosre tareeqay — jaise **`destroy`** ya **`refresh-only`** — chala sakte hain.

**Bina user ki ijazat wala mode (`-auto-approve`):** Is mile-jule mode mein bina kisi user input ya rukawat ke bhi command chalana mumkin hai. Agar aap sath **`-auto-approve`** flag laga dein, toh **Terraform** pehle manzoori mangne ke bajaye foran aur seedha us mansoobay ko **lagoo (`apply`)** kar dega!

**Is ka bara khatra aur nuqsaan:** Musannif kehte hain ke yeh koi achha khayal nahi hai! Wajah saaf hai: agar mansoobay mein koi ghalti aa jaye, toh aapke **infrastructure** ke badal jane se pehle us ghalti ko pakadne aur theek karne ka koi raasta hi nahi bachta.

**Aik chhupa hua dhoka:** Kai log sochte hain ke "pehle `terraform plan` chala kar aankhon se dekh lete hain, aur phir foran `terraform apply -auto-approve` chala dete hain — bina beech mein koi plan file mehfooz kiye." Musannif khabardar karte hain ke yeh soch bhi ghalat sabit ho sakti hai! Kyunke agar un dono commands ke beech wale waqfay mein aapke kaam ke bahar kisi aur ne ya kisi doosre nizam ne **infrastructure** mein koi tabdeeli kar di ho, toh naya `apply` woh cheez chala dega jo aap ne dekhi hi nahi thi!

**CI/CD aur khudkar nizam ka sawal:** Aap shayad soch rahe hon ge ke kya yahi usool **CI/CD** (khudkar deployment ke nizam) par bhi lagoo hota hai ya sirf insaan ke haath se `Terraform` chalane par? Is par **baab 7 (chapter 7)** mein gehrai se baat hogi, lekin filhal itna jaan lein ke is mamlay mein mukhtalif logon ki apni apni raye hoti hai — aapko apne project aur apni team ke mutabiq dekhna padega ke kya behtar chalta hai. Zyadatar **Terraform** mil-kar-kaam-karne aur khudkar chalane wale tools mein lagoo karne se pehle aik **manzoori (`approval`)** ka qadam zaroor shamil hota hai, magar kuch khaas halaat mein khud-ba-khud manzoori (**auto approve**) bhi mufeed sabit ho sakti hai.

---

### 5.5.2 Using a Plan File

Agar aap `plan` aur `apply` ko aik hi qadam mein nahi chalana chahte, toh aap `terraform plan` ka tayyar mansooba aik file mein mehfooz kar ke baad mein `terraform apply` ko de sakte hain. Khudkar nizam (**automation**) mein **Terraform** chalane ka sab se aam tareeqa yahi hai, kyunke is se `plan` aur `apply` ke marhalay alag alag ho jate hain aur logon ko asal mein apne mansoobay ka jaiza lene ka poora mauqa mil jata hai.

**File dene ka tareeqa:** **Terraform** ko plan file dena behad aasan hai, kyunke yeh is command ke liye aik ikhtiyari (**optional**) daleel (**argument**) hai. Is tarah likhne se:

```bash
terraform apply plan.tfplan

```

**Kahan Aur Kaise Chalani Hai:**

* Apne us root module ke folder mein jayein jahan aap pehle `terraform plan -out=plan.tfplan` chala kar file mehfooz kar chuke hon, aur phir yeh command chalayein.

**Is Command Ki Tafseel:**

* `terraform apply`: Mansooba lagoo karne ka hukam.
* `plan.tfplan`: Us mehfooz shuda binary mansooba file ka naam jisay **Terraform** ne ab chalana hai.

**Do aham khoobiyan:**

* **Dobara manzoori nahi mangta:** Jab aap aik **plan file** dete hain, toh **Terraform** aap se dobara manzoori (`approval`) nahi mangta, kyunke woh maan leta hai ke aap ne `terraform plan` chalane ke baad usay pehle hi dekh kar manzoor kar liya hai.
* **Extension ki koi sakhti nahi:** **Terraform** ko is baat se koi farq nahi padta ke plan file ke naam ke aakhir mein kya extension lagayi gayi hai — albatta **`tfplan`** is ke liye aik aam ghair-rasmi miyaar (**de facto standard**) ban chuka hai.

---

### 5.5.3 Destroy

**`terraform destroy`** command asal mein **`terraform apply -destroy`** ka hi aik doosra aasan naam (**alias**) hai! Yeh apne sath koi pehle se bani hui **plan file** nahi leti, is liye yeh khud pehle **`destroy`** mode mein aik mansooba banati hai aur phir usi banaye hue mansoobay par **`apply`** chala deti hai. Baqi tamam aisi `terraform apply` commands ki tarah jo apna mansooba khud banati hain, yeh bhi tay-shuda tor par mansooba dikhane ke baad usay lagoo karne se pehle aap se tasdeeq (**confirmation**) mangti hai.

**`-auto-approve` ka aam istemal aur ehtiyat:** Jab aap `destroy` chalate hain toh aapko pehle hi andaaza hota hai ke sab kuch mitne wala hai. Isi wajah se apne computer (**local**) par `destroy` chalate waqt **`-auto-approve`** flag ka istemal kahin zyada aam hai. **Lekin** sirf kisi cheez ke aam hone ka matlab yeh nahi ke woh aik achha khayal bhi hai! Agar aap kisi alag-thalag (**isolated**) account mein apne hi **developer** resources ke sath kaam kar rahe hon toh aap is se kaam chala sakte hain — magar is ke khatarnak nateeje zehen mein rakhte hue aapko `-auto-approve` se bachna chahiye aur chand second laga kar yeh tasdeeq kar leni chahiye ke aapka mansooba waqai sahi accounts aur sahi resources par chal raha hai.

#### Listing 5.9 Terraform Destroy With -auto-approve

**Kahan Aur Kaise Chalani Hai:**

* Usi `tls-example/` folder mein jayein jahan **Listing 5.8** chalane ke baad aap ke **11** resources is waqt `state` mein mojood aur chal rahe hon.
* Terminal mein neeche di gayi command chalayein (yahan aap ko `yes` likhne ke liye nahi roka jayega aur tamam resources foran mit jayenge).

```text
$ terraform destroy -auto-approve #A

tls_private_key.child_key["charilie.example.com"]: Refreshing state... [id=0338f1f23ab58b83e877d55b841552f13702f7b6] #B
tls_private_key.child_key["example.com"]: Refreshing state... [id=a2c8fa2c3a818ba5ef4d99a7a51f751e029cfd15]
tls_private_key.child_key["bravo.example.com"]: Refreshing state... [id=df0cff0803f57bf5eb1380531b6178eac6cb19ae]
tls_private_key.ca_key: Refreshing state... [id=95620e32b90ced2c05168a07a25ec75a0af0b983]
tls_self_signed_cert.ca_cert: Refreshing state... [id=117817192417241439818976748081836574055]
tls_cert_request.child_request["example.com"]: Refreshing state... [id=accc4eb462d733ff3bedb71a66f3777ce3492854]
tls_cert_request.child_request["bravo.example.com"]: Refreshing state... [id=dd2cee83947cd28e4ab196d2092e3ce7f83a4ee5]
tls_cert_request.child_request["charilie.example.com"]: Refreshing state... [id=033387e9bf462ef1e38144a86cf5db1ff5a1932b]
tls_locally_signed_cert.child_certificate["example.com"]: Refreshing state... [id=258074287008428441024989806985225872849]
tls_locally_signed_cert.child_certificate["charilie.example.com"]: Refreshing state... [id=217404218134389469028230247658658593694]
tls_locally_signed_cert.child_certificate["bravo.example.com"]: Refreshing state... [id=88882504996108895505660070803996339310]

Terraform used the selected providers to generate the following execution
plan. Resource actions are indicated with the following symbols:
- destroy #C

Terraform will perform the following actions:

  # tls_cert_request.child_request["bravo.example.com"] will be destroyed
- resource "tls_cert_request" "child_request" {
  - truncated attribute list
    }

  # tls_cert_request.child_request["charilie.example.com"] will be destroyed
- resource "tls_cert_request" "child_request" {
  - truncated attribute list
    }

  # tls_cert_request.child_request["example.com"] will be destroyed
- resource "tls_cert_request" "child_request" {
  - truncated attribute list
    }

  # tls_locally_signed_cert.child_certificate["bravo.example.com"] will be destroyed
- resource "tls_locally_signed_cert" "child_certificate" {
  - truncated attribute list
    }

  # tls_locally_signed_cert.child_certificate["charilie.example.com"] will be destroyed
- resource "tls_locally_signed_cert" "child_certificate" {
  - truncated attribute list
    }

  # tls_locally_signed_cert.child_certificate["example.com"] will be destroyed
- resource "tls_locally_signed_cert" "child_certificate" {
  - truncated attribute list
    }

  # tls_private_key.ca_key will be destroyed
- resource "tls_private_key" "ca_key" {
  - truncated attribute list
    }

  # tls_private_key.child_key["bravo.example.com"] will be destroyed
- resource "tls_private_key" "child_key" {
  - truncated attribute list
    }

  # tls_private_key.child_key["charilie.example.com"] will be destroyed
- resource "tls_private_key" "child_key" {
  - truncated attribute list
    }

  # tls_private_key.child_key["example.com"] will be destroyed
- resource "tls_private_key" "child_key" {
  - truncated attribute list
    }

  # tls_self_signed_cert.ca_cert will be destroyed
- resource "tls_self_signed_cert" "ca_cert" {
  - truncated attribute list
    }

Plan: 0 to add, 0 to change, 11 to destroy. #D
tls_locally_signed_cert.child_certificate["charilie.example.com"]: Destroying... [id=217404218134389469028230247658658593694] #E
tls_locally_signed_cert.child_certificate["bravo.example.com"]: Destroying... [id=88882504996108895505660070803996339310]
tls_locally_signed_cert.child_certificate["example.com"]: Destroying... [id=258074287008428441024989806985225872849]
tls_locally_signed_cert.child_certificate["bravo.example.com"]: Destruction complete after 0s
tls_locally_signed_cert.child_certificate["charilie.example.com"]: Destruction complete after 0s
tls_locally_signed_cert.child_certificate["example.com"]: Destruction complete after 0s
tls_cert_request.child_request["charilie.example.com"]: Destroying... [id=033387e9bf462ef1e38144a86cf5db1ff5a1932b]
tls_cert_request.child_request["bravo.example.com"]: Destroying... [id=dd2cee83947cd28e4ab196d2092e3ce7f83a4ee5]
tls_cert_request.child_request["example.com"]: Destroying... [id=accc4eb462d733ff3bedb71a66f3777ce3492854]
tls_self_signed_cert.ca_cert: Destroying... [id=117817192417241439818976748081836574055]
tls_cert_request.child_request["charilie.example.com"]: Destruction complete after 0s
tls_cert_request.child_request["example.com"]: Destruction complete after 0s
tls_cert_request.child_request["bravo.example.com"]: Destruction complete after 0s
tls_self_signed_cert.ca_cert: Destruction complete after 0s
tls_private_key.child_key["charilie.example.com"]: Destroying... [id=0338f1f23ab58b83e877d55b841552f13702f7b6]
tls_private_key.ca_key: Destroying... [id=95620e32b90ced2c05168a07a25ec75a0af0b983]
tls_private_key.child_key["example.com"]: Destroying... [id=a2c8fa2c3a818ba5ef4d99a7a51f751e029cfd15]
tls_private_key.child_key["bravo.example.com"]: Destroying... [id=df0cff0803f57bf5eb1380531b6178eac6cb19ae]
tls_private_key.ca_key: Destruction complete after 0s
tls_private_key.child_key["example.com"]: Destruction complete after 0s
tls_private_key.child_key["charilie.example.com"]: Destruction complete after 0s
tls_private_key.child_key["bravo.example.com"]: Destruction complete after 0s

Destroy complete! Resources: 11 destroyed. #F

#A We're running a destroy with auto approve enabled.
#B Like other examples we start here with a refresh to look for changes.
#C Since this is a destroy plan we are only taking this one action.
#D Terraform still displays the summary, even with auto approve enabled.
#E Terraform immediately starts an apply phase.
#F Terraform is finished destroying the resources.

```

**Is Command Aur Output Ki Aik Aik Satar Aur Nishanat (`#A` Se `#F`) Ki Tafseeli Wazahat:**

* **`$ terraform destroy -auto-approve #A`:** Musannif ki wazahat (`#A`): hum `destroy` command ko **`auto approve`** chalu karke chala rahe hain taake woh beech mein ruk kar ijazat na mange.
* **11 `Refreshing state...` lines (`#B`):** Musannif ki wazahat (`#B`): baqi misalon ki tarah yeh bhi pehle **`refresh`** se shuru hoti hai taake dekha ja sake ke bahar koi tabdeeli toh nahi hui. Ghor karein ke yahan wahi bilkul **11 `[id=...]`** nazar aa rahe hain jo abhi **Listing 5.8** mein `Creation complete` ke waqt bane thay (maslan `ca_key` ka `95620e32b90ced2c05168a07a25ec75a0af0b983` aur `ca_cert` ka `117817192417241439818976748081836574055`)!
* **`- destroy #C`:** Musannif ki wazahat (`#C`): kyunke yeh aik `destroy` plan hai, is liye sirf minus (`-`) yani mitane wala aik hi amal liya ja raha hai.
* **11 `will be destroyed` blocks:** Fehrist mein tamam 3 `child_request`, 3 `child_certificate`, `ca_key`, 3 `child_key`, aur `ca_cert` dikhaye gaye hain (sab mein `- truncated attribute list` kar ke jagah bachayi gayi hai).
* **`Plan: 0 to add, 0 to change, 11 to destroy. #D`:** Musannif ki wazahat (`#D`): `auto approve` chalu hone ke bawajood **Terraform** phir bhi mansoobay ka khulasa zaroor dikhata hai.
* **Mitane ka asli marhala (`#E`) — bilkul ulti `DAG` tarteeb:** Musannif ki wazahat (`#E`): khulasa dikhane ke foran baad (bina koi sawal pooche) **Terraform** `apply` marhala shuru kar deta hai. Dekho kaise **Listing 5.8** ke bilkul ulte rukh se cheezein miti hain:
* **Pehli qist (sab se oopar wale bacche pehle mite):**
* `tls_locally_signed_cert.child_certificate["charilie.example.com"]`, `["bravo.example.com"]`, aur `["example.com"]` teeno par aik sath `Destroying...` chala aur teeno `0s` mein `Destruction complete` ho gaye. (Kyunke kisi aur cheez ko in ki zaroorat nahi thi!)


* **Doosri qist (darmiyan wale resources):**
* `tls_cert_request.child_request["charilie.example.com"]`, `["bravo.example.com"]`, `["example.com"]`, aur sath hi `tls_self_signed_cert.ca_cert` chaaron aik sath `Destroying...` par gaye aur `0s` mein `Destruction complete` ho gaye.


* **Teesri aur aakhri qist (bunyaadi chabiyan sab se aakhir mein mitin):**
* `tls_private_key.child_key["charilie.example.com"]`, `tls_private_key.ca_key`, `tls_private_key.child_key["example.com"]`, aur `tls_private_key.child_key["bravo.example.com"]` chaaron aik sath `Destroying...` par gaye aur `0s` mein `Destruction complete` ho gaye.




* **`Destroy complete! Resources: 11 destroyed. #F`:** Musannif ki wazahat (`#F`): **Terraform** ne tamam **11** resources mita kar kaam mukammal kar liya hai.

Is sirf aik command ke sath hum ne woh tamam resources mita diye jo **Terraform** sambhal raha tha. Musannif kehte hain ke **`terraform destroy`** chalana sab se ziyada darane wale kaamon mein se aik hai — is se bohat saara **infrastructure** palak jhapakte hi bohat, bohat tezi se saaf ho jata hai!

**Ghalti se badi tabahi rokne ke do hifazati tareeqay:**

1. **Mansooay ka jaiza lena (`Reviewing the plan`):** Lagoo karne se pehle har dafa plan ko ghor se check karein.
2. **Markazi `CI/CD` nizam aur `direct logins` ka khatma:** Apne asli (**production**) mahaul ko sambhalne ke liye aik markazi **CI/CD** nizam istemal karein, aur apne zaati computer (**development machine**) se un **production** mahaul ke tamam seedhe logins (**direct logins**) hata dein. Baat bilkul seedhi hai: agar aapke **development machine** se us **infrastructure** tak rasayi (**access**) hi nahi hogi, toh aap ghalti se bhi usay mita nahi sakein ge!

## 5.6 Apply and Plan Options

**`apply`** aur **`plan`** dono commands kuch khaas **flags** (izafi hukam) aapas mein share karti hain. Zyadatar waqt rozmarra ke kaam mein yeh flags istemal nahi hote, lekin kuch bilkul khaas halaat mein yeh bohat zyada kaam aa sakte hain.

---

### 5.6.1 Parallelism

**Parallelism** (aik hi waqt mein kai kaam sath sath chalana) aik bohat dilchasp mozoo hai. **Tay-shuda (`default`)** tor par **Terraform** aik hi waqt mein zyada se zyada **10 amaal (actions)** aik sath chalane ki koshish karta hai. Yahan **`actions`** se murad aam tor par **provider calls** hoti hain — jaise kisi **resource** ya **data source** ko banana, badalna, mitana, ya us ki taaza haalat padhna.

Aap is taadad ko **`-parallelism=n`** flag ke zariye apni marzi se badal sakte hain, jahan **`n`** woh ginti hai jitne kaam aap aik hi waqt mein chalana chahte hain.

**Pehli nazar mein khayal aur is ki do rukawatein:**

Shuru mein shayad aapko lage ke yeh toh kamal ki cheez hai: agar **parallelism** ki ginti badha di jaye toh sab kuch bohat tez ho jayega! Aam tor par yeh soch theek bhi lagti hai — agar aap aik bade kaam ko chhote tukron mein tod kar un mein se zyada tukray aik sath chala sakein toh raftar badhni chahiye. Lekin **do aham cheezein** is taqat ko qaboo mein rakhti hain (**limit** karti hain):

* **1. Inhisaar (`Dependencies`) — is baab se sab se zyada mutalliqa:** Bohat saari tabdeeliyon mein kuch kaamon ka pehle hona lazmi hota hai. Bacchon ki tarah samjho: agar aap ke paas **100** mazdoor bhi hon, toh pehle neev (bunyaad) khodi jayegi, us ke baad hi deewar uthegi! Musannif ki misal: agar aap kisi **`VPC`** ke liye **`subnets`** bana rahe hain, toh pehle us **`VPC`** ka asli mein banna zaroori hai. Isi tarah agar aap kisi service ko yeh batana chahte hain ke us ne kis **`database`** se judhna hai, toh pehle woh **`database`** mojood hona chahiye. Is ka matlab hai ke projects ke andar aksar aise tang maqamaat (**bottlenecks**) aa jate hain jo qudrati tor par **parallelism** ki had tay kar dete hain.
* **2. API Rate Limits — jo aap ke bas mein bilkul nahi:** Jab koi **provider** aapke cloud ya infrastructure **vendor** se un ki **APIs** ke zariye baat karta hai, toh aap ko un **APIs** ki apni pabandiyan jhelni padti hain. Zyadatar **APIs** mein **`rate limits`** lagi hoti hain jo aap ko unhein had se zyada tezi se istemal karne se rokti hain — aur is wajah se **parallelism** badhana kam faiday-mand reh jata hai. **Khush-khabri:** aapko khud **`rate limits`** ki fikar karne ki zaroorat nahi hoti, kyunke zyadatar **providers** itne samajhdar hote hain ke jab **`rate limit`** lagti hai toh woh apni darkhwaston ki raftar khud kam kar dete hain aur nakam hone wali darkhwaston ko dobara bhej kar (**retry**) poora kar lete hain.

**Debugging Ke Liye Sab Se Kamal Ka Istemal:**

Har **provider** ke paas aik jaisi umdah **error messages** dene ki salahiyat nahi hoti. Aur jab aik hi waqt mein **10** kaam sath sath chal rahe hon, toh us gadbad bhare **logs** ko padh kar yeh dhoondhna ke ghalti kahan hui, behad mushkil ho jata hai! Agar aap **logging level** ko barha kar gehri tafseel chalu kar dein aur sath hi **parallelism** ko ghata kar **`1`** kar dein (taake aik waqt mein sirf aik hi kaam chale), toh tafseeli **logs** padh kar masla pakadna kahin, kahin zyada aasan ho jata hai:

```bash
TF_LOG=debug terraform plan -parallelism=1

```

**Kahan Aur Kaise Chalani Hai:**

* Apne kisi bhi **Terraform** project ke us root module directory mein terminal kholein jahan `main.tf` rakha ho (aur `terraform init` pehle chal chuka ho), aur oopar wali command seedha chala dein.

**Is Command Ke Har Hissay Ki Tafseel:**

* `TF_LOG=debug`: Yeh aik **environment variable** hai jo sirf is command ke liye **Terraform** ki gehri tafseeli **logging (`debug` level)** chalu kar deta hai.
* `terraform plan`: Mansooba tayyar karne ka hukum.
* `-parallelism=1`: **Terraform** ko sakhti se batata hai ke aik waqt mein sirf **`1`** kaam (action) chalao (default `10` ke bajaye), taake tamam **logs** aik saaf aur seedhi qataar mein aayein aur aap asaani se ghalti pakad sakein.

---

### 5.6.2 Locking

**Terraform** par koi amal chalane se aksar aapki **`state`** ko tala lag (**lock**) jata hai. Is ka matlab bilkul aasan hai: **Terraform** aapke **`backend`** (jahan **state** file rakhi hoti hai) ko hukam deta hai ke is waqt sirf yahi chalne wala **process** is **`state`** ko istemal kar sakta hai.

**Yeh kyun behad zaroori hai:** Is ki wajah se agar **do log** aik hi waqt mein **Terraform** chalane ki koshish karein, toh doosre ka run fail ho jata hai. Yeh hifazat **laazmi (critical)** hai, kyunke agar aik hi waqt mein do **`apply`** runs chal jayein toh aapas mein takrao wali ghaltiyan (**conflicting errors**) aa sakti hain aur aapki **`state`** file kharab (**corrupt**) ho sakti hai! Khushi ki baat hai ke **Terraform** khud hi **`locks`** ko bohat achhe se sambhal leta hai, is liye aam tor par aapko is ke baray mein zyada sochne ki zaroorat nahi padti.

**Lock band karne ka flag (`-lock=false`):** Aap **`-lock=false`** flag laga kar **Terraform** ko **`state`** lock karne se rok sakte hain. **Sakht tanbeeh:** taqreeban har waqt yeh aik **nihayat bura aur khatarnak khayal** hai!

**Sirf aik hi jaiz istisna (`exception`):** Jab aap **`speculative plans`** bana rahe hon (is par agle baab mein mazeed baat hogi). **Speculative plan** woh hota hai jahan aap mansooba sirf dekhne ke liye chalate hain aur aapko pata hota hai ke aap isay waqai **apply** karne wale nahi hain — jaise testing ke waqt, **pull requests** mein, ya sirf yeh janne ke liye ke code tabdeel karne ka kya asar padega. Is soorat mein **locking** band karna qabil-e-qubool hai kyunke aap koi asli tabdeeli nahi kar rahe hote aur is wajah se **state file** kharab hone ka koi khatra nahi hota. **Automation** ke zariye **speculative runs** banate waqt **locking** band rakhna bohat aam baat hai.

---

### 5.6.3 JSON

**Terraform** ki aik bohat dilchasp baat — jis ka halka sa zikr pehle baab mein bhi hua tha — yeh hai ke **`Terraform CLI`** hi asal mein **Terraform** ka poora **engine** hai! Koi alag **`SDK`** mojood nahi hai jisay aap apni program mein jodh kar **Terraform** code ko `plan` aur `apply` kar sakein. Is ka matlab yeh hai ke agar aap **automation** mein **Terraform** chalana chahte hain, toh aapko seedha **`CLI`** ko hi chalana padega.

Is kaam ko aasan banane ke liye **Terraform** mein yeh salahiyat rakhi gayi hai ke woh apne tamam nateeje **`JSON`** format mein wapas de sakta hai. Insaan ke padhne wale aam text ke muqablay mein kisi programming zuban ke liye **`JSON`** ko padhna aur samajhna (**parse** karna) kahin zyada aasan hota hai.

**`JSON`** ke zariye **`CLI`** ke sath baat cheet karna is baab ke daayere se thoda bahar hai, lekin is par **baab 11 (chapter 11)** mein kaafi gehri tafseel ke sath baat hogi.

---

### 5.6.4 Formatting Flags

Chand aise **flags** bhi hain jo **Terraform** ke kaam karne ke tareeqay ko bilkul nahi badalte — woh sirf us ke wapas aane wale **output** ki shakal aur sajawat (**formatting**) ko badalte hain:

* **`-compact-warnings`:** Jab screen par **warnings** (tanbeehat) aati hain, toh yeh un ke sath dikhne wale lambe text ko kam aur mukhtasar kar deta hai.
* **`-no-color`:** Yeh output se tamam rang (**color**) hata deta hai — jo aise systems ya terminals ke liye mufeed hai jo rangon ko support nahi karte (taake rangon ke ajeeb codes text ko kharab na karein).

Musannif kehte hain ke in mein koi khaas jaadu nahi hai aur in ke baray mein kehne ko zyada kuch nahi bachta.

---

## 5.7 Common Pitfalls and Errors

**Terraform** istemal karte waqt aapka samna kuch aisi ghaltiyon se ho sakta hai jo doosri programming zubanon se thodi mukhtalif hoti hain. Yeh bohat saare halaat is liye paida hote hain kyunke **Terraform** **`resource graph`** istemal karta hai — jis ke beshumar taqatwar faide toh hain, lekin is ke apne kuch nuqsaanat (**downsides**) bhi hain. Ab hum graphs ke apne ilm ki madad se samjhein ge ke jab yeh masail samne aayein toh in se kaise nikla jaye.

---

### 5.7.1 Circular Dependencies

**Terraform** ka **`DAGs`** istemal karna faiday-mand toh hai, magar is se kuch masail bhi paida ho sakte hain. In mein se aik **`circular dependencies`** (gol chakkar wale inhisaar) hai. Yeh tab hota hai jab **resources** ki aik zanjeer aik doosre par is tarah munhasir ho jaye ke woh ghoom kar aik **band chakkar (`loop`)** bana le.

**Haqeeqi misal:** Socho aap ke paas kai **`microservices`** chal rahe hain: aik **`authentication service`** (user ki pehchan karne wali) hai jo aik **`logging service`** (record rakhne wali) par munhasir hai. Ab socho ke woh **`logging service`** bhi ulta **`authentication service`** par munhasir ho jaye! Agar aap in inhisaaron ka naqsha banayein ge, toh aapko aik gol chakkar nazar aayega.

**Figure 5.10 (`Circular dependencies`)** is baat ko chaar gol **nodes** aur teeron ke sath bilkul saaf dikhati hai:

<div align="center">
  <img src="./images/5.10.png" width="600"/>
</div>

* **Chaar nodes:** `Resource 1`, `Resource 2`, `Resource 3`, aur `Resource 4`.
* **Teer 1:** `Resource 1` se teer **`Resource 2`** ki taraf jata hai.
* **Teer 2:** `Resource 2` se teer oopar aur daayein mud kar **`Resource 3`** ki taraf jata hai.
* **Teer 3:** `Resource 3` se teer daayein aur neeche mud kar **`Resource 4`** ki taraf jata hai.
* **Teer 4 (maslay ki jadh!):** `Resource 4` se aik teer neeche se wapas baayein ghoom kar oopar **`Resource 2`** ki taraf aa jata hai!


* **Nateeja:** Yahan `Resource 2 -> Resource 3 -> Resource 4 -> Resource 2` aik na khatam hone wala gol chakkar (**loop**) ban gaya hai!

Musannif kehte hain ke asli zindagi ke zyadatar cases mein yeh inhisaar itne saaf aur seedhe nazar nahi aate. Mumkin hai aapki aik service kisi doosri service par munhasir ho, woh teesri par, aur woh teesri aakhir kar wapas pehli service par munhasir ho!

**Terraform** **`circular dependencies`** ko bilkul bardasht nahi karta. **Directed Acyclic Graph** mein lafz **`acyclic`** ka seedha matlab hi yahi hai ke data structure mein koi gol ya chakkar wala (**cyclic**) rishta nahi ho sakta. Agar aap aisa karne ki koshish karein ge, toh **Terraform** seedha **error** pheink dega.

**Kya yeh bohat bada masla hai?** Sunne mein yeh bohat bada lagta hai, magar haqeeqat mein yeh kaafi kam (**uncommon**) hota hai. **System architecture** mein (bilkul doosri programming aur engineering ki tarah) jo sab se saada hal zaroorat ko poora kar de wahi sab se behtareen hal hota hai; zyada peecheedah systems ko sambhalna aur theek karna (**debug**) bohat mushkil ho jata hai. Lambi aur peecheedah **dependency chains** wale systems aik ghalat design (**antipattern**) hain — is liye jab bhi **circular dependencies** samne aayein, toh yeh aksar is baat ki nishani hoti hai ke aap ko apne **architecture** par dobara ghor karne ki zaroorat hai.

**Error aane par kya karein:** Sab se pehle **error** mein shamil tamam **resources** ko dekhein aur pehchanein ke woh aapas mein kaise jude hue hain. Bohat saare halaat mein aap ko pata chalega ke woh sirf koi aik **attribute** aapas mein share kar rahe hain — aur us attribute ko kisi aur tareeqay se pass karna mumkin hota hai, jaise aik alag **`variable`** ya **`local value`** bana lena jo wahi qeemat bina kisi doosre **resource** par munhasir hue paida kar de!

Ab musannif is cheez ko **`null provider`** ki madad se dikhate hain. Yeh aik khaas **provider** hai jo humein **`null_resource`** deta hai — aik aisa **resource** jo asal mein kuch bhi nahi karta! Doosri programming zubanon mein isay **`NOOP`** (**no op** ya **no operation**) kaha jata hai. Yeh kyun istemal hota hai, is par **baab 10 (chapter 10)** mein mazeed baat hogi, lekin is ka aik bohat aam istemal **development** ya mukhtalif designs (**patterns**) ko dikhana hota hai. Hum yahan isay yeh dikhane ke liye istemal kar rahe hain ke **Terraform** **circular dependencies** par kya jawab deta hai.

#### Listing 5.10 Services With Circular Dependencies

**File Kahan Banani Hai Aur Kaise Chalani Hai:**

* Apne computer par aik naya khali folder banayein (misal ke tor par `cycle-example/`).
* Us ke andar `main.tf` ke naam se file banayein aur neeche diya gaya code us mein daal kar save kar lein.
* Terminal mein usi folder mein ja kar `terraform init` chalayein (taake `hashicorp/null` provider download ho sake).
* Phir `terraform plan` chalayein — aap ko foran **`Error: Cycle`** nazar aa jayega (kyunke `alpha`, `bravo`, aur `charlie` ne gol chakkar bana liya hai).

```hcl
resource "null_resource" "alpha" { #A
  triggers = { #B
    rebuild = null_resource.charlie.id #C
  }
}

resource "null_resource" "bravo" {
  triggers = {
    rebuild = null_resource.alpha.id #D
  }
}

resource "null_resource" "charlie" {
  triggers = {
    rebuild = null_resource.bravo.id #E
  }
}

#A The null resource doesn't do anything, which makes it useful for testing.
#B The trigger is an object with arbitrary values. If it changes then the resource is recreated.
#C This creates a dependency between alpha and charlie
#D Now bravo depends on alpha.
#E Y With this charlie depends on brava, which depends on alpha, which depends on charlie.

```

**Is Code Ki Har Satar Aur Nishanat (`#A` Se `#E`) Ki Tafseel:**

* **`resource "null_resource" "alpha" { #A`:** Aik khali test resource `alpha` banaya ja raha hai. Musannif ki wazahat (`#A`): **`null_resource`** kuch bhi nahi karta, aur yahi baat usay **testing** ke liye bohat mufeed banati hai.
* **`triggers = { #B`:** Musannif ki wazahat (`#B`): **`trigger`** aik aisa **object** hai jis mein aap apni marzi ki qeematein daal sakte hain; jab bhi is ke andar ki koi qeemat badalti hai toh woh **resource** dobara banaya (**recreate**) jata hai.
* **`rebuild = null_resource.charlie.id #C`:** Musannif ki wazahat (`#C`): yeh **`alpha`** aur **`charlie`** ke beech **inhisaar (dependency)** bana raha hai (`alpha` ko `charlie` ki ID chahiye).
* **`resource "null_resource" "bravo" { ... rebuild = null_resource.alpha.id #D`:** Musannif ki wazahat (`#D`): ab **`bravo`**, **`alpha`** par munhasir ho gaya (`bravo` ko `alpha` ki ID chahiye).
* **`resource "null_resource" "charlie" { ... rebuild = null_resource.bravo.id #E`:** Musannif ki wazahat (`#E` — kitab mein yahan `Y` aur `brava` ke lafz chhape hain, hum ne code block bilkul asli rakha hai): is ke sath **`charlie`**, **`bravo`** par munhasir ho gaya, jo **`alpha`** par munhasir hai, jo wapas **`charlie`** par munhasir hai!
* **Ban'ne wala gol chakkar:** `alpha -> charlie -> bravo -> alpha`! Kisi ko nahi pata ke sab se pehle kaunsa resource banaya jaye.

Pehli baar aisa **error** dekhna kaafi uljhane wala ho sakta hai, khaas tor par agar koi graphs aur chakkar (**cycles**) se waqif na ho. **Achhi baat yeh hai** ke masla pehchanne ke liye zaroori tamaam maloomat khud **error message** ke andar hi mojood hoti hai: jab bhi **`cycle error`** aata hai, **Terraform** un tamam **resources** ke naam ginwa deta hai jo us chakkar mein phanse hote hain.

**Is maslay ka hal:** Aap ko yeh **inhisaar (dependency)** todna padta hai. Aam tor par is ke liye zanjeer mein shamil kisi bhi **resource** ko pakad kar dekha jata hai ke woh kaise jude hain, aur koshish ki jati hai ke wahi maqsad us link ke bina kisi aur tareeqay se poora kiya jaye. Hamari misal mein asal maqsad yeh tha ke agar un mein se kuch badle toh teeno **`null_resources`** dobara ban jayein. Hum yeh kaam aik oonche darjay ka **`variable`** bana kar kar sakte hain jo us tabdeeli ko **trigger** kare!

#### Listing 5.11 Removing Circular Dependencies

**File Kahan Banani Hai Aur Kaise Chalani Hai:**

* Usi `cycle-example/` folder ki `main.tf` file ko neeche diye gaye code se badal kar save kar lein.
* Terminal mein `terraform plan` dobara chalayein — ab koi **cycle error** nahi aayega aur mansooba aaram se ban jayega! (Agar rebuild karwana ho toh bas `-var 'build_id=v2'` jaisi nayi value de kar plan chala dein.)

```hcl
variable "build_id" { #A
  default = null
  type    = string
}

resource "null_resource" "alpha" {
  triggers = {
    rebuild = var.build_id #B
  }
}

resource "null_resource" "bravo" {
  triggers = {
    rebuild = var.build_id
  }
}

resource "null_resource" "charlie" {
  triggers = {
    rebuild = var.build_id
  }
}

#A Create a variable that can be changed to trigger a rebuild.
#B Now use the variable instead of references to the other resources.

```

**Is Code Ki Har Satar Aur Nishanat (`#A` Aur #B) Ki Tafseel:**

* **`variable "build_id" { #A`:** Aik naya **input variable** `build_id` banaya gaya hai jis ki type `string` hai aur default value `null` hai. Musannif ki wazahat (`#A`): aik aisa variable bana lo jisay badal kar sab ko dobara banane (**rebuild**) ka ishara diya ja sake.
* **`alpha`, `bravo`, `charlie` ke andar `rebuild = var.build_id #B`:** Musannif ki wazahat (`#B`): ab aik doosre **resource** ka hawala dene ke bajaye teeno resources seedha **`var.build_id`** ko dekh rahe hain. Is tarah aapas ke teer toot gaye — ab teeno azad hain aur aik hi waqt mein ban sakte hain!

**Doosre tareeqay (aur un ki khami):** Kuch aur tareeqay bhi mojood hain, jaise kisi **resource** ko **Terraform** ke bahar alag se banana aur phir usay **import** kar lena. Lekin yeh tareeqay **Infrastructure as Code** ki asal rooh ko tod dete hain aur **Terraform** istemal karne ke bohat saare faide khatam kar dete hain! Agar aap kabhi aisi jagah phans jayein jahan oopar batayi gayi chhoti tabdeeliyon se **circular dependencies** khatam na ho sakein, toh aap ko waqai apne project ki banaawat (**structure**) aur **architecture** par dobara ghor karna chahiye ke usay thoda saada kaise banaya jaye.

---

### 5.7.2 Cascading Changes

**Cascading changes** ka matlab hai **aik cheez ko chhune se line mein lagi saari agli cheezon ka girte/badalte jana** — bilkul dominoes ki tarah! **Terraform** aur us ka **graphs** istemal karna aap ko is baat par sochne par majboor karta hai ke aapki tabdeeliyan neeche aane wale **inhisaaron (`downstream dependencies`)** par kya asar dalengi. **`terraform graph`** command yeh dekhne ke liye bohat mufeed hai ke project ke tamam **resources** aik doosre se kaise jude hue hain, aur waqtan fawaqtan usay dekhte rehna chahiye taake aapko apne poore system ki wus'at (**scope**) ka andaaza rahe.

Is ke bawajood yeh hamesha wazeh nahi hota ke aik **resource** mein tabdeeli karne se doosra **resource** bhi badal jayega. Yeh cheez tab aur peecheedah ho jati hai jab kuch tabdeeliyan usi jagah par (**in place**) ho jati hain, jabke doosri tabdeeliyon ke liye poore **resource** ko **mita kar dobara banana** padta hai.

**Is maslay ko kam karne ke liye 3 aam usool:**

* **1. Plans ka ghor se jaiza lein:** Apne **`plans`** ko hamesha check karein aur khaas tawajjah un **resources** par dein jo **replace** (mita kar dobara banaye) hone wale hain.
* **2. Wajah samjhein aur zaroorat par `ignore_changes` lagayein:** Agar aap dekhein ke koi aisa **resource** jisay aap mehfooz rakhna chahte hain woh **replace** hone wala hai, toh samajhne ki koshish karein ke kyun. Aam tor par kisi aik khaas **`attribute`** ki wajah se woh **replacement** shuru hoti hai, jo plan ke andar saaf dikh rahi hoti hai. Us **`attribute`** ko **`lifecycle`** meta parameter ke **`ignore_changes`** hissay mein shamil kar dein, aur woh dobara **replacement** trigger nahi karega.
* **3. Dependency chain ko chhota rakhein:** Apne systems mein **dependency chain** ko kam karne ki koshish karein — jitne kam inhisaar honge, utni hi kam jagahon ki fikar karni padegi. Halanke yeh baat kehne mein jitni aasan hai karne mein utni mushkil hai, aur aksar is ke liye aasan totkon ke bajaye poore **architecture** ka jaiza lena padta hai.

Ab apni **TLS** misal (**Listing 5.1**) par wapas ja kar dekhte hain ke aik chhoti si tabdeeli kya gul khilati hai. Musannif kehte hain ke agar hum apne `tls_private_key.ca_key` resource mein **`algorithm`** ko **`ECDSA`** se badal kar **`ED25519`** kar dein *(chhoti si bareek baat: yaad karein **Listing 5.1** mein `ca_key` shuru mein `"ED25519"` thi — kitab ke is tajurbay mein us waqt `ca_key` par `"ECDSA"` laga kar pehle apply kiya gaya tha aur phir usay `"ED25519"` par badal kar yeh plan chalaya gaya)*, toh jab hum **`terraform plan`** dobara chalayein ge, us sirf aik chhoti si tabdeeli ki wajah se hamare **tamam certificates** dobara banne (**re-create**) par majboor ho jayein ge!

#### Listing 5.12 Cascading Changes

**Kahan Aur Kaise Chalani Hai:**

* Apne `tls-example/` folder mein jayein jahan 11 **resources** pehle se apply ho chuke hon (`ca_key` ke `algorithm = "ECDSA"` ke sath).
* `main.tf` mein `tls_private_key.ca_key` ka `algorithm` badal kar `"ED25519"` kar dein aur file save karein.
* Terminal mein `terraform plan -out cascading_changes.tfplan` chalayein.

```text
$ terraform plan -out cascading_changes.tfplan

tls_private_key.ca_key: Refreshing state... [id=4c9b44687d30a59610287574ea4efccbfda02f52]
tls_private_key.child_key["bravo.example.com"]: Refreshing state... [id=8ec2521d90a08a519a726f138b19199d6ed6437a]
tls_private_key.child_key["charilie.example.com"]: Refreshing state... [id=435155292c21a131097fcceb9a766e665f2f8ebc]
tls_private_key.child_key["example.com"]: Refreshing state... [id=9d9c8317f875a36b5bc57e670fd47635492d2d68]
tls_cert_request.child_request["example.com"]: Refreshing state... [id=7167dd2d7a84a0e93649fe8da51d4a09242f41c1]
tls_cert_request.child_request["bravo.example.com"]: Refreshing state... [id=8a9ed6e21bdf631b6fa5eae4ee1a19054b18c83f]
tls_cert_request.child_request["charilie.example.com"]: Refreshing state... [id=a2cf771109b74a9aac1f5e53e6315541b6f0ce87]
tls_self_signed_cert.ca_cert: Refreshing state... [id=309484103170820270480956366529397861852]
tls_locally_signed_cert.child_certificate["bravo.example.com"]: Refreshing state... [id=204072872684390236721245131254840137061]
tls_locally_signed_cert.child_certificate["example.com"]: Refreshing state... [id=78866308622325048575924014004743394875]
tls_locally_signed_cert.child_certificate["charilie.example.com"]: Refreshing state... [id=132895264876037149366012245488140588707]

Terraform used the selected providers to generate the following execution
plan. Resource actions are indicated with the following symbols:
-/+ destroy and then create replacement

Terraform will perform the following actions:

  # tls_locally_signed_cert.child_certificate["bravo.example.com"] must be replaced
-/+ resource "tls_locally_signed_cert" "child_certificate" {
      ~ ca_cert_pem           = <<-EOT # forces replacement #A
          truncated certificate
        EOT -> (known after apply) # forces replacement
      ~ ca_key_algorithm      = "ECDSA" -> (known after apply) #B
      ~ ca_private_key_pem    = (sensitive value) # forces replacement #C
      ~ cert_pem              = <<-EOT
            -----BEGIN CERTIFICATE-----
            truncated certificate
            -----END CERTIFICATE-----
        EOT -> (known after apply)
      ~ truncated
    }

  # tls_locally_signed_cert.child_certificate["charilie.example.com"] must be replaced
-/+ resource "tls_locally_signed_cert" "child_certificate" {
      ~ truncated #D
    }

  # tls_locally_signed_cert.child_certificate["example.com"] must be replaced
-/+ resource "tls_locally_signed_cert" "child_certificate" {
      ~ truncated #E
    }

  # tls_self_signed_cert.ca_cert must be replaced
-/+ resource "tls_self_signed_cert" "ca_cert" {
      ~ truncated #F
    }

  # tls_private_key.ca_key must be replaced
-/+ resource "tls_private_key" "ca_key" {
      ~ algorithm                     = "ECDSA" -> "ED25519" # forces replacement #G
      ~ truncated
    }

Plan: 5 to add, 0 to change, 5 to destroy. #H


#A The Cert PEM is changing, which forces this resource to change.
#B The CA Key Algorithm, which is what we changed, is also being detected by this resource.
#C The private key changing forces this resource to change as well.
#D This certificate has the same changes detected by the others.
#E This certificate has the same changes detected by the others.
#F This certificate has the same changes detected by the others.
#G The change we made is forcing this private key to be replaced instead of updated.
#H Our one change has caused five resources to be replaced.

```

**Is Command Aur Output Ki Har Satar Aur Nishanat (`#A` Se `#H`) Ki Tafseel:**

* **`$ terraform plan -out cascading_changes.tfplan`:** Mansooba bana kar usay `cascading_changes.tfplan` file mein mehfooz kiya ja raha hai.
* **11 `Refreshing state...` lines:** Pehle tamam 11 mojooda resources ko un ki IDs ke zariye refresh karke taaza haalat jaanchi gayi.
* **`-/+ destroy and then create replacement`:** Nishan zahir kar raha hai ke tabdeeli seedhi nahi hogi, balkay purane resources mitaye jayein ge aur naye banenge.
* **`tls_locally_signed_cert.child_certificate["bravo.example.com"]`:**
* `~ ca_cert_pem = <<-EOT # forces replacement #A ... EOT -> (known after apply) # forces replacement`: Musannif ki wazahat (`#A`): **CA** ka certificate PEM badal raha hai, jo is **child certificate** ko bhi badalne (aur replace hone) par majboor karta hai.
* `~ ca_key_algorithm = "ECDSA" -> (known after apply) #B`: Musannif ki wazahat (`#B`): **`CA Key Algorithm`** — jo asal cheez hum ne badli thi — woh yahan is child resource mein bhi pakdi ja rahi hai.
* `~ ca_private_key_pem = (sensitive value) # forces replacement #C`: Musannif ki wazahat (`#C`): **CA** ki zaati chabi badalne se yeh **resource** bhi replace hone par majboor hota hai.
* `~ cert_pem = <<-EOT ... -> (known after apply)`: Naya signed certificate **apply** hone ke baad hi maloom hoga.


* **`child_certificate["charilie.example.com"]` (`#D`), `child_certificate["example.com"]` (`#E`), aur `tls_self_signed_cert.ca_cert` (`#F`):** Musannif ki wazahat (`#D`, `#E`, `#F`): in teeno certificates mein bhi bilkul yahi tabdeeliyan pakdi gayi hain (safha bachane ke liye chhoti ki gayi hain).
* **`tls_private_key.ca_key` (`#G`):** `~ algorithm = "ECDSA" -> "ED25519" # forces replacement #G`. Musannif ki wazahat (`#G`): yahi woh asli jagah thi jahan hum ne code badla tha — aur yeh tabdeeli chabi ko usi jagah update karne ke bajaye poori tarah **replace** karne par majboor kar rahi hai!
* **`Plan: 5 to add, 0 to change, 5 to destroy. #H`:** Musannif ki wazahat (`#H`): hamari **sirf aik** chhoti si tabdeeli ne kul **5 resources** ko mita kar dobara banne par majboor kar diya! (Ghor karein: `child_key` aur `child_request` ko hath nahi laga kyunke woh `ca_key` par munhasir nahi thay.)

Jaisa ke aap yahan dekh sakte hain, code — ya yahan tak ke **input variables** — mein aik chhoti si tabdeeli bhi neeche (**downstream**) bohat badi tabdeeliyan paida kar sakti hai. Agar is misal wale **TLS certificates** asli duniya mein istemal ho rahe hote, toh is se aur bhi zyada tabdeeliyan shuru ho sakti thin — jaise **services ka dobara reload hona** ya **load balancers** ka usi jagah badal jana!

**Plan chalate waqt sunehri nishani:** Hamesha **`forces replacement`** ki warning par nazar rakhein — yehi batati hai ke aapki tabdeeli aapki umeed se kahin zyada kaam kar rahi hai.

Agar aap ko koi ghair-mutawaqqa (**unexpected**) **replacement** nazar aaye, toh apne aap se yeh sawal zaroor poochein: kya aap waqai chahte hain ke woh **resource** badal diya jaye, ya purane **resources** ko apni jagah rehne dena theek hai? Yehi woh maqam hai jahan **baab 2 (chapter 2)** mein padha hua **`ignore_changes`** lifecycle rule kaam aata hai: agar aap chahte hain ke tabdeeli sirf naye banne wale **resources** par lage magar mojooda **resources** ko **replace** hone par majboor na kare, toh aap hamesha us wajah banne wale **attribute** ko ignore kar sakte hain.

---

### 5.7.3 Hidden Dependencies

**Cascading changes** se milta julta aik aur masla **`hidden dependencies`** (chhupe hue inhisaar) ka hai. **Hidden dependencies** us waqt paida hoti hain jab asli **infrastructure** ki aik cheez doosri par munhasir hoti hai, **lekin code mein un ke beech koi jor/link mojood nahi hota** (yani aik **resource** ka koi **attribute** utha kar doosre ko nahi diya gaya hota).

In links ke baghair **Terraform** ko pata hi nahi chalta ke pehle kis ko banana hai — is liye woh kisi **resource** ko us ki zaroori cheez banne se pehle hi banane ki koshish kar sakta hai!

**Kab is se farq nahi padta:** Agar aapke paas aik **`microservice architecture`** ho jis mein bohat si services aapas mein baat karti hain, toh woh chalne ke liye aik doosre par munhasir toh hongi, lekin mumkin hai ke agar sab aik sath tayyar na bhi hon tab bhi woh **launch** ho jayein. Pehli dafa system chalne par koi service tab tak **errors** dikhayegi jab tak us ki zaroori doosri services oopar nahi aa jatin, lekin aakhir kar woh masla khud hi theek ho jata hai.

**Kab yeh masla nahi chhodta (haqeeqi misal):** Kuch halaat itne meharban nahi hote! Is ki kaafi aam misal **`internet access`** hai. Agar aap **Terraform** ki madad se kisi cloud provider (**AWS**, **Azure**, **GCP**) ke andar aik **network** sambhal rahe hain, toh aapko us network ko kisi na kisi tareeqay se internet ki rasayi deni padti hai. Is ka tareeqa har cloud mein mukhtalif hota hai, magar yeh aksar baqi **resources** se bilkul alag-thalag (**disconnected**) hota hai — yani **Terraform** mein koi seedha link/dependency nahi banti. Is wajah se **resources** banne mein mukammal tor par **fail** ho sakte hain.

**Is ka hal (`depends_on`):** Aisi soorat mein aap **`depends_on`** meta argument ki madad se **wazeh (`explicit`) inhisaar** bana dete hain. Musannif ki **AWS** misal: agar aap jaante hain ke **`NAT Gateways`** (woh resource jo private networks ko internet chalane ki ijazat deta hai) tab tak launch nahi ho sakte jab tak **`Internet Gateway`** (woh resource jo aik `VPC` ke liye internet chalu karta hai) chal na raha ho, toh aap un ke darmiyan **`depends_on`** se rishta wazeh kar dete hain — warna poora imkaan hai ke **`NAT Gateway`** banne mein nakam ho jayega!

**Aik aham tawazun (`balancing act`):** Bareek been padhne walon ne ghor kiya hoga ke yeh mashwara bilkul pichle hissay (`5.7.2 Cascading Changes`) ke ulat lag raha hai! Wahan hum ne **dependencies** kam karne ko kaha tha, aur yahan **explicit dependency** dalne ko keh rahe hain! Musannif kehte hain ke yeh woh jagah hai jahan hamesha tawazun (**balance**) rakhna padta hai: system jitna zyada saada hoga usay samajhna aur sambhalna utna hi aasan hoga, lekin system ko jitne zyada **features** dene honge woh utna hi zyada peecheedah banta jayega. Asli kaam mein yeh kaisa chalega, is ke liye tajurba karna aur apne banaye hue system ko samajhna zaroori hota hai.

---

### 5.7.4 Always Detected Changes

Musannif is qism ke **bug** ko **`eternal drift`** (kabhi na khatam hone wala farq) kehte hain — jahan chahe aap kitni hi baar `plan` aur `apply` chala lein, **Terraform** phir bhi tabdeeli pakadta rehta hai! Musannif ko yeh bug sab se kam pasand hai aur woh isay **provider** ki satah ka bug mante hain. Yeh is liye hota hai kyunke **provider**, **Terraform** aur apni istemal ki hui **API** ke darmiyan sahi tarah tarjuma (**translate**) nahi kar raha hota.

**Asli misal:** Maan lo aap ne kisi **attribute** ko poora number **`45`** set kiya. Jab **Terraform** refresh chalata hai, toh **API** usay point wala number (**float**) **`45.0`** bana kar wapas bhejti hai — aur **Terraform** isay aik tabdeeli samajh kar dobara badalne ko khada ho jata hai!

**Aisa kin 5 tareeqon se ho sakta hai:**

* Pooray numbers (**integers**) ko point wale numbers (**floats**) mein badal dena.
* Sahi/ghalat (**booleans**) ko text (**strings**) mein badal dena.
* Kisi **`list`** ki tarteeb (**order**) badal dena.
* Chhote-bade mile-jule haroof wali **string** ko sab chhote haroof (**lowercase**) mein badal dena.
* Kisi chhute hue (**missing**) argument ko khali string (`""`) ya **`0`** mein badal dena.

**Aaj kal ki haalat:** Pehle yeh masla bohat aam hua karta tha, magar **Terraform plugin framework** mein behtariyon aur **providers** ke zyada pukhta (**mature**) hone ki wajah se is mein bohat behtari aa gayi hai. Aaj kal yeh **error** kaafi kam (**rare**) milta hai — lekin jab aa jaye toh bohat tang karta hai.

**Is ka hal:** Agar mumkin ho toh apna **input** bilkul waisa hi kar dein jaisa **API** wapas bhejti hai (albatta kuch **APIs** apne jawabon mein ghair-mustaqil hoti hain jis se yeh mushkil ho jata hai):

* Agar **API** **lowercase** string wapas de, toh apne input mein bhi **lowercase** likhein.
* Agar **API** koi **list** aik khaas tarteeb mein de, toh apni list ko bhi usi tarteeb mein laga kar (**sort** karke) dein.
* Us ke baad us **provider** ke **problem tracker** (jaise GitHub issues) par jayein, aur agar kisi aur ne yeh masla report nahi kiya ho toh khud darj (**file**) kar dein taake developers ko is ka pata chal sake.

---

### 5.7.5 Calculated Values and Iterations

**Terraform** mein aap ka samna jis sab se badi pabandi (**limitation**) se ho sakta hai, woh hai **`for_each`** aur **`count`** meta arguments ka hisaab lagana. Yaad dahani ke liye: yeh dono meta arguments tay karte hain ke aap kitne **resources** banana aur sambhalna chahte hain:

* **`count`:** Is mein aap aik **number** dete hain.
* **`for_each`:** Is mein aap aik **`map`**, **`set`**, ya **`object`** dete hain.

**Asal masla kya hai:** In dono meta arguments ko di jane wali qeematein **`plan time`** (mansooba bante waqt) par **maloom** honi chahiyein! Yeh kisi aisi qeemat par munhasir **nahi** ho saktin jo sirf **`apply`** chalne ke **baad** pata chalti ho (**known after apply**). Asli kaam mein is ka matlab hai ke koi bhi qeemat jo kisi **resource** se nikal kar aaye — jaise kisi resource ki **`ID`** ya **`IP address`** — usay **`count`** ya **`for_each`** ki ginti nikalne mein istemal **nahi** kiya ja sakta!

Doosre lafzon mein: **Terraform** ko **`resource graph`** banane ke liye pehle hi yeh janna zaroori hota hai ke `count` aur `for_each` ki qeematein kya hain. Is ilm ke bina woh zaroori **resource nodes** nahi bana sakta. Agar `count` ya `for_each` kisi aisi qeemat par munhasir ho jo planning ke dauran **Terraform** ko pata hi na ho, toh woh graph ko us nuqtay se aage bana hi nahi payega!

**Yeh uljhawat kyun paida hoti hai:** **Terraform** mein bohat saari **dependencies** khud-ba-khud calculate hoti hain, is liye hamesha yeh saaf nahi dikhta ke koi value kisi resource ke attribute se aayi hai ya nahi. Khaas tor par **modules** ke sath aisa bohat hota hai: ho sakta hai aik **module** seedha chalane par bilkul sahi chale, lekin jab aap bahar se kuch attributes us mein bhejein toh woh **`count`** ya **`for_each`** ko aise badal dein ke **Terraform** sahi waqt par un ka hisaab na laga paye!

**Musannif ki misal:** Maan lo aap ke paas aik **module** hai jo aik **virtual machine** banata hai, us machine ki bunyad par aik **DNS record** banata hai, aur phir agar woh **DNS record** kisi khaas domain mein ho toh aik **Elastic IP address** jodta hai. Agar aap **DNS record** resource se domain utha kar security group attachment ko control karne ki koshish karein ge, toh woh fail ho jayega.

#### Listing 5.13 Accidental Use of Computed Value for Count

**File Kahan Banani Hai Aur Kaise Chalani Hai:**

* Aik naya khali folder banayein (misal ke tor par `computed-count-example/`) aur us mein `main.tf` ke naam se yeh code rakhein (yeh **AWS provider** ki misal hai, is liye **AWS** configure karke `terraform init` aur `terraform plan -var 'domain=example.com'` chalane par **`count`** ke liye computed value ka error dikhega).
* *(Aik bareek aur madadgar note: kitab ke is asli code mein teen chhoti typing ghaltiyan bhi hain jinhein hum ne rule ke mutabiq bilkul waisa hi rakha hai: pehli yeh ke `aws_route53_record.name` likha hai jabke resource ka naam `aws_route53_record.example.name` hai; doosri yeh ke `endswith(str, suffix)` mein kitab ne `"example.com"` pehle aur domain doosre number par likha hai; aur teesri yeh ke `aws_route53_record` ke `name` mein `.zone_id`/`.id` likh diya gaya hai jabke wahan zone ka `.name` aata hai. Asal seekhne wala concept wahi hai ke `use_eip` aik resource attribute par munhasir hai!)*

```hcl
variable "domain" {
  description = "The base domain to use for DNS records."
  type        = string
}

locals { #A
  use_eip    = endswith("example.com", aws_route53_record.name) #B
  ip_address = local.use_eip ? aws_eip.example[0].public_ip : aws_instance.example.public_ip #C
}


data "aws_ami" "ubuntu" { #D
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"]
}

resource "aws_instance" "example" { #E
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
}

resource "aws_eip" "example" {
  count  = local.use_eip ? 1 : 0 #F
  domain = "vpc"
}

resource "aws_eip_association" "eip_assoc" {
  count         = local.use_eip ? 1 : 0 #G
  instance_id   = aws_instance.example.id
  allocation_id = aws_eip.example[0].id
}

data "aws_route53_zone" "example" {
  name         = var.domain
  private_zone = true
}

resource "aws_route53_record" "example" {
  zone_id = data.aws_route53_zone.example.id
  name    = "instance.${data.aws_route53_zone.example.id}"
  type    = "A"
  records = [local.ip_address]
}

#A We're referencing resources that are defined below, but that's okay because Terraform doesn't care about the order.
#B If the domain is example.com, then use an EIP. Note that it's pulling the value from the DNS Record resource, which introduces a dependency.
#C If we are using an EIP then use it's IP address, otherwise use the machine's IP address.
#D As a reminder, this is how we look up the AMI for an instance type.
#E Here we create our instance.
#F This is where we run into problems. The use_eip local uses the domain from the dns record, which isn't available during planning.
#G The error is also going to show up here.

```

**Is Code Ki Har Satar Aur Nishanat (`#A` Se `#G`) Ki Tafseel:**

* **`variable "domain"` block:** `description` aur `type = string` ke sath base domain lene wala variable.
* **`locals { #A`:** Musannif ki wazahat (`#A`): hum un **resources** ka hawala oopar de rahe hain jo file mein neeche likhe hain, magar yeh bilkul theek hai kyunke **Terraform** ko code ki tarteeb se koi farq nahi padta.
* **`use_eip = endswith("example.com", aws_route53_record.name) #B`:** Musannif ki wazahat (`#B`): agar domain `example.com` ho toh **`EIP`** (Elastic IP) istemal karo. Ghor karein ke yeh value **DNS Record resource** se nikal raha hai, jis se aik **dependency** ban rahi hai (yeh value apply se pehle maloom nahi hogi!).
* **`ip_address = local.use_eip ? aws_eip.example[0].public_ip : aws_instance.example.public_ip #C`:** Musannif ki wazahat (`#C`): agar hum **`EIP`** istemal kar rahe hain toh us ka **IP address** lo, warna seedha **virtual machine** ka apna **public IP address** istemal karo.
* **`data "aws_ami" "ubuntu" { #D`:** Musannif ki wazahat (`#D`): yaad dahani ke liye, is tarah hum `ubuntu-focal-20.04-amd64-server-*` ki sab se taaza (`most_recent = true`), **`hvm`** virtualization wali **`AMI`** (Canonical owner `099720109477` se) dhoondhte hain.
* **`resource "aws_instance" "example" { #E`:** Musannif ki wazahat (`#E`): yahan oopar dhoondhi gayi **`AMI`** aur `t3.micro` size ke sath hamara **EC2 instance** banaya ja raha hai.
* **`resource "aws_eip" "example" { count = local.use_eip ? 1 : 0 #F ...`:** Musannif ki wazahat (`#F`): **yehi woh jagah hai jahan musibat shuru hoti hai!** `use_eip` local DNS record se value le raha hai jo planning ke waqt dastiyab hi nahi hai — is liye **Terraform** `count` (`1` ya `0`) ka faisla hi nahi kar sakta!
* **`resource "aws_eip_association" "eip_assoc" { count = local.use_eip ? 1 : 0 #G ...`:** Musannif ki wazahat (`#G`): bilkul wahi **error** yahan bhi samne aayega, kyunke yeh **`count`** bhi usi `local.use_eip` par munhasir hai.
* **`data "aws_route53_zone" "example"`:** `var.domain` ke mutabiq private DNS zone talash kar raha hai.
* **`resource "aws_route53_record" "example"`:** `zone_id`, `name`, `type = "A"`, aur `records = [local.ip_address]` ke sath `A` record bana raha hai. (Yahan aik aur dilchasp baat dikh rahi hai: `aws_route53_record` khud `local.ip_address` par munhasir hai, aur `local.use_eip` wapas `aws_route53_record` par — yani yahan **circular** phansa hua rishta bhi khada ho jata hai!)

**Sab se aasan hal:** Koshish karein ke **computed value** (jo resource banne ke baad milti ho) ki jagah aisi value istemal karein jo **computed na ho** (yani planning ke waqt pehle se pata ho). Yahan hum seedha **`aws_route53_record`** resource ke attribute ke bajaye **`var.domain`** input variable par bharosa karke yeh masla foran hal kar sakte hain!

#### Listing 5.14 Avoiding the Computed Value in Count

**File Kahan Banani Hai Aur Kaise Chalani Hai:**

* Usi `computed-count-example/` folder ki `main.tf` file mein **Listing 5.13** ko neeche diye gaye code se badal kar save kar lein (ab `use_eip` seedha `var.domain` ko dekh raha hai).
* Us ke baad `terraform plan -var 'domain=example.com'` chala kar jaiza lein.

```hcl
variable "domain" {
  description = "The base domain to use for DNS records."
  type        = string
}

locals {
  use_eip    = endswith("example.com", var.domain) #A
  ip_address = local.use_eip ? aws_eip.example[0].public_ip : aws_instance.example.public_ip
}


data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"]
}

resource "aws_instance" "example" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
}

resource "aws_eip" "example" {
  count  = local.use_eip ? 1 : 0 #B
  domain = "vpc"
}

resource "aws_eip_association" "eip_assoc" {
  count         = local.use_eip ? 1 : 0 #C
  instance_id   = aws_instance.example.id
  allocation_id = aws_eip.example[0].id
}

data "aws_route53_zone" "example" {
  name         = var.domain
  private_zone = true
}

resource "aws_route53_record" "example" {
  zone_id = data.aws_route53_zone.example.id
  name    = "instance.${data.aws_route53_zone.example.id}"
  type    = "A"
  records = [local.ip_address]
}

#A Rather than depend on the resource, we're using the variable directly.
#B Now this will work, as the value can be resolved during the planning phase.
#C This will also work.

```

**Is Code Ki Badli Hui Satron Aur Nishanat (`#A` Se `#C`) Ki Tafseel:**

* **`use_eip = endswith("example.com", var.domain) #A`:** Musannif ki wazahat (`#A`): kisi resource par munhasir hone ke bajaye ab hum seedha **`var.domain`** variable istemal kar rahe hain — jo **planning** shuru hone se pehle hi maloom hota hai!
* **`aws_eip.example` mein `count = local.use_eip ? 1 : 0 #B`:** Musannif ki wazahat (`#B`): ab yeh bilkul theek kaam karega, kyunke `local.use_eip` ki value planning ke marhalay mein hi hal ki ja sakti hai.
* **`aws_eip_association.eip_assoc` mein `count = local.use_eip ? 1 : 0 #C`:** Musannif ki wazahat (`#C`): yeh bhi ab bilkul theek kaam karega.

**`for_each` Ke Sath Bhi Bilkul Yahi Masla Aur Hal:** Agar kisi **`object`** ya **`list`** ke andar ki koi bhi value kisi **resource attribute** se ban rahi ho, toh usay **`for_each`** ke sath istemal **nahi** kiya ja sakta. Lekin agar aap ko yeh pata ho ke us **object** mein kitni **keys** hain (ya **list** mein kitne **items** hain), toh aap **retrieved values** par munhasir hue bina **`count`** aur us ke **`index`** ki madad se bilkul wahi kaam kar sakte hain jo **`for_each`** se karwana tha!

**Aik aur jugaad (jis se musannif sakhti se mana karte hain):** Is maslay se nikalne ka aik aur tareeqa bhi hai, magar musannif kehte hain ke woh **waqai mashwara dete hain ke aisa kabhi na karein!** Aap **`resource targeting`** (jis ka zikr is baab ke Plan section mein hua tha) ki madad se pehle woh resources bana sakte hain jin ki zaroorat `for_each` ya `count` ko hai; us ke baad jab agla `plan` chalayein ge toh un mojooda values ki bunyad par iterator calculate ho jayega. **Is ka bada nuqsaan:** is ka matlab hota hai ke aapke **Terraform modules** bina kisi izafi shuruati logic (**bootstrapping logic**) ke nahi chal sakte! Is se aapke code ka istemal aur dekh-bhaal (**maintenance**) bohat peecheedah ho jati hai. Is jugaad se kahin behtar hai ke code ko sudhar kar (**refactor** karke) is maslay ko jadh se hal kar diya jaye.

---

### 5.7.6 Failed State Updates

**Terraform** mein aap ka samna jin sab se ziyada tang karne wali aur ghair-mutawaqqa (**unpredictable**) ghaltiyon se ho sakta hai, un mein se aik yeh hai ke **asli duniya mein tabdeeli toh ho jaye, magar usay dikhane ke liye `state` update hi na ho sake!**

Aisi ghaltiyan kaafi kam (**rare**) hoti hain aur aam tor par tab pesh aati hain jab us bunyadi system mein koi kharabi aa jaye jis par **Terraform** chal raha hai: ya toh system hi **crash** ho gaya ho, ya phir **`state backend`** tabdeeliyan mehfooz karne ke bajaye koi **error** wapas bhej de.

**Isay kaise theek karein — yeh tabdeeli ki qism par munhasir hai:**

* **Agar sirf `updates` ya `deletions` (tabdeeliyan ya mitane ke kaam) thay:** Aam tor par aap aik **`refresh-only apply`** chala kar is maslay se nikal sakte hain. Us waqt **Terraform** asli duniya ki tabdeeliyon ko dekh kar unhein **`state`** mein mehfooz kar lega. Us ke baad aik aam **`plan`** chala kar tasdeeq kar lena achhi aadat hai taake pakka ho jaye ke sab kuch aapke code ke sath bilkul barabar hai.
* **Agar `Terraform` ne naye `resources` banaye thay aur woh `state` mein shamil nahi hue:** Is soorat mein aap ke paas **do** raaste hain:
1. Un naye resources ko seedha apni **`state`** mein **`import`** kar lein.
2. Ya un resources ko haath se (**manually**) mita dein aur phir pichle tareeqay ki tarah **`refresh-only apply`** chala dein.



**In dono sooraton mein yeh farq kyun hai:** Bilkul aasan wajah hai! **Update** ya **deletion** ke waqt **Terraform** ko pata hota hai ke kis **resource** ko dhoondhna hai kyunke us ki **`ID`** pehle se **`state`** mein mehfooz hoti hai. Lekin agar pehli dafa naye **resources** banate waqt **`Terraform`** **`state`** save karne mein nakam ho jaye, toh usay koi **tasawwur/ilm** hi nahi hota ke woh **resources** asal mein ban chuke hain — is liye agli runs mein talash karne ke liye us ke paas koi **ID** hi nahi hoti!

**`State`** ko sambhalna **Terraform** istemal karne ke sab se aham hisson mein se aik hai. Agla baab (**chapter 6**) poora isi baat par hai ke **Terraform** **`state`** ko kaise sambhalta hai, aur is mein gehrai se bataya gaya hai ke in qism ki ghaltiyon ko shuru se hi kaise roka jaye.

---

## Summary

Kitab ke mutabiq is poore baab ka nichor in saat bunyadi nuqton mein hai:

* **`Graphs`** aik aisa data structure hain jo **`nodes`** (cheezon) ke darmiyan rishton ko zahir karne ke liye istemal hota hai.
* **Terraform** apne zariye banaye gaye systems ko dikhane ke liye **graphs** istemal karta hai.
* **Terraform** apne **`plans`** (mansoobon) ko dikhane ke liye bhi **graphs** hi istemal karta hai.
* **`terraform graph`** command ki madad se **Terraform configurations** aur **plans** ko tasveer ki shakal mein dekha (**visualize**) ja sakta hai.
* **`terraform plan`** command mansoobay banati hai aur isay mukhtalif **modes** aur **options** ke sath chalaya ja sakta hai.
* **`terraform apply`** command mansoobon ko chalati hai — chahe woh aik mehfooz ki gayi **plan file** ke tor par diye jayein ya woh khud apna plan bana kar chalaye.
* Behad taqatwar hone ke bawajood, **Terraform** ka **`DAGs`** istemal karna kuch **khadshe (`pitfalls`)** aur mumkinah **errors** ki qismein bhi samne laata hai.

