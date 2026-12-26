# 6. State Management

## This Chapter Covers

Is poore chapter mein Robert Hafner humein **Terraform state** ke bare mein bilkul buniyad se lekar gehrai tak yeh **saat aham cheezein** sikhane wale hain:

* **State ke wujood ki wajuhaat:** Aakhir state kyun banayi gayi aur is ki zaroorat kyun pari.
* **State ko manage karne ki zaroori ehtiyatein:** State ko sambhalte waqt kin-kin baton aur khatron ka khayal rakhna parta hai.
* **Markazi (centralized) backends mein state ko store karna:** State file ko apne computer ki bajaye kisi mehfooz aur sab ke liye qabil-e-rasai jagah par rakhna.
* **State ki andarooni banawat (structure):** State ke andar data kis shakal aur tarteeb mein mehfooz hota hai.
* **Aam state errors ko theek karna:** Rozmarra kaam ke dauran state se mutalliq jo masle aur ghaltiyan aati hain, unhein kaise sudhara jaye.
* **Cross-project state access:** Ek Terraform project ke andar rehte hue kisi doosre project ke state ka data kaise parha aur istemal kiya jaye.
* **Aise resources jo sirf state mein maujood hote hain:** Woh khaas resources jin ka asli cloud mein koi wujood nahi hota, sirf state file ke andar bante aur rehte hain.

Jab bhi aap **Terraform** istemal karte hain, to **state** ka lafz aur is ka tasawwur bohat baar samne aata hai. Pehle **Chapter 1** mein hum ne is ki mukhtasar si baat ki thi aur isay yun define kiya tha: **"un resources ke bare mein metadata (yani data ke bare mein tafseeli maloomat) ka majmooa jinhein Terraform manage karta hai."** Lekin ab asal sawal yeh hai ke state gehrai mein hai kya, aur humein is ki zaroorat aakhir parti kyun hai?

State ko samajhne ka sab se aasan aur bachoan wala tareeqa yeh hai ke pehle yeh samjha jaye ke ek aisa system kaisa dikhta hai jis ke paas **state na ho** — jisay takneeki zaban mein **stateless system** kaha jata hai. Jab aap programming languages aur network protocols ke sath kaam karte hain, to ek stateless system woh hota hai jis ke paas **pichle runs (kaamon) ki koi yaad-dasht (memory) nahi hoti**. Har interaction (rabta ya darkhwast) ek bilkul alag-thalag (**standalone**) kaam hota hai, jis ka apne se pehle hone wale kisi bhi interaction par koi inhisaar nahi hota.

* **Aasan misal:** Farz karein ek dukaandar hai jis ki yaad-dasht har second ke baad saaf ho jati hai. Aap ne us se abhi chai mangi, ek second baad agar aap bolenge "aur cheeni kam rakhna", to woh bolega "kaunsi chai? aap kaun hain?". Usay har baar shuru se poori baat batani paregi kyunke us ke paas pichli baat ka koi record nahi.
* **Book ki real-world misal (HTTP-based REST protocol):** Agar aap ne kabhi web-based APIs ke sath kaam kiya ho, to aap shayad **HTTP-based REST protocol** se waqif honge. Yeh ek behtareen misal hai ek stateless system ki. Is mein server ko bheji jane wali **har request ke andar woh tamam maloomat hona zaroori hoti hai** jo us request ko poora karne ke liye chahiye — maslan user kaun hai (token/auth), kya chahiye, aur konsa data badalna hai — kyunke server pichli request ko yaad hi nahi rakhta.

Doosri taraf, jin systems ke paas state hoti hai — jinhein **stateful systems** kaha jata hai — woh is se thore mukhtalif hote hain. Stateful systems ke paas **pehle kya ho chuka hai us ki ek yaad-dasht (memory) hoti hai**, aur woh usi yaad-dasht ko istemal karke apne maujooda qadam (**current actions**) uthate hain. Is ka seedha matlab yeh hua ke unhein system ki maujooda halat (**current state**) ka record (hisaab-kitaab) rakhna parta hai — aur isi wajah se inhein "stateful" aur is record ko "state" kaha jata hai.

* **Aasan misal:** Ab wahi dukaandar sochiye jis ke paas ek register (diary) ho. Jab aap kehte hain "cheeni kam rakhna", to woh apni diary kholta hai, dekhta hai "oh han, is customer ki chai pehle likhi hui hai", aur usi hisaab se agla kaam karta hai.
* **Terraform ka kirdar:** **Terraform ek stateful system hai.** Yeh apne control mein maujood tamam resources (servers, networks, buckets waghera) ka ek mukammal record apne paas rakhta hai, aur **har `plan` ke hissay ke taur par us record ko refresh (taza)** karta hai taake pata chal sake ke is waqt asli cloud mein cheezein kis halat mein hain.

State ko barqarar (maintain) rakhna koi muft ka faisla nahi hai — is ke **fayde** bhi hain aur **nuqsanat** bhi hain:

* **Ek taraf (Fayda):** State ki wajah se Terraform ko apni **performance (raftaar) behtar** karne aur apne **engine ki complexity (pecheedgi) kam** karne mein madad milti hai.
* **Doosri taraf (Zimmedari / Nuqsan):** Is faislay ki keemat yeh hai ke ab Terraform istemal karne wale **users ko khud is state ko store aur manage** karna parta hai (agar state gum ho jaye ya ghalat haath lag jaye to masla ban jata hai).

Is poore chapter mein hum isi faislay ke **asaraat (implications)** aur **trade-offs (fayde-nuqsan ke samjhoton)** par tafseel se baat karenge. Hum tukra tukra (step-by-step) samjhenge ke Terraform state kyun istemal karta hai, state ke peeche kaam karne wale **data structures** kaise dikhte hain, aur aap apni state ko sab se zyada **mehfooz (secure)** aur **mazboot/qabil-e-bharosa (resilient)** tareeqe se kaise sambhal sakte hain.

---

# 6.1 Purpose of State

Jis tarah Terraform ke bananay walon ne ek **imperative language** (jahan har qadam likhna parta hai ke kaam kaise karna hai) ki bajaye **declarative language** (jahan sirf yeh batana parta hai ke aakhir mein nateeja kaisa chahiye) ko chuna tha — bilkul usi tarah **stateless system** ki bajaye **stateful system** ka intekhab karna bhi Terraform ka ek **buniyadi design choice (core design choice)** hai. Yeh faisla itna bara aur gehra hai ke yeh Terraform ke har ek hissay par asar dalta hai.

Har bare engineering faislay ki tarah is mein bhi **trade-offs** shamil hain jin par thanday dimagh se ghaur karna zaroori hota hai. Is se pehle ke hum state ke nuqsanat ya mushkilat (downsides) ki taraf jayein, aaiye pehle un char bare **faydon (benefits)** ko ghaur se dekhte hain jo state Terraform ko deti hai.

## 6.1.1 Real-World Linkage

Jo log naya naya Terraform seekh rahe hote hain, un ka sab se aam sawal yeh hota hai: **"Terraform ko kaam karne ke liye state ki zaroorat hi kyun parti hai? Yeh seedha cloud se pooch kyun nahi leta?"**

Is ka sab se bada jawab **asli duniya ke sath mazboot rishta (Real-World Linkage)** hai:

* **Asli identifiers (True Identifiers) ki pehchan:** State ko maintain rakhne se Terraform ko yeh taqat milti hai ke woh har resource ko hamesha us ke **asli aur pakkay naam/shanakht (true identifier)** ke zariye pehchan sake.
  * **Real-world misal:** **AWS** ke andar kisi bhi resource ka asli identifier us ka **Amazon Resource Name (ARN)** hota hai. State mein yeh ARN mehfooz rehta hai.
* **Manual tabdeeliyon mein bhi qabil-e-bharosa pehchan:** Kyunke Terraform ke paas us resource ki asli ID mehfooz hoti hai, is liye woh usay bar-bar bilkul sahi tareeqe se (**reliably repeated**) pehchan sakta hai — chahe users khud ja kar AWS/cloud console se apne infrastructure ko **manually (haath se) tabdeel** hi kyun na kar dein.
* **State ke baghair mushkilat:** Agar state na hoti, to Terraform ko khud koi na koi rasta dhoondna parta ke woh apne control wale har resource ko asli cloud mein kaise pehchane. Yeh kaam bahir se dekhne mein aasan lagta hai, lekin asal mein yeh **hairan kun had tak mushkil (surprisingly difficult)** kaam sabit hota hai.

**Aap shayad sochein: "Cloud Tags istemal karke resources ko pehchan kyun na lein?"**
Pehli nazar mein yeh idea bilkul seedha aur aasan lagta hai. Bohat se cloud vendors (companies) aise systems dete hain jin se aap apne resources par **tags** ya **descriptions** (jaise ek sticker laga dena ke *"yeh Terraform ne banaya hai"*) laga sakte hain.

  * **Real-world misal:** Agar aap **AWS, GCP, ya Azure** istemal kar rahe hain, to aap bare aaram se kisi server ya bucket par tag laga sakte hain aur baad mein us tag ke zariye usay wapas dhoond (**look up**) sakte hain.

Lekin yahan par **teen bare aur khatarnak masle** khare ho jate hain jo is tag wale idea ko nakaam bana dete hain:

1. **Har resource tags ko support nahi karta:** Terraform sirf servers nahi banata, balkay beshumar alag-alag qisam ke resources ko control kar sakta hai. In mein se **har ek resource par tags lagane ki sahulat nahi hoti**. Is surat mein Terraform ko izafi dhoond-phir (**additional lookups**) karni paregi aur tukkay ya andaze (**infer**) lagane parenge ke kaun sa resource us ke control mein hai aur kaun sa kisi aur ne banaya hai.
2. **Log Terraform se bahir tags badal dete hain:** Real-world companies mein engineers ya automated scripts aksar Terraform se hat kar (**independently**) khud hi resources ke tags tabdeel kar dete hain ya hata dete hain. Agar Terraform sirf tags par bharosa karke baith jaye, to yeh tareeqa bohat **nazuk (brittle)** aur **ghaltiyon se bhara (error prone)** ho jayega (maslan kisi ne ghalti se tag mitaya to Terraform sochega resource gum ho gaya aur naya bana dega, ya kisi aur ke resource ko apna samajh kar urha dega).
3. **Mukhtalif vendors aur un ki mukhtalif APIs:** Tags ki misal sirf chand bare vendors tak mehdood hai; bohat se chote ya mukhtalif vendors shayad tags ko support hi na karte hon. Aur sab se barh kar yeh ke jo vendors tags ko support karte bhi hain, woh bhi tags ko search karne ke liye **ek jaisi APIs istemal nahi karte**. Har vendor ka dhoondne ka tareeqa alag hota hai.

**Architectural nateeja:** Yeh sab kuch **automatic identification** (khud-ba-khud pehchanne) ke kaam ko behad pecheeda bana deta hai. Phir is ka hal Terraform ka apna ek aam/markazi (**generic**) hal nahi rehta — balkay yeh poora bhoj zabardasti alag-alag **providers** ke kandhon par daal diya jata hai (yani AWS provider apna tareeqa banaye, GCP apna, aur baqi har provider apna).

## 6.1.2 Reduced Complexity

Halaanke state ko sambhalne se **Terraform ko chalana (run karna) thora sa mushkil** zaroor ho jata hai, lekin parde ke peeche yeh faisla Terraform ko ek zyada **mazboot (robust)** aur **features se bharpoor (feature-rich)** project banata hai — kyunke is ki wajah se Terraform ko **develop karna (banana)** aur **aage badhana (extend karna)** bohat aasan ho jata hai.

Pichle hissay (`6.1.1`) mein hum ne ishara diya tha ke agar Terraform khud-ba-khud resources ko dhoond kar apne code ke sath jorta, to is mein kitni zyada **complexity (pecheedgi)** paida hoti. Is ke liye code ke andar **multiple paths (mukhtalif raste)** banane parte, kyunke har vendor ki salahiyatein (capabilities) ek doosre se bilkul alag hoti hain.

* **Software development ka sunehri usool:** Developers ke darmiyan ek mashhoor baat kahi jati hai ke agar kisi ek maslay ke **do mumkina hal (two potential solutions)** hon, to jo hal **sab se zyada aasan (simplest)** ho wahi **behtareen (ideal)** intekhab hota hai.
  * **Aasan misal:** Agar kamre mein roshni lane ke liye ek taraf seedha switch lagane ka tareeqa ho aur doosri taraf 10 taaron aur sensors wala machine lagane ka tareeqa ho, to samajhdar engineer seedha switch hi chunta hai kyunke us mein kharab hone ki gunjaish kam hoti hai.
* **Pecheedgi (Complexity) kyun khatarnak hai?**
  * **Naye features banana mushkil:** Pecheeda system mein kisi purani cheez ko tooray baghair (**without breaking things**) naya feature shamil karna bohat mushkil ho jata hai, kyunke us mein zyada **surface areas** (aise hissay jahan bugs/kharabi aa sake) aur **edge cases** (wo anokhe ya kone wale halat jo kam hi samne aate hain) hote hain jin ki fikar karni parti hai.
  * **Debugging mushkil:** Jab code ke andar bohat zyada mukhtalif raste (**different paths**) hon, to yeh dhoondna ke ghalti kahan hui (**debugging**) intehai mushkil aur waqt talab kaam ban jata hai.
  * **Ehtiyat ka taqaza:** Yeh sach hai ke kuch projects ki zarooratein poori karne ke liye waqai complexity zaroori hoti hai, lekin usay hamesha **bohat soch samajh kar aur ehtiyat se (with care)** istemal karna chahiye.



**Agar Terraform se state ko bilkul hata diya jaye, to do bare nuqsan honge:**

1. Khud **Terraform ke engine** ki pecheedgi bohat zyada (dramatically) badh jayegi.
2. **Provider development** (yani AWS, GCP, Datadog waghera ke providers banana) intehai mushkil ho jayega.

**Ecosystem par asar (Writer ki sab se aham baat):** Writer batate hain ke yeh doosra nuqsan — yani **providers banana mushkil ho jana** — shayad pehle nuqsan se bhi zyada aham aur khatarnak hai. Wajah yeh hai ke Terraform duniya ke beshumar cloud aur software platforms ko cover karne ke liye bohat zyada **provider developers** par inhisaar (depend) karta hai. Jitna zyada mushkil **behtareen mayar ke (high-quality)** providers likhna hoga, utne hi **kam log** unhein likh sakenge — aur is se **poora Terraform ecosystem kamzor** par jayega. State ne is pooray system ko saaf, aasan aur developers ke liye dostana rakha hua hai.

## 6.1.3 Performance

State ko store karne ka **performance (raftaar aur tez kaam karne ki salahiyat)** par bohat bara aur **musbat (positive)** asar parta hai.

* **Seedhi pehchan hamesha tez hoti hai:** Kisi bhi resource ko khud-ba-khud dhoondne aur Terraform ke code ke sath link karne ka koi bhi tareeqa, us tareeqe se **lazman sust (slower)** hoga jismein pehle se mehfooz (**saved**) identifier (jaise ID/ARN) ki madad se seedha resource ko pakar liya jaye.
  * **Aasan misal:** Ek library mein agar aap ko pehle se pata ho ke kitab **"Almari #4, Khana #2"** par rakhi hai (saved identifier), to aap seedha 5 second mein le aayenge. Agar yeh pata na ho, to har kitab utha kar dekhni paregi ke aap ke kaam ki hai ya nahi — is mein ghanton lag jayenge.


* **Terraform ki subcommands ka tez chalna:** State ko store karne se bohat si subcommands ko chalana bhi aasan aur tez ho jata hai — **misaal ke taur par `terraform graph`**. Yeh subcommand har cheez ko cloud se dobara pehchanne ke liye poora **full refresh** chalane ki bajaye seedha state file ka istemal kar sakti hai. (Yani `terraform graph` sirf state ke record ko parh kar aap ke resources ke aapas ke rishton ka naqsha bana deta hai, cloud ko baar-baar pareshaan nahi karta.)

**Developer ke waqt aur dimaghi sakoon ki ahmiyat:**

Software development ka ek bohat aham usool yeh hai ke apne **developers ka waqt zaya na kiya jaye**. Developers us waqt sab se behtareen aur tez kaam karte hain jab un ke paas ek **tez debugging cycle** ho:

1. Code mein **ek tabdeeli karo** (`make a change`).
2. Us tabdeeli ko **test karo** (`test the change`).
3. Jo nateeja aaye us ki buniyad par **mazeed tabdeeliyan karo** (`make more changes based on the results`).

Is silsilay mein jitni kam **rukawatein (interruptions)** hongi — aur is mein Terraform ke chalne ka intezar karne jaisi rukawatein bhi shamil hain — utna hi behtar hoga. Jab intezar nahi karna parta, to developers apne kaam ke dauran poore project ka ek **mental model** (zehni naqsha/tasveer) apne dimagh mein joray rakh sakte hain. Is se woh **zyada efficient** (behtar aur tez kaam karne wale) bante hain aur **aam taur par zyada khush** bhi rehte hain.

* **Chapter 1 ki yaad-dihani:** Yehi woh khoobi hai jo Terraform ko itna taqatwar banati hai. Chapter 1 mein writer ne us **jadu (magic)** ki baat ki thi jis ki wajah se aise pecheeda systems sirf **minutes** mein khare ho jate hain jin par pehle **kai din (days)** lagte thay. Yehi faida seedha developer ke rozmarra waqt par bhi lagoo hota hai.
  * **Real-world misal (Module development):** Jab aap kisi naye module par kaam kar rahe hote hain, to code mein ki gayi choti-choti tabdeeliyon ke darmiyan **Terraform `plan` ko bar-bar chalana** ek bilkul aam baat hai. Us waqt kisi bhi qisam ki **deri (delay)** developer ki raftaar ko sust kar deti hai aur is baat ka khatra paida kar deti hai ke us ki **tawajjuh (concentration)** toot jaye (yani woh bhool jaye ke woh kis cheez par kaam kar raha tha).

## 6.1.4 State-Only Resources

State ka istemal karna Terraform ke andar kuch bohat hi dilchasp aur anokhe mauqay (**interesting opportunities**) bhi paida karta hai. Un mein se ek khaas salahiyat yeh hai ke aap aise resources bhi define aur manage kar sakte hain jo **sirf aur sirf state ke andar hi maujood hote hain**.

* **Akayle in ka koi kaam nahi:** Jo resources sirf state ke andar maujood hon, woh **akayle (by themselves)** kuch khaas mufeed nahi hote, kyunke asli duniya mein un ke paas koi server, database, ya infrastructure nahi hota jisay woh barah-e-raast (directly) manage kar sakein.
* **To phir in ka fayda kya hai?** Yeh parde ke peeche reh kar bohat aham kaam sar-anjam dete hain:
* Yeh **doosre asli resources ko feed (dene) ke liye data paida** kar sakte hain.
* Yeh advanced **logic aur patterns** ko chalane ki ijazat dete hain.
* Yahan tak ke yeh **mehfooz credentials (secure credentials)** (jaise khufiya chabiyan ya passwords) bhi paida kar sakte hain.



**Real-world misal (Pichle chapter se TLS provider):**

Aap pehle hi ek state-only provider se mil chuke hain. Pichle chapter mein hum ne **Transport Layer Security (TLS) provider** ko istemal kiya tha taake ek **certificate authority** banayi ja sake. Us amal mein yeh cheezein shamil thi:

* **Keys** (khufiya chabiyan) banana,
* **Signing requests** (certificate ki darkhwastein) banana,
* Aur **certificates** banana.

Yahan sab se dilchasp aur ghaur talab baat yeh thi ke in sab ko banane ke liye humein:

* Network ke zariye chalne wali **kisi API ko istemal karne ki zaroorat nahi pari**,
* Aur na hi hum ne is paida kiye gaye data ko **disk (hard drive) par alag file mein save** kiya.

To yeh tamam resources aakhir kahan gaye aur kahan rehte hain? **Sirf aur sirf Terraform state ke andar.**

**Deegar State-Only Providers (Aage aane wale topics):**

TLS sirf ek misal hai un resources ki jo sirf state mein rehte hain. Is ke ilawa writer ne **teen aur providers** ka zikr kiya hai jin par isi chapter mein baad mein tafseel se baat hogi:

* **`null` provider**
* **`random` provider**
* **`cloudinit` provider**

**State ke baghair kya hota?** Agar Terraform mein state ka nizam hi na hota, to Terraform in qisam ke providers ko **bilkul support hi nahi kar sakta tha** — aur agar koi zabardasti support karne ki koshish karta, to un providers ko is had tak tabdeel karna parta ke woh **apni asal afadiyat (usefulness) hi kho baithte**. (Misaal ke taur par agar `random` password state mein yaad na rakha jaye, to har dafa chalane par naya password ban jayega aur aap ke servers ka purana password toot jayega!)

---

# 6.2 Important Considerations

State ko system mein shamil karna bilkul nuqsanat se khali nahi hota. Halaanke Terraform ka state istemal karne ka faisla **apne nuqsanat ke muqable mein kahin zyada fayde** rakhta hai, phir bhi yeh developers ke samne **pecheedgi ki ek aur satah** khari kar deta hai jis par unhein sochna aur dhyan dena parta hai.

Kisi bhi aise system ke sath kaam karte waqt jo kisi bhi qisam ka data sambhalta ho, yeh sochna bohat zaroori hota hai ke:

* Woh data **kaise istemal** hota hai,
* Aur **agar woh data dastiyab na ho**, to aap kya karenge.

Terraform ki state bhi is usool se koi alag ya mustasna cheez nahi hai. Jab aap state ko save karne wali jagah (**state storage**) ke bare mein soch rahe hon, to is baat ka khayal rakhna bhi bohat aham hota hai ke **aap ke users — yani doosre developers — us system ke sath kaise kaam aur rabta karenge**.

Halaanke state storage ka maamla pecheeda ho sakta hai, lekin apne liye koi state storage system chunte waqt aap **teen aam aur buniyadi pehluon** par tawajjuh de sakte hain:

1. **Resiliency** (mazbooti aur hadsay mein bache rehne ki salahiyat)
2. **Security** (hifazat)
3. **Availability** (har waqt dastiyab rehna)

## 6.2.1 Resiliency

Ek Terraform developer ke liye sab se buri aur pareshan kun halaton mein se ek yeh hai ke us ki **state gum (lost) ho jaye ya kharab (corrupted) ho jaye**.

* **State kyun itni laazmi hai?** Kisi bhi qisam ka upgrade plan (tabdeeli wala plan) chalane ke liye Terraform ke paas state ka hona laazmi hota hai. Agar state na ho, to do mein se ek khatarnak cheez hogi:
  * Ya to Terraform apna plan mukammal karne mein **nakaam (fail)** ho jayega,
  * Ya phir woh ek aisa plan bana dega jis mein woh yeh farz kar lega ke usay **sab kuch bilkul shuru se (zero se) naya banana hai** (chahe aap ke cloud mein sab servers pehle se hi chal rahe hon).


    * **Aasan misal:** Farz karein ek engineer ko ek 10-manzila imarat ka naya kamra banana hai, lekin us ke paas imarat ka maujooda naqsha (register) kho jaye. Ab ya to woh kaam karne se inkar kar dega, ya yeh samajh baithega ke zameen khali pari hai aur shuru se 10 manzilein dobara banana shuru kar dega!

**State kho jane se wapas sanbhalna aasan nahi hota:**

State ke kho jane ki surat mein system ko dobara qaboo mein lana (recover karna) koi chota ya mamooli kaam nahi hai. Is ke liye sirf **do hi raaste** bachte hain:

1. Apne cloud vendors ke paas ja kar resources ko **khud haath se delete** karna — maslan **DNS records** ko mitana aur **virtual machines** ko khatam karna.
2. Ya phir un tamam chalte hue resources ko ek-ek karke **dobara Terraform ke andar `import`** karna.

In dono mein se jo bhi rasta ikhtiyar karein, yeh ek behad **thaka dene wala aur uktahhat bhara (tedious) amal** hai, jis mein sirf resources ke asli identifiers (IDs/ARNs) dhoondne aur commands chalane mein hi bohat zyada waqt zaya ho sakta hai.

**Backend chunte waqt kya cheezein dekhni chahiye?**

Isi liye yeh sochna bohat zaroori hai ke aap ka state storage system **kitna qabil-e-bharosa (reliable)** hai, aur us se bilkul barabar darjay ki aham baat yeh hai ke **agar woh system nakaam ho jaye to aap ka mansooba kya hoga**.

Jab aap mukhtalif backends ka jaiza le rahe hon, to in **teen cheezon** ko zaroor dekhein:

* **Maazi mein data kho jane ka record:** Kya is system ne pehle kabhi logon ka data khoya hai?
* **Hadsaat ki tadaad:** Yahan kitni baar kharabiyan ya masle (incidents) pesh aaye hain?
* **Durability par wada:** Kya woh company data ke tikau-pan (yani data ke salamat rehne) par koi pakka wada ya zimmedari (commitment) deti hai?

**Real-World Misal (AWS Simple Storage Solution - S3):**

Writer ne is ki misal dene ke liye **AWS Simple Storage Solution (S3)** ka zikr kiya hai. AWS ka dawa hai ke un ki storage mein rakhi hui **har ek object (file)** ki durability **"99.999999999%"** hai.

* **Book ki wazahat:** Writer ke mutabiq is ka matlab yeh hai ke har saal woh apne store kiye hue har **100 trillion** objects mein se ausatan sirf **1 object** ke kho jane ki tawaqqa rakhte hain. *(Yahan choti si riyazi ki wazahat samajhne ke liye: `99.999999999%` mein `0.000000001%` nuqsan ka imkaan hota hai, jo asal hisaab mein `100 billion` — yani ek kharab — mein 1 object banta hai; book mein writer ne isay `100 trillion` likha hai).*
* **Aasan matlab:** Yani is storage mein data ke khud-ba-khud gum ho jane ka imkaan na hone ke barabar hai.

**Lekin sirf mazboot backend kaafi nahi hota!**

Aap ko hamesha yeh maan kar chalna chahiye ke chahe kisi system ka pichla record **bilkul bedagh (perfect)** hi kyun na ho, **hadsaat aur ghaltiyan phir bhi ho sakti hain**.

* Sirf ek mazboot backend le lena kaafi nahi hai — aap ke paas aise **qabil-e-bharosa backups** bhi hone chahiye jin par aap ko **mukammal yaqeen** ho.
* Chahe storage system kitna hi zabardast aur bharosaymand kyun na ho, data kho jane ka thora bahut imkaan **hamesha** maujood rehta hai. State ki ahmiyat ko dekhte hue aap ko is baat ke liye pehle se tayyar rehna chahiye ke aisa kabhi ho sakta hai.
* **Insani ghalti ka khatra:** Agar system khud se kharab na bhi ho, to **insani ghalti** hone ka imkaan hamesha rehta hai.
* **Real-world misal:** AWS jaisa system shayad yeh wada kar de ke woh kabhi aap ki kisi file ko gum ya kharab nahi karega — **lekin yeh wada kisi engineer ko ghalti se poori bucket delete kar dene se nahi rok sakta**. (Isi liye mazboot storage ke sath-sath versioning aur alag backups hona zindagi bachane ke barabar hota hai.)

## 6.2.2 Security

Yeh faisla karte waqt ke aap apni state ko kaise store karenge, **security (hifazat)** ko mad-e-nazar rakhna intehai zaroori hai. Kamzor security ke **bohat hi bure aur nuqsan deh nateejay** nikal sakte hain.

* Agar aap apni state ke ird-gird sahi hifazati intizam barqarar nahi rakhte, to **bad-niyat log (hackers)** aap ki kamzor hifazati aadaat ka faida utha kar us state tak rasai haasil kar sakte hain.
* **Sab se bara khatra:** Kharab (corrupt) hone ya kisi hardware ke nakaam hone ki wajah se apni state ko kho dene se bhi agar koi **ek buri cheez** hai, to woh yeh hai ke **aap ki state leak (afsha ya chori) ho jaye**.

**State ka leak hona itna khatarnak kyun hai?**

Terraform state ke andar sirf resources ke identifiers (jaise IDs ya ARNs) hi nahi hote, balkay un ke **tamam attributes** (sari khusoosiyat aur andarooni maloomat) bhi shamil hote hain. Iska seedha matlab yeh hai ke **har ek attribute — yahan tak ke woh bhi jin par `sensitive` ka nishan lagaya gaya ho — agar state kabhi chori ya leak ho jaye to sab ke samne khul kar aa jayega** (passwords, private keys, tokens, sab kuch!).

**Kamzor security ki do asli misalein:**

Kamzor security ke kai matlab ho sakte hain. Writer ne do aisi **asli (real-world) misalein** di hain jo maazi mein waqai pesh aa chuki hain aur jin se bohat bare nuqsan aur masle khare hue hain:

1. **Multifactor Authentication (MFA) ka na hona:** Agar aap ke developers ke paas state tak rasai hai, lekin login par **multifactor authentication** nahi laga hua — maslan kisi phone app ke zariye banaya gaya aisa **one-time code** jo login karne ke liye daalna laazmi ho — to mumkin hai ke koi bahri shakhs **brute force** (lagatar hazaron passwords aazmana) ya **credential stuffing** (kisi aur jagah se chori hue email/password yahan daal kar check karna) hamle ke zariye state tak pohnch jaye.
2. **Storage backend ki ghalat configuration:** Ek aur mumkina ghalti yeh hoti hai ke storage backend ko ghalti se is tarah configure kar diya jaye ke us par **public (aam awaam ki) rasai** khul jaye, yani internet par baitha koi bhi shakhs woh state file download kar sake.

**Duhri zimmedari:**

Sirf yeh dekhna kaafi nahi hai ke jin vendors (jaise AWS ya Terraform Cloud) ke sath aap kaam kar rahe hain un ki majmooi hifazat kaisi hai. Is ke sath-sath **un systems ki configuration aur un ki dekh-bhaal ke maamlay mein aap ki apni jo zimmedariyan hain**, un par ghaur karna bhi utna hi zaroori hai (yani ghalti se bucket ko public khol dena AWS ka nahi, balkay hamara qasoor hoga).

**Nuqsan kam karne ke tareeqe aur un ki hadein:**

* **Secret managers ka istemal:** Nuqsan ko kam karne ke kuch tareeqe maujood hain. Aap ek aisi policy bana sakte hain jis ke mutabiq **Vault** jaise **secret managers** ko istemal karke apne code mein se sensitive values (khufiya raaz) ko kam kar diya jaye ya bilkul hata diya jaye.
* **Is tareeqe ki had:** Is ehtiyat ke bawajood bhi **kuch hadein (limitations)** baqi rehti hain, kyunke bohat se systems aise design nahi kiye gaye hote jo seedha secret managers se maloomat parh sakein — unhein woh values **barah-e-raast (seedhe)** pass karni parti hain (aur yun woh state mein aa hi jati hain).
* **Architecture ka afsha ho jana:** Agar aap kisi tarah tamam sensitive values ko state mein se bilkul nikal bhi lein, **tab bhi state ki ek copy mil jane se kisi bhi shakhs ko aap ke poore architecture ka mukammal naqsha aur jankari mil jayegi** — ke kitne servers hain, kahan database hai, konse network jure hain — jo ek attacker ke liye sone se kam nahi.

## 6.2.3 Availability

State storage ke apne mansoobon ko aakhri shakal dene se pehle ghaur karne wali teesri aur aakhri cheez **availability (dastiyabi)** hai.

* **Availability ka matlab:** Is se murad yeh hai ke koi system **kitni baar aur kitna waqt chalu (up) aur rasai ke qabil (accessible)** rehta hai.
* **Resiliency se farq:** Kuch tareeqon se yeh **resiliency** se milta-julta lagta hai, lekin yeh sirf is baat se thora aage ki cheez hai ke aap ka data kisi hadsay mein mehfooz reh sake.
* **Aasan misal:** Agar ek system kabhi koi data tabah nahi karta aur mukammal taur par mehfooz bhi hai, **lekin din mein sirf ek ghantay ke liye hi khulta hai**, to woh system aap ke kisi khaas kaam ka nahi hoga.



**Terraform mein is ki khaas ahmiyat kyun hai?**

Terraform istemal karte waqt availability par sochna bohat zaroori hai kyunke Terraform chalane aur apne infrastructure ko manage karne ke liye aap ko state tak rasai ki zaroorat hoti hai.

* **Deployments ka ruk jana:** Deployments chalane se ruk jana (block ho jana) kisi bhi company ke sath pesh aane wali sab se buri cheezon mein se ek hai.
* **Aam din ka nuqsan:** Kisi aam din mein yeh shayad sirf ek choti si takleef ho jo kaam ki raftaar aur paidawar (productivity) ko gira deti hai.
* **Emergency ka bada nuqsan:** Lekin kisi **hangami surat-e-haal (emergency)** mein yeh intehai zaroori hota hai ke teams us maslay se nipatne ke liye **tezi se tabdeeliyan deploy** kar sakein. Agar aap ka state management system hi us waqt na khule (inaccessible ho), to Terraform istemal karte hue aap **bilkul bhi kuch deploy nahi kar sakte**.

> **NOTE:** Availability ko aam taur par **"nines"** (nau ke hinson) mein naapa jata hai. **99.99%** uptime (chalu rehne ka waqt) ko **"four nines"** kaha jata hai, jabke **99.999%** uptime ko **"five nines"** kaha jata hai. **[https://uptime.is/](https://uptime.is/)** website yeh dekhne ke liye bohat mufeed sabit ho sakti hai ke yeh percent values asli waqt (mahine ya saal ke minutes aur seconds) mein kitni banti hain.

*(Is note ki aasan samajh: Jitne zyada `9` honge, utna hi kam waqt woh service band reh sakegi — yani utni hi zyada bharosaymand hogi. Aap [https://uptime.is/](https://uptime.is/) par ja kar khud `99.99` ya `99.999` likh kar dekh sakte hain ke saal ya mahine mein service zyada se zyada kitni der band ho sakti hai.)*

**Vendor ki availability ko kaise parkhein?**

Jab aap kisi company ki availability ka jaiza le rahe hon, to aap ko **do cheezon** ko zaroor dekhna chahiye:

1. **Maazi ka record:** Company pehle kitna arsa chalu aur band rahi hai.
2. **Idarati waday (Corporate commitments):** Company aage ke liye kya zimma leti hai.

* **Service-Level Agreement (SLA):** Zyadatar vendors kisi na kisi qisam ka **service-level agreement** (qanooni wada) rakhte hain jisay poora karne ka woh iqrar karte hain. Agar woh is waday ko poora na kar sakein, to aam taur par us mein vendor par **kuch refund (paise wapas karne) ya maali jurmanay** ki shart shamil hoti hai.
* **Kin companies se door rahein:** Aisi companies jo apni **bandishon ya kharabiyon (outages)** ke bare mein khul kar sach nahi batatin (transparent nahi hotin), ya jo kisi service-level agreement ka pakka wada karne ko tayyar nahi hotin — **un se hamesha bachna chahiye**.

**Writer ki zaati shart aur aakhri sabaq:**

State storage jaisi intehai aham cheez ke liye aap ko bohat zyada uptime chahiye hota hai. Writer kehte hain ke woh zaati taur par kam az kam **99.99% (four nines)** uptime ki tawaqqa rakhte hain — jo **ek mahine mein 4 minute aur 30 second se bhi kam** bandish (downtime) banta hai.

Aap ki company ko apne state storage system ko **bilkul nazuk aur intehai laazmi buniyadi dhancha (absolutely critical infrastructure)** samajhna chahiye, kyunke is tak kisi bhi qisam ki rasai na milne ka seedha matlab yeh hai ke **aap deployment karne se bilkul band (locked out)** ho chuke hain.

---

# 6.3 Dissecting State

State ek **data structure** (data ko tarteeb se rakhne ka dhancha) aur ek **database** (data store karne wala register) **dono ek sath** milay hue hain.

* **Aam aur sunehri usool:** Ek aam rule ke taur par aap ko **kabhi bhi state ko haath se (manually) edit karne ki zaroorat nahi parni chahiye**. Aur agar kisi majboori mein aisa karna par bhi jaye, to aap ko **nihayat zyada ehtiyat (extreme care)** se kaam lena chahiye — kyunke ek choti si ghalti poori infrastructure ki pehchan bigar sakti hai.
* **Terraform ke apne auzaar:** State se mutalliq jo masle samne aate hain, un se nipatne ke liye Terraform khud mehfooz tools deta hai, maslan:
* **`import` command** (kisi maujooda cloud resource ko state mein shamil karne ke liye),
* **`refresh-only` plan** (asli cloud ke mutabiq sirf state ka record taza karne ke liye, infrastructure ko chhere baghair).



**Phir bhi state ko andar se samajhna kyun zaroori hai?**

Is baat ke bawajood ke aap ko khud isay edit nahi karna, phir bhi yeh bohat acha khayal hai ke aap yeh samajh lein ke **state asal mein kya hai** — taake aap ko is ke sath kaam karne ki **hadein (limitations)** maloom ho sakein.

Jab aap Terraform backends ke sath kaam karte hain, to kuch aise **errors (ghaltiyan)** milte hain jo us waqt bohat zyada samajh mein aane lagte hain jab aap state ke andarooni **data structure** ko pehchante hon. Writer ne **do real-world misalein** di hain:

1. **Lineage mismatch error:** Agar aap ko kabhi aisa error mile ke *Terraform `lineage` match nahi kar raha*, to andarooni structure janne ki wajah se aap foran samajh jayenge ke Terraform ko lag raha hai ke yeh kisi doosre project ki state file hai.
2. **Backup se state wapas lana (restore karna):** Agar kabhi aap ko kisi backup se state restore karni paray aur yeh pata lagana ho ke **kaun sa version sab se naya (latest)** hai, to state ki banawat samajhna aap ke bohat kaam aayega.

## 6.3.1 State As JSON

State ko **JSON** ki shakal mein pesh kiya ja sakta hai. JSON kya hota hai? Writer isay bilkul aasan lafzon mein samjhate hain: yeh ek **serialization format** hai — yani ek aisa tareeqa jis se computer ke andarooni data structures (objects, lists, numbers) ko aasan **text (likhayi)** ki shakal mein badal kar kisi file mein save kiya ya bheja jata hai.

* **Default format:** Jab aap **local backend** istemal karke **`tfstate` files** store karte hain, to Terraform **JSON** ko default format ke taur par istemal karta hai. Isi wajah se humein ek sunehri mauqa mil jata hai ke hum apni aankhon se dekh sakein ke Terraform parde ke peeche kya kar raha hai.

**Code examples ka taaruf aur maqsad:**

Is se pehle ke hum asli state file dekhein, humein woh example code dekhna chahiye jis ne us state ko paida kiya. Cheezon ko bilkul aasan rakhne ke liye hum **`random` provider** ka sirf ek resource istemal kar rahe hain: **`random_password`** resource. Hum `random` provider par isi chapter mein aage chal kar mazeed baat karenge, lekin is waqt isay ek behtareen misal banane wali **do khas batein** yeh hain:

1. Yeh **sirf aur sirf state ke andar** maujood hota hai (is ka cloud mein koi asli server nahi banta).
2. Is ke liye humein kisi cloud vendor ki **authentication (keys, passwords, logins) configure karne ki zaroorat nahi parti**.

**File kahan aur kis naam se banani hai (`Listing 6.1`):**

Is code ko aap ne apne root project folder ke andar **`./modules/password/main.tf`** file mein banana hai (kyunke `Listing 6.2` mein isay `source = "./modules/password"` se call kiya ja raha hai).

**Example**
```text
modules/
└── password/
    └── main.tf
```

**Listing 6.1 A simple Terraform module**

```hcl
terraform {
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.2"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}
data "null_data_source" "values" { #A

}
resource "random_password" "new_password" { #B
  length = 12
}
output "password" {
  value     = random_password.new_password.result
  sensitive = true #C
}
check "password_strength" { #D
  assert { #E
    condition     = length(random_password.new_password.result) >= 12 #F
    error_message = "random_password.new_password.id should return a password at least 12 characters long."
  }
}
#A The Null Provider doesn't do anything, which makes it useful when writing examples.
#B The Random Provider is used to generate random data such as passwords.
#C We have to mark this output as sensitive because the random_password result attribute is sensitive.
#D The check block is a new feature of Terraform that we'll discuss in Chapter 10.
#E The check block lets you make assertions while running Terraform.
#F We're using this block to validate that our generated password is long enough.
```

Ab is file ki har line ko bilkul aasan lafzon mein samajhte hain:

* **`data "null_data_source" "values" { }` (`#A`):** Yeh ek **data source block** hai jo `null` provider se aata hai. `null` provider asli duniya mein kuch bhi nahi karta — aur bilkul isi wajah se yeh kitaboon aur examples likhne ke liye bohat mufeed hota hai. Hum ne isay sirf yeh dikhane ke liye rakha hai ke state file mein ek `data` block kaisa dikhta hai. Is ka internal naam `values` rakha gaya hai, aur brackets khali hain kyunke isay koi settings nahi chahiye.
* **`resource "random_password" "new_password" {` (`#B`):** Yeh ek **managed resource block** hai jo `random` provider ko use karta hai taake random data (jaise passwords) paida kiya ja sake. Is ka local naam `new_password` hai.
* **`length = 12`:** Yeh argument `random_password` ko hukam deta hai ke jo password paida karo us ki lambai bilkul **12 huroof (characters)** honi chahiye.
* **`}`:** `random_password` block yahan band hota hai.
* **`output "password" {`:** Yeh child module se ek **output** (nateeja) bahir bhejne ka block hai jis ka naam `password` hai.
* **`value = random_password.new_password.result`:** Yeh batata hai ke is output mein konsi cheez wapas karni hai — yani `new_password` resource ka **`result`** attribute (woh asli tayyar shuda password string).
* **`sensitive = true` (`#C`):** Humein is output ko **`sensitive`** (khufiya) nishan dena **laazmi** hai, kyunke `random_password` ka `result` attribute pehle se hi `sensitive` mark hota hai. Terraform aise khufiya data ko baghair `sensitive = true` ke bahir print karne ya output karne se rok deta hai.
* **`}`:** `output` block yahan band hota hai.
* **`check "password_strength" {` (`#D`):** Yeh **`check` block** hai — Terraform ka ek naya feature jis par tafseeli guftagu book mein **Chapter 10** mein hogi *(aur neeche bullet list mein writer ne ghalti se Chapter 9 likh diya hai; dono ka ishara usi checks wale chapter ki taraf hai)*. Is ka naam `password_strength` hai.
* **`assert {` (`#E`):** `check` block ke andar `assert` (yaqeeni shart ya jaanch) ka block hota hai jo aap ko Terraform chalane ke dauran choti-choti shartein check karne deta hai.
* **`condition = length(random_password.new_password.result) >= 12` (`#F`):** Yahan **`length()`** function ki madad se tayyar shuda password ki lambai ginti ki ja rahi hai aur check kiya ja raha hai ke kya woh **12 ya us se zyada** huroof par mushtamil hai.
* **`error_message = "random_password.new_password.id should return a password at least 12 characters long."`:** Agar upar wali `condition` ghalat (fail) ho jaye, to Terraform screen par yeh paigham dikhayega. *(Ahem bareek nukta: yahan `error_message` ke text mein writer ne `.result` ki bajaye ghalti se `.id` likh diya hai; asal mein aap neeche `Listing 6.3` aur `6.4` mein dekhenge ke `random_password` ki `id` to `"none"` hoti hai jabke asli password `result` mein hota hai.)*
* **`}` aur `}`:** Pehle `assert` block aur phir `check` block band hota hai.
* **Annotations `#A` se `#F`:** Yeh kitab ki taraf se diye gaye hawale hain jo upar wale har aham point ki wazahat karte hain (HCL mein `#` comment ke taur par valid hota hai, is liye agar yeh lines file mein reh bhi jayein to error nahi aata).

**Child module ke taur par call karna:**

Is code ko seedha root-level module ke taur par chalane ki bajaye, hum isay ek **child module** (chotay zaili module) ke taur par call karenge. Is ka fayda yeh hai ke humein state file ke andar yeh dekhne ko milega ke **Terraform modules ko state ke andar kis tarah sambhalta hai**.

**File kahan aur kis naam se banani hai (`Listing 6.2`):**

Is code ko aap ne apne root project folder ke andar **`./main.tf`** file mein banana hai (usi jagah jahan `modules/password/` folder maujood hai).

**Example**
```text
project-root/
├── main.tf                  <-- Listing 6.2 ka code (Root module)
└── modules/
    └── password/
        └── main.tf          <-- Listing 6.1 ka code (Child module)
```

**Listing 6.2 Calling our Terraform module**

```hcl
module "my_password" {
  source = "./modules/password" #A
}
output "password" {
  value     = module.my_password.password #B
  sensitive = true #C
}
#A Our example module is local and not published in a registry.
#B We're taking the output from the child module and returning it as an output from this root level module.
#C Since the password field is sensitive we have to mark it as such here as well.
```

Ab is root file ki har line ko aasan lafzon mein dekhte hain:

* **`module "my_password" {`:** Yahan hum ek module ko call kar rahe hain aur is call ko apni taraf se `my_password` naam de rahe hain. (State file mein aap yahi `module.my_password` likha dekhenge.)
* **`source = "./modules/password"` (`#A`):** Yeh batata hai ke module ka code kahan rakha hai. Yahan yeh **local folder** (`./modules/password`) hai aur kisi internet registry par publish nahi kiya gaya.
* **`}`:** `module` block yahan band hota hai.
* **`output "password" {`:** Ab root-level module ka apna `output` block bana rahe hain.
* **`value = module.my_password.password` (`#B`):** Hum child module (`my_password`) se milne wale `password` output ko pakar kar is root-level module ke output ke taur par aage wapas bhej (return kar) rahe hain.
* **`sensitive = true` (`#C`):** Kyunke `password` field `sensitive` hai, is liye humein **root-level output par bhi `sensitive = true` lagana laazmi** hota hai, warna Terraform error de dega.
* **`}`:** Root `output` block yahan band hota hai.
* **Annotations `#A` se `#C`:** Kitab ki taraf se upar wale points ki mukhtasar wazahat hain.

**Is project ko run kaise karna hai:**

Is example ke liye hum **local backend** istemal kar rahe hain, kyunke hum ne kisi remote backend (jaise S3 ya Terraform Cloud) ko configure nahi kiya. Is ki wajah se hum state ko seedha **`terraform.tfstate`** file se parh sakte hain, jo isay ek aasan-se-parhne-wale JSON structure mein store karti hai. Root project folder (jahan `main.tf` hai) ke terminal mein sirf yeh do commands chalani hoti hain:

```bash
terraform init
terraform apply
```

* **`terraform init`:** Pehle project ko initialize karta hai (`null` aur `random` providers aur `./modules/password` local module ko load karta hai).
* **`terraform apply`:** Code ko chala kar resources (yani `null_data_source`, `random_password`, output, aur `check`) ko tayyar karta hai aur usi root folder mein **`terraform.tfstate`** file bana deta hai.

**Top-level par state ke andar maujood fields:**

Jab aap `terraform.tfstate` kholte hain, to us ke sab se upari level (**top level**) par yeh **saat mukhtalif fields** milte hain:

* **`version`:** Yeh khud **state data structure ka version** hai. Is ki madad se Terraform ke naye versions purani state files ko parh kar unhein update kar sakte hain.
* **`terraform_version`:** Yeh **Terraform ka woh version** hai jis ne is state file ko banaya (generate kiya) tha.
* **`serial`:** Yeh is project ki **state file ka apna version number** hai. Har baar jab state mein koi tabdeeli ki jati hai, to is number mein **+1** ka izafa ho jata hai.
* **`lineage`:** Yeh ek **universally unique identifier (UUID)** hota hai jo us waqt banta hai jab pehli baar `terraform init` chalaya jata hai aur state create hoti hai. Yeh kisi project ke liye **kabhi tabdeel nahi hota**, aur is ki wajah se yeh pehchanna mumkin hota hai ke kahin Terraform kisi project ke liye **ghalat state** to nahi dekh raha.
* **`resources`:** Yeh un objects ki ek list (array) hai jo Terraform ke manage kiye jane wale resources ko zahir karte hain. Har woh resource jo Terraform ke control mein hai, us ka yahan maujood hona zaroori hai.
* **`outputs`:** Is mein **top-level (root) module** ke outputs ke objects maujood hote hain. Yeh cheez **cross-state data lookups** (ek project se doosre project ka data parhne) ko mumkin banati hai, jis par isi chapter mein aage baat hogi.
* **`check_results`:** Checks Terraform ka ek naya feature hai jo run ke dauran aasan asserts aur tests chalane deta hai, aur un ke nateejay state mein save ho jate hain. *(Book ki is bullet line mein writer ne likha hai ke **Chapter 9** mein checks par tafseel hogi, jabke `Listing 6.1` aur section `6.3.4` mein writer **Chapter 10** likhte hain.)*

**File ka naam aur ahem ehtiyat (`Listing 6.3`):**

Yeh file khud-ba-khud **`./terraform.tfstate`** ke naam se aap ke root folder mein create hoti hai (isay aap khud nahi likhte). *(Zaroori baat: asli `terraform.tfstate` file ke andar `#A`, `#B`, `#C` jaise comments nahi hote kyunke standard JSON `#` comments ko support nahi karta — yeh sirf writer ne kitab mein har jagah samjhane ke liye annotations lagayi hain.)*

**Example**
```text
project-root/
└── terraform.tfstate
```

**Listing 6.3 Terraform state as JSON**

```json
{
  "version": 4, #A
  "terraform_version": "1.5.4", #B
  "serial": 6, #C
  "lineage": "7490ef49-8634-ac56-596b-6f2f4259bece", #D
  "outputs": { #E
    "password": {
      "value": "[-Cz\u003em@XQnZc",
      "type": "string",
      "sensitive": true
    }
  },
  "resources": [ #F
    {
      "module": "module.my_password",
      "mode": "data",
      "type": "null_data_source",
      "name": "values",
      "provider": "provider[\"registry.terraform.io/hashicorp/null\"]",
      "instances": [
        {
          "schema_version": 0,
          "attributes": {
            "has_computed_default": "default",
            "id": "static",
            "inputs": null,
            "outputs": null,
            "random": "1249756966943803081"
          },
          "sensitive_attributes": []
        }
      ]
    },
    {
      "module": "module.my_password",
      "mode": "managed",
      "type": "random_password",
      "name": "new_password",
      "provider": "provider[\"registry.terraform.io/hashicorp/random\"]",
      "instances": [
        {
          "schema_version": 3,
          "attributes": {
            "bcrypt_hash": "$2a$10$DxQHHtRQY9.I.vGpLGLjV..c9pbvfh2vFDax0OFRag1TN4Om44t0.",
            "id": "none",
            "keepers": null,
            "length": 12,
            "lower": true,
            "min_lower": 0,
            "min_numeric": 0,
            "min_special": 0,
            "min_upper": 0,
            "number": true,
            "numeric": true,
            "override_special": null,
            "result": "[-Cz\u003em@XQnZc", #G
            "special": true,
            "upper": true
          },
          "sensitive_attributes": [] #H
        }
      ]
    }
  ],
  "check_results": [ #I
    {
      "object_kind": "check",
      "config_addr": "module.my_password.check.password_strength",
      "status": "pass",
      "objects": [
        {
          "object_addr": "module.my_password.check.password_strength",
          "status": "pass"
        }
      ]
    }
  ]
}
#A This version is for the state data structure itself.
#B This is the version of Terraform that generated this file.
#C The serial is the version of the file itself. This is the sixth state file version for the project.
#D The lineage is a UUID created when the project is initialized for the first time. The lineage should never change.
#E Outputs are from the root level module. The output from our child module is not included.
#F Every resource and data source in the project will have an associated object here.
#G This value was generated by the resource itself.
#H In theory the result should have been flagged, but the sensitive_attributes field does not appear to be used anymore.
#I Results from check block are stored in state.
```

Ab is poori `terraform.tfstate` JSON file ki har line ko tukra-tukra samajhte hain:

* **`{`:** Poori JSON state file ek bare object ke taur par shuru hoti hai.
* **`"version": 4,` (`#A`):** State data structure ka apna version **`4`** hai.
* **`"terraform_version": "1.5.4",` (`#B`):** Yeh file Terraform ke **`1.5.4`** version se tayyar ki gayi hai.
* **`"serial": 6,` (`#C`):** Yeh is state file ka **chhata (6th)** version hai — yani is project mein state 6 baar likhi/badli ja chuki hai.
* **`"lineage": "7490ef49-8634-ac56-596b-6f2f4259bece",` (`#D`):** Yeh is project ki anokhi aur pakki shanakht (UUID) hai jo pehli dafa initialization ke waqt bani thi aur ab kabhi nahi badalni chahiye.
* **`"outputs": {` (`#E`):** Top-level (root) module ke tamam outputs yahan save hote hain. (Child module ka apna alag output yahan nahi rakha jata.)
* **`"password": {`:** Root output ka naam (`Listing 6.2` ke `output "password"` se).
* **`"value": "[-Cz\u003em@XQnZc",`:** Password ki asli value bilkul **plain text** mein save hai! *(Bareek point: `\u003e` dar-asal greater-than nishan ka JSON Unicode escape code hai — jab aap isay asli shakal mein parhein to password yeh banta hai: `[`, `-`, `C`, `z`, greater-than nishan, `m`, `@`, `X`, `Q`, `n`, `Z`, `c`, yani poore **12 characters**!)*
* **`"type": "string",`:** Value ki data type `string` (text) save ki gayi hai.
* **`"sensitive": true`:** Terraform ne yeh flag save rakha hai taake terminal par ghalti se yeh password sab ko dikhai na de.


* **`"resources": [` (`#F`):** Ek array (list) jis mein project ke har resource aur har data source ka apna alag object hota hai:
* **Pehla object (`null_data_source`):**
* **`"module": "module.my_password",`:** Batata hai ke yeh `my_password` child module ke andar mojood hai.
* **`"mode": "data",`:** Batata hai ke yeh resource nahi balkay ek **data source** hai.
* **`"type": "null_data_source",`:** Data source ki qisam.
* **`"name": "values",`:** `Listing 6.1` mein aap ka diya hua naam.
* **`"provider": "provider[\"registry.terraform.io/hashicorp/null\"]",`:** Yeh record kis provider ka hai — yahan `hashicorp/null` ka mukammal registry address hai. Backslash aur quote (`\"`) JSON ke andar double quote likhne ke liye lagaye gaye hain.
* **`"instances": [`:** Is resource/data source ki jitni copies hon woh is list mein hoti hain (yahan `count` ya `for_each` nahi, is liye 1 instance hai).
* **`"schema_version": 0,`:** `null` provider ke is data source ke dhanchay (schema) ka version `0` hai.
* **`"attributes": {`:** Is object ki sari maloomat:
* **`"has_computed_default": "default",`:** Default computed value.
* **`"id": "static",`:** `null_data_source` ki fixed ID `"static"`.
* **`"inputs": null,` aur `"outputs": null,`:** Hum ne koi inputs nahi diye thay aur na outputs define kiye.
* **`"random": "1249756966943803081"`:** `null_data_source` ki taraf se banayi gayi ek random number string.


* **`"sensitive_attributes": []`:** Koi sensitive attribute is list mein darj nahi (khali array).




* **Doosra object (`random_password`):**
* **`"module": "module.my_password",`:** Yeh bhi usi child module mein hai.
* **`"mode": "managed",`:** **`managed`** ka matlab hai ke yeh ek asli **`resource` block** hai jisay Terraform manage karta hai (data source nahi).
* **`"type": "random_password",`:** Resource ki qisam.
* **`"name": "new_password",`:** `Listing 6.1` mein diya hua naam.
* **`"provider": "provider[\"registry.terraform.io/hashicorp/random\"]",`:** Yeh resource `hashicorp/random` provider ke zimme hai.
* **`"instances": [`:** Ek hi instance maujood hai.
* **`"schema_version": 3,`:** Provider ke mutabiq `random_password` ke schema ka version `3` hai.
* **`"attributes": {`:** Tamam user arguments aur computed values:
* **`"bcrypt_hash": "$2a$10$DxQHHtRQY9.I.vGpLGLjV..c9pbvfh2vFDax0OFRag1TN4Om44t0.",`:** Is password ka bcrypt encrypted hash bhi resource ne khud bana kar save kar diya.
* **`"id": "none",`:** `random_password` security ke liye apni ID mein password nahi rakhta balkay `"none"` set karta hai.
* **`"keepers": null,`:** Koi trigger map set nahi jis ke badalne par naya password bane.
* **`"length": 12,`:** Hamara diya hua argument (12 characters).
* **`"lower": true,`:** Chote huroof (`a-z`) ki ijazat hai.
* **`"min_lower": 0,`, `"min_numeric": 0,`, `"min_special": 0,`, `"min_upper": 0,`:** In charon qisam ke huroof ki koi kam-az-kam shart nahi lagayi gayi.
* **`"number": true,` aur `"numeric": true,`:** Numbers (`0-9`) shamil hone ki ijazat hai (`number` purana naam hai jo compatibility ke liye rakha gaya, aur `numeric` naya naam).
* **`"override_special": null,`:** Khaas alamat (special characters) ke liye koi custom list nahi di gayi.
* **`"result": "[-Cz\u003em@XQnZc",` (`#G`):** Yeh woh asli 12-character password hai jo khud resource ne paida kiya.
* **`"special": true,`:** Special characters (jaise `[`, `-`, `@` waghera) ki ijazat hai.
* **`"upper": true`:** Bare huroof (`A-Z`) ki ijazat hai.


* **`"sensitive_attributes": []` (`#H`):** Writer ghaur dilate hain ke usoolan `result` ko yahan flag hona chahiye tha, magar ab yeh `sensitive_attributes` field istemal hota hua nazar nahi aata (kyunke sensitive info ab provider khud sambhalta hai).






* **`"check_results": [` (`#I`):** `check` block ke nateejay yahan save hote hain:
* **`"object_kind": "check",`:** Yeh object ek `check` block se aaya hai.
* **`"config_addr": "module.my_password.check.password_strength",`:** Configuration file mein us `check` block ka pata.
* **`"status": "pass",`:** Majmooi taur par check kaamyab (`pass`) raha (kyunke password ki lambai 12 hi hai).
* **`"objects": [`:** Is check ke andar check kiye gaye objects/assertions ki tafseel:
* **`"object_addr": "module.my_password.check.password_strength",`:** Us khas object ka address.
* **`"status": "pass"`:** Is assertion ka nateeja `pass` raha.




* **`}`:** Poori JSON state file band hoti hai.
* **Annotations `#A` se `#I`:** Kitab ki taraf se lines ki mukhtasar wazahat hain.

Halaanke state ek bohat pecheeda topic lagta hai, lekin jaisa aap ne yahan apni aankhon se dekha, **yeh asal mein ek nihayat seedha aur aasan data structure hai**. Ab is section ke baqi hisson mein hum ek-ek karke samjhenge ke Terraform in mukhtalif fields ko kis tarah istemal karta hai.

## 6.3.2 State Versions

State ke sath **do alag-alag qisam ke versions** jure hote hain, aur in dono mein farq samajhna bohat zaroori hai:

1. **`version` field (Data structure ka version):** Yeh batata hai ke khud **state file ke JSON dhanchay (data structure)** ka version kaun sa hai (jaise upar `4`). Waqt ke sath jaise-jaise Terraform taraqqi karta gaya hai, state file mein naye fields shamil kiye gaye, kuch hataye gaye, aur kuch tabdeel kiye gaye. Terraform purane state versions ke sath **backward compatibility** (purani files ko chala sakne ki salahiyat) barqarar rakhta hai, aur jab koi tabdeeli ki jati hai to khud-ba-khud unhein naye format mein update kar deta hai. Is compatibility ko barqarar rakhne ke liye Terraform ko pehle yeh janna zaroori hota hai ke woh is waqt **kis version** ke sath kaam kar raha hai taake usi ke mutabiq tabdeeliyan kar sake.
2. **`terraform_version` field (Terraform binary ka version):** Yeh `version` field se bilkul alag cheez hai. Jaisa naam se zahir hai, yeh field record karta hai ke jab state file **aakhri baar update** hui thi, tab **Terraform ka kaun sa version** istemal ho raha tha (jaise upar `"1.5.4"`). Usoolan (in theory) Terraform is field ko kisi khaas version se mutalliq bug fixes lagane ke liye istemal kar sakta hai, lekin **zyadatar waqt yeh sirf ek maloomati (informational) field** hota hai.

## 6.3.3 Lineage And Serial

**`lineage`** aur **`serial`** fields kisi state ke ek **khaas instance (namoonay)** ki pehchan bayan karte hain:

* **`lineage` (Ek UUID):** UUID ek khaas qisam ka intehai bara number hota hai jis ke bare mein **riyazi (mathematically) ke usool se guarantee** hoti hai ke woh **unique (lajawab/anokha)** hoga — ek hi jaisa doosra UUID banne (duplicate hone) ke liye aap ko **trillions** (kharbon-neel) UUIDs generate karne parenge.
* **`serial` (Ek seedha integer):** Yeh ek bilkul aam aur sada ginti ka number hota hai (1, 2, 3, ... 6, ...).

**In dono ka asli kaam kya hai?**

* **`lineage` ek hifazati nizam (safety mechanism) hai:** Kyunke UUIDs behad unique hote hain, is liye **do alag environments** ke paas ek hi ID hone ka imkaan itna kam hai ke **amali taur par (practically) namumkin** hai. Backends is field ka istemal karke dono files ke `lineage` ko aapas mein mila kar dekhte hain ke dono barabar hain ya nahi — aur yun Terraform ko **ek project ki state ko kisi doosre project ki state ke upar overwrite (mitane) se rokte hain**.
* **Aasan misal:** Jaise bank account number ke sath aap ka CNIC number jura ho — agar ghalti se aap kisi aur ke account par apna register charhane lagen, to bank dekhega "CNIC match nahi kar raha" aur kaam rok dega!


* **`serial` sab se naya version pehchanne aur bachane ke liye hai:** Har baar jab Terraform state ka ek naya nuskha (iteration) save karta hai, to woh `serial` field ki value mein **1 ka izafa** kar deta hai.
* Agar aap ka backend **versioning** support karta hai, ya aap ko kabhi backup/backend se purani state **restore** karni paray, to aap is `serial` field ko dekh kar yaqeen kar sakte hain ke aap ko **sab se aakhri aur taza (latest possible) version** hi mila hai (maslan `serial: 8` wala nuskha `serial: 6` wale se zyada naya hai).
* Kuch backends — **khaas taur par cloud block-based backends** — khud is field ka istemal is baat ko yaqeeni banane ke liye karte hain ke woh ghalti se **state ke kisi naye version ke upar koi purana version overwrite na kar dein**.

## 6.3.4 Resources, Outputs, And Checks

State ka aakhri hissa jis ka hum jaiza lene ja rahe hain woh **resources, outputs, aur checks** hain jo state mein save kiye jate hain. **Asal mein yehi woh fields hain jin ki wajah se state ka wujood hai**, kyunke yeh asli duniya ke infrastructure ko wapas us code ke sath jorte (map karte) hain jis ne usay banaya tha.

**Resources section:**

State ka **`resources`** hissa **resources aur data sources dono** ko apne andar samoye hue hota hai. Sab se pehli cheez jo aap notice karenge woh is object ke bare mein **metadata** (pehcahni maloomat) hai:

* **Unique pehchan banane wale 3 fields:**
1. **`module`** (kaun se module ke andar hai),
2. **`type`** (kis qisam ka resource/data source hai),
3. **`name`** (user ne kya naam rakha hai).


* Yeh teeno fields mil kar **har ek resource ke liye hamesha unique** hone chahiye.


* **`provider` field:** Is hissay mein har item ke sath us ka `provider` bhi darj hota hai — isi tareeqe se Terraform ko pata chal jata hai agar koi resource kisi **mukhtalif (different) provider** se banaya gaya ho.
* **`attributes` block:** Aakhri hissa `attributes` block hota hai jo us resource ka **har ek attribute** save karke rakhta hai.

**File ka hawala (`Listing 6.4`):** Yeh alag file nahi hai, balkay upar wali `./terraform.tfstate` (`Listing 6.3`) se sirf `resources` ke `random_password` wale hissay ko zoom karke dikhaya gaya hai. *(Yahan bhi `#A` se `#I` annotations sirf kitab ki wazahat ke liye hain.)*

**Listing 6.4 Resources in Terraform state**

```json
{
  "resources": [
    {
      "module": "module.my_password", #A
      "mode": "managed", #B
      "type": "random_password", #C
      "name": "new_password", #D
      "provider": "provider[\"registry.terraform.io/hashicorp/random\"]", #E
      "instances": [
        {
          "schema_version": 3, #F
          "attributes": { #G
            "bcrypt_hash": "$2a$10$DxQHHtRQY9.I.vGpLGLjV..c9pbvfh2vFDax0OFRag1TN4Om44t0.",
            "id": "none",
            "keepers": null,
            "length": 12,
            "lower": true,
            "min_lower": 0,
            "min_numeric": 0,
            "min_special": 0,
            "min_upper": 0,
            "number": true,
            "numeric": true,
            "override_special": null,
            "result": "[-Cz\u003em@XQnZc", #H
            "special": true,
            "upper": true
          },
          "sensitive_attributes": [] #I
        }
      ]
    }
  ]
}

#A This field, combined with the name field below, form the resource address.
#B This field has the value of managed for resources and data for data sources.
#C This always maps to a type of resource or data source.
#D This is the user provided name for the resource or data source.
#E The state tracks which provider is in charge of every resource.
#F The schema version is controlled by the provider used to manage the resource.
#G Attributes are resource specific, and include both computed attributes and user parameters.
#H Note that sensitive data is stored in the state.
#I This field is no longer used, as the sensitive data fields are stored in the providers themselves.

```

Is tukre ki har line ko bareeki se dekhte hain:

* **`"module": "module.my_password",` (`#A`):** Writer comment mein batate hain ke yeh field neeche wale `name` field (aur upar wale paragraph ke mutabiq `type` field bhi sath mil kar, yani `module.my_password.random_password.new_password`) **resource address** banata hai.
* **`"mode": "managed",` (`#B`):** Agar asli `resource` block ho to is ki value **`managed`** hoti hai, aur agar `data` source ho to value **`data`** hoti hai.
* **`"type": "random_password",` (`#C`):** Yeh hamesha kisi resource ya data source ki qisam (`type`) ke mutabiq hota hai.
* **`"name": "new_password",` (`#D`):** Yeh woh naam hai jo user ne code likhte waqt resource ya data source ko khud diya tha.
* **`"provider": "provider[\"registry.terraform.io/hashicorp/random\"]",` (`#E`):** State is baat ka hisaab rakhti hai ke **har resource ka incharge kaun sa provider** hai.
* **`"instances": [`:** Is resource ki bani hui copies ki list.
* **`"schema_version": 3,` (`#F`):** Schema version woh **provider** control karta hai jo is resource ko manage karne ke liye istemal hota hai. (Agar naye provider version mein resource ka format badle, to Terraform is number se pehchan kar state migrate kar sakta hai.)
* **`"attributes": {` (`#G`):** Yeh tamam fields har resource ke hisaab se mukhtalif (resource-specific) hote hain, aur in mein **dono cheezein** shamil hoti hain:
* **User parameters:** Jo settings aap ne khud code mein di hain (jaise `"length": 12`).
* **Computed attributes:** Jo cheezein provider ne khud calculate ya paida ki hain (jaise `"bcrypt_hash"`, `"id": "none"`, aur `"result"`).
* Baqi tamam lines (`keepers`, `lower`, `min_lower`, `min_numeric`, `min_special`, `min_upper`, `number`, `numeric`, `override_special`, `special`, `upper`) is `random_password` resource ke configuration aur default attributes ko zahir karti hain.
* **`"result": "[-Cz\u003em@XQnZc",` (`#H`):** Is baat par khaas ghaur karein ke **khufiya (sensitive) data seedha state file ke andar store hota hai**.


* **`"sensitive_attributes": []` (`#I`):** Writer ke mutabiq yeh field ab istemal nahi hota, kyunke sensitive data ke fields ki pehchan ab khud providers ke andar rakhi jati hai.


* **Annotations `#A` se `#I`:** Kitab ki taraf se lines ka khulasa aur wazahat.

**Outputs section:**

**`outputs`** field ko Terraform kisi bhi **root-level module ke outputs** save karne ke liye istemal karta hai.

* **Is ke do bare fayde:**
1. Isi ki wajah se **`terraform show`** command kaam karti hai — kyunke woh seedha state file se parh kar mukhtalif outputs screen par dikha sakti hai.
2. Isi ki wajah se **`terraform_remote_state`** data source kaam karta hai (jis par hum isi chapter mein baad mein baat karenge).



**Ek bohat aham baat jo yahan *NAHI* hai (gour karein!):**

Yahan is cheez par tawajjuh dein ke yahan kya **ghayab** hai: **hamare child module ke outputs**. Wajah yeh hai ke hamara child module (`my_password`) top level par nahi hai. Terraform **top level (root) ke ilawa kisi bhi child module ke outputs ko state ke `outputs` hissay mein save nahi karta**. Is ka seedha matlab yeh hua ke un child outputs ke state mein save hone ka sirf ek hi rasta hota hai: **kisi aise resource ke attribute ke taur par** jo unhein istemal kare (ya jaise hum ne `Listing 6.2` mein unhein root output ke zariye wapas bhej diya).

**File ka hawala (`Listing 6.5`):** Yeh bhi `./terraform.tfstate` (`Listing 6.3`) ka sirf `outputs` wala hissa alag karke dikhaya gaya hai (annotations `#A` se `#D` kitab ki taraf se hain).

**Listing 6.5 Outputs in Terraform state**

```json
{
  "outputs": { #A
    "password": {
      "value": "[-Cz\u003em@XQnZc", #B
      "type": "string", #C
      "sensitive": true #D
    }
  }
}
#A Unlike other fields the Outputs field is an object, not an array.
#B Note that the sensitive value is here in plain text.
#C The type of the output is stored here so that other projects can access it without needing the underlying code that generated it.
#D This output is marked as sensitive so Terraform won't display it by mistake.
```

Is tukre ki har line ko samajhte hain:

* **`"outputs": {` (`#A`):** Doosre fields (`resources` aur `check_results`, jo `[` array/list hain) ke bar-aks, **`outputs` field ek object `{ }` hota hai, array nahi**. (Har output apne naam se seedha ek key banta hai, jaise `"password"`.)
* **`"password": {`:** Output ka naam.
* **`"value": "[-Cz\u003em@XQnZc",` (`#B`):** Note karein ke **`sensitive` value yahan bilkul khule aam (`plain text`)** rakhi hui hai (koi encryption nahi — is liye state file ki security bohat nazuk hai).
* **`"type": "string",` (`#C`):** Output ki data type bhi yahan save ki jati hai taake **doosre projects** is value ko baghair us purane code ko parhe istemal kar sakein jis ne isay paida kiya tha.
* **`"sensitive": true` (`#D`):** Is output par `sensitive` ka nishan laga hai taake Terraform ghalti se isay terminal par sab ko display na kar de.
* **`}` aur `}` aur `}`:** `password`, `outputs`, aur root JSON objects band hote hain.
* **Annotations `#A` se `#D`:** Kitab ki taraf se lines ki wazahat.

**Checks section:**

State ka aakhri hissa jis ka hum jaiza le rahe hain woh **`checks`** section hai. Checks Terraform ka nisbatan naya feature hai jo aap ko yeh salahiyat deta hai ke aap seedha apni Terraform configuration mein **assertions (jaanch ki shartein)** likh kar is baat ki tasdeeq (validate) kar sakein ke aap ka resource bilkul tawaqqa ke mutabiq bana hai ya nahi. Kyunke yeh thora zyada advanced feature hai, is liye writer is par **Chapter 10** mein tafseel se baat karte hain.

* **Child modules aur har assertion ka record:** Terraform state ke andar **checks ke tamam nateejay** save karta hai — **jin mein child modules ke checks bhi shamil hote hain** (bilkul `outputs` ke ulat, jahan child outputs save nahi hote thay!). Is ke ilawa Terraform **`check` block mein likhi gayi har ek assertion ka nateeja** bhi alag se save karta hai.

**File ka hawala (`Listing 6.6`):** Yeh bhi `./terraform.tfstate` ke `check_results` hissay ki misal hai (annotations `#A` se `#D` kitab ki taraf se hain). *(Bareek farq note karein: yahan `Listing 6.6` mein writer ne ghalti se `password_strength` ki jagah **`health_check`** likh diya hai, jabke asal `Listing 6.1` aur `Listing 6.3` mein check ka naam `password_strength` tha. Dono ek hi `check_results` structure ko dikhate hain.)*

**Listing 6.6 Checks in Terraform state**

```json
{
  "check_results": [ #A
    {
      "object_kind": "check",
      "config_addr": "module.my_password.check.health_check", #B
      "status": "pass", #C
      "objects": [ #D
        {
          "object_addr": "module.my_password.check.health_check",
          "status": "pass"
        }
      ]
    }
  ]
}

#A If there are no checks this value will be null instead of an empty array.
#B This is the address to the block that generated this check.
#C The status of the check is preserved.
#D Each individual assertion will also have its results saved.

```

Is aakhri tukre ki har line ko aasan lafzon mein samajhte hain:

* **`"check_results": [` (`#A`):** Yeh aik array hai. Ek aham takneeki baat: **agar aap ke code mein koi checks na hon, to yeh value khali array (`[]`) ki bajaye `null` hogi.**
* **`"object_kind": "check",`:** Is entry ki qisam `check` hai.
* **`"config_addr": "module.my_password.check.health_check",` (`#B`):** Yeh us config block ka mukammal pata (address) hai jis ne yeh check paida kiya. (Isi se zahir hota hai ke child module ke checks bhi mukammal address ke sath save hote hain.)
* **`"status": "pass",` (`#C`):** Poore check ka majmooi nateeja (status) mehfooz rakha jata hai (`pass` ya fail waghera).
* **`"objects": [` (`#D`):** Is `check` block ke andar jitni bhi alag-alag **assertions** hongi, har ek ka apna alag nateeja is list mein save hoga:
* **`"object_addr": "module.my_password.check.health_check",`:** Us khas object/assertion ka address.
* **`"status": "pass"`:** Us assertion ka apna zati status.


* **`}` aur `]` aur `}` aur `]` aur `}`:** Sare inner objects, arrays, aur aakhir mein poora JSON block band ho jata hai.
* **Annotations `#A` se `#D`:** Kitab ki taraf se mukhtasar wazahat hain.

---

# 6.4 Storing State

By default (jab aap khud kuch alag configure nahi karte), **Terraform** aap ki state ko usi computer par ek **`tfstate` file** ke andar store karta hai jis par Terraform chalaya ja raha ho — aur is nizam ko yeh **`local` backend** kehta hai.

* **Yeh sirf development ke liye hai:** `local` backend sirf aur sirf **development (tajurbat aur coding ke dauran)** ke liye banaya gaya hai.
  * **Pichle section (`6.2`) ke teeno paimanon par yeh kyun fail hota hai?**
    1. **Resilient nahi hai:** Local state files bilkul mazboot nahi hotin — agar aap ke laptop ya computer ka sirf **ek hardware kharab** ho jaye (jaise hard drive jal jaye), to aap ki poori state hamesha ke liye ghayab ho sakti hai.
    2. **Mehfooz (Secure) nahi ho sakti:** Local file kitni mehfooz hai, yeh is baat par munhasir hai ke jis machine par Terraform chal raha hai us par kya hifazati intizam (protections) lagaye gaye hain.
    3. **Dastiyab (Available) nahi hai:** Yeh file us akele computer ke users ke ilawa **kisi doosre shakhs ke liye bilkul dastiyab nahi hoti** (yani team ka koi doosra engineer apna kaam nahi chala sakta).
  * **Aasan misal:** Apni company ka poora hisaab-kitaab kisi ek clerk ke ghar ke laptop mein save kar dena — laptop toot gaya to sab khatam, chori ho gaya to raaz faash, aur agar clerk chhutti par ho to poora daftar band!

Lekin yeh nakami koi pareshani ki baat nahi hai, kyunke `local` backend **production mein istemal karne ke liye banaya hi nahi gaya**. `local` backend hone se Terraform shuru karna aasan ho jata hai aur local development asaan rehti hai — magar **kisi bhi production environment ke liye** aap ko `local` backend ke ilawa koi doosra backend chunna hoga.

* **Achi khabar (`Terraform v1.3` se):** **Terraform v1.3** ke baad se, Terraform ke andar pehle se maujood tamam (**built-in**) backends baqi tamam zaroori sharton ko poora kar sakte hain.
* **Magar ehtiyat laazmi hai:** In mein se kuch backends ke liye vendor (cloud company) ki taraf se **kuch izafi (extra) configuration** karni par sakti hai — is liye setup karte waqt un zarooriyat par sochna bohat aham hai.
* **Real-world misal (`s3` aur locking):** Agar aap **`s3`** backend istemal karte hain lekin **state locking** set up nahi karte, to aap ki backend state **aasani se corrupt (kharab)** ho sakti hai (maslan do log ek hi waqt par apply chala dein aur ek doosre ka data kharab kar dein).


* **Sunehri hidayat:** Isi liye yeh **nihayat zaroori (absolutely critical)** hai ke aap apne backend ki documentation ko ghaur se parhein taake pata chal sake ke us backend ki koi khaas apni zarooratein (**backend-specific requirements**) to nahi hain.

## 6.4.1 Possible Backends

Terraform backends **seedha Terraform ke andar hi bane hue (built-in)** hote hain aur inhein bahir se kisi **extension/plugin ke zariye add nahi kiya ja sakta**.

* **Ek jaisa buniyadi kaam:** Is ka matlab yeh hai ke aap zyadatar mukhtalif backends se **ek hi jaisi buniyadi salahiyat (core functionality)** ki tawaqqa rakh sakte hain — halaanke har backend us kaam ko andar se mukammal karne ka tareeqa alag rakh sakta hai.
* **Asal farq kis cheez mein hai?** Kyunke backends Terraform ko ek standard sahulat dete hain, is liye in ke darmiyan **buniyadi farq sirf yeh hota hai ke woh state ko *kahan* store karte hain**. Har backend ki apni alag storage location, rasai (access) ki apni shartein, aur tasdeeq (authentication) ke apne tareeqe hote hain.

**Kaun sa backend chunein? (Asal faisla karne wala pehlu):**

Backend chunne ka sab se bada faisla aam taur par is baat par hota hai ke **Terraform chalane wali team pehle se kaun si technology istemal kar rahi hai**:

* Agar aap **AWS** par kaam kar rahe hain, to poora imkaan hai ke aap **`s3` backend** istemal karenge.
* Agar aap **Azure** par hain, to aap shayad **`azurerm` backend** istemal karenge, jo Azure Storage platform ka istemal karta hai.

**Khaas systems — TACOS:**

Terraform chalane ke liye kuch **khaas tayyar-shuda (specialized) systems** bhi maujood hain. Inhein aksar **TACOS (Terraform Automation and Collaboration Software)** kaha jata hai. Yeh systems aap ko:

* **State management** bhi dete hain,
* Aur kuch **continuous integration / continuous delivery (CI/CD)** tools bhi dete hain (jis par hum agle chapter yani **Chapter 7** mein gehrai se baat karenge).

Agar aap in TACOS systems mein se kisi ka istemal kar rahe hon, to aap phir S3 ya Azure ki bajaye **`remote`** ya **`cloud`** backend istemal karenge.

* **Aakhri mashwara:** Backend chunna koi aisi cheez nahi hai jis par aap apna bohat zyada waqt lagayein. Aam taur par **behtareen tareeqa yehi hai ke jo technology aap pehle se istemal kar rahe hain usi par tike rahein**, aur agar aap in mein se koi bhi technology pehle se istemal nahi kar rahe, to **woh chunein jis se aap ki team sab se zyada waqif (familiar)** hai (neeche **Table 6.1** dekhein).

**Table 6.1 Terraform backends**

| Backend | System | Workspaces | Notes |
| --- | --- | --- | --- |
| local | Local Filesystem | Yes | Production mein kabhi istemal nahi karna chahiye. |
| azurerm | Azure | Yes | Agar aap pehle se Azure istemal kar rahe hain to yeh aik acha option hai. |
| consul | Consul | Yes | Self-hosting ke liye acha option hai, khaas taur par jab Consul high availability ke liye configure ho. |
| cos | Tencent | Yes | Agar aap pehle se Tencent istemal kar rahe hain to yeh aik acha option hai. |
| gcs | Google Cloud Storage | Yes | Agar aap pehle se GCP istemal kar rahe hain to yeh aik acha option hai. |
| http | Custom HTTP API | No | Developers ko aik simple HTTP-based API ke saath apna backend banane ki sahulat deta hai. |
| kubernetes | Kubernetes Secrets | Yes | Terraform release v1.6 se pehle istemal karne se gurez karein kyunke un purane versions mein state kitni bari ho sakti hai is par hadood (limits) thein. |
| oss | Alibaba Cloud | Yes | Locking ke liye Alibaba Cloud Table Store istemal karta hai. |
| pg | PostgreSQL | Yes | Users ko state aik SQL database mein store karne ki ijazat deta hai. |
| s3 | AWS S3 | Yes | Locking ke liye DynamoDB ki zaroorat hoti hai, jis ki wajah se yeh Wasabi ya doosre S3 emulation systems ke liye na-ma موزوں (unsuitable) hai. |
| remote | Terraform Enterprise | Yes | Ibtida mein Terraform Enterprise ke liye banaya gaya tha, is backend ko `cloud` block replace kar raha hai. |
| cloud | TACOS | No | `cloud` block sirf aik backend se barh kar hai, kyunke yeh operations ko control karne ki sahulat bhi deta hai. |

**Table 6.1 ki aasan aur mukammal tashreeh:**

Is table mein **char columns** hain: **`Backend`** (code mein likha jane wala naam), **`System`** (kis platform par state store hogi), **`Workspaces`** (kya aam built-in Terraform workspaces support karta hai ya nahi), aur **`Notes`** (khaas ehtiyat ya maqsad):

* **`local`:** State aap ke apne computer ke folder (`Local Filesystem`) mein banti hai; standard workspaces chalte hain (`Yes`), magar production mein bilkul mana hai.
* **`azurerm`:** Microsoft Azure cloud storage istemal karta hai; workspaces `Yes`; agar pehle se Azure use kar rahe hain to seedha fit hai.
* **`consul`:** HashiCorp Consul mein state save hoti hai; workspaces `Yes`; agar aap sab kuch **khud apne servers par (self-host)** chalana chahein aur Consul ko **high availability** (band na hone wale setup) ke sath lagayein to behtareen option hai.
* **`cos`:** Tencent Cloud Object Storage istemal karta hai; workspaces `Yes`; pehle se Tencent use karne walon ke liye munasib hai.
* **`gcs`:** Google Cloud Storage bucket mein state rakhta hai; workspaces `Yes`; GCP users ke liye acha option hai.
* **`http`:** Aap ki apni banayi hui **Custom HTTP API** ko call karta hai; standard workspaces **`No`** (support nahi karta); developers ek sada HTTP-based API bana kar apna khud ka custom backend khara kar sakte hain.
* **`kubernetes`:** Kubernetes cluster ke andar **Secrets** object mein state save karta hai; workspaces `Yes`; **khaas warning:** book ke mutabiq Terraform **v1.6** se pehle ke releases mein isay istemal na karein kyunke purane versions mein state file ke size par sakht hadein (limits) lagti thin.
* **`oss`:** Alibaba Cloud object storage istemal karta hai; workspaces `Yes`; **state locking** ke liye alag se **Alibaba Cloud Table Store** istemal karta hai.
* **`pg`:** PostgreSQL (SQL database) ke andar state ko mehfooz karta hai; workspaces `Yes`; un logon ke liye jinhein file ki bajaye database mein state rakhni ho.
* **`s3`:** Amazon AWS S3 bucket istemal karta hai; workspaces `Yes`; book ke mutabiq **locking ke liye DynamoDB** ki zaroorat hoti hai — isi wajah se **Wasabi** ya S3 ki naqal karne wale doosre systems (**S3 emulation systems**) ke liye yeh na-mozoon (unsuitable) ban jata hai (kyunke wahan DynamoDB nahi hota).
* **`remote`:** Shuru mein khaas **Terraform Enterprise** ke liye banaya gaya tha; workspaces `Yes`; ab isay naya **`cloud` block** aahista-aahista replace kar raha hai.
* **`cloud`:** Mukhtalif **TACOS** systems ke liye; table mein standard Workspaces **`No`** likha hai kyunke is ke workspaces standard wale nahi balkay alag cloud workspaces hote hain (is ki tafseel aage `6.4.5` aur `6.4.7` mein aa rahi hai). Yeh sirf state rakhne ka backend hi nahi, balkay Terraform operations (jaise `plan`/`apply`) ko bhi control karne deta hai.

**Upgrade aur documentation ka aakhri usool:**

Chahe aap koi bhi backend istemal karein, aap ko hamesha us ki **official aur taza-tareen (up-to-date) documentation** check karni chahiye. Jab bhi Terraform ke naye versions aayein, to **changelogs** zaroor parhein taake yeh confirm ho sake ke aap ke backend mein kisi tabdeeli ki zaroorat to nahi hai. Terraform ka backend system aisi **baqaidgi se tabdeeliyan (regular changes)** dekhta rehta hai jo **backward compatible nahi hotin** — is liye jab bhi Terraform upgrade karein, is baat ki pakki tasdeeq zaroor karein ke aap ki backend configuration abhi bhi valid (durust) hai.

## 6.4.2 Configuring The Backend Itself

Writer batate hain ke yahan hum **har alag backend ko step-by-step configure** karne ki tafseel mein nahi jayenge, kyunke woh waqt ke sath baqaidgi se badalte rehte hain aur sab ki behtareen documentation pehle se maujood hoti hai.

Albatta, is se pehle ke aap Terraform ko apna backend istemal karne ka hukam dein, backend tayyar karte waqt **kuch buniyadi usoolon aur themes** par ghaur karna behad zaroori hota hai. Is ke liye writer ne **Figure 6.1** ka hawala diya hai.

<div align="center">
  <img src="./images/6.1.png" width="600"/>
</div>

**Figure 6.1 Basic backend configuration requirements (Step-by-step breakdown):**

Yeh tasveer upar se neeche teen bade dabbon (**boxes**) aur neeche ki taraf ishara karte teeron (**arrows**) ke zariye dikhati hai ke backend set up karte waqt teen buniyadi zarooratein aur un ke andar ke zaroori iqdamat kya hain:

* **Sab se upar wala box — `security`:** Is ke andar teen neelay chote boxes ek qatar mein maujood hain:
1. **`Restrict Access`:** Rasai ko sirf zarooratmand logon/systems tak mehdood karein.
2. **`Enable Logging`:** Har rasai ka record/log on karein.
3. **`Enable Encryption`:** Data ko mehfooz shakal mein (encrypted) rakhein.


* **Arrow (`security` box se neeche `availability` box ki taraf):** Yeh teer dikhata hai ke security ke sath-sath agla buniyadi satoon **availability** ka hai.
* **Beech wala box — `availability`:** Is ke andar ek neela chota box hai:
1. **`Configure Backups`:** Mazboot aur qabil-e-bharosa backups configure karein taake hadsay mein state dobara dastiyab ho sake.


* **Arrow (`availability` box se neeche `reliability` box ki taraf):** Agla teer neeche **reliability** ke buniyadi satoon ki taraf ishara karta hai.
* **Sab se neeche wala box — `reliability`:** Is ke andar ek neela chota box hai:
1. **`Configure Locking`:** State locking set up karein taake ek waqt mein do runs state ko kharab na kar sakein.





Ab book ke mutabiq in **paanchon aham points** ko aur gehrai se samajhte hain:

* **Rasai ko mehdood rakhein (`Restrict access`):** Apne backend ko is tarah lock karein ke sirf wahi log ya systems us tak pohnch sakein jinhein is ki waqai zaroorat hai.
* **Real-world misal:** Agar aap production jobs chalane ke liye **CI/CD pipelines** istemal kar rahe hain, to phir aam **developers** ko production state tak rasai dene ki koi wajah hi nahi banti.


* **Logging on karein (`Enable logging`):** State tak hone wali **har rasai (access) ka log** on rakhein taake agar kabhi koi masla, chori, ya ghalti samne aaye to aap ba-asani track kar sakein ke kis ne aur kab kya kiya tha.
* **Backups banayein (`Create backups`):** Apni state ke backups zaroor banayein, aur yaqeeni banayein ke woh **bharosaymand (reliable)** hain. Kisi emergency ya hadsay ke waqt aap in backups ke hone par **dil se shukr ada karenge**.
* **Encryption on karein (`Enable encryption`):** Agar aap ke backend mein encryption ka option maujood hai to usay zaroor on karein. Bohat se backends state ko **khud-ba-khud (automatically)** encrypt kar dete hain, jabke baqi mein aap ko isay **saaf taur par (explicitly)** khud on karna parta hai.
* **Locking on karein (`Enable locking`):** Agar aap ke backend mein locking ke liye alag se explicit configuration chahiye, to usay laazmi on karein. Bohat se backends mein locking automatic hoti hai, magar kuch backends (jaise **AWS S3**) mein is ke liye izafi setup chahiye hota hai. **Kabhi bhi locking ke baghair koi backend istemal na karein**, warna aap ki state ke corrupt (kharab) hone ka bara khatra rahega.

**Kis backend par kitni mehnat karni paregi?**

Yeh tamam cheezein asal mein kaise ki jayengi, yeh is baat par munhasir hai ke aap kaun sa backend istemal kar rahe hain:

* **Cloud backends:** Kuch backends (jaise cloud backends) mein **backups ke ilawa baqi sab kuch pehle se andar hi bana hua (built right in)** hota hai.
* **Self-managed backends:** Chahe woh cloud platform par aap ki khud ki manage ki hui storage ho (**S3, GCP, AzureRM**), ya phir is se bhi neeche ke level ka backend jaise **Consul** (jahan aap poora infrastructure khud sambhalte hain) — aap ko un ki **design aur security documentation** ghaur se parhni hogi taake upar bataye gaye tamam aham points cover ho sakein.

> **NOTE:** Backups ka sab se bara **sunehri usool (golden rule)** yaad rakhna behad zaroori hai: **agar aap ne haal hi mein apne backup ko test nahi kiya, to aap ke backups bekaar (worthless) hain.** Yeh koi sirf Terraform tak mehdood sabaq nahi hai, balkay ek aisa usool hai jo aap ko **har us system** par lagoo karna chahiye jis ke sath aap kaam karein. Hamesha apne backups ko test karein — behtareen yehi hai ke baqaidgi se (**on a regular basis**) test karein — taake aap ko yaqeen ho ke jab zaroorat paregi to woh waqai dastiyab honge.

* **Baqaidgi se testing kyun laazmi hai?** Is ke baghair aap ko kabhi yaqeen nahi ho sakta ke aap ke backups asli mein kaam bhi karte hain ya nahi. Chahe woh **pichle mahine** theek kaam kar rahe thay, tab se ab tak **kuch na kuch toot sakta hai**. Is ke sath-sath yeh bhi bohat zaroori hai ke **aap ki team ko pata ho ke agar backups ki zaroorat paray to kya karna hai** — aur backups ko test karna aap ke poore **disaster recovery posture** (kisi bare hadsay se sanbhalne ki tayyari) ko parkhne ka ek shandaar mauqa hota hai.

## 6.4.3 Backend Block

Backends ki configuration Terraform ke **`backend` block** se shuru hoti hai.

* **Kahan likha jata hai?** Yeh **`terraform` settings block** ke andar ek chota block hota hai, aur **yeh sirf aap ke root-level module mein hi define hona chahiye** (child modules mein bilkul nahi; poore project mein sirf ek baar).
* **Har backend ke apne parameters:** Har backend ke apne alag aur makhsoos parameters hote hain. Aap kaun sa backend istemal kar rahe hain us ki buniyad par documentation dekh kar behtareen parameters chunne hote hain.
* Zyadatar cases mein in parameters mein ek cheez **aap ke project ki pehchan** (jaise file path/bucket/prefix) ke liye hoti hai, aur bohat se backends mein kisi qisam ki **authentication values** (login/token) bhi chahiye hoti hain.


* **Authentication ke tareeqe:** Bilkul providers ki tarah, backends bhi aam taur par apne makhsoos kai tarah ke authentication tareeqe istemal kar sakte hain. Agar aap kisi cloud provider (**GCP, Azure, ya AWS**) ka istemal kar rahe hain, to un ke **default environment variables** aur **file system configuration** (jaise local CLI credentials files) khud-ba-khud un ke backends par bhi lagoo ho jati hain.

**Is chapter ki practical misal — Consul backend:**

Kisi cloud vendor ko istemal karne ki bajaye hum shuruat **Consul** se karenge.

* **Consul kya hai?** Consul bhi **HashiCorp** ki banayi hui ek aur application hai jis mein do main cheezein aati hain:
1. Ek **service mesh** (jis ki humein yahan zaroorat nahi hai),
2. Ek **key/value store** (ek aisi almaari jahan naam/key ke sath value save ki jati hai).


* Yahi key/value store configuration values save aur manage karne ke liye istemal hota hai, aur Terraform isay **state store karne wale backend** ke taur par istemal kar sakta hai.
* Consul ek **self-managed** backend hai, aur sab se mazedar baat yeh hai ke aap apni backend storage ko test karne ke liye isay **local computer par** bhi chala sakte hain.

**Docker Compose ke zariye local Consul chalana:**

Consul ko local chalane ke liye hum **`docker compose`** istemal karenge — yeh ek behad maqbool tool hai jo aap ko baar-baar istemal hone wale environments (containers) banane deta hai. Hum HashiCorp ki Consul image ke sath mil kar Consul ko local machine par launch karenge.

**File kahan aur kis naam se banani hai (`Listing 6.7`):**

Is file ko apne naye project ke root folder mein **`docker-compose.yml`** (ya **`compose.yaml`**) ke naam se banayein. *(Ahem kitab ka farq: book mein caption ghalti se dobara `"Terraform backend block with Consul"` chap gaya hai, jabke asal mein yeh **Docker Compose** ki YAML file hai.)*

**Listing 6.7 Terraform backend block with Consul**

```yaml
services:
  consul:
    image: hashicorp/consul:latest #A
    volumes:
      - consul-data:/consul/data #B
    environment:
      - CONSUL_HTTP_TOKEN=01a56e2d-a96a-4ca5-9d39-d5152015f533 #C
    ports:
      - "8500:8500/tcp"

volumes:
  consul-data:

#A We want to pull the latest version of the Hashicorp Consul image.
#B A volume allows us to upgrade the container without losing our state.
#C This token was created with the uuidgen shell utility.
```

Ab is file ki har line ko aasan lafzon mein samajhte hain:

* **`services:`:** Docker Compose mein yeh hissa batata hai ke kaun-kaun si applications (containers) chalani hain.
* **`consul:`:** Hum ne apni service ka naam `consul` rakha hai.
* **`image: hashicorp/consul:latest` (`#A`):** Yeh Docker ko hukam deta hai ke Docker Hub se **HashiCorp Consul** ki **`latest`** (sab se nayi) image download kare aur chalaye.
* **`volumes:`:** Container ke data ko permanent mehfooz rakhne wala section.
* **`- consul-data:/consul/data` (`#B`):** Ek named Docker volume **`consul-data`** ko container ke andar **`/consul/data`** folder se jorta hai. Is ka faida yeh hai ke agar hum container ko band karein ya upgrade karein, to hamari save ki hui state **gum nahi hogi**.
* **`environment:`:** Container ke andar environment variables dene ka section.
* **`- CONSUL_HTTP_TOKEN="01a56e2d-a96a-4ca5-9d39-d5152015f533"` (`#C`):** Yeh Consul ke liye ek access token (password) set karta hai. Writer batate hain ke yeh UUID token **`uuidgen`** shell command/utility ki madad se banaya gaya tha.
* **`ports:`:** Network ports jorne ka section.
* **`- 8500:8500/tcp`:** Hamare computer ke port **`8500`** (TCP) ko container ke port **`8500`** ke sath jorta hai taake hum apne computer se `localhost:8500` par Consul se baat kar sakein.
* **`volumes:` aur `consul-data:`:** Top-level par us **`consul-data`** volume ka elaan (declaration) karta hai taake Docker isay khud bana kar manage kare.
* **Annotations `#A` se `#C`:** Kitab ki taraf se upar di gayi teen aham lines ki mukhtasar wazahat hain.

**Is Consul service ko run kaise karna hai:**

Usi directory (folder) mein jahan aap ne `docker-compose.yml` file banayi hai, pehle yaqeeni banayein ke aap ke system par Docker install hai (install karne ki hidayat Docker website **[https://docs.docker.com/engine/install/](https://docs.docker.com/engine/install/)** par mil jayengi). Us ke baad terminal mein yeh command chalayein:

```bash
docker compose up -d
```

* **`docker compose up -d`:** `up` compose file parh kar Consul container ko tayyar aur chalu karta hai, aur **`-d`** (detached mode) ka matlab hai ke container **background mein** chalta rahega taake aap ka terminal azaad rahe aur aap agli Terraform commands chala sakein.

Ab aap ke paas local machine par testing ke liye Consul chal raha hai. Agla qadam Terraform ko is backend se jorna hai: hum ek **`terraform` block** banate hain aur us ke andar **`backend` block** rakhte hain. Is ka label **`consul`** dena zaroori hai taake Terraform jaan jaye ke kaun sa backend use karna hai. Andar Consul ki apni configuration — yani host address aur wahi access token jo compose file mein tha — likhni hoti hai.

**File kahan aur kis naam se banani hai (`Listing 6.8`):**

Isay apne project ke **root folder** mein **`backend.tf`** ya **`main.tf`** file mein banayein (sirf root-level module mein).

**Listing 6.8 Terraform backend block with Consul**

```hcl
terraform { #A
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }

  backend "consul" { #B
    address      = "localhost:8500" #C
    scheme       = "http" #D
    path         = "terraform/my-password"
    access_token = "01a56e2d-a96a-4ca5-9d39-d5152015f533" #E
  }
}

module "my_password" {
  source = "./modules/password"
}

output "password" {
  value     = module.my_password.password
  sensitive = true
}

#A This Terraform block should only be in the Root Level Module, as backends can only be defined once per project.
#B The block label, in this case consul, tells Terraform what backend to use.
#C All of these options are Consul specific, and other backends use their own parameters.
#D This should normally be HTTPS for security reasons, but we're running Consul locally.
#E Hardcoding credentials is a very bad practice. We'll discuss how to avoid this in the next example.
```

Is code ko root folder mein chalane ke liye **`terraform init`** command chalayi jati hai. Ab har line ko samajhte hain:

* **`terraform {` (`#A`):** Terraform settings ka buniyadi block. Yeh **sirf root-level module** mein hona chahiye kyunke backend har project mein sirf **ek baar** define ho sakta hai.
* **`backend "consul" {` (`#B`):** Label **`"consul"`** Terraform ko batata hai ke state store karne ke liye **Consul backend** istemal karna hai.
* **`address = "localhost:8500"` (`#C`):** Batata hai ke Consul server kis address aur port par chal raha hai (`localhost:8500`). Yeh tamam options sirf Consul ke apne hain; doosre backends ke apne mukhtalif parameters hote hain.
* **`scheme = "http"` (`#D`):** Connection protocol `http` set kiya gaya hai. Writer note mein samjhate hain *(wahan chota sa spelling typo `bt` hai, jis ka matlab `be` hai)* ke security ki wajah se aam taur par yeh **`HTTPS`** hona chahiye, lekin yahan kyunke hum Consul bilkul locally chala rahe hain is liye `http` rakha hai.
* **`path = "path/to/save/state"`:** Consul key/value store ke andar woh jagah/rasta (key path) jahan aap ke is project ki state save hogi.
* **`access_token = "01a56e2d-a96a-4ca5-9d39-d5152015f533"` (`#E`):** Consul se login/tasdeeq karne ka wahi secret token jo `docker-compose.yml` mein diya tha. **Sakht warning:** Credentials (tokens/passwords) ko code ke andar seedha **hardcode karna bohat buri aadat** hai — agli misal mein dekhein ge ke is se kaise bachna hai.
* **`}` aur `}`:** Pehle `backend` aur phir `terraform` block band hote hain.
* **Annotations `#A` se `#E`:** Kitab ki taraf se lines ki wazahat.

**Partial Configurations (Adhoori Configuration) ka smart tareeqa:**

Aap ne ghaur kiya hoga ke backends ke kuch aise parameters hote hain jinhein code mein pakka likhna (**hardcode karna**) bilkul samajhdari nahi hoti:

* Credentials ko apne Git code repositories mein commit karna buri practice hai.
* Is ke ilawa aap aksar chahte hain ke parameters **lachakdar (flexible)** hon taake ek hi code **kai environments** (dev, staging, prod) ko chala sake.

Terraform is cheez ko support karta hai: aap apne code mein **partial configuration** (adhoori settings) likh dete hain aur baaqi parameters kisi doosre tareeqe se bharte hain.

Kyunke bohat hi kam aise parameters hote hain jinhein waqai hardcode karna chahiye, is liye yeh bilkul aam baat hai ke `backend` block **bilkul khali (empty)** chhor diya jaye. **Magar block ka wujood zaroori hai** — aap usay hata (exclude) nahi sakte, kyunke Terraform ko yeh to batana hi hota hai ke kaun sa backend istemal karna hai.

**File kahan aur kis naam se banani hai (`Listing 6.9`):**

Isay bhi root project folder mein **`backend.tf`** ya **`main.tf`** mein likha jata hai (Listing 6.8 wale block ki jagah).

**Listing 6.9 Terraform partial configuration**

```hcl
terraform {
  backend "consul" { #A
    scheme = "https" #B
  }
}
#A In this case we've removed the address, path, and access_token so we can define them for each project.
#B If we wanted to enforce HTTPS we could hard code it here.
```

Ab is ki har line dekhte hain:

* **`terraform {` aur `backend "consul" {` (`#A`):** Yahan se hum ne `address`, `path`, aur `access_token` hata diye hain taake har project ya environment ke liye unhein alag se bahir se define kiya ja sake.
* **`scheme = "https"` (`#B`):** Agar hum yeh zabardasti lagu (enforce) karna chahte hon ke connection **hamesha HTTPS** hi ho (koi `http` na chala sake), to hum usay yahan code mein pakka likh sakte hain.
* **`}` aur `}`:** Blocks band hote hain.
* **Annotations `#A` aur `#B`:** Kitab ki wazahat.

**Adhoori configuration mein baaqi data kaise dein?**

Jab aap partial configuration istemal karte hain, to Terraform ko baaqi data kisi doosre zariye se khinchna parta hai:

* **Default rawayya:** By default, Terraform chalte waqt aap se seedha **interactive prompt** (screen par sawaal pooch kar) data mangega — lekin yeh rawayya shayad hi kabhi pasand kiya jata hai.
* **Behtar tareeqa #1 (`-backend-config` file ke zariye):** Aap **`-backend-config`** flag ki madad se ek Terraform variable file (`tfvars` format jaisi) backend mein load kar sakte hain. Is flag ko file ka rasta (**`PATH`**) dena laazmi hota hai:

```bash
terraform init -backend-config=PATH
```

* **`terraform init -backend-config=PATH`:** `PATH` ki jagah aap apni backend config file ka asli naam/rasta likhte hain (jaise `terraform init -backend-config=backend.tfvars`).

**File kahan aur kis naam se banani hai (`Listing 6.10`):**

Isay apne root project folder (ya kisi alag config folder) mein maslan **`consul.tfvars`** ya **`backend.hcl`** ke naam se banayein aur **`terraform init -backend-config=consul.tfvars`** chala kar load karein. (Git mein isay commit na karein!)

**Listing 6.10 Terraform backend configuration file**

```hcl
address      = "localhost:8500" #A
path         = "path/to/save/state" #B
access_token = "01a56e2d-a96a-4ca5-9d39-d5152015f533" #C

#A Moving the address to our backend config file makes it easier to deploy in test environments.
#B Each project will end up with a different path to specify a unique state file.
#C Sensitive data in tfvars files is still dangerous, but there's an alternative in 6.4.4.
```

Is file ki har line dekhein:

* **`address = "localhost:8500"` (`#A`):** Address ko bahir config file mein shift karne se test environments mein deploy karna bohat aasan ho jata hai (code same rehta hai, sirf config file badalti hai).
* **`path = "path/to/save/state"` (`#B`):** Har project ko apna **alag `path`** milta hai taake us ki apni unique state file alag rakhi ja sake.
* **`access_token = "01a56e2d-a96a-4ca5-9d39-d5152015f533"` (`#C`):** Writer yaad dilate hain ke `tfvars` file ke andar bhi sensitive data rakhna abhi bhi **khatarnak** hai — is ka behtar mutabadil (alternative) hum agle section **`6.4.4`** mein dekhenge.
* **Annotations `#A` se `#C`:** Kitab ki wazahat.
* **Tareeqa #2 (Command-line flags ke zariye):** Parameters ko seedha terminal command mein flags laga kar pass karna bhi mumkin hai. **Magar yeh tareeqa utna mehfooz nahi hai**, kyunke aap ki chalayi gayi commands aksar aap ki **shell history** mein save ho jati hain ya **logs** mein print ho jati hain. Agar aap sirf pehchan wali maloomat (jaise path) pass kar rahe hon to itni chinta nahi, **lekin passwords aur authentication tokens ke liye yeh baat hamesha yaad rakhni chahiye**.

**Run kahan aur kaise karna hai (`Listing 6.11`):**

Yeh command seedha root project folder ke terminal mein chalayi jati hai (jahan `Listing 6.9` wala code rakha hai).

**Listing 6.11 Terraform backend command-line configuration**

```bash
terraform init \
  -backend-config="address=localhost:8500" \
  -backend-config="path=path/to/save/state" \ #A
  -backend-config="access_token=01a56e2d-a96a-4ca5-9d39-d5152015f533" #B

#A Each project needs it's own unique path.
#B Sensitive values in CLI flags can be dangerous as commands are often logged.
```

*(Ahem terminal tip: agar aap ise asli bash shell mein copy-paste karein, to `#A` aur `#B` ke comments aur `\` ke darmiyan hone ki wajah se shell line continuation toot jayegi — asli run karte waqt `#A` aur `#B` wali annotations hata dein.)*

Ab is command ki har line ko samajhte hain:

* **`terraform init \`:** Project initialize karna shuru karta hai; backslash (`\`) shell ko batata hai ke command agli line par jari hai.
* **`-backend-config="address=localhost:8500" \`:** Pehla backend setting (`address`) flag ke zariye pass karta hai.
* **`-backend-config="path=path/to/save/state" \` (`#A`):** Doosra setting (`path`). Har project ka apna alag unique `path` hona zaroori hai.
* **`-backend-config="access_token=01a56e2d-a96a-4ca5-9d39-d5152015f533"` (`#B`):** Teesra setting (`access_token`). CLI flags mein sensitive values dena khatarnak ho sakta hai kyunke commands logs aur history mein reh jati hain.
* **Annotations `#A` aur `#B`:** Kitab ki taraf se mukhtasar wazahat.

**Tarteeb-e-tarjeeh (Precedence) aur `.terraform` directory ka raaz:**

* Yeh tamam tareeqe aapas mein **interchangeable (badal kar ya mila kar istemal karne ke qabil)** hain.
* **Agar ek sath kai tareeqe use karein:** Terraform **command-line flags** ko configuration file ke upar **tarjeeh (priority)** deta hai.
* **Agar command line mein ek hi value do baar likh dein:** To Terraform command mein **sab se aakhir mein di gayi value** ko istemal karega.
* **Sab se aham aur chhupa hua fact (`.terraform` folder):** Chahe aap koi bhi tareeqa istemal karein, yeh tamam parameters aap ki hard drive par **`.terraform` directory** ke andar **save ho jate hain**.
* **Fayda #1:** Is ki wajah se `terraform plan` aur `terraform apply` chalate waqt aap ko baar-baar yeh settings dobara nahi deni partin.
* **Fayda #2:** Isi ki wajah se Terraform ko pata chal jata hai agar aap backend badal dein — aur phir woh state ko **migrate** karne mein aap ki madad kar sakta hai (jis par section **`6.4.6`** mein baat hogi).
* **Khatra (Security alert):** Is ka matlab yeh bhi hai ke agar aap ne is tareeqe se authentication data (tokens/passwords) pass kiya hai, to **aap ke credentials ab `.terraform` folder ke andar disk par save ho chuke hain!** Chapter 7 mein writer kuch tareeqe batayenge jin se isay zyada mehfooz rakha ja sakta hai.

## 6.4.4 Alternative Authentication Methods

**`local` backend ke ilawa** tamam backends kisi na kisi satah ki **authentication (shanakht aur login)** ki tawaqqa rakhte hain.

* **Asal masla:** Har backend authentication ka kaam thora alag tareeqe se karta hai, kyunke har backend alag cloud vendor ke systems aur APIs se baat karta hai. Pichle section mein hum ne dekha ke bohat se backends mein credentials ko hardcode karna mumkin to hai — magar woh **bilkul mehfooz tareeqa nahi hai**.
* **Achi khabar aur buri khabar:** Achi khabar yeh hai ke zyadatar backends ke liye authentication dene ke doosre behtar raaste maujood hain; buri khabar yeh hai ke har backend ke liye woh raasta thora mukhtalif hota hai.

Majmooi taur par aap ke paas **teen ikhtiyarat (choices)** hote hain:

1. **Authentication ko `backend` block ya config files mein hardcode karna:** Aam taur par is **pehle option se bachna chahiye**, kyunke settings ko code mein pakka likhne se aap ka code **kam portable** (doosri jagah chalane ke qabil nahi) ho jata hai aur yeh **ghair-mehfooz (insecure)** bhi ho sakta hai.
2. **Terraform se bahir control hone wali configuration file istemal karna:** Yeh tareeqa cloud providers ke sath kaam karte waqt **bohat aam** hai. **Azure, GCP, aur AWS** teeno local configuration files istemal kar sakte hain — aur agar woh files apni **default jagah (default location)** par rakhi hon, to Terraform khud-ba-khud unhein utha kar istemal kar leta hai.
3. **Environment variables istemal karna:** Yeh teesra option **CI/CD settings** mein zyada istemal hota hai (jaisa hum agle chapter mein dekhenge). Zyadatar CI/CD systems apne secrets ko environment variables ke zariye faraham karte hain, jo inhein authentication data rakhne ki ek qudrati jagah banata hai.

Kyunke har backend isay alag tareeqe se sambhalta hai, is liye apne chunay hue backend ki **documentation** zaroor check karein.

## 6.4.5 Cloud Block

Terraform ka **`cloud` block** ek **nihayat khaas qisam ke backend** ke liye istemal hota hai.

* **Doosre backends se buniyadi farq:** Doosre tamam backends is tarah design kiye gaye hain ke Terraform aam storage methods (jaise S3 ya Consul) tak rasai haasil kar sake. Is ke bar-aks **`cloud` backend ek *standard* (usool/paimana) define karta hai** jisay doosri services istemal karke apna backend khud bana sakti hain. Is ki wajah se **third parties** (alag companies) aise systems bana sakti hain jin ke sath Terraform baghair khud ko dobara program kiye (reprogram kiye) jur sakta hai.
* **`http` backend se mushabihat aur farq:**
* Is hawale se yeh **`http` backend** se bohat milta-julta hai, kyunke woh bhi developers ko REST-based backend banane deta hai.
* **Lekin `cloud` block sirf state storage se kahin aage ke pecheeda kaam karne deta hai** — maslan **CLI-driven runs** jo third-party systems (remote servers) par chalte hain!
* **Aasan lafzon mein:**
* **Aam backends** par: saara kaam (execution) **usi machine par** hota hai jis par Terraform chalaya ja raha ho.
* **`cloud` block** par: yeh na sirf state storage ka backend set karta hai, balkay **`plan` aur `apply` operations ko bhi override (tabdeel)** kar deta hai taake woh **remotely (door cloud server par)** chal sakein! *(Ghaur karein: **`import`** ya mukhtalif **`state` commands** override nahi hotin.)*




* **Yeh feature itna taqatwar kyun hai?** Yeh logon ko ijazat deta hai ke woh apne computer par locally code develop karein jabke **ek markazi (centrally managed) configuration** aapas mein share karein. Sath hi woh apne code ko **bilkul unhi systems mein test** kar sakte hain jinhein deployment ke liye istemal kiya jata hai (is par tafseeli baat agle chapter yani CI/CD wale mein hogi).

**`cloud` block configure karte waqt zaroori baatein:**

* **Cloud service (`hostname`) batana — HashiCorp Terraform aur OpenTofu ka farq:** Yeh un chand jagahon mein se ek hai jahan **HashiCorp Terraform** aur **OpenTofu** aapas mein thora mukhtalif rawayya rakhte hain:
* **HashiCorp Terraform** mein `hostname` by default **Terraform Cloud** (`app.terraform.io`) hota hai.
* **OpenTofu** mein koi khaas vendor default ke taur par set **nahi** hota (is liye wahan `hostname` khud likhna laazmi hai).


* **Workspaces chunne ke do tareeqe:** Aap ko Terraform ko batana parta hai ke woh aap ke workspaces kaise uthaye — yeh **ya to `tags` ke zariye** hota hai, **ya `name` ke zariye**.

**1. `tags` ke zariye workspace chunna:**

`tags` istemal karne se aap ke liye bohat se izafi features khul jate hain, jin ka markaz **`terraform workspace`** command hoti hai. Agar aap `tags` likhein, to aap **`terraform workspace` command se milte-julte workspaces ke darmiyan switch (tabdeel)** kar sakte hain. Yeh us waqt behad mufeed hota hai jab aap bilkul ek hi Terraform project se bohat sara infrastructure manage kar rahe hon.

> **NOTE:** Jab aap **`cloud` backend** istemal kar rahe hote hain to **`terraform workspace` command** pehle ke muqable mein **mukhtalif tareeqe se kaam karti hai**. Jab aap `cloud` block use nahi karte, to Terraform workspaces ko **ek hi code par mabni state ke alag-alag tukron** ke taur par leta hai; magar **`cloud` block** workspaces ko **HashiCorp Cloud ke andar maujood alag environments** ke sath jor deta hai. Developers ke darmiyan yeh uljhan ki ek lagatar wajah rehti hai. `cloud` backend ka istemal HashiCorp Terraform product ke sath bohat gehrai se juda hua hai.

**File kahan aur kis naam se banani hai (`Listing 6.12`):**

Isay apne root project folder mein **`backend.tf`** ya **`main.tf`** (root-level module) mein banayein. Chalane se pehle `terraform login` karke us ke baad **`terraform init`** chalana hota hai.

**Listing 6.12 Terraform cloud block with tags**

```hcl
terraform {
  cloud {
    organization = "acme-org"
    hostname     = "app.terraform.io" #A

    workspaces {
      tags = ["acme_application", "development"] #B
    }
  }
}

#A This field is required with OpenTofu but with Hashicorp Terraform it defaults to app.terraform.io.
#B When Tags are used the terraform workspace command can be used to switch between matching workspaces.
```

Ab is ki har line dekhte hain:

* **`terraform {` aur `cloud {`:** `terraform` settings block ke andar `cloud` block khulta hai (aam `backend "..."` block ki jagah).
* **`organization = "acme-org"`:** Cloud service ke andar aap ki organization ka naam jahan workspaces rakhe hain.
* **`hostname = "app.terraform.io"` (`#A`):** Kis cloud platform se jurna hai. Yeh field **OpenTofu** mein likhna laazmi (required) hai, jabke **HashiCorp Terraform** mein default `app.terraform.io` hi hota hai.
* **`workspaces {`:** Workspaces select karne ka nested block.
* **`tags = ["acme_application", "development"]` (`#B`):** Jin workspaces par yeh tags lage hon, un sab ko match karta hai; **`tags`** use karne par aap `terraform workspace` command se un matching workspaces ke darmiyan switch kar sakte hain.
* **`}` aur `}` aur `}`:** `workspaces`, `cloud`, aur `terraform` blocks band hote hain.
* **Annotations `#A` aur `#B`:** Kitab ki wazahat.

**2. `name` ke zariye ek makhsoos workspace chunna:**

Agar aap **`name`** field de kar sirf **ek khaas workspace** chunein, to **`terraform workspace` command band (disable)** ho jati hai aur aap usi **ek configure kiye gaye workspace** ke sath lock (bandh) jate hain.

**File kahan aur kis naam se banani hai (`Listing 6.13`):**

Isay bhi root project folder mein **`backend.tf`** ya **`main.tf`** mein banayein. Chalane se pehle `terraform login acme.scalr.io` aur phir **`terraform init`** chalayein.

**Listing 6.13 Terraform cloud block with named project**

```hcl
terraform {
  cloud {
    organization = "acme-org"
    hostname     = "acme.scalr.io" #A

    workspaces {
      name = "acme_development_workspace" #B
    }
  }
}

#A The Cloud block works with vendors like Scalr, not just with Hashicorp.
#B When a name is provided then only that workspace can be managed and the terraform workspace command will not function.
```

Is ki har line ko samajhte hain:

* **`terraform {` aur `cloud {`:** Root settings aur `cloud` block.
* **`organization = "acme-org"`:** Vendor platform par aap ki organization ka naam.
* **`hostname = "acme.scalr.io"` (`#A`):** Yahan **`acme.scalr.io`** dikhata hai ke **`cloud` block sirf HashiCorp ke sath nahi, balkay Scalr jaise doosre vendors ke sath bhi kaam karta hai**.
* **`workspaces {` aur `name = "acme_development_workspace"` (`#B`):** Jab seedha ek `name` de diya jaye, to sirf **wahi ek workspace** manage ho sakta hai aur **`terraform workspace` command kaam nahi karegi**.
* **`}` aur `}` aur `}`:** Teeno blocks band hote hain.
* **Annotations `#A` aur `#B`:** Kitab ki wazahat.

**Login kaise karna hai? (Credentials ke baghair authentication):**

Aap ne ghaur kiya hoga ke in dono `cloud` blocks ke andar **kahin bhi koi passwords ya credentials nahi likhe hue**. Is block ko configure karne ke baad aap ko **`terraform login`** command chalani hoti hai, aur bilkul `cloud` block ki tarah **usi `hostname`** ko specify karna hota hai jis par aap login karna chahte hain:

```bash
terraform login acme.scalr.io
```

* **Yeh command kya karti hai?** Chalane par yeh aap ko us cloud service ke zariye login karne par majboor karegi (browser khul jata hai). Login hone ke baad yeh aap ki **disk par ek authentication token save** kar deti hai. Jab bhi Terraform chalta hai, woh khud-ba-khud us token ko parh leta hai — aur yun aap **bina kisi credential ko hardcode kiye** locally rehte hue apne cloud service ke khilaf commands chala sakte hain.

**Kaun se vendors `cloud` block support karte hain?**

`cloud` block ko support karne wala sab se pehla vendor **HashiCorp** tha (apni **Terraform Cloud** product ke zariye). Us ke baad se doosri companies/groups, maslan **Scalr** aur **Env0**, ne bhi apni services ke liye isay apna liya hai. Agle chapter mein in mukhtalif systems aur deegar khaas Terraform tools par tafseel se baat hogi.

## 6.4.6 Migrating Backends

Ek sawal aap ke zehan mein aa sakta hai: **agar hum apna backend badalna chahein to kya hoga?** Misal ke taur par ho sakta hai aap ek project **S3** se shuru karein aur baad mein faisla karein ke kisi zyada Terraform-specific environment par shift hona hai — ya shayad ek S3 bucket se doosri S3 bucket par state le jani ho. Backend badalne ki bohat si wajuhaat ho sakti hain, aur in mein se zyadatar **takneeki (technical) se zyada team aur company (organization) ke maslon** se juri hoti hain.

**Migration kaise hoti hai?**

Achi khabar yeh hai ke Terraform ek backend se doosre backend mein state shift karna **nihayat aasan** bana deta hai:

1. Jab aap **`terraform init`** chalate hain (chahe backend config file ke sath ya baghair), Terraform aap ke backend ki maloomat **`.terraform` directory** mein save kar deta hai.
2. Jab bhi aap apni backend configuration mein koi tabdeeli karte hain — chahe choti si setting badlein ya poora backend hi tabdeel kar dein — agli baar **`terraform init`** chalane par Terraform **foran isay pehchan leta hai**.
3. Terraform **ek error ke sath ruk (fail ho) jata hai** aur ek madadgar paigham (message) dikhata hai jis mein aap ko **do options (flags)** bataye jate hain:
* **`-migrate-state` flag:** Agar aap apni maujooda state ko naye backend par **shift (migrate)** karna chahte hain.
* **`-reconfigure` flag:** Agar aap purani state ko **chhor (discard)** kar naye backend par bilkul **naye sire se (fresh)** shuru karna chahte hain.



**Ek bohat zaroori had (Limitation) yaad rakhein:**

Terraform **sirf aur sirf state ke *maujooda (current)* version** ko migrate karta hai.

* Agar aap koi aisa system istemal kar rahe hain jo state ke **kai purane versions** save karke rakhta ho, to woh purane versions aap ko **khud migrate** karne parenge — aur is ka tareeqa aap ke backend systems par munhasir hoga.
* Kyunke zyadatar cases mein yeh purane versions sirf corruption se bachao ke **backup** ke taur par maujood hote hain, is liye shayad aap ko inhein migrate karne ki bilkul zaroorat hi na paray. **Albatta writer mashwara dete hain ke kam az kam un ka alag backup zaroor rakh lein**, kya pata baad mein kabhi zaroorat par jaye.

## 6.4.7 Workspaces

**Workspaces** asal mein aap ki configuration ki aisi alag-alag **instances (copies)** hoti hain jo **bilkul wahi code, wahi plugins, aur wahi modules** istemal karti hain — **magar un sab ka *state* ek doosre se alag (different) hota hai**.

* **Aasan misal:** Ek hi ghar ka naqsha (code) le kar usi se teen alag zameenon par ghar banana — `dev` ka register alag, `staging` ka alag, aur `prod` ka alag!

Workspaces ko **`terraform workspace`** subcommand se manage kiya jata hai, jis ke andar **char apni commands** hoti hain:

* **`terraform workspace list`:** Maujooda dastiyab workspaces ki list screen par dikhata hai.
* **`terraform workspace new`:** Ek naya workspace banane ki sahulat deta hai.
* **`terraform workspace delete`:** Kisi pehle se maujood workspace ko khatam (delete) kar deta hai.
* **`terraform workspace select`:** Kisi khaas bataye gaye workspace par switch (tabdeel) kar deta hai.

**Code ke andar khaas variable — `terraform.workspace`:**

Workspaces istemal karte waqt Terraform ek khaas global variable khud bana kar deta hai jisay aap apne code mein istemal kar sakte hain: **`terraform.workspace`**.

* **Kahan kaam karta hai?** Yeh variable **`plan` ke waqt** dastiyab hota hai — is ka seedha matlab yeh hai ke aap isay **`count`** aur **`for_each`** parameters ke sath bhi istemal kar sakte hain!
* **Real-world misal:** Aap workspace ke naam ki buniyad par code mein faislay kar sakte hain — jaise agar aap ka workspace **`dev-`** se shuru ho raha ho to resources ki tadaad kam kar dena (taake kharcha bache).

**File kahan aur kis naam se banani hai (`Listing 6.14`):**

Is code ko apne root project folder mein **`locals.tf`** ya **`main.tf`** mein banaya jata hai. Mukhtalif workspaces par farq dekhne ke liye aap terminal mein `terraform workspace new staging` ya `terraform workspace select staging` karke `terraform plan` chala sakte hain.

**Listing 6.14 Terraform workspace interpolation**

```hcl
locals {
  networks = { #A
    "production" : { #B
      "vpc" : "vpc-e32ffed2c1e50a63", #C
      "subnets" : [
        "subnet-567da47a5d96d615",
        "subnet-cdb086048b5390d3",
        "subnet-2929ff68ae6bd378",
        "subnet-b16fa52dc74c5f01"
      ]
    },
    "staging" : {
      "vpc" : "vpc-82504ae9e1ecc804",
      "subnets" : [
        "subnet-ebefe1990b376f42",
        "subnet-02634d1bfd9aa148"
      ]
    },
    "default" : { #D
      "vpc" : "vpc-a19de3767f7478f4",
      "subnets" : [
        "subnet-7d68bda996b35683",
        "subnet-fd9e97e6e0bbe4ff"
      ]
    }
  }

  current_network = local.networks[terraform.workspace] #E
}

#A Sometimes people put settings directly in code instead of using variables.
#B Each key should correspond to a workspace.
#C Different environments tend to use different networks.
#D It's a good idea to set a default, since this is what local development will use.
#E We populate our current settings from our big list using the Workspace variable.Markdown Cumulative Stepper
```

*(Choti si syntax tip: yahan map ke andar writer ne `=` ki bajaye `:` istemal kiya hai; HCL dono accept karta hai, halaanke aam taur par `=` likha jata hai.)*

Ab is code ki har line ko aasan lafzon mein samajhte hain:

* **`locals {`:** Local values define karne ka block shuru hota hai.
* **`networks = {` (`#A`):** `networks` naam ka ek bada map (dictionary). Kabhi kabhi log variables use karne ki bajaye aisi settings seedha code mein rakh lete hain.
* **`"production" : {` (`#B`):** Pehli key `"production"` hai — har key ka naam kisi ek **workspace ke naam** se bilkul milna chahiye.
* **`"vpc" : "vpc-e32ffed2c1e50a63",` (`#C`):** Production environment ka apna VPC ID (mukhtalif environments aksar alag networks istemal karte hain).
* **`"subnets" : [ ... ]`:** Production ke **4 subnet IDs** ki list (`subnet-567da47a5d96d615`, `subnet-cdb086048b5390d3`, `subnet-2929ff68ae6bd378`, `subnet-b16fa52dc74c5f01`).


* **`"staging" : {`:** Doosra workspace (`staging`).
* **`"vpc" : "vpc-82504ae9e1ecc804",`:** Staging ka alag VPC ID.
* **`"subnets" : [ ... ]`:** Staging ke **2 subnet IDs** (`subnet-ebefe1990b376f42`, `subnet-02634d1bfd9aa148`).


* **`"default" : {` (`#D`):** Teesra workspace **`default`**. Yeh set karna acha khayal hai, kyunke jab aap koi naya workspace select nahi karte to **local development hamesha `default` workspace** hi istemal karti hai.
* **`"vpc" : "vpc-a19de3767f7478f4",`:** Default (local dev) ka VPC ID.
* **`"subnets" : [ ... ]`:** Default ke **2 subnet IDs** (`subnet-7d68bda996b35683`, `subnet-fd9e97e6e0bbe4ff`).


* **`current_network = local.networks[terraform.workspace]` (`#E`):** Sab se aham line! Yeh **`terraform.workspace`** variable ko key ke taur par istemal karke upar wale bare map mein se **sirf maujooda workspace** ki VPC aur subnets wali settings utha kar **`current_network`** mein daal deti hai.
* Maslan agar aap `staging` workspace mein hon, to `local.current_network` mein khud-ba-khud `staging` ka VPC aur 2 subnets aa jayenge!


* **`}`:** `locals` block band hota hai.
* **Annotations `#A` se `#E`:** Kitab ki taraf se upar wali lines ki wazahat.

> **NOTE:** Terraform aur Terraform Cloud banate waqt HashiCorp ke sab se zyada **uljhan paida karne wale faislon (confusing decisions)** mein se ek yeh tha ke unhon ne dar-asal **do bilkul mukhtalif systems** ke liye ek hi lafz **"workspaces"** istemal kar liya. Ab tak hum jin asal workspaces ki baat kar rahe thay woh bohat se resources **apas mein share** karte hain, jin mein asal chalne wala code bhi shamil hota hai. **Terraform Cloud** mein, workspaces ek doosre se **mukammal taur par azaad (completely independent)** hote hain.

* **Cloud block ke sath kya badalta hai?** Jab aap kisi `cloud`-block wale backend par workspace switch karte hain, to aap shayad tawaqqa ke mutabiq wahi code ya modules sath **nahi** rakh rahe hote. Jab aap `cloud` block istemal karte hain, to **`terraform workspace` command ka matlab hi badal jata hai** — standard workspace feature ki bajaye woh **cloud wale workspaces** ke sath kaam karne lagti hai.
* **Practical mashwara:** Agar aap local development ke liye standard workspaces istemal karna chahte hain **aur sath hi** Terraform Cloud bhi use kar rahe hain, to behtar yeh hoga ke aap **local development `local` backend ke sath** karein.

## 6.4.8 Upgrading Backends

Terraform backends ke mukhtalif versions ke darmiyan **farq (differences)** aate rehte hain, aur yeh un ilaqon mein se ek hai jahan **backward compatibility ki guarantee nahi di jati**.

* **Real-world misal:** **Terraform v1.3** ne kai **purane (legacy) backends ko khatam (remove)** kar diya tha jo **state locking** ko support nahi karte thay.

**Upgrade ke dauran kya hota hai?**

Kyunke Terraform backends seedha khud Terraform ke andar hi bane hote hain, is liye **jab bhi aap Terraform upgrade karte hain, aap hamesha backends ko bhi upgrade kar rahe hote hain**.

* **Zyadatar waqt (Vast majority of the time):** Aap ko kuch bhi tabdeel karne ki zaroorat nahi parti.
* **Kabhi kabhi:** Parameters **badal jate hain** ya naye parameters **shamil** ho jate hain. Jab aisa ho, to aap ko apni backend settings mein kuch tabdeeliyan karni par sakti hain.

**Sunehri aadat:** Isi liye jab bhi aap Terraform ke ek version se doosre version par ja rahe hon, to **upgrade notes** ko parhna hamesha behad zaroori hota hai — taake agar backend mein koi aisi tabdeeli aayi ho jis ki wajah se aap ko apni taraf se kuch badalna paray, to woh aap se chhoot na jaye.

---

# 6.5 Manipulating State

Aap ki zindagi mein aisi bohat si wajuhaat aa sakti hain jin ki wajah se aap apni **state** ko tabdeel (manipulate) karna chahein. Writer ne is ki **teen bari misalein** di hain:

* **Naam badalna (baghair resource mitaye):** Aap ko shayad mehsoos ho ke aap ke kisi resource ka naam agar kuch aur hota to behtar lagta — lekin aap bilkul nahi chahte ke Terraform purane resource ko **tabah (destroy)** karke naye naam ke sath **dobara (re-create)** banaye.
* **Control se hatana (baghair mitaye):** Aap shayad kisi resource ko Terraform ke control se bahir nikalna chahein, **lekin usay asli cloud mein tabah na karna chahein**.
* **Naya maujooda resource shamil karna:** Aap shayad kisi aise resource ko state ke andar daalna chahein jo asli cloud mein pehle se bana hua hai, magar Terraform pehle usay control nahi kar raha tha.
* **Asal aur aham pehchan wali baat:** In tamam kaamon mein jo cheez sab se zyada aham aur inhein alag banati hai woh yeh maqsad hai ke **asli infrastructure ko chheray ya badlay baghair sirf state ko tabdeel kiya jaye**.
* **Aasan misal:** Jaise kisi school ke register mein kisi bachay ka naam badal dena ya us ka naam register se kaat kar doosre section ke register mein likh dena — bacha wahi ka wahi apni jagah maujood rehta hai, sirf register ka record badalta hai!



**State ko badalne ke teen raaste (Behtareen se aakhri majboori tak):**

Terraform asli infrastructure ko badlay baghair state tabdeel karne ke **kai tareeqe** deta hai:

1. **Seedha Terraform code ke zariye** (yeh sab se behtareen tareeqa hai).
2. **CLI (command-line interface) commands ke zariye** (yeh doosray number ka tareeqa hai).
3. **Seedha state file ko haath se edit karke** — agar aap bohat zyada **bahadur (aur majboor)** hon to yeh bhi kar sakte hain, magar **yeh waqai sirf aakhri majboori (last resort)** ka tareeqa hai.

## 6.5.1 Backup And Restore

Is se pehle ke aap apni state mein koi tabdeeli karne ka **sochein bhi**, aap ko pehle apni maujooda state ka **backup** bana lena chahiye. Yeh intehai laazmi (**absolutely critical**) hai, kyunke state ko chherna ek mumkina taur par **tabah-kun (destructive)** amal ho sakta hai — aur aap ko apne neeche hifazati jaal (**safety net**) ke taur par backup zaroor chahiye hota hai.

**Backup lena (`terraform state pull`):**

Achi khabar yeh hai ke Terraform **`terraform state pull`** command ke zariye yeh kaam behad aasan bana deta hai. Yeh command aap ke backend se state ka **sab se naya (latest) version** utha kar seedha **`stdout`** (yani terminal screen) par nikaal kar rakh deti hai.

* **Fayda:** Is ki madad se aap ya to khud terminal mein apni state ko parh sakte hain, ya — jo zyada aam istemal hai — aap us state ko seedha apni ek file mein save kar sakte hain.

**Kahan aur kaise run karna hai:**

Apne Terraform project ke **root folder** (jahan backend configure hai) ke terminal mein yeh command chalayein taake backend se state uth kar **`my_backup.tfstate`** file mein save ho jaye:

```bash
terraform state pull > my_backup.tfstate
```

Ab is command ke har hissay ko dekhte hain:

* **`terraform state pull`:** Backend (maslan S3, Consul, waghera) se state ka taza-tareen version kheench (download) kar stdout par bhejta hai.
* **`>`:** Yeh shell ka redirection operator hai jo screen par print hone ke bajaye us pooray JSON output ko daayein taraf di gayi file mein likh deta hai.
* **`my_backup.tfstate`:** Us local backup file ka naam jo aap ke maujooda folder mein ban kar save ho jayegi.

**Backup ko wapas lagana / restore karna (`terraform state push`):**

Is file ke sath, aap apni state mein ki gayi kisi bhi tabdeeli ko **`terraform state push`** command se wapas palat (**revert**) sakte hain. Jaisa naam se zahir hai, yeh command aap ko ek local state file utha kar wapas **backend ke upar upload (push)** karne ki sahulat deti hai.

Yeh command **do tareeqon** se kaam kar sakti hai:

1. File ko seedha argument ke taur par command mein likh kar.
2. Pipe (`|`) ke zariye **`stdin`** se data command ke andar bhej kar.

Pehle save kiye gaye backup ko restore karne ke liye aap neeche di gayi **dono mein se koi bhi command** chala sakte hain — **dono bilkul ek hi kaam karti hain** (project ke root folder ke terminal mein chalayein):

```bash
cat my_backup.tfstate | terraform state push -
terraform state push my_backup.tfstate
```

Ab in dono commands ki har tafseel samajhte hain:

* **Pehli command — `cat my_backup.tfstate | terraform state push -`:**
* **`cat my_backup.tfstate`:** `my_backup.tfstate` file ka saara data parh kar bahir nikaalta hai.
* **`|` (pipe):** Us data ko agli command ke input (`stdin`) mein bhej deta hai.
* **`terraform state push -`:** Aakhir mein laga dash (**`-`**) Terraform ko batata hai ke file disk se mat dhoondo, balkay seedha pipe (`stdin`) se aane wali state ko backend par push kar do.


* **Doosri command — `terraform state push my_backup.tfstate`:**
* **`terraform state push`:** Local state ko backend par bhejne wali command.
* **`my_backup.tfstate`:** Seedha us file ka naam jisay upload karna hai (yeh tareeqa zyada seedha aur parhne mein aasan hai).



**`terraform state push` ki hifazati deewarein aur `-force` flag:**

Ek bohat aham baat zehen mein rakhein ke **`terraform state push`** ke andar **kuch hifazati checks (protections)** pehle se lage hote hain. Yeh command **fail (nakaam)** ho jayegi agar aap koi aisi state push karne ki koshish karein jis ka:

* **`lineage` mukhtalif ho** (yani kisi aur project ki state file lag rahi ho), ya
* **`serial` number chhota (lower) ho** us state ke muqable mein jo is waqt backend mein rakhi hai.
* **Backup restore karte waqt masla kyun aata hai?** Farz karein aap ne backup liya tha jab `serial` `6` tha; phir aap ne koi ghalat tabdeeli kar di jis se backend mein `serial` `7` ho gaya. Ab jab aap `serial` `6` wala backup wapas push karenge, to Terraform sochega "arey yeh to purani file hai!" aur error de dega.
* **Hal (`-force` flag):** Agar aap apni ki gayi tabdeeliyon ke baad backup wapas laa kar state ko pehle jaisa karna chahte hain, to aap ko in hifazati checks`those protections` hai ko nazar-andaz (bypass) karne ke liye **`-force`** flag lagana parega:

```bash
terraform state push -force my_backup.tfstate
```

Is command ki har cheez ko dekhte hain:

* **`terraform state push`:** Local state ko backend par upload karne ki command.
* **`-force`:** Terraform ko majboor karta hai ke `lineage` aur `serial` ke hifazati checks ko ignore karke file zabardasti push kar de (is liye isay hamesha bohat soch samajh kar chalana chahiye).
* **`my_backup.tfstate`:** Woh backup file jisay aap backend par wapas bithana chahte hain.

## 6.5.2 Code-Driven Changes

State mein tabdeeliyan karne ka **sab se behtareen tareeqa** yeh hai ke aap unhein **seedha apne code ke andar** hi karein.

**Code mein state badalne ki do sab se aam wajuhaat:**

1. **Module refactor karna aur resources ki jagah badalna:** Aap kisi resource ka **naam badalna** chahte hon, ya kisi resource ko root-level module se utha kar **ek naye child module ke andar** rakhna chahte hon. Jab aisa ho, to aap ko pehle se maujood resources ko nayi jagah par migrate karna parta hai — **warna Terraform unhein tabah (destroy) karke dobara (re-create) bana dega**.
2. **Baghair tabah kiye state se hatana:** Agar aap kisi resource ko sirf apne code se delete kar dein, to Terraform usay asli cloud se bhi **destroy** kar dega. Lekin agar aap usay tabah kiye baghair sirf state se nikalna chahte hon, to us ka bhi code mein hal maujood hai.

In dono maslon ko hal karne ke liye Terraform ne pehle **`moved` block** aur phir baad mein **`removed` block** mutaarif karwaya.

* **`moved` block kaise kaam karta hai?** Yeh ek khaas block hai jo Terraform ko batata hai ke ek resource apni ek jagah se badal kar doosri jagah chala gaya hai.
  * Is ke **do parameters** hote hain: **`from`** (purana address) aur **`to`** (naya address).
  * Yeh block **sirf usi waqt process** hota hai jab **`from` wala resource state ke andar maujood ho** — is liye pehli migration mukammal ho jane ke baad yeh block **kuch bhi karna band kar deta hai** (yani baar-baar nuksan nahi pohnchata).


* **`removed` block kaise kaam karta hai?** Yeh bhi **`from`** parameter leta hai — farq sirf yeh hai ke is baar yeh resource ko kisi nayi jagah le jane ki bajaye **sirf state se hata (remove kar)** deta hai.
  * Is ke sath aap ko **laazmi taur par ek `lifecycle` block** bhi likhna parta hai, jo Terraform ko yeh batata hai ke resource ko **asli cloud mein destroy karna hai ya nahi** (`destroy = false` ya `true`).



**File kahan aur kis naam se banani hai (`Listing 6.15`):**

Is code ko aap apne root project folder mein **`main.tf`** (ya alag **`moved.tf`** / **`refactoring.tf`**) file mein bana sakte hain. Chalane ke liye usi root folder ke terminal mein pehle `terraform init` (agar naya folder ho), phir `terraform plan` aur aakhir mein **`terraform apply`** chalaya jata hai.

**Example**
```text	
project-root/
├── main.tf          <-- Root module resources / module calls
├── moved.tf         <-- Listing 6.15 ke moved blocks (refactoring ke waqt)
├── variables.tf     <-- Optional: input variables
├── outputs.tf       <-- Optional: root outputs
└── modules/
    └── ...          <-- Child modules (agar use ho rahe hon)
```

**Listing 6.15 moved and removed blocks and resources**

```hcl
terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

resource "random_password" "main" { #A
  length = 12
}

moved { #B
  from = random_password.my_password #C
  to   = random_password.main #D
}

removed {
  from = aws_s3_bucket.bucket #E

  lifecycle { #F
    destroy = false #G
  }
}

#A The Random Provider is used to generate random data such as passwords.
#B This block will only do something if the from resource is in state.
#C This is the old name of the resource.
#D This is the new name of the resource, as seen above.
#E This resource is no longer in the configuration, but we don't want to destroy it.
#F We always have to specify a lifecycle with the removed block.
#G This will prevent Terraform from destroying the resource.
```

Ab is poori listing ki har line ko tafseel se samajhte hain:

* **`resource "random_password" "main" {` (`#A`):** **`random` provider** ka istemal karke random data (jaise passwords) paida karne wala resource, jis ka ab **naya naam `main`** rakha gaya hai (pehle is ka naam `my_password` tha).
* **`length = 12`:** Password ki lambai 12 huroof tay ki gayi hai.
* **`}`:** Resource block band hota hai.
* **`moved {` (`#B`):** State migration block shuru hota hai. Yeh block **sirf tabhi** kaam karega jab `from` wala resource state ke andar waqai maujood hoga.
* **`from = random_password.my_password` (`#C`):** Resource ka **purana address/naam** jo is waqt state file mein darj hai.
* **`to = random_password.main` (`#D`):** Resource ka **naya address/naam**, jaisa upar resource block mein define kiya gaya hai.
* **`}`:** `moved` block band hota hai.
* **`removed {`:** State se resource hatane wala block shuru hota hai.
* **`from = aws_s3_bucket.bucket` (`#E`):** Woh resource jo ab aap ke code (configuration) mein nahi hai, magar aap isay cloud se **tabah nahi** karna chahte.
* **`lifecycle {` (`#F`):** `removed` block ke sath hamesha **`lifecycle` block dena laazmi** hai (warna Terraform error dega).
* **`destroy = false` (`#G`):** **`false`** likhne se Terraform asli cloud mein maujood S3 bucket ko **destroy karne se ruk** jayega aur usay sirf apni state file se nikal dega.
* **`}` aur `}`:** Pehle `lifecycle` aur phir `removed` block band hota hai.
* **Annotations `#A` se `#G`:** Kitab ki taraf se lines ki mukhtasar wazahat hain.

**Modules ke sath `moved` block:**

`moved` block **modules ke liye bhi bilkul waisa hi kaam karta hai jaisa resources ke liye**. Is ki wajah se yeh mumkin ho jata hai ke aap resources ko apne root (`main`) module se nikal kar **child modules ke andar** shift kar sakein — jo us waqt behad mufeed hota hai jab waqt ke sath aap ke projects baray aur gehre hote jate hain.

**File kahan aur kis naam se banani hai (`Listing 6.16`):**

Is code ko aap apne **root project folder** mein **`main.tf`** (ya `moved.tf`) mein rakhein, jabke `./modules/password` folder ke andar us child module ki `.tf` file maujood ho jis mein `resource "random_password" "main"` likha hai. Isay root folder mein **`terraform plan`** aur **`terraform apply`** chala kar apply kiya jata hai.

**Example**
```text	
project-root/
├── main.tf          <-- Root module (aur chahein to yahan bhi moved/removed blocks)
├── moved.tf         <-- Listing 6.16 ke refactoring blocks (recommended)
└── modules/
    └── password/
        └── main.tf    <-- Child module jis mein resource "random_password" "main" hai
```

**Listing 6.16 moved block and modules**

```hcl
module "password" { #A
  source = "./modules/password"
}

moved { #B
  from = random_password.my_password #C
  to   = module.password.random_password.main #D
}

#A Our resource now lives inside of the module.
#B This block will only do something if the from resource is in state.
#C This is the old name of the resource.
#D This is where the resource now lives.
```

Ab is code ki har line ko aasan lafzon mein samajhte hain:

* **`module "password" {` (`#A`):** Ab hamara `random_password` resource root module ki bajaye is **`password` child module** ke andar rehta hai.
* **`source = "./modules/password"`:** Child module ka local folder path.
* **`}`:** `module` block band hota hai.
* **`moved {` (`#B`):** Yeh block sirf usi waqt kaam karega jab `from` wala purana resource state mein maujood ho.
* **`from = random_password.my_password` (`#C`):** Resource ka purana root-level address.
* **`to = module.password.random_password.main` (`#D`):** Resource ka naya mukammal address — jo batata hai ke ab yeh `module.password` ke andar `random_password.main` ke taur par rehta hai.
* **`}`:** `moved` block band hota hai.
* **Annotations `#A` se `#D`:** Kitab ki taraf se mukhtasar wazahat hain.

**Shared modules mein `moved` block ki taqat:**

`moved` block is liye bhi nihayat mufeed hai kyunke yeh **aap ke modules ko istemal karne wale har ek environment ke liye khud-ba-khud kaam karta hai**. Jab aap **shared modules** (jo mukhtalif teams ya projects istemal kar rahe hon) bana rahe hon, to `moved` block **intehai aham (critical)** ban jata hai — kyunke is ki madad se aap apne module ke andarooni structure ko aazadi se badal sakte hain aur aap ke module ke users ko kisi **takleef-deh upgrade situation** (jaise resources urh jana ya CLI commands chalane ki majboori) mein nahi phansna parta.

## 6.5.3 CLI-Driven Changes

Terraform ke paas bohat si CLI commands maujood hain jinhein aap state ko tabdeel karne ke liye istemal kar sakte hain. Yeh state tabdeel karne ka **doosre number ka behtareen (second-best) tareeqa** hai — agar mumkin ho to hamesha **CLI ki bajaye code** ko tarjeeh dein. Is ke bawajood, kuch aise kaam hote hain jo code mein aasani se nahi ho sakte, aur un ke liye CLI istemal karna **state ko haath se edit karne se kahin zyada behtar** hai.

**`terraform state rm` (State se hatana, infra bachana):**

Is se pehle ke Terraform ne **`removed` block** mutaarif karwaya, humein cheezon ko tabah kiye baghair state se nikalne ke liye ek khaas CLI command chalani parti thi. (Yaad rakhein: agar aap koi resource seedha code se mita dein, to Terraform usay dekh kar **asli infrastructure ko hi khatam** karne ki koshish karega — aur halaanke is se woh state se to nikal jayega, magar aap shayad asli infrastructure ko waqai mitana nahi chahte hon.)

* **Real-world misal (Baray project ko tukron mein baatna):** Isi chapter mein aage chal kar hum seekhenge ke **doosre projects ki state** se resources kaise parhe jate hain, taake aap apne infrastructure ko **ek bohat baray project ki bajaye kai chotay aur mil kar kaam karne wale projects** mein taqseem kar sakein. Agar aap ek akaylay project se kai projects par shift (migrate) ho rahe hon, to aap ke paas **databases** jaise aham resources ho sakte hain jinhein aap **bilkul tabah nahi** karna chahte.

**`terraform state rm`** command aap ko asli duniya ke infrastructure mein koi tabdeeli kiye baghair resources ko **sirf Terraform state se hatane** ki ijazat deti hai. Isay chalane se asli server/database bilkul salamat rehta hai aur sirf state file se us ka record nikal jata hai.

* **Zaroori ehtiyat (Khatra!):** Yeh baat yaad rakhna bohat zaroori hai ke agar aap ne sirf `terraform state rm` chala diya aur **sath hi apne code mein tabdeeli na ki** (yani woh resource block code se na hataya), to **agle run par Terraform yeh samjhega ke yeh resource bana hi nahi hai aur usay dobara naya banane ki koshish karega!**

**Kahan aur kaise run karna hai (`Listing 6.17`):**

Yeh commands apne Terraform project ke **root folder** ke terminal mein chalani hoti hain.

**Listing 6.17 Removing resource from state**

```bash
$ terraform state list #A
module.my_password.data.null_data_source.values
module.my_password.random_password.main

$ terraform state rm module.my_password.random_password.new_password #B
Removed module.my_password.random_password.new_password
Successfully removed 1 resource instance(s).

#A The terraform state list command is useful for finding the addresses of resources.
#B Using the address above we remove this resource from our state file.
```

Ab is poore terminal output aur commands ki har line ko ghaur se samajhte hain:

* **`$ terraform state list` (`#A`):** State ke andar maujood tamam resources aur data sources ke **mukammal addresses** dhoondne ke liye yeh command nihayat mufeed hai. (`$` terminal prompt ki alamat hai; isay type nahi karte.)
* **`module.my_password.data.null_data_source.values`:** Pehli line ka output — batata hai ke state mein `my_password` module ke andar `null_data_source` naam ka data source `values` maujood hai.
* **`module.my_password.random_password.main`:** Doosri line ka output — batata hai ke `my_password` module ke andar `random_password.main` maujood hai.
* **`$ terraform state rm module.my_password.random_password.new_password` (`#B`):** Upar se mila hua address de kar us resource ko state file se hatane ki command. *(Ahem bareek nukta note karein: kitab ki is listing mein ek choti si mismatch reh gayi hai — upar `terraform state list` ke output mein naam `random_password.main` likha tha, jabke neeche `rm` command mein `random_password.new_password` likh diya gaya hai! Asli zindagi mein aap ko `terraform state list` mein se bilkul **exact wahi address** copy karke `rm` ko dena hoga jo wahan print hua ho, warna removal fail ho jayegi ya match nahi karegi.)*
* **`Removed module.my_password.random_password.new_password`:** Terraform ki tasdeeqi line jo batati hai ke kaun sa resource state se nikal diya gaya hai.
* **`Successfully removed 1 resource instance(s).`:** Aakhri tasdeeqi message ke **kul 1 resource instance** kaamyabi se state se hata diya gaya hai.
* **Annotations `#A` aur `#B`:** Kitab ki taraf se upar di gayi dono commands ki mukhtasar wazahat hain.

**`terraform state replace-provider` (Provider badalna):**

CLI istemal karne ka ek aur mauqa us waqt aata hai jab aap ko unhi maujooda resources ko control karne ke liye **ek provider se doosre provider par migrate** hona paray. Jaisa hum ne is chapter mein pehle (`6.3.4`) dekha tha, Terraform har resource ko banate waqt us ke sath us ke **provider ka naam bhi state mein record** kar leta hai. Agar aap code mein provider badal dein, to Terraform error phenk sakta hai.

* **Ek bada sawal: Aakhir main kabhi provider badlunga hi kyun?** Sach yeh hai ke yeh kaam **intehai shaz-o-nadir (extremely rare)** hota hai.
* **Sab se aam real-world misal:** Agar aap kisi provider ke **development versions** ko test kar rahe hon — yeh koi aisa provider ho sakta hai jo aap ki apni team bana rahi ho, ya kisi third-party provider ka koi naya development version ho. Dono suraton mein aap testing ke dauran us doosre provider par switch karna aur test khatam hone ke baad wapas purane provider par aana chahenge — magar aisa karne ke liye aap ko state ke andar maujood apne resources ke provider record ko update karna parta hai.



**`terraform state replace-provider`** command is kaam ko behad aasan bana deti hai:

* Yeh **do arguments** leti hai:
1. Woh provider jo aap **is waqt** istemal kar rahe hain.
2. Woh provider jis se aap isay **tabdeel (replace)** karna chahte hain.


* Us ke baad Terraform khud aap ki state ko update kar dega — aur tabdeeli lagu (apply) karne se pehle aap se **manzoori (approve)** bhi mangega.

**Kahan aur kaise run karna hai:**

Apne Terraform project ke **root folder** ke terminal mein yeh command chalayein *(kitab ke PDF page mein `registry.custom_registry.io/hashicorp/random` do linon mein toot kar likha hua tha, asli terminal mein isay ek hi lagatar line mein chalana hota hai)*:

```bash
terraform state replace-provider hashicorp/random registry.custom_registry.io/hashicorp/random
```

Ab is command ke har tukre ko dekhte hain:

* **`terraform state replace-provider`:** State mein darj provider address badalne ki command.
* **`hashicorp/random`:** Pehla argument — woh purana/maujooda provider jo abhi state mein likha hua hai.
* **`registry.custom_registry.io/hashicorp/random`:** Doosra argument — woh naya provider (yahan ek custom registry address) jo aap purane ki jagah state mein likhwana chahte hain.

**`terraform import` aur `terraform state mv` ka mustaqbil:**

Terraform mein ek item ko state mein shift karne ki command (**`terraform state mv`**) aur items ko import karne ki command (**`terraform import`**) bhi maujood hain.

* **Inhein ab kyun nahi use karna chahiye?** Ab jab ke **`moved` block** aur **`import` block** maujood hain, to in dono purani CLI commands ko istemal karne ki koi khaas achi wajah nahi bachi.
* **Kya yeh khatam hone wali hain?** Yeh commands taqreeban tab se maujood hain jab se Terraform bana hai, is liye in ke jald khatam (remove) hone ka koi imkaan nahi hai.
* **Pakka usool:** Agar aap khud ko in dono mein se koi command chalane wala payein, to aap ko sanjeedgi se sochna chahiye ke ya to **ek section peeche ja kar `moved` block** dekh lein, ya aage **Chapter 8** par ja kar **`import` block** istemal karein.

## 6.5.4 Manually Editing

State ko tabdeel karne ka aakhri tareeqa **state file ko haath se (manually) edit karna** hai.

* **Kab istemal karein?** Isay bilkul **aakhri majboori (last resort)** ka tareeqa samajhna chahiye, aur sirf tabhi aazmana chahiye jab doosre tamam tools se aap ka maqsad poora na ho sake.
* **Misal:** Agar aap ki state kisi wajah se **corrupt (kharab)** ho jaye, to usay theek (recover) karne ki koshish mein shayad aap ko usay haath se edit karna paray.
* **Tareeqa-e-kaar (3 qadam):**
1. **`terraform state pull`** command chala kar state ko apne local computer par utarein.
2. File ko haath se modify (tabdeel) karein.
3. **`terraform state push`** command se usay wapas backend mein save kar dein.



**Apni state ko haath se edit karna bohat *BURA* khayal kyun hai?**

* **Terraform CLI aur code-driven tareeqon ke fayde:** In tareeqon mein zyadatar kaam **khud Terraform karta hai**:
* Yeh yaqeeni banata hai ke aap ki state sahi **data structure aur formatting** ke mutabiq ho.
* Is ke sath-sath yeh kaam **aasani se dobara dohrane ke qabil (repeatable)** hota hai — agar aap CLI use kar rahe hon to aap commands team se share kar sakte hain, aur agar `moved` block use kar rahe hon to tabdeeliyan seedha aap ke code ke andar mehfooz rehti hain.


* **Manual editing ke khatray:** Jab aap haath se state edit karte hain, to aap bohat zyada **ghair-yaqeeni (uncertainty)** aur **mumkina ghaltiyan** system mein daal dete hain aur dohrane ki sahulat (**repeatability**) bhi kho dete hain. Is mein do bare hadsat ka khatra hota hai:
1. **Format bigar jana:** Mumkin hai aap state ki formatting ghalat kar dein jis ki wajah se Terraform usay **parh hi na sake** — kyunke **JSON format zara si bhi ghalti maaf nahi karta** (ek comma `,` ya bracket `}` chhoot gaya to poori file toot jayegi).
2. **Resource ya rishta mit jana:** Aap ghalti se kisi aham resource ya us ke doosre resource ke sath rishtay (**relationship**) ko delete kar sakte hain — jis ki wajah se Terraform **pehle se maujood resource ko dobara naya banane** ki koshish karega.



**Agar aap is naseehat ko nazar-andaz karke phir bhi aage barhein, to yeh 4 ehtiyatein laazmi karein:**

1. **Backup pakka karein:** Yaqeeni banayein ke aap ke paas state ka ek mehfooz backup maujood hai.
2. **JSON validator chalayein:** Apni tabdeel ki hui file ko push karne se pehle kisi **JSON validator** se guzaar kar check karein ke syntax bilkul durust hai.
3. **Farq (diff) muqabla karein:** Apni backup file aur tabdeel shuda file ke darmiyan **differences compare** karein taake pata chal sake ke kahin koi cheez ghalti se chhoot ya mit to nahi gayi.
4. **`serial` field ko 1 barha dein:** State file ke andar **`serial` field mein `+1` ka izafa** karne par zaroor ghaur karein, taake aap ko **`-force` option** lagane ki zaroorat na paray. Is tareeqe se `terraform state push` command ke andar maujood **baaqi tamam error checking** (jaise `lineage` check) pehle ki tarah chalti rahegi!

---

# 6.6 State Drift

**State drift** us waqt hota hai jab aap ke asli infrastructure (cloud servers, databases, networks waghera) mein koi tabdeeli **Terraform ke bahir** kar di jaye — aur isi wajah se woh tabdeeli aap ki **state file mein save nahi hoti**. (Aasaan lafzon mein: register mein likha hai ke kamre mein 2 pankhe hain, magar kisi ne bahir se aa kar 1 pankha nikaal diya ya us ki raftaar badal di — register aur asliyat ka yeh farq hi **drift** hai.)

* **State drift kaise pakri jati hai?** Aam taur par state drift ka pata us waqt chalta hai jab Terraform **`refresh`** chalata hai. Yeh refresh do jagahon par hota hai:
  1. Kisi **`plan`** ke bilkul shuru mein khud-ba-khud,
  2. Ya phir alag se **`terraform plan --refresh-only`** command chalane par.


* **Drift pakarne par Terraform kya karta hai?** Jab state drift samne aata hai, to Terraform ek aisa `plan` banata hai jo asli cloud system ko **wapas Terraform configuration (code) ke mutabiq** le aata hai.

**Drift ek beemari ki nishani hai, asal beemari nahi:**
State drift aksar kisi **doosre andarooni maslay ki alamat (symptom)** hota hai. Infrastructure shayad hi kabhi khud-ba-khud badalta hai — aur agar badle bhi, to woh aise **qabil-e-peshgoi (predictable)** tareeqe se badalna chahiye jis ka hisaab aap ke code mein pehle se rakha ja sake. Isi liye jab bhi state drift pakra jaye, to sirf usay foran overwrite karne ki bajaye **yeh pehchanna zaroori hai ke woh hua kyun**, taake aap **asal maslay ko us ki jad (source)** se theek kar sakein.

**Pehla sawal jo aap ko apne aap se poochna chahiye:**
Jab bhi state drift samne aaye, to pehla sawal yeh karein: **"Kya badla hai aur kyun badla hai?"** Is sawal ka jawab tay karega ke aap ko aage kya qadam uthana hai.
Drift ki **asli wajah (actual source)** dhoondna thora challenge ban sakta hai. Is ke liye aap ko teen kaam karne parenge:
1. **System ko andar se samajhna:** Us neeche chalne wale infrastructure ya service ke kaam karne ka tareeqa samajhna (maslan kya cloud provider khud koi update karta hai).
2. **Logs ka jaiza lena:** Audit logs dekhna taake pata chale ke tabdeeli **kab** hui thi aur usay **kis cheez (user ya service)** ne trigger kiya tha.
3. **Apni team se baat karna:** Baqi team members se poochna ke haal hi mein koi aisi tabdeeli to nahi ki gayi jo is drift ki wajah bani ho.

Ek baar jab aap maslay ko pehchan lein, to aap usay hal karna shuru kar sakte hain. Majmooi taur par state drift errors ki **char categories** hoti hain, jo **Figure 6.2** mein dikhayi gayi hain.

**Figure 6.2 Types of state drift:**

<div align="center">
  <img src="./images/6.2.png" width="600"/>
</div>

Yeh tasveer do bare white boxes (categories ke groups) dikhati hai, aur har bare box ke andar do neelay chote boxes (makhsoos drift types) upar-neeche rakhe hue hain:

* **Baayein taraf wala bara box — `Machine Error` (machine ya automation ki wajah se hone wala drift):**
* Upar wala chota box: **`Conflicting Automated Change`** (aisa khud-ba-khud hone wala badlao jo Terraform ke code se takra jaye).
* Neeche wala chota box: **`Terraform Error`** (khud Terraform ke crash ya fail hone ki wajah se paida hone wala masla).


* **Daayein taraf wala bara box — `Human Error` (insanon ki taraf se hone wala drift):**
* Upar wala chota box: **`Accidental Manual Change`** (insan se ghalti ya anjanay mein ho jane wali tabdeeli).
* Neeche wala chota box: **`Intentional Manual Change`** (insan ki taraf se jaan-boojh kar, kisi zaroorat ke tehat ki gayi tabdeeli).





Yeh chaaron **errors ki categories (darjay)** hain, koi ek akayli makhsoos error nahi — aur har category ke peeche bohat si alag-alag wajuhaat ho sakti hain. Jab aap us khaas error ko dhoond lein jis ne drift paida kiya, to dekh lein ke woh in chaaron mein se kis category mein fit hoti hai, aur usi hisaab se us ka hal tayyar karein.

## 6.6.1 Accidental Manual Changes

Drift ki sab se aam qismon mein se ek **bilkul saada insani ghalti (simple human error)** hai.

* **Real-world misalein:** Ek developer ghalti se **ghalat cloud account** mein login ho sakta hai, koi **ghalat command** chala sakta hai, ya aise beshumar kaam kar sakta hai jin se anjanay mein infrastructure tabdeel ho jaye halanke us ka aisa karne ka koi irada nahi tha.

**Insan ko nahi, system ko zimmedar thehrayein:**
Jab aisa ho jaye, to yeh yaad rakhna behad zaroori hai ke yeh **us fard (shakhs) ka qasoor nahi hai** jis se ghalti hui — balkay yeh **us ke ird-gird bane systems ka masla** hai. Insan mukammal (perfect) nahi hote aur un se ghaltiyan hoti hi hain; is liye is haqeeqat ko apne tamam designs aur systems ke andar pehle se shamil (bake) kar dena chahiye.

* **Aise errors kam karne ke 3 tareeqe:**
1. **Production accounts tak rasai mehdood karna:** Har kisi ko seedha production console mein tabdeeli karne ki chhoot na ho.
2. **CI/CD ke istemal ko lazmi banana:** Tamam tabdeeliyan automated pipeline ke zariye hi guzrein.
3. **Manual changes par policies lagana:** Haath se tabdeeli karne ke khilaf wazeh qawaneen banana.



**Theek kaise karein?**
Jab aisa accidental drift ho jaye, to **ghabrana (freak out karna) bilkul nahi chahiye**, kyunke yeh aksar **theek karne mein sab se aasan** errors hote hain. Zyadatar mauqon par sirf ek **`terraform plan`** chalane se Terraform khud bilkul sahi andaza laga leta hai ke infrastructure ko wapas pehli halat mein kaise lana hai (aur apply karne par woh ghalti sudhar jati hai).

## 6.6.2 Intentional Manual Changes

Yeh pehle wale se milta-julta lekin **thora zyada pecheeda** masla hai, jab koi shakhs Terraform ke bahir haath se infrastructure tabdeel karta hai. Isay mushkil yeh baat banati hai ke **kisi ne jaan-boojh kar chaha tha ke yeh tabdeeli ho**.

* **Real-world misal (On-call engineer):** Aam taur par log haath se tabdeeli sirf tabhi karte hain jab maamla bohat aham ho — maslan jab kisi **on-call engineer** ko raat ko call aaye ke service band (down) ho gayi hai. Us waqt us ka maqsad maslay ko **tezi se hal karna** hota hai — **magar masla yeh hai ke jab agli baar Terraform chalega, to woh us ki ki hui mehnat aur fix ko wapas purani halat par revert (khatam) kar sakta hai!**

**Is maslay se bachne ka tareeqa:**

Isay rokne ka ek rasta yeh **policy** banana hai ke **chahe wajah kuch bhi ho, tamam tabdeeliyan sirf Terraform ke zariye hi ki jayengi**.

* **Team ka rawayya aur pipeline ki taqat:** Team ke mutabiq is policy par shuru mein bohat **muqawamat (resistance)** aa sakti hai (kyunke log kahenge *"emergency mein hum code kaise likhein?"*). Lekin jis team ke paas ek **mazboot aur bharosaymand deployment pipeline** ho (jis par agle chapter mein tafseel se baat hogi), us ke liye aksar haath se tabdeeli karne ke muqable mein **Terraform se system badalna zyada aasan** hota hai.

**Jab phir bhi manual change ho jaye to kya karein?**

Is policy ke bawajood aise mauqay aa sakte hain jab koi haath se tabdeeli kar de — ya ho sakta hai kisi team ki pipelines abhi itni mustahkam (stable) na hon ke un par bharosa kiya ja sake.

* **Fauri tareeqa-e-kaar:** Jab bhi aisa ho, to un infrastructure tabdeeliyon ko **jitni jaldi mumkin ho sake Terraform code mein shamil (represent) kar lena** bohat zaroori hai.
* **Khatarnak warning:** Jab tak woh tabdeeliyan code mein wapas nahi aa jatin, tab tak **koi bhi Terraform run un tabdeeliyon ko ulta kar ke wapas purane code jaisa bana dega**. Isi wajah se **jab tak tabdeeliyan wapas code mein na likh di jayein, Terraform chalana bilkul mehfooz nahi hai!**

## 6.6.3 Conflicting Automated Changes

Ek aur aam masla us waqt paida hota hai jab manage kiye gaye resources ki state kisi aise tareeqe se tabdeel ho jo **asal mein mutawaqqa (expected)** hota hai. Writer ne is ki **char aam real-world misalein** di hain:

* **Naye artifacts:** Jaise nayi **machine images** ya **container images** publish ho sakti hain aur **data sources** unhein khud pakar sakte hain.
* **Bahri systems ke tags/annotations:** Doosre external systems khud hi resources par apne tags ya annotations laga sakte hain (yeh us waqt bohat aam hai jab virtual machines ko kisi doosre **orchestration system**, jaise Kubernetes waghera, ke sath istemal kiya ja raha ho).
* **Autoscaling systems:** Autoscaling ki wajah se tasks ya machines ki tadaad us level se mukhtalif ho sakti hai jis par unhein shuru mein launch kiya gaya tha.
* **Automatic updates ki wajah se versions ka badalna:** Maslan jab **AWS Relational Database Service (RDS)** apni maintenance windows ke dauran database ke chote (**minor**) versions ko khud-ba-khud upgrade kar deti hai.

Yeh tamam tabdeeliyan bilkul **mutawaqqa (expected)** hain aur inhein akayle apne aap mein "error" nahi kaha ja sakta — **lekin phir bhi inhein sahi tareeqe se handle karna zaroori hai**.

**Is qisam ke state drift ke liye do aam raaste:**

1. **Inhein apply kar dein:** Misal ke taur par jab naye artifacts aayein, to shayad aap yeh faisla karein ke sab se behtar yehi hai ke tamam mutalliq resources (**virtual machines, container runs, functions as a service**, waghera) ko naye aur taza artifact ke sath **dobara deploy** kar diya jaye.
2. **Inhein ignore (nazar-andaz) kar dein:** Yeh bhi bilkul jayiz aur sahi faisla hai ke ek baar jab koi resource launch ho jaye, to agar us ke kuch khaas attributes badal jayein tab bhi us resource ko **update na kiya jaye**.

**`ignore_changes` lifecycle rule:**

Bilkul yehi woh buniyadi wajah hai jis ke liye **`ignore_changes` lifecycle rule** banaya gaya tha — yeh aap ko khaas attributes ki tabdeeliyon ko ignore karne deta hai taake unhein Terraform baar-baar update (ya revert) na kare.

* **Sab se aam istemal:** Isay bohat zyada do jagahon par lagaya jata hai:
* Un attributes par jo **artifacts** (jaise AMI ya image) ki taraf ishara karte hain,
* Aur **`desired count`** (kitni machines chalni chahiye) par, jo aam taur par **auto-scaling groups** mein maujood hota hai.



**File kahan aur kis naam se banani hai (`Listing 6.18`):**

Is code ko aap apne Terraform project ke **root folder** mein **`main.tf`** (ya maslan `ec2.tf`) file mein rakhte hain. *(Ahem baat: yeh book ka ek mukhtasar **code snippet** hai — isay akayle chalane ke liye aap ko is mein `aws` provider configuration, zaroori attributes jaise `ami` aur `instance_type`, aur `var.name` / `var.application` ki variable definitions pehle se maujood rakhni hongi; us ke baad root folder ke terminal mein **`terraform init`**, **`terraform plan`**, aur **`terraform apply`** chala kar check kiya jata hai.)*

**Example**
```text	
project-root/
├── providers.tf     <-- terraform { required_providers ... } aur provider "aws"
├── ec2.tf           <-- aws_instance block (ya main.tf)
├── variables.tf     <-- variable "name", variable "application", ami, instance_type
└── outputs.tf       <-- Optional: instance IDs / public IPs
```

**Listing 6.18 Ignoring changes**

```hcl
resource "aws_instance" "main" {
  tags = { #A
    Name        = var.name #B
    Application = var.application #C
  }

  lifecycle {
    ignore_changes = [tags] #D
  }
}

#A Tags are regularly used to attach metadata to instances.
#B The name tag is special in AWS, as it makes the name visible in the console.
#C A lot of teams use application tags to track expenses.
#D If the tags change outside of Terraform we will ignore that change.
```

Ab is snippet ki har line ko aasan lafzon mein samajhte hain:

* **`resource "aws_instance" "main" {`:** AWS par ek EC2 virtual machine (`aws_instance`) define karne wala resource block, jis ka local Terraform naam `main` hai.
* **`tags = {` (`#A`):** Instances ke sath **metadata** (maloomati stickers) jorne ke liye tags ka block shuru hota hai — cloud mein tags baqaidgi se istemal kiye jate hain.
* **`Name = var.name` (`#B`):** **`Name`** tag AWS ke andar khaas ahmiyat rakhta hai, kyunke is tag ki value **AWS web console** mein us server ke naam ke taur par nazar aati hai. Yeh value `name` variable (`var.name`) se aa rahi hai.
* **`Application = var.application` (`#C`):** Bohat si teams **`Application`** tag is liye lagati hain taake unhein pata chal sake ke kis application par kitna **kharcha (billing/expenses)** aa raha hai. Yeh value `application` variable (`var.application`) se li ja rahi hai.
* **`}`:** `tags` map block band hota hai.
* **`lifecycle {`:** Resource ke rawayye aur zindagi ke usool control karne wala **`lifecycle` meta-argument block** shuru hota hai.
* **`ignore_changes = [tags]` (`#D`):** Sab se aham line! Yeh Terraform ko pakka hukam deti hai ke **agar `tags` Terraform ke bahir (kisi external system ya user ke zariye) tabdeel ho jayein, to us tabdeeli ko nazar-andaz kar dena** aur un tags ko wapas purani halat par overwrite na karna. *(Ghaur karein: square brackets `[tags]` ka matlab yeh hai ke yeh ek list hai jis mein ek ya kai attributes diye ja sakte hain.)*
* **`}` aur `}`:** Pehle `lifecycle` aur phir `aws_instance` resource block band hota hai.
* **Annotations `#A` se `#D`:** Kitab ki taraf se upar di gayi char aham lines ki mukhtasar wazahat hain.

**Jab kuch karne ki bilkul zaroorat na ho (`refresh-only` plan):**

Kuch aise attributes jo khud-ba-khud tabdeel hote hain, un ke liye **kuch bhi karne ki zaroorat nahi hoti**. Pehle di gayi **RDS wali misal** (minor database version upgrade) par sochein: us state drift se waqai koi masla paida nahi hota — sirf ek **`refresh-only` plan** (`terraform plan --refresh-only` aur usay apply karna) aap ki state ko wapas taza-tareen (up to date) kar dega!

## 6.6.4 Terraform Errors

Ab tak ka **sab se bada aur sab se zyada tang karne wala (annoying)** case woh hota hai jab **khud Terraform mein koi error aa jaye ya woh fail ho jaye**.

**Yeh char tareeqon se ho sakta hai:**

* **State save hone se pehle crash:** Terraform apni state save karne se pehle hi crash (band) ho jata hai.
* **Chalane wali machine ya container ka fail hona:** Jis computer ya container ke andar Terraform chal raha hai, us mein koi error aa jata hai (jaise bijli jana, memory full hona, network tootna).
* **Corrupted state save hona:** Terraform state ka koi kharab (corrupted) version save kar deta hai.
* **Backend authentication expire hona:** Kaam ke dauran hi backend se login/token ki muddat (authentication) khatam ho jati hai.

**Aam nateeja — Purani reh jane wali state (Outdated State):**

Zyadatar waqt in errors ka nateeja yeh nikalta hai ke state **purani (outdated)** reh jati hai — kyunki Terraform ne cloud mein tabdeeliyan (resources banana ya badalna) to kar di hoti hain, **magar woh tabdeeliyan backend tak mehfooz (persist) nahi ho paatin**.

**Is ka khatarnak asar (Duplicate resources aur nuqsan):**

Terraform kafi samajhdar zaroor hai, **lekin yeh kisi resource ko khud-ba-khud state ke sath nahi jor sakta jab tak ke usay state mein record rakha gaya ho** *(yani book ke lafzon mein: jab tak us ne usay bana kar pehchana na ho)*.

* Agar Terraform ek resource cloud mein bana deta hai aur phir **usay state mein save karne mein fail** ho jata hai, to aane wale runs mein Terraform ko **bilkul pata nahi chalega ke woh resource pehle se maujood hai**.
* Nateeja: agli baar Terraform bilkul ek **naya resource (brand-new resource)** banane ki koshish karega!
* **Best-case scenario (kam se kam nuqsan):** Aap ka sirf **paisa zaya** hoga kyunke aap ek aise fuzool/extra resource ke paise de rahe honge jo aap istemal hi nahi kar rahe.
* **Worst-case scenario (sab se bara nuqsan):** Yeh aap ko **deployment karne se rok (block)** sakta hai (maslan agar same naam ka resource dobara nahi ban sakta), ya aap ke **pehle se chalte hue system ko fail** kar sakta hai.



**Outdated state ko hal karne ke 3 qadam:**

1. Apne **logs ka jaiza** lein taake pata chale ke crash se pehle Terraform ne kaun-kaun se resources banaye thay.
2. Un banaye gaye resources ko sahi taur par **pehchanein (identify)** karein (un ki IDs/ARNs nikal kar).
3. Un ka **hal (mediate)** in dono mein se kisi ek tareeqe se karein:
* Ya to **`terraform import`** chala kar us maujooda resource ko apni state ke andar le aayein,
* Ya phir cloud se us resource ko **haath se (manually) delete** kar dein taake Terraform agli baar hifazat se ek naya resource bana sake.



**Corrupted state kacase (Rare magar sakht khatarnak):**

Halaanke yeh **shaz-o-nadir (rare)** hota hai, lekin aisa bhi mumkin hai ke **state file khud corrupt (kharab)** ho jaye. Jab aisa ho, to Terraform **bilkul bhi kaam nahi kar sakta**, kyunke woh maujooda state ko parh hi nahi pata.

* **Aakhri aur wahid hal:** Is surat mein aap ke paas **ek hi option** bachta hai: **backup se state ko restore karna**.
* **Versioning aur external backups ki ahmiyat:** Bilkul yehi ek badi wajah hai ke zyadatar backends **versioning** (har purani copy save rakhne) ka koi na koi tareeqa support karte hain. Lekin versioning hone ke bawajood bhi **bahri backups (external backups)** lena bohat zaroori hai — taake agar aap ka poora markazi storage system hi band (down) ho jaye, tab bhi aap ki state mehfooz rahe!

---

# 6.7 Accessing State Across Projects

Jaisay jaisay Terraform projects baray hote jate hain aur zyada se zyada resources manage karne lagte hain, waisay waisay **performance (raftaar) par bura asar** parna shuru ho jata hai.

* **Har `plan` par refresh ka bhoj:** Jab bhi aap `terraform plan` chalate hain, to Terraform ko pehle poore infrastructure ka **refresh** chalana parta hai (yani cloud se ja kar har resource ki taza halat poochhni parti hai) aur phir un nateejon ko aap ki configuration (code) se mila kar dekhna parta hai.
* **Chote vs bare projects:** Chote projects mein yeh kaam bohat tezi se ho jata hai — lekin jab projects **sainkron (hundreds) ya hazaron (thousands)** resources tak pohnch jate hain, to yeh intezar ka waqt mil kar bohat zyada barh jata hai.
* **Project ko tukron mein baatna (Splitting):** Ek bare project ko **kai chote projects** mein taqseem kar dene se developers **zyada tezi se kaam aur tabdeeliyan (iterate)** kar sakte hain.
* **Trade-off (is faislay ki keemat):** Raftaar milne ke badle ab aap ko **zyada projects alag-alag manage** karne parte hain aur un ke darmiyan **data ka aapas mein taalluq/rabta (coordinate)** qayam rakhna parta hai.



**Chote projects mein bhi splitting kyun faida deti hai?**

Sirf baray projects ke ilawa bhi kai mauqay aise hote hain jahan project ko alag-alag hisson mein baatna performance ko behtar bana sakta hai.

* **Sust (slow) resources ka masla:** Halaanke bohat se cloud resources nihayat tezi se deploy ho jate hain, kuch aise resources bhi hote hain jo **behad zyada waqt** lete hain aur developers ko khara intezar karwate hain.
* **Real-world misal (Cloud Databases):** **Cloud databases** is susti ke liye kafi badnam hain (ek database banne ya update hone mein aksar bohat minute lag jate hain). Bilkul yehi cheez ek team ko is taraf le ja sakti hai ke woh apni database ki zarooriyat ko **baqi application se alag project** mein nikal kar rakh de.

**Performance se bhi badi wajah — Conway’s Law:**

Albatta performance se bhi zyada aksar project baatne ki asal wajah **Conway’s Law** hota hai. Is mashhoor usool ka khulasa yeh hai:

> **"Kisi bhi idaray (organization) ke zariye design kiye gaye kisi bhi system ki banawat, us idaray ki apni banawat ke bilkul mushabih (isomorphic / aaina) hoti hai."**

*(Aasan lafzon mein: jis tarah ek company ne apne departments aur teams baanti hui hoti hain, bilkul usi tarah ka naqsha us ke software aur infrastructure mein bhi ban jata hai.)*

* **Startup vs badi company:**
* Ek choti company ya startup mein shayad **ek hi team** har cheez ki zimmedar ho.
* Lekin jaisay jaisay companies barhti aur taraqqi karti hain, woh **zyada teams** aur **zimmedari ke alag-alag dairon (realms of responsibility)** mein batna shuru kar deti hain.


* **Bari companies ki misal:** Aisi companies mein **network, security, DNS, aur database teams** (aur is ke ilawa aur bhi kai teams) ka alag-alag hona bilkul aam baat hai, jo sirf apne-apne ilaqay ki zimmedar hoti hain.
* **Cross-project state ki zaroorat:** Is tarah ki banawat wali companies mein aam taur par application teams apna network infrastructure khud seedha manage **nahi** kartin — is liye unhein apne systems ke andar istemal karne ke liye **`virtual private cloud (VPC) ID`** jaisi values bahir se mangwane ka koi rasta chahiye hota hai (is ki tasveer **Figure 6.3** mein dikhayi gayi hai).

**Figure 6.3 An example of how organization structure can mirror module ownership (Step-by-step breakdown):**

<div align="center">
  <img src="./images/6.3.png" width="600"/>
</div>

Yeh diagram upar se neeche teen sathon (levels) mein dikhata hai ke company ki teams kis tarah Terraform modules ki zimmedari aapas mein baantti hain:

* **Sab se upar wala level (`Engineering`):** Ek box **`Engineering`** hai, jis se ek seedha solid teer (arrow) neeche **`Infrastructure Organization`** ki taraf aata hai.
* **Beech wala level (`Infrastructure Organization` se 3 teams):** **`Infrastructure Organization`** box se solid lines teeno taraf phail kar teen alag boxes (teams) par teer ke sath neeche aati hain:
1. Baayein taraf: **`Networking Team`**
2. Beech mein: **`Security Team`**
3. Daayein taraf: **`Database Team`**


* **Sab se neeche wala level (dashed lines — module ownership):** Har team se tuti hui (**dashed**) lines aur teer neeche bane Terraform modules ki taraf ishara karte hain:
* **`Networking Team`** se ek dashed teer neeche aa kar daayein mudta hai aur **`Networking Module`** ke baayein hissay se julta hai.
* **`Security Team`** se ek dashed teer neeche aa kar baayein mudta hai aur **usi `Networking Module`** ke daayein hissay se julta hai — yani yeh dono teams mil kar network aur security se jura module sambhalti ya mutasir karti hain.
* **`Database Team`** se ek seedha dashed teer neeche **`Database Module`** ki taraf aata hai — yani database module sirf database team ke zimme hota hai.

## 6.7.1 terraform_remote_state

Remote state (yani kisi doosre project ki state file) tak rasai haasil karne ka sab se aam tareeqa **`terraform_remote_state` data source** hai.

* **Built-in data source:** Yeh data source **seedha khud Terraform ke andar bana hua** hai aur kisi alag provider se nahi aata (yani isay alag se download ya configure nahi karna parta).
* **Kya kaam karta hai?** Yeh aap ko **kisi doosri Terraform state ke `outputs`** ko parhne aur unhein apne maujooda code ke andar lane ki ijazat deta hai.
* **Sirf parhne ke liye (Read-only):** Yeh ek **read-only operation** hai — yeh doosre project ki state ko kisi bhi tarah **tabdeel nahi** karta.

**Aam `backend` block se mukhtalif format:**

Jab aap `terraform_remote_state` istemal karte hain, to aap ko us ke andar bhi ek backend configure karna parta hai — **magar is ka format aam `backend` block se alag hota hai**. Is mein backend settings ko control karne ke liye **do parameters** hote hain:

1. **`backend`:** Yeh ek **string** (text) leta hai jo batata hai ke kaun sa backend istemal karna hai (maslan `"s3"`, `"gcs"`, `"consul"`).
2. **`config`:** Yeh ek **object `{ ... }`** leta hai jis ke andar us backend ki settings hoti hain.
* **Optional hone ki haqeeqat:** Usoolan (in theory) `config` parameter optional hai, lekin taqreeban har us mauqay par jahan yeh waqai mufeed hoga aap ko isay **lazmi istemal karna parega**.
* **Backend-specific keys:** `config` ke andar aane wali exact keys is baat par munhasir hoti hain ke aap kaun sa specific backend istemal kar rahe hain.



**File kahan aur kis naam se banani hai (`Listing 6.19`):**

Yeh code us **application wale project ke root folder** mein **`main.tf`** (ya `data.tf`) ke andar banaya jata hai jisay doosre RDS project se data lena ho. *(Yaad rahe: yeh kitab ki misal hai — isay asli AWS par chalane ke liye aap ke paas `var.state_bucket_name`, `var.rds_state_path`, `var.state_region` ke variables, `./modules/service` child module, aur AWS authentication pehle se tayyar honi chahiye; phir usi root folder ke terminal mein **`terraform init`**, **`terraform plan`**, aur **`terraform apply`** chalaya jata hai.)*

**Example**
```text	
app-project-root/
├── providers.tf         <-- terraform { required_providers ... } aur provider "aws"
├── data.tf              <-- data "terraform_remote_state" "rds" (ya main.tf mein)
├── main.tf              <-- module "service" call aur remote state outputs ki wiring
├── variables.tf         <-- state_bucket_name, rds_state_path, state_region
├── outputs.tf           <-- Optional: app ke final outputs
└── modules/
    └── service/
        ├── main.tf        <-- Child module resources
        ├── variables.tf   <-- DB endpoint, port, secret/ARN inputs
        └── outputs.tf     <-- Optional: service outputs
```

**Listing 6.19 Reading an RDS instance from another state**

```hcl
data "terraform_remote_state" "rds" { #A
  backend = "s3" #B

  config = { #C
    bucket = var.state_bucket_name
    key    = var.rds_state_path
    region = var.state_region
  }
}

module "service" {
  source = "./modules/service" #D
  image  = "my_example_image" #E
  env = { #F
    rds_uri : data.terraform_remote_state.rds.outputs.rds_uri #G
  }
}

#A This resource reads from the state of other projects.
#B The backend can be any Terraform backend.
#C Each backend will have it's own configuration requirements.
#D This example module is a child module that runs locally.
#E In our mock example we pass an image name that points to a container.
#F Services usually get information from environment variables.
#G We pass the output from the other project in to our service.
```

Ab is code ki har line ko bilkul aasan lafzon mein samajhte hain:

* **`data "terraform_remote_state" "rds" {` (`#A`):** Built-in `terraform_remote_state` data source define kiya ja raha hai jis ka local naam `rds` rakha gaya hai. Yeh doosre projects ki state se data parhta hai.
* **`backend = "s3"` (`#B`):** Batata hai ke doosre RDS project ki state AWS S3 backend mein rakhi hai. (Yahan koi bhi Terraform backend diya ja sakta hai.)
* **`config = {` (`#C`):** S3 backend se jurne ke liye zaroori settings ka object shuru hota hai — har backend ki apni mukhtalif configuration zarooratein hoti hain.
* **`bucket = var.state_bucket_name`:** Us S3 bucket ka naam jahan RDS wali state file store hai (variable se liya ja raha hai).
* **`key = var.rds_state_path`:** Bucket ke andar us khaas state file ka rasta/path.
* **`region = var.state_region`:** Woh AWS region jahan S3 bucket maujood hai.
* **`}` aur `}`:** Pehle `config` object aur phir `data` block band hota hai.
* **`module "service" {`:** Ab hum apni application service ka module call kar rahe hain.
* **`source = "./modules/service"` (`#D`):** Yeh child module hamare project ke local folder `./modules/service` mein maujood hai.
* **`image = "my_example_image"` (`#E`):** Is farzi (mock) misal mein hum ek container image ka naam pass kar rahe hain.
* **`env = {` (`#F`):** Services ko aam taur par apni maloomat environment variables ke zariye di jati hain, is liye yahan `env` map banaya gaya hai.
* **`rds_uri : data.terraform_remote_state.rds.outputs.rds_uri` (`#G`):** Sab se aham line! Yahan hum doosre project ki state ke **`outputs`** mein se **`rds_uri`** nikal kar apni service ke `env` variable **`rds_uri`** mein pass kar rahe hain. *(Syntax note: `rds_uri` ke baad colon `:` HCL map mein valid hai, jaisa book ne likha hai.)*
* **`}` aur `}`:** Pehle `env` map aur phir `module "service"` block band hota hai.
* **Annotations `#A` se `#G`:** Kitab ki taraf se upar di gayi lines ki mukhtasar wazahat hain.

**Ek behad aham shart (Top-level outputs):**

Ek intehai zaroori baat hamesha yaad rakhein ke aap jis state ko parh rahe hain, us ka **top-level (root) module** woh **outputs lazman expose (bahir bhejta)** ho jinhein aap istemal karna chahte hain (kyunke `6.3.4` mein hum ne dekha tha ke child module ke outputs state mein save nahi hote).

* **Book ki misal aur chota sa farq:** Agar aap ko kisi RDS instance ka **Amazon Resource Name (ARN)** chahiye ho (jaisa writer pehle zikr karte hain), to jis project ne woh RDS instance banaya hai us ki state file ko us value ko root **`output`** ke taur par wapas bhejna hoga — bilkul usi tarah jaisay `Listing 6.19` mein `data.terraform_remote_state.rds` ka output `module.service` ke `env` parameter ko pass kiya gaya hai. *(Bareek revision note: yahan prose mein writer ne misal ke taur par "RDS Amazon Resource Name (ARN)" likha hai jabke `Listing 6.19` ke code mein us output ka naam `rds_uri` rakha gaya hai.)*

**`defaults` parameter — Hard Dependency ko Soft Dependency mein badalna:**

Agar mumkin ho to aap ko `terraform_remote_state` ka **`defaults`** parameter zaroor istemal karna chahiye.

* **Yeh kya karta hai?** Yeh aap ko pehle se fallback (mutabadil) values set karne deta hai us surat ke liye jab doosre project ki remote state mein:
* Ya to woh **outputs ghayab (missing)** hon,
* Ya woh remote state **bilkul khali (completely empty)** ho — jo naye projects shuru karte waqt aam taur par hota hai!


* **Hard vs Soft Dependency (Aasan farq):**
* **Hard Dependency (`defaults` ke baghair):** Jab tak doosra project mukammal khara ho kar outputs na bana de, tab tak aap apna naya project **launch hi nahi kar sakte** — Terraform fail ho jayega.
* **Soft Dependency (`defaults` ke sath):** Aap pehle apne maujooda project ke resources bana kar khare kar sakte hain, aur baad mein jab doosra project tayyar ho jaye to unhein update kar sakte hain.


* **Fayda aur had:** Yeh aap ke setup ko thora zyada **mazboot (robust)** aur **lachakdar (flexible)** banata hai — halaanke kuch aisi suratein ho sakti hain jahan yeh bilkul mumkin na ho (maslan agar resource ko chalne ke liye asli URL/ID pehle hi din laazmi chahiye ho).

**File kahan aur kis naam se banani hai (`Listing 6.20`):**

Isay bhi usi application project ke root folder mein **`main.tf`** (ya `data.tf`) mein **`Listing 6.19`** wale `data "terraform_remote_state" "rds"` block ki jagah rakha jata hai, aur **`terraform plan`** / **`terraform apply`** se chalaya jata hai.

**Example**
```text	
app-project/
├── providers.tf          <-- terraform { required_providers ... } aur provider "aws"
├── variables.tf          <-- Optional: db_identifier / parameter names / region
├── data.tf               <-- Listing 6.19 ki jagah data "aws_db_instance" (ya ssm_parameter)
├── main.tf               <-- module "service" call aur env map wiring
├── outputs.tf            <-- Optional: service outputs
└── modules/
    └── service/
        ├── variables.tf    <-- image, env (map(string))
        └── main.tf         <-- Service / container definition
```

**Listing 6.20 Defaults**

```hcl
data "terraform_remote_state" "rds" {
  backend = "s3"

  config = {
    bucket = var.state_bucket_name
    key    = var.rds_state_path
    region = var.state_region
  }

  defaults = { #A
    rds_uri : null #B
  }
}

#A By setting these values we make sure it is present even if the remote state does not have it.
#B A null values makes it so the output will exist, although it will be null.
```

Ab is code ki har line ko samajhte hain:

* **`data "terraform_remote_state" "rds" {` se `}` (pehle 9 lines):** Bilkul `Listing 6.19` jaisi hi S3 backend aur `config` settings hain.
* **`defaults = {` (`#A`):** Yeh fallback values ka object hai. Yeh yaqeeni banata hai ke agar remote state mein woh output maujood na bhi ho (ya state abhi khali ho), tab bhi yeh key yahan **maujood** rahegi aur Terraform crash nahi karega.
* **`rds_uri : null` (`#B`):** `rds_uri` ke liye `null` set karne ka matlab yeh hai ke `outputs.rds_uri` ka wujood zaroor hoga (yani "attribute not found" error nahi aayega), bas us ki value us waqt tak **`null`** (khali) rahegi jab tak asli RDS project output na bhej de.
* **`}` aur `}`:** Pehle `defaults` object aur phir `data` block band hota hai.
* **Annotations `#A` aur `#B`:** Kitab ki taraf se lines ki mukhtasar wazahat hain.

## 6.7.2 Structuring For Remote State

Halaanke `terraform_remote_state` behad taqatwar hai, lekin isay is tarah istemal karna bhi mumkin hai jis se waqt ke sath aap ka code **sambhalne mein mushkil (less maintainable)** ho jaye.

**Do bare nuqsanat (Pitfalls):**

1. **Trace karne mein mushkil:** Jab values kisi doosre project se aa rahi hon, to baaz auqat — khaas taur par kisi error ke waqt — yeh **peeche ja kar pata lagana (trace back karna)** mushkil ho jata hai ke aakhir yeh value aa kahan se rahi hai.
2. **Code ki portability kam hona:** Kisi doosre project ki state par is izafi inhisaar (dependency) ki wajah se aap ka code **kam portable** ho jata hai (yani usay kisi naye account ya jagah par utha kar chalana mushkil ho jata hai).

In khatron se bachne ke liye writer **do behtareen tareeqe (practices)** batate hain:

**Tareeqa #1: `terraform_remote_state` ko top-level module ke variables ki tarah rakhein**

Aam taur par aap ka **top-level (root) module** doosre chote modules ko aapas mein jorne (compose karne) ke liye hota hai aur us ke andar seedhi logic kam hi hoti hai.

* Agar aap apne tamam `terraform_remote_state` blocks **sirf top-level module** mein rakhein, to aap wahan se values nikal kar seedha un child modules ko pass (feed) kar sakte hain jin mein aap ki **asli logic** likhi hai.
* **Fayda:** Is se `terraform_remote_state` un andarooni modules se bahir rehta hai — jis ki wajah se woh modules **zyada reusable** (baar-baar doosri jagah istemal ke qabil) ban jate hain!

**File kahan aur kis naam se banani hai (`Listing 6.21`):**

Is code ko aap apne **root project folder** mein **`main.tf`** (root-level module) ke andar banate hain. Isay run karne ke liye GCS backend ki authentication, variables (`var.state_bucket_name`, `var.network_prefix`), aur `./modules/service` child module maujood hona chahiye, aur phir root folder mein `terraform init` / `terraform plan` / `terraform apply` chalaya jata hai.

**Example**
```text	
app-project/
├── providers.tf          <-- terraform { required_providers ... } aur google provider
├── variables.tf          <-- state_bucket_name, network_prefix, project/region
├── data.tf               <-- Optional: data "terraform_remote_state" (backend = "gcs")
├── main.tf               <-- Root-level module: module "service" call aur wiring
├── outputs.tf            <-- Optional: root outputs
└── modules/
    └── service/
        ├── variables.tf    <-- image, env, network inputs
        ├── main.tf         <-- Service / workload resources
        └── outputs.tf      <-- Optional: module outputs
```

**Listing 6.21 Remote state on the top-level module**

```hcl
data "terraform_remote_state" "network" {
  backend = "gcs" #A

  config = { #B
    bucket = var.state_bucket_name
    prefix = var.network_prefix
  }
}

module "service" {
  source     = "./modules/service"
  image      = "my_example_image"
  vpc_id     = terraform_remote_state.network.outputs.vpc_id #C
  subnet_ids = terraform_remote_state.network.outputs.private_subnet_ids #C
}

#A The GCS backend is used by teams on Google Cloud Platform.
#B The configuration is similar, but slightly different, than the S3 configuration.
#C Since we didn't use any defaults terraform will fail if these values aren't present.
```

Ab is code ki har line ko ghaur se samajhte hain:

* **`data "terraform_remote_state" "network" {`:** Network project ki remote state parhne wala data source block.
* **`backend = "gcs"` (`#A`):** **GCS (Google Cloud Storage)** backend — yeh woh teams istemal karti hain jo Google Cloud Platform (GCP) par kaam kar rahi hoti hain.
* **`config = {` (`#B`):** GCS backend ki configuration — yeh S3 se milti-julti hai, magar thori alag hai (`key` ki jagah **`prefix`** aur `region` ki zaroorat nahi).
* **`bucket = var.state_bucket_name`:** GCS bucket ka naam.
* **`prefix = var.network_prefix`:** Bucket ke andar network project ki state ka prefix/rasta.
* **`}` aur `}`:** `config` aur `data` blocks band hote hain.
* **`module "service" {`:** Application service ka child module call hota hai (notice karein is module ke andar remote state ka koi zikr nahi, sirf plain `vpc_id` aur `subnet_ids` variables hain).
* **`source = "./modules/service"`:** Child module ka local path.
* **`image = "my_example_image"`:** Container image ka naam.
* **`vpc_id = terraform_remote_state.network.outputs.vpc_id` (`#C`):** Remote state se `vpc_id` output pass kiya ja raha hai.
* **`subnet_ids = terraform_remote_state.network.outputs.private_subnet_ids` (`#C`):** Remote state se `private_subnet_ids` output pass kiya ja raha hai.
* **Annotations `#A` se `#C`:** Kitab ki taraf se wazahat. `#C` batata hai ke **kyunke hum ne koi `defaults` block nahi diya, agar yeh values remote state mein maujood na hon to Terraform fail ho jayega.**
* *(**Behad aham revision catch:** Is listing ki dono `#C` lines mein writer ne **ghalti se shuru ka `data.` prefix chhor diya hai!** Asli Terraform code chalate waqt aap ko **`data.terraform_remote_state.network.outputs.vpc_id`** aur **`data.terraform_remote_state.network.outputs.private_subnet_ids`** likhna parega, warna Terraform error de dega.)*

**Tareeqa #2: Tamam `terraform_remote_state` calls ko khaas (dedicated) shared modules mein rakhna**

Ek aur option jo acha kaam kar sakta hai woh yeh hai ke aap apni tamam `terraform_remote_state` calls ko **alag khaas (dedicated) modules** ke andar daal dein `placing`.

* **Yeh tareeqa kahan mushkil/ghair-munasib hai?**
* Backend configuration ki zarooriyat ki wajah se yeh thora **tricky (pecheeda)** ho sakta hai.
* Jin modules ko aap **open source** (duniya ke liye aam) karna chahte hon, un ke liye yeh tareeqa **bilkul bhi theek kaam nahi karta** (kyunke us mein aap ki apni company ka internal server ya path likha hota hai).


* **Phir yeh kahan behtareen hai?**
* Aise modules jo **sirf ek hi company (single organization) ke andar** baantne ke liye hon, un ke liye yeh idea bohat samajhdari wala hai.
  * **Real-world misal:** Agar aap ke paas ek team ho jo networks ko baqi infrastructure se alag banati ho, to woh ek aisa helper module bana kar de sakti hai jo baqi teams ke liye un network projects ki state parhna behad aasan bana de.



**File kahan aur kis naam se banani hai (`Listing 6.22`):**

Is code ko aap ek **alag shared/reusable module ke folder** mein (maslan **`./modules/network_lookup/main.tf`** ya company ki private Git repo mein) banate hain. Isay seedha akayle nahi, balkay kisi root module se `module "..." { source = "...", network_name = "..." }` likh kar call kiya jata hai (aur root folder mein **`terraform init`**, **`terraform plan`**, **`terraform apply`** chalate hain — yaqeen rakhein ke aap ka Consul server `consul.internal` par rasai ke qabil ho).

**Example**
```text	
├── root-project/                <-- Ya app repo jahan terraform init/plan/apply chalta hai
│   ├── providers.tf             <-- terraform { required_providers ... } aur Consul/cloud provider config
│   ├── variables.tf             <-- Optional: network_name, consul_address, etc.
│   ├── main.tf                  <-- module "network" { source = "../modules/network_lookup" ... }
│   └── outputs.tf               <-- Optional: root outputs
└── modules/
    └── network_lookup/          <-- Ya private Git repo (e.g. git::https://.../network_lookup.git)
        ├── versions.tf          <-- required_providers (e.g. hashicorp/consul)
        ├── variables.tf         <-- variable "network_name" (aur optional consul endpoint)
        ├── data.tf              <-- Consul data source / KV lookup (consul.internal)
        ├── main.tf              <-- Normalization/locals (agar zaroori ho)
        └── outputs.tf           <-- vpc_id, subnet_ids, waghera exports
```

**Listing 6.22 Remote state with a shared module**

```hcl
variable "network_name" { #A
  type        = string
  description = "Name of the network to pull data in from."
}

data "terraform_remote_state" "network" {
  backend = "consul"

  config = {
    address = "consul.internal" #B
    scheme  = "https" #C
    path    = "terraform/state/networks/${var.network_name}" #D
  }
}

output "vpc_id" { #E
  value = data.terraform_remote_state.network.outputs.vpc_id
}

output "private_subnet_ids" {
  value = data.terraform_remote_state.network.outputs.private_subnet_ids
}

output "public_subnet_ids" {
  value = data.terraform_remote_state.network.outputs.public_subnet_ids
}

#A This reusable module only needs a single variable instead of the full config.
#B The team maintaining this can hardcode the server.
#C Since there is only one server the scheme can also be hardcoded.
#D The network name is added to complete the path to the state.
#E To make this available outside the module it has to be put in an output block.
```

Ab is poori listing ki har line ko aasan lafzon mein dekhte hain:

* **`variable "network_name" {` (`#A`):** Yeh reusable module istemal karne walon se poori Consul config mangne ki bajaye **sirf ek akaylay variable (`network_name`)** ki zaroorat rakhta hai.
* **`type = string`:** Is variable ki type text (`string`) hogi.
* **`description = "Name of the network to pull data in from."`:** Batata hai ke jis network ka data chahiye us ka naam dein.
* **`}`:** Variable block band hota hai.
* **`data "terraform_remote_state" "network" {`:** Internal Consul backend se network ki remote state parhne wala data source.
* **`backend = "consul"`:** Backend ki qisam `consul` rakhi gayi hai.
* **`config = {`:** Consul ki settings:
* **`address = "consul.internal"` (`#B`):** Kyunke yeh sirf ek hi company ka apna module hai, is liye isay maintain karne wali team apne internal server ka address yahan **hardcode** kar sakti hai.
* **`scheme = "https"` (`#C`):** Kyunke sirf ek hi server hai, is liye **`https`** protocol bhi hardcode kiya ja sakta hai.
* **`path = "terraform/state/networks/${var.network_name}"` (`#D`):** State tak pohnchne ka poora rasta banane ke liye `${var.network_name}` interpolation ke zariye network ka naam path ke aakhir mein jor diya jata hai.
* **`}` aur `}`:** `config` aur `data` blocks band hote hain.
* **`output "vpc_id" {` (`#E`) aur `value = data.terraform_remote_state.network.outputs.vpc_id`:** Is data ko module ke bahir dastiyab karwane ke liye isay `output` block mein rakhna laazmi hota hai — yahan `vpc_id` bahir bheja ja raha hai.
* **`output "private_subnet_ids" {` aur `value = data.terraform_remote_state.network.outputs.private_subnet_ids`:** Remote network state se `private_subnet_ids` bahir bhejta hai.
* **`output "public_subnet_ids" {` aur `value = data.terraform_remote_state.network.outputs.public_subnet_ids`:** Remote network state se `public_subnet_ids` bahir bhejta hai.
* **Annotations `#A` se `#E`:** Kitab ki taraf se upar wali aham lines ki wazahat hain.

## 6.7.3 Alternatives To terraform_remote_state

Remote state lookups istemal karne se pehle aap ko zaroor sochna chahiye ke **kya yeh waqai sab se behtareen tareeqa hai?**

* **Security ka bada khatra (Section `6.2.2` ki yaad):** Doosre systems ko remote state tak rasai dene se woh **tamam security masle** dobara khare ho jate hain jin par hum pehle baat kar chuke hain: **jis kisi ke paas bhi us state file tak rasai hogi, usay us state mein maujood tamam attributes — jin mein sensitive (khufiya) values bhi shamil hain — tak rasai mil jayegi!**

Is liye writer **`terraform_remote_state`** se pehle **do mutabadil (alternatives)** aazmane ka zikr karte hain:

**1. Vendor ke apne `data` sources istemal karna (Pehli tarjeeh):**

Aam taur par logon ko sab se pehle yeh dekhna chahiye ke kya aise **`data` sources** maujood hain jin se seedha resources ko cloud mein dhoond (**look up**) liya jaye — remote state se data khinchne ki bajaye.

* **Real-world misal:** Agar aap kisi database ka **IP address** remote state se khench rahe hon, to is ki bajaye aap seedha kisi provider `data` source se us database instance ko **look up** kar sakte hain.
* **Fayda:** Is se aap ka code thora zyada **azaad/standalone** rehta hai, jabke us resource ko banane aur sambhalne ki zimmedari abhi bhi aap ke module se bahir (doosri team ke paas) hi rehti hai.
* **Nuqsan / Had:** Yeh tareeqa hamesha aasan nahi hota ke aap jis resource ko chahein usay sahi tarah dhoond sakein:
* Kuch mauqon par munasib **`data` sources maujood hi nahi hote**,
* Ya phir woh utni **bareek/sahi (precise) lookup** karne ki sahulat nahi dete jitni aap ko chahiye.


* **Aage ka hawala:** **Chapter 10** mein writer kuch aisi **tagging strategies** par baat karenge jo resources banate waqt lagayi ja sakti hain taake unhein dhoondna (lookup karna) aasan ho jaye — lekin agar yeh option mumkin na ho, to phir aap ko doosre options sochne parenge ya majbooran remote state par wapas aana parega.

**2. Input variables istemal karna (Doosra mutabadil):**

Ek aur mutabadil yeh hai ke jo values aap doosre project se dhoondne ka soch rahe thay, unhein seedha **input variables** ke zariye apne project mein bhar diya jaye.

* **Fayda:** Yeh tareeqa remote state tak rasai dene ke muqable mein **zyada mehfooz (more secure)** hai (kyunke doosri team ki poori state file aur us ke secrets kholne nahi parte).
* **Nuqsan:** Tamam values ko taza (up to date) rakhne ke liye is mein thori **zyada mehnat aur dekh-bhaal (maintenance)** karni parti hai.

**Writer ka aakhri mashwara:**

Majmooi taur par writer mashwara dete hain ke input variables ke zariye bahir se lane wali values ki tadaad **kam se kam (minimize)** rakhein, aur us ki bajaye pehle yeh dekhein ke kya **`data` sources** aap ke liye zaroori values **khud-ba-khud (automatically)** nikal kar la sakte hain ya nahi.

---

# 6.8 State-Only Resources

Pichle **Chapter 5** mein hum ne **TLS provider** ko istemal karke ek **certificate authority (CA)** banayi thi. Us kaam ke liye hum ne teen cheezein tayyar ki thin:

* **Keys** (khufiya chabiyan),
* **Signing requests** (certificate banwane ki darkhwastein),
* Aur **certificates**.

Is poore amal ki sab se dilchasp aur hairan kun baat yeh thi ke hum kisi bhi **third-party service** (bahri company ya server) se connect **nahi** hue thay:

* Humein kisi **external API** (internet par chalne wale server) ko call nahi karna para.
* Woh resources na kisi alag **files** mein save hue thay aur na hi kisi doosre system par.
* Is ki bajaye, in resources ka **sab kuch seedha Terraform state ke andar hi store** ho gaya tha.

**State-only provider ki asli tareef (definition):**

**TLS provider** ek **state-only provider** ki misal hai. **State-only providers** kisi doosre system ya cloud se barah-e-raast rabta (interact) **nahi** karte. Is ki bajaye, yeh apne andarooni code ke zariye (**programmatically**) values calculate karte hain aur unhein pakka karke **state ke andar mehfooz (persist)** kar dete hain.

  * **Aasan misal:** Jaise kisi cloud company ko phone karne ki bajaye aap khud apni diary mein koi random ticket number ya chabi bana kar likh lein — woh ticket bahir kisi server par nahi bana, sirf aap ki diary (state) ke andar rehta hai aur aap wahin se dekh kar usay doosri jagah use kar sakte hain.

## 6.8.1 Random Provider

Terraform ecosystem mein **`random` provider** shayad **sab se zyada istemal hone wala** state-only provider hai. Is ka maqsad aisa **random data** (be-tarteeb numbers, naam, passwords waghera) paida karna hai jisay Terraform ke **har baar chalne par dobara generate na karna paray**.

**Yeh itna zaroori kyun hai? (Pure vs Impure functions ki yaad-dihani):**

Is ki ahmiyat samajhne ke liye sochein ke zyadatar programming languages random data kaise paida karti hain: ek **function** ke zariye. Taqreeban har language mein kam az kam ek function (aur aksar poori libraries) random data banane ke liye hoti hai.

Agar Terraform bhi isi tarah function istemal kare, to woh us maslay mein phans jayega jis ka zikr hum ne **Section 4.3.3** mein kiya tha — yani **pure functions** (jo ek hi input par hamesha ek hi jawab dein) aur **impure functions** (jo har baar naya jawab dein) ka farq:

* **Random functions *impure* hoti hain**, kyunke woh jitni baar bhi chalein **har baar ek alag (different) nateeja** wapas karti hain.
* **Nuksan:** Agar random data aise function se bane, to har dafa **`terraform plan`** chalane par ek nayi tabdeeli dikhai degi — yani **har run mein khud-ba-khud state drift** paida ho jayega!

**`random` resources is maslay ko kaise hal karte hain?**

Random functions ke bar-aks, **`random` resources** apni paida ki gayi randomness ko alag-alag runs ke darmiyan **mehfooz (persist)** rakhte hain:

1. Jab inhein **pehli baar** call kiya jata hai, to yeh random data paida karke state mein save kar lete hain.
2. Us ke baad agli dafa yeh us data ko **sirf aur sirf tabhi badalte hain** jab **`keepers`** naam ka parameter tabdeel ho.

**`keepers` parameter kya hota hai?**
**`keepers`** ek object (map) hota hai jis ke andar aap apni marzi ki **koi bhi values** rakh sakte hain. Jab tak woh values same rehti hain, random resource apna purana data nahi badalta; magar jaise hi **`keepers` ke andar rakhi koi bhi value badalti hai**, woh is random resource ko **naya data dobara paida karne par majboor (trigger)** kar deta hai.

**File kahan aur kis naam se banani hai (`Listing 6.23`):**
Is code ko apne Terraform project ke **root folder** mein **`main.tf`** file mein banayein (sath hi `variable "name" { type = string }` define karein kyunke yahan `var.name` istemal hua hai). Chalane ke liye usi root folder ke terminal mein **`terraform init`**, **`terraform plan`**, aur **`terraform apply`** chalayein.

**Example**
```text	
project-root/
├── providers.tf      <-- Optional: terraform { required_providers ... } aur provider config
├── variables.tf      <-- variable "name" { type = string } (aur optional defaults)
├── main.tf           <-- Tumhara HCL code jo var.name use karta hai
└── outputs.tf        <-- Optional: final values ya IDs
```

**Listing 6.23 Some random resources**

```hcl
resource "random_uuid" "example" { #A

  keepers = { #B
    "name" = var.name #C
  }
}

#A Create a UUID.
#B Keepers are optional, but when provided they allow the random values to be regenerated.
#C If the input variable name ever changes the number will be regenerated.
```

Ab is code ki har line ko aasan lafzon mein samajhte hain:

* **`resource "random_uuid" "example" {` (`#A`):** `random` provider ka **`random_uuid`** resource define kiya ja raha hai jis ka local naam `example` hai. Yeh ek unique UUID paida karta hai.
* **`keepers = {` (`#B`):** `keepers` block shuru hota hai. **`keepers` dena optional (marzi par)** hota hai, lekin jab yeh diya jaye to is ki madad se aap apni zaroorat par random values ko **dobara generate** karwa sakte hain.
* **`"name" = var.name` (`#C`):** Yahan `"name"` naam ki key ko input variable **`var.name`** ke sath jor diya gaya hai. Jab tak `var.name` same rahega, UUID wahi rahega; **jaise hi `var.name` ki value badlegi, yeh UUID khud-ba-khud naya ban jayega**. *(Comment mein writer ne isay "number" likh diya hai, halanke asal mein yeh UUID dobara generate hoga.)*
* **`}` aur `}`:** Pehle `keepers` map aur phir `random_uuid` resource block band hota hai.
* **Annotations `#A` se `#C`:** Kitab ki taraf se lines ki mukhtasar wazahat hain.

**`random` provider ke deegar resources:**
`random` provider mein bohat saare resources maujood hain. Isay in cheezon ke liye istemal kiya ja sakta hai:
* **Bytes** paida karne ke liye,
* **Integers** (poore numbers) paida karne ke liye,
* **Naam** paida karne ke liye (**`pets`** resource istemal karke),
* **UUIDs** paida karne ke liye,
* Aur kisi items ki list ko **be-tarteeb aage-peeche (randomly shuffle)** karne ke liye bhi.

**File kahan aur kis naam se banani hai (`Listing 6.24`):**
Isay bhi apne project ke **root folder** mein **`main.tf`** file mein banayein. Is ke liye kisi login ya cloud account ki zaroorat nahi — seedha root folder ke terminal mein **`terraform init`**, **`terraform plan`**, aur **`terraform apply`** chala kar output dekh sakte hain.

**Example**
```text	
project-root/
├── main.tf          <-- Local resources (random, time, terraform_data) aur outputs
└── variables.tf     <-- Optional: input variables (agar snippet mein var.* ho)
```

**Listing 6.24 More random resources**

```hcl
resource "random_integer" "number" { #A
  min = 0
  max = 10
}

output "number" {
  value = random_integer.number.result #B
}

resource "random_uuid" "uuid" { #C

}

output "uuid" {
  value = random_uuid.uuid.result #D
}

resource "random_pet" "uniqueish-suffix" { #E
  length = 2 #F
}

output "suffix" {
  value = random_pet.uniqueish-suffix.id #G
}

#A Create a number between 0 and 10, based on our passed parameters.
#B The generated number is saved in the result attribute.
#C This UUID will be generated once and then persisted.
#D The UUID is in the result attribute.
#E Creates human readable names like "sage-longhorn".
#F We are stating that our name should include at least two words.
#G Unlike the other resources, random_pet saves the results in the id attribute.
```

Ab is poori listing ki har line ko ghaur se dekhte hain:

* **`resource "random_integer" "number" {` (`#A`):** `random_integer` resource ek poora number chunta hai.
* **`min = 0` aur `max = 10`:** Batata hai ke tayyar shuda number **`0` se `10` ke darmiyan** (0 aur 10 samet) hona chahiye.
* **`output "number" {` aur `value = random_integer.number.result` (`#B`):** Tayyar shuda random number **`result`** attribute ke andar save hota hai aur yahan output ke taur par dikhaya ja raha hai.
* **`resource "random_uuid" "uuid" { }` (`#C`):** Yahan koi `keepers` nahi diya gaya, is liye yeh UUID sirf **ek baar** paida hoga aur phir state mein **hamesha ke liye mehfooz (persist)** rahega.
* **`output "uuid" {` aur `value = random_uuid.uuid.result` (`#D`):** Tayyar shuda UUID bhi **`result`** attribute ke andar rehta hai.
* **`resource "random_pet" "uniqueish-suffix" {` (`#E`):** `random_pet` insanon ke parhne ke qabil mazaydar aur taqreeban unique naam banata hai — **jaise `"sage-longhorn"`** (yeh cloud resources ke aakhir mein unique suffix lagane ke liye bohat kaam aata hai).
* **`length = 2` (`#F`):** Hum bata rahe hain ke banne wale naam mein **kam az kam 2 alfaz** shamil hone chahiye (jaise `sage` aur `longhorn`, jo dash `-` se juray hote hain).
* **`output "suffix" {` aur `value = random_pet.uniqueish-suffix.id` (`#G`):** **Intehai zaroori bareek farq!** Doosre random resources (`result`) ke bar-aks, **`random_pet` apna nateeja `id` attribute ke andar save karta hai**, is liye yahan `.result` ki bajaye **`.id`** likha jata hai!
* **Annotations `#A` se `#G`:** Kitab ki taraf se upar wali lines ki mukhtasar wazahat hain.

**Khaas resource — `random_password`:**
Is provider mein ek khaas resource bhi hai jis ka naam **`random_password`** hai:
* **Cryptographic security:** Yeh is provider ke andar **wahid (akayli)** aisi resource hai jis ke bare mein **guarantee** hai ke yeh **cryptographic random number generator** (yane asli mehfooz aur andaza na lagaye ja sakne wale math algorithm) ka istemal karti hai — isi liye isay **asli passwords banane** ke liye istemal kiya ja sakta hai.
* **`sensitive` protection:** Password wala attribute (`result`) **`sensitive`** mark kiya gaya hota hai — is liye woh logs mein zahir nahi hona chahiye, aur agar aap isay root-level module output ke taur par bahir bhejein to Terraform warning (ya `sensitive = true` na lagane par error) deta hai.

**File kahan aur kis naam se banani hai (`Listing 6.25`):**

Isay bhi apne project ke **root folder** mein **`main.tf`** file mein banayein aur **`terraform init`**, **`terraform plan`**, aur **`terraform apply`** se chalayein.

**Example**
```text	
project-root/
├── main.tf          <-- Root HCL code (providers/resources/outputs yahan)
├── variables.tf     <-- Optional: sirf agar snippet mein var.* use hua ho
└── outputs.tf       <-- Optional: agar outputs ko alag file mein rakhna ho
```

**Listing 6.25 Random password**

```hcl
resource "random_password" "password" {
  length = 16 #A

  lower   = true #B
  numeric = true #B
  special = true #B
  upper   = true #B

  min_lower   = 0 #C
  min_numeric = 0 #C
  min_special = 0 #C
  min_upper   = 0 #C

  override_special = "!@#$%&*()-_=+[]{}<>:?" #D
}

#A The length field is the only required field.
#B These parameters allow you to disable certain types of characters.
#C These parameters allow you to set requirements for the generated password.
#D You can also specify which specific special characters to include.
```

Ab is listing ki har line ko samajhte hain:

* **`resource "random_password" "password" {`:** Cryptographically mehfooz random password banane wala resource.
* **`length = 16` (`#A`):** Password 16 huroof lamba hoga. **`length` akayla laazmi (required) field hai**; baqi sab optional hain.
* **`lower = true`, `numeric = true`, `special = true`, `upper = true` (`#B`):** Yeh chaaron parameters tay karte hain ke password mein chote huroof (`a-z`), numbers (`0-9`), khas alamat (`special`), aur bare huroof (`A-Z`) shamil ho sakte hain ya nahi. Inhein `false` karke kisi bhi qisam ke characters ko **band (disable)** kiya ja sakta hai.
* **`min_lower = 0`, `min_numeric = 0`, `min_special = 0`, `min_upper = 0` (`#C`):** Yeh parameters password par **kam az kam shartein** lagane dete hain — maslan agar kisi system ko kam az kam 2 numbers chahiye hon to `min_numeric = 2` kar dein. Yahan sab `0` hain (koi laazmi shart nahi).
* **`override_special = "!@#$%&*()-_=+[]{}<>:?"` (`#D`):** Is ke zariye aap khud **makhsoos special characters** ki list bata sakte hain ke sirf inhi mein se chuno (kyunke kuch purane databases ya tools har qisam ke symbols pasand nahi karte).
* **`}`:** Resource block band hota hai.
* **Annotations `#A` se `#D`:** Kitab ki taraf se upar wali lines ki mukhtasar wazahat hain.

**Security ki zaroori yaad-dihani:**
Yaad rakhein ke **`sensitive` values abhi bhi state file ke andar plain text mein store hoti hain!** Is liye jab bhi aap `random_password` ko **asli credentials (passwords)** banane ke liye istemal karein, to aap ko **had se zyada mohtat** rehna hoga ke aap apni state ko kaise store kar rahe hain aur us tak **kis-kis ko rasai** hasil hai.

## 6.8.2 Time Provider

**`time` provider** aap ko kisi bhi waqay ya event ka **waqt (time) record** karne ki sahulat deta hai — **baghair kisi state drift ko paida kiye**.
* **Chapter 4 ki yaad-dihani:** Jab hum ne functions ka taaruf karwaya tha, to hum ne dekha tha ke **`timestamp()` function** istemal karne se masla khara hota hai kyunke woh **har baar alag (different) waqt** wapas karta hai (impure function!).
* **`time` provider ka hal:** Yeh is maslay se is tarah bachta hai ke yeh timestamp **sirf us waqt generate karta hai jab resource pehli baar bane**, ya phir jab us ka **`triggers` parameter tabdeel ho** (bilkul usi tarah jaise `random` resources apne `keepers` parameter ke badalne par naye bante thay).

**`time` provider ke char resources:**
Is provider mein kul **4 resources** hain, jin mein se **3 waqt (times) record karne** ke liye istemal hote hain:
1. **`time_static`:** Yeh sab se sada resource hai — yeh sirf apne **banne ka waqt (creation time)** record kar leta hai (aur sirf tab naya banata hai jab `triggers` tabdeel hon).
2. **`time_rotating`:** Yeh aise parameters leta hai jo batate hain ke apni purani value ko **kitne arse tak sambhal kar rakhna** hai. Jab Terraform chalta hai, to yeh check karta hai ke kya woh muqarrara waqt **khatam (expire)** ho chuka hai — aur agar haan, to yeh ek **nayi value** paida kar deta hai.
3. **`time_offset`:** Yeh `time_static` se milta-julta kaam karta hai, bas farq yeh hai ke yeh aap ko **kisi aage ya peeche ke waqt** ko specify karne deta hai — **misal ke taur par** aap isay keh sakte hain ke ek aisa waqt set karo jo **aaj se 7 ghantay aage (future mein)** ho, aur yeh bilkul waisa hi kar dega.

**File kahan aur kis naam se banani hai (`Listing 6.26`):**
Isay apne project ke **root folder** mein **`main.tf`** mein banaya jata hai. *(Ehtiyat: yeh kitab ka aik **adhora/snippet example** hai — is mein `aws_instance` ke zaroori attributes chhupaye/truncate kiye gaye hain aur **`aws_instance.dependent`** ka block asal mein agli listing `Listing 6.27` mein dikhaya gaya hai. Asli AWS par chalane ke liye aap ko `aws` aur `time` providers, instance attributes, aur `aws_instance.dependent` dono define karke **`terraform init`**, **`terraform plan`**, aur **`terraform apply`** chalana hoga.)*

**Example**
```text	
project-root/
├── providers.tf      <-- terraform { required_providers { aws, time } } aur provider "aws"
├── variables.tf      <-- ami_id, instance_type, propagation_delay (optional defaults)
├── main.tf           <-- Primary aws_instance, time_sleep, aur aws_instance.dependent (Listing 6.27)
└── outputs.tf        <-- Primary aur dependent instance IDs / private IPs
```

**Listing 6.26 Time stamps with the time provider**

```hcl
resource "time_offset" "two_hours_after_now" { #A
  offset_hours = 2 #B
}

resource "time_rotating" "every_two_days" {
  rotation_days = 2 #C
}

resource "aws_instance" "rotating_machine" {
 #D
  lifecycle {
    replace_triggered_by = [time_rotating.every_two_days.id] #E
  }
}

resource "time_static" "on_creation" { #F
  triggers = { #G
    "name" = aws_instance.dependent.arn #H
  }
}

output "instance_last_update" {
  value = time_static.on_creation.rfc3339 #I
}

#A This resource will record the current time plus any provided offsets.
#B The saved time will be two hours after the resource is created.
#C This resource will get updated by Terraform if more than two days has passed.
#D Truncating aws_instance attributes.
#E When the time_rotating resource is updated it will trigger a replacement of this resource.
#F This resource always stores the current timestamp.
#G The triggers parameter forces the timestamp to update if it ever changes. Lifecycle rules can also be used.
#H When the ARN of the instance changes update this resource.
#I RFC3339 is a standard for saving dates as strings.
```

Ab is poori listing ki har line ko bilkul aasan lafzon mein samajhte hain:
* **`resource "time_offset" "two_hours_after_now" {` (`#A`):** Yeh resource mojooda waqt **jama (plus)** diye gaye offset ko record karega.
* **`offset_hours = 2` (`#B`):** Jo waqt save hoga woh is resource ke banne ke waqt se bilkul **2 ghantay aage** ka hoga.
* **`resource "time_rotating" "every_two_days" {` aur `rotation_days = 2` (`#C`):** Yeh resource check karega ke kya us ke pichle banne ke waqt se **2 din se zyada** guzar chuke hain — agar haan, to Terraform chalne par yeh khud ko **update** kar lega.
* **`resource "aws_instance" "rotating_machine" {` (`#D`):** Ek AWS EC2 server jis ke aam attributes (`ami`, `instance_type` waghera) misal choti rakhne ke liye kaat (truncate kar) diye gaye hain.
* **`lifecycle {` aur `replace_triggered_by = [time_rotating.every_two_days.id]` (`#E`):** Nihayat kamal ka pattern! Jab bhi `time_rotating.every_two_days` do din ke baad update hoga, to us ki `.id` badalne ki wajah se yeh EC2 machine **khud-ba-khud replace (nayi) ho jayegi**!
* **`resource "time_static" "on_creation" {` (`#F`):** Yeh resource banne ke waqt ka current timestamp hamesha ke liye save kar leta hai.
* **`triggers = {` (`#G`):** `triggers` parameter is timestamp ko tabhi update karne par majboor karta hai jab is ke andar ki koi value badle. (Writer comment mein batate hain ke is ki jagah `lifecycle` rules bhi istemal kiye ja sakte hain.)
* **`"name" = aws_instance.dependent.arn` (`#H`):** Jab bhi `aws_instance.dependent` ka **ARN** badlega (maslan woh machine replace hogi), to yeh `time_static` resource dobara ban kar naya waqt note kar lega.
* **`output "instance_last_update" {` aur `value = time_static.on_creation.rfc3339` (`#I`):** Us mehfooz shuda waqt ko **`rfc3339`** format mein bahir dikhaya ja raha hai — **RFC3339** tareekhon aur waqt ko text string ke taur par save karne ka ek aalmi standard format hai (jaise `2026-12-20T20:07:00Z`).
* **Annotations `#A` se `#I`:** Kitab ki taraf se lines ki mukhtasar wazahat hain.

**Chotha resource — `time_sleep` (Execution ko rok kar intezar karwana):**
`time` provider ke paas ek chotha (4th) resource **`time_sleep`** hota hai, jo Terraform ke chalne mein **waqfa (delay)** dalne ke liye istemal hota hai.
  * **Real-world misal:** Farz karein aap **do AWS instances** launch karna chahte hain. Pehli machine ko chalu hone ke baad kuch **provisioning scripts** (setup programs) chalani hain, aur aap **bilkul nahi chahte ke doosri machine tab tak launch ho** jab tak pehli machine ki scripts mukammal na ho jayein. Aap pehli aur doosri machine ke darmiyan ek `time_sleep` resource laga kar **waqfa (delay)** daal sakte hain!

**File kahan aur kis naam se banani hai (`Listing 6.27`):**
Isay apne project ke **root folder** mein **`main.tf`** mein banaya jata hai. *(Is mein bhi `aws_instance` attributes truncate kiye gaye hain; asli AWS ke liye zaroori `ami`, `instance_type` aur `aws` provider jor kar **`terraform init`**, **`terraform plan`**, aur **`terraform apply`** chalaya jata hai.)*

**Example**
```text	
project-root/
├── providers.tf      <-- terraform { required_providers { aws } } aur provider "aws" (region)
├── variables.tf      <-- ami_id, instance_type, tags/name variables
├── main.tf           <-- aws_instance resource (ami, instance_type, aur zaroori arguments)
└── outputs.tf        <-- instance_id aur public/private IP outputs
```

**Listing 6.27 Delaying resource creation with time_sleep**

```hcl
resource "aws_instance" "main" {
 #A
}

resource "time_sleep" "delay" {
  create_duration = "2m" #B

  depends_on = [aws_instance.main] #C
}

resource "aws_instance" "dependent" {
 #D
  depends_on = [time_sleep.delay] #E
}

#A Truncating attributes for this example.
#B We want there to be a two minute delay between aws_instance.main finishing and aws_instance.dependent starting.
#C This resource will not be created until aws_instance.main is created.
#D Truncating attributes for this example.
#E This dependency means that this resource won't be created until after time_sleep.delay finishes creation.
```

Ab is poori tarteeb ko line-by-line dekhte hain:

* **`resource "aws_instance" "main" {` (`#A`):** Pehli EC2 machine (is misal mein attributes kaat diye gaye hain).
* **`resource "time_sleep" "delay" {`:** Beech mein rakha gaya intezar karwane wala resource.
* **`create_duration = "2m"` (`#B`):** Hum chahte hain ke `aws_instance.main` ke mukammal hone aur `aws_instance.dependent` ke shuru hone ke darmiyan poore **2 minute (`"2m"`)** ka waqfa ho.
* **`depends_on = [aws_instance.main]` (`#C`):** Yeh `time_sleep` resource us waqt tak shuru (create) hi nahi hoga jab tak **`aws_instance.main`** mukammal na ban jaye.
* **`resource "aws_instance" "dependent" {` (`#D`):** Doosri EC2 machine (attributes yahan bhi truncated hain).
* **`depends_on = [time_sleep.delay]` (`#E`):** Is dependency ka matlab yeh hai ke doosri machine us waqt tak banna shuru nahi hogi jab tak **`time_sleep.delay`** apna 2 minute ka creation waqfa poora na kar le!
* **Annotations `#A` se `#E`:** Kitab ki taraf se lines ki mukhtasar wazahat hain.

## 6.8.3 Null Provider

Writer batate hain ke **`null` provider** un ke **zaati pasandeeda (personal favorite)** providers mein se ek hai — khaas taur par us waqt jab woh Terraform ke upar bani kisi **nayi automation ya tools ko test** kar rahe hon.
* **Ek hi resource (`null_resource`):** Is provider ke andar sirf ek resource hota hai: **`null_resource`**, jo aise resources banata hai jo **asliyat mein bilkul kuch bhi nahi karte**!
* **Mukammal lifecycle:** Yeh kisi bhi aam resource ki tarah **poora lifecycle** follow karta hai — yani yeh ban (create) sakta hai, mit (delete) sakta hai, aur update bhi ho sakta hai — lekin is se bahir kuch bhi nahi karta.
* **Data bhi nahi banata:** Baqi state-only resources (`random`, `time`, `tls`) ke bar-aks, **`null_resource` to koi data tak generate nahi karta**.
* **"no op" (no operation) ki taqat:** Pehli nazar mein yeh bilkul bekaar lagta hai, magar kuch bhi na karne ki yeh salahiyat — jisay mukhtalif languages mein aksar **"no op"** (yani *no operation*) kaha jata hai — developers ko testing ke liye ek lajawab tool deti hai, aur Terraform ke kuch features ko kisi asli cloud resource se joray baghair istemal karne ki sahulat deti hai.

**File kahan aur kis naam se banani hai (`Listing 6.28`):**

Isay apne project ke **root folder** mein **`main.tf`** mein banayein. Kisi bhi cloud credentials ya provider config block ki zaroorat nahi — seedha root folder mein **`terraform init`**, **`terraform plan`**, aur **`terraform apply`** chalayein.

**Example**
```text	
project-root/
├── main.tf          <-- Complete local HCL code (resources, required_providers if any, outputs)
└── .gitignore       <-- Optional: .terraform/, *.tfstate*, tfplan
```

**Listing 6.28 null resource**

```hcl
resource "null_resource" "nothing" { #A
  triggers = {
    "rebuild" = timestamp() #B
  }
}

#A This resource has a full lifecycle, but does absolutely nothing.
#B By setting the trigger to be the timestamp function we ensure this specific null_resource will get recreated every run.
```

Ab is chote se code ki har line ko dekhte hain:

* **`resource "null_resource" "nothing" {` (`#A`):** Yeh ek `null_resource` banata hai jis ka local naam `nothing` hai — is ka poora create/update/destroy lifecycle chalta hai, magar yeh asli duniya mein kuch nahi karta.
* **`triggers = {` aur `"rebuild" = timestamp()` (`#B`):** Yahan **`timestamp()`** function ko jaan-boojh kar trigger banaya gaya hai! Kyunke `timestamp()` har run mein alag waqt dega, is liye yeh pakka ho jayega ke yeh khaas `null_resource` **har baar chalne par dobara recreate** hoga (testing ke liye behtareen!).
* **`}` aur `}`:** Blocks band hote hain.
* **Annotations `#A` aur `#B`:** Kitab ki wazahat.

**Maazi vs aaj ka istemal (`Terraform v1.4` tak):**
* **Purana maqsad (provisioners):** **Terraform v1.4** tak, `null_resource` ko buniyadi taur par **custom provisioners** chalane ke liye istemal kiya jata tha (yeh Terraform ka woh feature hai jis se aap machines par custom programs aur scripts chala sakte hain; is par **Chapter 8** mein baat hogi). Magar `null_resource` ke sath provisioners lagana ab ek **purana tareeqa** ban chuka hai aur is ke liye naye aur modern tareeqe aa chuke hain. Is ka matlab ab `null_resource` **waqai bilkul kuch nahi karta**.
* **Aaj ki sab se bari khoobi (Testing generic flows):** Yehi khoobi isay aise **aam workflows test** karne ka ek shandaar tool banati hai jo kisi ek khaas project se bandhe na hon:
* **CI/CD pipelines** set up karte waqt,
* **Khud-ba-khud code generate** karte waqt,
* Ya **Terraform ke sath apne khud ke interfaces** banate waqt.
* **Asli resources se testing kyun buri hai?** Test karte waqt asli cloud systems istemal karne se pecheedgi (complexity) ki ek izafi teh barh jati hai jis ki zaroorat hi nahi hoti — aur aam taur par **`apply` phase chalne mein zyada waqt** lag jata hai. Is par writer **Chapters 10 aur 11** mein mazeed baat karenge.

**Test workspaces aur CI/CD testing:**
`null_resource` ko istemal karke **test workspaces** banane se aap asli Terraform code ko nihayat **tezi se** chala sakte hain, jis se aap ke systems ki testing bohat aasan ho jati hai:

* Aap upar wali `Listing 6.28` ko seedha ek **root-level module** ke taur par use kar sakte hain — **kisi provider configuration ki zaroorat nahi**, kyunke default configuration khud hi chal jati hai.
* Phir aap isay apni asli infrastructure se bilkul alag reh kar apni **state backend configuration** aur **pipelines** test karne ke liye istemal kar sakte hain — chahe woh:
* **GitHub Actions** mein hon,
* **CircleCI** mein hon,
* Ya kisi **TACOS** platform jaise **Terraform Cloud**, **Spacelift**, ya **Env0** mein hon!
Writer agle chapter ki taraf ishara karte hain: **Chapter 7** mein hum **CI/CD** par tafseel se baat karenge — jab aap apne CI/CD platforms ke processes aur workflows banana shuru karein, to **`null` provider** ko hamesha zehan mein rakhein.

## 6.8.4 terraform_data

**`terraform_data`** ek **built-in resource** hai jo seedha khud **Terraform ke andar hi** maujood hota hai — is ke liye kisi alag provider (plugin) ki **koi zaroorat nahi hoti**.

* **Kab aaya aur kyun bana?** Yeh **Terraform v1.4** mein shamil kiya gaya tha aur isay **`null` provider ke mutabadil (replacement)** ke taur par banaya gaya hai.
* **Bilkul `null_resource` jaisa:** `null_resource` ki tarah `terraform_data` bhi ek resource ka poora lifecycle chalata hai **baghair asliyat mein kuch kiye**. Aur bilkul `null_resource` ki tarah isay **testing** aur **custom provisioners** chalane ke liye istemal kiya ja sakta hai (jis par **Chapter 8** mein baat hoti hai).

**File kahan aur kis naam se banani hai (`Listing 6.29`):**

Isay apne project ke **root folder** mein **`main.tf`** mein banayein. Kisi alag provider ki zaroorat nahi — seedha root folder mein **`terraform init`**, **`terraform plan`**, aur **`terraform apply`** chalayein (Terraform v1.4 ya us se naya version zaroori hai).

**Listing 6.29 Replacing the null resource with terraform_data**

```hcl
resource "terraform_data" "nothing" {
  triggers_replace = { #A
    "rebuild" = timestamp() #B
  }
}

#A This resource uses triggers_replace instead of triggers, but otherwise functions just like the Null Resource.
#B Just like in the null example, we're using a timestamp to force a recreation each time.
```

Ab is code ki har line ko dekhte hain:

* **`resource "terraform_data" "nothing" {`:** Built-in `terraform_data` resource jis ka local naam `nothing` hai (yeh bilkul `null_resource` ki jagah leta hai).
* **`triggers_replace = {` (`#A`):** Ahem farq! Yeh resource **`triggers`** ki bajaye **`triggers_replace`** naam ka parameter istemal karta hai; baqi saara kaam bilkul `null_resource` ki tarah hi karta hai.
* **`"rebuild" = timestamp()` (`#B`):** Bilkul `null` wali misal ki tarah, yahan **`timestamp()`** lagaya gaya hai taake har baar chalane par yeh resource zabardasti dobara recreate ho.
* **`}` aur `}`:** Blocks band hote hain.
* **Annotations `#A` aur `#B`:** Kitab ki wazahat.

**Doosra zabardast istemal — Aisi replacements trigger karna jo warna mumkin hi nahi:**
`terraform_data` resource aise replacements ko bhi trigger karne ke kaam aa sakta hai jo warna **bilkul namumkin** hote:
* **Terraform ki had:** **`replace_triggered_by`** lifecycle parameter kisi **`local`** ya **input variable (`var.*`)** ko seedha value ke taur par kabul **nahi** kar sakta (yeh sirf resource ya us ke attributes leta hai).
* Is ki wajah se aap kisi `local` ke andar likhi logic se seedha kisi server ko replace nahi kar sakte thay — **`terraform_data`** is rukaawat ko aasani se toor deta hai!

**File kahan aur kis naam se banani hai (`Listing 6.30`):**
Isay apne project ke **root folder** mein **`main.tf`** mein banaya jata hai. *(Yaad rahe: yahan bhi `aws_instance.myinstance` ko asli AWS par chalane ke liye `aws` provider aur `ami`/`instance_type` attributes shamil karne honge; chalate waqt **`terraform apply -var="user_input=2"`** aur phir **`terraform apply -var="user_input=3"`** chala kar replacement dekha ja sakta hai.)*

**Listing 6.30 Triggering resource replaced with terraform_data**

```hcl
variable "user_input" {
  type = number
}

locals {
  is_even = var.user_input % 2 == 0
}

resource "terraform_data" "local_replacement" {
  triggers_replace = {
    "is_even" = local.is_even #A
  }
}

resource "aws_instance" "myinstance" {
  lifecycle { #B
    replace_triggered_by = [terraform_data.local_replacement] #C
  }
}

#A If the local.is_even value changes then this resource is replaced.
#B If the terraform_data resource is replaced then replace this resource.
#C Even though we can't use locals directly we were able to use a local to trigger this replacement through terraform_data.
```

Ab is poori listing ki har line ko bilkul aasan karke samajhte hain:

* **`variable "user_input" { type = number }`:** User se ek number input lene wala variable.
* **`locals {` aur `is_even = var.user_input % 2 == 0`:** Modulo operator (`%`) check karta hai ke `user_input` ko 2 se taqseem karne par baqi (remainder) `0` bachta hai ya nahi — yani **`is_even`** `true` (juft number) hoga ya `false` (taaq number).
* **`resource "terraform_data" "local_replacement" {`:** Yeh beech wala pul (bridge) resource hai.
* **`triggers_replace = { "is_even" = local.is_even }` (`#A`):** Agar `local.is_even` ki value (`true` se `false` ya `false` se `true`) badlegi, to **yeh `terraform_data` resource replace ho jayega**. (Aur agar aap `2` se badal kar `4` dein, to dono juft hain is liye `is_even` `true` hi rahega aur koi replacement nahi hogi!)
* **`resource "aws_instance" "myinstance" {`:** Asli AWS EC2 instance (yahan attributes truncate kiye gaye hain).
* **`lifecycle {` (`#B`):** Lifecycle rule block.
* **`replace_triggered_by = [terraform_data.local_replacement]` (`#C`):** Agar `terraform_data.local_replacement` replace ho, to yeh EC2 instance bhi replace ho jayega. **Dekha jaadu?** Halaanke hum `local.is_even` ko seedha `replace_triggered_by` mein nahi rakh sakte thay, **`terraform_data` ke zariye hum ek `local` se is resource ki replacement trigger karne mein kaamyab ho gaye!**
* **Annotations `#A` se `#C`:** Kitab ki taraf se upar di gayi lines ki mukhtasar wazahat hain.

**Teesra aur aakhri istemal — Provisioners ko manage karna:**
`terraform_data` ka aakhri istemal **provisioners** ko manage karna hai. **Provisioners** Terraform ka woh feature hai jis se aap custom code likh kar usay ya to **apni local machine par** ya kisi **alag machine (remote server) par** chala sakte hain. Jaisa naam se zahir hai, inhein aksar infrastructure launch hone ke baad usay **tayyar/set up (provision)** karne ke liye istemal kiya jata hai. *(Chota kitab note: is paragraph mein writer kehte hain ke provisioners par **Chapter 10** mein baat hogi, jabke pehle **`6.8.3`** aur **`6.8.4`** ke shuru mein unhon ne **Chapter 8** ka hawala diya tha.)*

**File kahan aur kis naam se banani hai (`Listing 6.31`):**

Isay project ke **root folder** mein **`main.tf`** mein likha jata hai (book ka yeh example conceptual snippet hai — asli run mein kya cheezein chahiye woh neeche notes mein samjhayi hain).

**Listing 6.31 Triggering provisioners with terraform_data**

```hcl
resource "aws_instance" "main" {
 #A
}

resource "time_sleep" "delay" {
  create_duration = "1m" #B
  depends_on      = [aws_instance.main]
}

resource "terraform_data" "provision" {
  depends_on = [time_sleep.delay] #C

  triggers_replace = {
    "ami" = aws_instance.main.arn #D
  }

  provisioner "run_script" { #E
    command = "provisioning_script.sh"
  }
}

#A Like other examples we're truncating parameters here.
#B Delay for one minutes to make sure the instance has finished launching.
#C This resource will not be created until the delay resource is finished.
#D If the instance is replaced we want to rerun this script.
#E The provisioner block lets us specify a script to run.
```

Ab is listing ki har line aur **zaroori bareek ghaltiyon** ko dhyan se samajhte hain:

* **`resource "aws_instance" "main" {` (`#A`):** Pehli EC2 machine (pichli misalon ki tarah is ke parameters yahan kaat diye gaye hain).
* **`resource "time_sleep" "delay" {`:** Beech ka intezar block.
* **`create_duration = "1m"` (`#B`):** **1 minute** ka waqfa daalta hai taake yaqeen ho jaye ke EC2 instance poori tarah launch ho chuka hai *(comment mein minor typo `"one minutes"` hai)*.
* **`depends_on = [aws_instance.main]`:** Intezar tabhi shuru hoga jab `aws_instance.main` ban chuka hoga.
* **`resource "terraform_data" "provision" {`:** Script chalane ke liye banaya gaya `terraform_data` resource.
* **`depends_on = [time_sleep.delay]` (`#C`):** Yeh resource tab tak create nahi hoga jab tak 1 minute wala `delay` resource mukammal na ho jaye.
* **`triggers_replace = { "ami" = aws_instance.main.arn }` (`#D`):** Agar EC2 instance replace ho (yani us ka `.arn` badle), to hum chahte hain ke yeh `terraform_data` dobara bane aur script **dobara chale**. *(Bareek catch: yahan key ka naam `"ami"` rakha gaya hai jabke value `aws_instance.main.arn` hai — kyunke `triggers_replace` map ki key koi bhi naam ho sakta hai is liye syntax chalta hai, lekin naam `"ami"` rakhna thora ghalat-fehmi wala hai.)*
* **`provisioner "run_script" {` (`#E`) aur `command = "provisioning_script.sh"`:** `provisioner` block batata hai ke kaun si script chalani hai (`provisioning_script.sh`). *(**Behad aham revision alert:** Asli Terraform mein **`"run_script"`** naam ka koi built-in provisioner **maujood nahi hota** — asli built-in provisioners `local-exec`, `remote-exec`, aur `file` hote hain! Is liye agar aap yeh code bilkul as-it-is chalayein ge to Terraform `"run_script"` par error de dega; writer ne yahan isay conceptual pseudocode ki tarah likha hai.)*


* **Annotations `#A` se `#E`:** Kitab ki taraf se lines ki mukhtasar wazahat hain.
**Phir bhi `null_resource` aap ko kyun har jagah milta rahega?**

Halaanke `terraform_data` taqreeban har woh kaam kar sakta hai jo `null_resource` karta hai, phir bhi asli dunya ke projects mein aap ko **`null_resource` abhi bhi zaroor milega**. Is ki **do wajuhaat** hain:
1. `terraform_data` nisbatan **haal hi mein** add kiya gaya hai (Terraform v1.4 mein).
2. **`null` provider** abhi bhi kitna maqbool hai is ka andaza is baat se lagayein ke **2025 ke pehle hi hafte (first week of 2025)** mein `null` provider ko **9 million (90 lakh) se zyada baar** install kiya gaya tha!

**Chapter 7 ki jhalak:**
Bilkul `null` provider ki tarah **`terraform_data` resource** *(book ke text mein lafz `"terraform_data source"` likha hai, magar murad yehi `terraform_data` resource hai)* bhi **CI/CD pipelines ko test** karne ke liye istemal kiya ja sakta hai.

Agle chapter (**Chapter 7**) mein hum seekhenge ke apne Terraform ke istemal par **CI/CD usool (principles)** kaise lagaye jayein taake jis infrastructure ko yeh manage karta hai us ka **mayar (quality)** aur **hifazat (security)** donon barh sakein. Yeh poora chapter hamari isi **state storage** wali guftagu par aage imarat khari karega, taake automated systems state tak rasai haasil karke Terraform ko **ek markazi (centralized) tareeqe se** chala sakein.

---

## Summary

Is poore Chapter 6 (**State Management**) ke **chhe (6) buniyadi sabaq** yeh hain:

* **State kyun istemal hoti hai:** Terraform state is liye istemal karta hai taake system ki **pecheedgi (complexity) kam** ho, **performance (raftaar) behtar** ho, aur **remote state dekhne** aur **state-only resources** jaisi khaas sahuliyat mil sakein.
* **Teams ke liye markazi storage:** Jab aap teams ke sath kaam kar rahe hon, to state ko store karne ka ek **markazi (centralized) hal** hona intehai laazmi hai — aur yeh sahulat **Terraform backends** faraham karte hain.
* **Backend ka intekhab:** Terraform backends aam taur par **usi technology mein se chune jate hain jo teams pehle se istemal kar rahi hon** (jaise AWS par S3, GCP par GCS), ya phir **khaas Terraform CI/CD tools (TACOS)** ke istemal ke zariye.
* **State drift kya hai:** **State drift** us waqt hota hai jab aap ki **Terraform state** aap ke **asli duniya ke infrastructure** se mutabiqat nahi rakhti (match nahi karti).
* **Cross-project state access:** State ko **mukhtalif projects ke aar-paar** parha (access) ja sakta hai, jis se **ek project ke `outputs`** ko **doosre project** mein istemal karna mumkin ho jata hai.
* **State-only resources:** **State-only resources** aap ko is qabil banate hain ke aap zaroori data — maslan **waqt (time)** ya yahan tak ke **random numbers/passwords** — ko bilkul **Terraform ke apne tareeqe (Terraform-centric way)** se aur bina drift ke paida aur mehfooz kar sakein.