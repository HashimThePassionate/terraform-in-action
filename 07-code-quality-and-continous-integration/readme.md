# 7. Code Quality and Continuous Integration

Yeh chapter humein sikhata hai ke apna Terraform code saaf-suthra, mazboot aur ghaltiyon se paak kaise rakha jaye, aur phir uski jaanch (checking) ko aise automate kaise kiya jaye ke poori team be-khauf ho kar tezi se kaam kar sake.

### This Chapter Covers

Is poore chapter mein writer ne 6 bunyadi topics shamil kiye hain:

* **Learning from software development:** Software banane ki duniya ne pichle kai saalon mein jo tajurbe seekhe hain, unhein infrastructure manage karne mein kaise istemal kiya jaye.
* **Developing locally as a team:** Poori team ke sab members apne apne computer (local system) par aik hi aasan aur aik jaise tareeqe se kaise kaam karein.
* **Code quality tools:** Aise khaas tools jo code ki saaf-safai, tarteeb aur ghaltiyon ki checking karte hain.
* **Securing infrastructure:** Infrastructure ko kamzoriyon, ghalat settings aur security khatron se kaise mehfooz rakha jaye.
* **Automating chores:** Roz-marra ke chhote-mote aur baar-baar hone wale boriyat bhare kaam (chores) khud-ba-khud chalane ka nizam banana.
* **Ensuring quality automatically:** Aisa system banana jo har tabdeeli par khud check kare ke code ki quality achi hai ya nahi.

### Infrastructure As Code Aur Software Development Ka Rishta

Infrastructure as Code (IaC) ke bohat se fayde hain, lekin iska sab se bada fayda yeh hai ke is ki madad se hum kai dahaiyon (1950s se le kar aaj tak) ke software development ke tajurbon aur sabaq ko infrastructure sambhalne ke kaam par laga sakte hain.

Socho ke 1950s mein jab computers aur programming shuru hui thi, tab se ab tak yeh field itni zyada aage barh chuki hai ke usay lafzon mein bayan karna bhi mushkil hai. Sirf programming languages hi mazeed pechida (complex) aur taqatwar nahi huin, balkay un ke sath aane wale tools bhi bohat smart ho gaye hain. Is tarah un tools ki madad se mushkil aur bare kaamon ko bhi aasani se sambhala ja sakta hai.

Jab aap **Terraform** ya **OpenTofu** language mein code likh rahe hote hain, toh seedhi si baat hai ke aap **software bana rahe hote hain**. Aur aik acha, high-quality software banana koi bachon ka khel nahi hai—yeh aik zimmedari aur mehnat wala kaam hai. Is mushkil kaam ko aasan banane ke liye developers kuch khaas tools par bharosa karte hain:

* **Code linters:** Yeh aise tools hain jo aapke code ko dhyaan se parhte hain aur us mein chhupi ghaltiyan, kharab tareeqe ya aane wale masail pehle hi pakar lete hain. Bilkul jaise school mein teacher aapki copy par red pen se ghaltiyan mark karta hai.
* **Formatters:** Yeh code ko aik saaf, seedhi aur aik jaisi tarteeb mein sajate hain (spacing, lines, alignment waghera theek karna), taake har kisi ka likha code aik jaisa saaf dikhe.
* **Security scanners:** Yeh aise hifazati guard hain jo code mein security ke chhed ya kamzor settings dhoondhte hain taake koi hacker ya ghalti aapka nizam kharab na kar sake.

Terraform bhi isi software development ki duniya ka hissa hai, is liye yahan bhi bohat se tools maujood hain jo aapko behtar software banane mein madad dete hain.

### High-Quality Software Ki Pehchan

High-quality software asal mein hota kya hai? Yeh khud bohat bada topic hai, lekin aasan lafzon mein har ache aur high-quality software mein yeh **5 common khoobiyan** hoti hain jo project par kaam karna aasan aur khushgawar banati hain:

* **Maintenance aasan hoti hai:** Kyunke software tay-shuda standards aur best practices ko follow karta hai, is liye usay sambhalne aur theek rakhne mein zyada mehnat nahi lagti.
* **Naye features add karna aasan hota hai:** Kyunke code ka dhancha (structure) saaf aur mazboot hota hai, toh nayi cheez jorte waqt purana nizam nahi toot-ta.
* **Ghaltiyan daalna mushkil hota hai:** Kyunke pehle se safety nets (hifazati jaal, yaani automatic checks) maujood hote hain jo ghalti ko aage barhne se pehle hi rok lete hain.
* **Aam kaam chalana seedha hota hai:** Linting ya testing jaise roz ke kaam run karna developers ke liye aasan hota hai, kisi lambi yaad-dasht ki zaroorat nahi parti.
* **Documentation sahih, mukammal aur up-to-date hoti hai:** Jo code mein ho raha hai, wahi likha bhi hota hai, is liye samajhne wale ko bhatakna nahi parta.

Haan, shuru mein aisa high-quality software banane aur maintain karne mein thori zyada mehnat lagti hai (aur is poore chapter mein hum wahi mehnat aur tareeqa seekhenge). Lekin is shuruaati mehnat ka phal yeh milta hai ke aage chal kar us software ko banana, barhana aur istemal karna bohat aasan ho jata hai. Product managers jis baat se sab se zyada khush hote hain, woh yeh hai: **high-quality software mein aap lower-quality software ke muqable mein naye features zyada jaldi add kar sakte hain aur masail zyada tezi se theek kar sakte hain**, jis se poori team ki speed tez ho jati hai.

### Aik Real-World Misaal: Nayi Team Mein Pehla Hafta

Is baat ko bilkul apni aankhon ke samne dekhte hain. Tasawur karo ke aap ne abhi aik nayi company ya team join ki hai. Job par aapka pehla hafta hai, aur aapko aik Terraform module mein naya feature add karne ka task mila hai. Naye log jaise hote hain, aap khush aur pur-josh (excited) bhi hain aur thore ghabraye hue (nervous) bhi hain.

Ab do mukhtalif manzar (scenarios) dekhein:

* **Worst-case scenario (Sab se buri halat):** Maan lo team ne zaroori tools aur safeguards lagane ki zehmat hi nahi ki.
* Koi documentation nahi hai, is liye yeh samajhne ke liye ke cheezein kaise kaam kar rahi hain, aapko poora code shuru se aakhir tak khud parhna parta hai.
* Aapko pata toh hai ke quality control tools hote hain, lekin aapko unki commands yaad nahi rehtin aur har baar internet par dhoondhni parti hain.
* Ghaltiyan chhoot jana bohat aasan ho jata hai, aur agar koi ghalti nikal jaye toh ho sakta hai kisi aur ka chalta hua system toot (break) jaye.
* Jab aap Pull Request (PR) banate hain, toh review karne walon ko andaza hi nahi hota ke aapka code chalta bhi hai ya nahi. Woh asal kaam (functionality) ko nazar-andaz kar ke sirf formatting ki chhoti-moti baatein (jaise space ya line) point out karte rehte hain.
* Naya feature banana dimaghi bojh aur stress ban jata hai, aur aapke andar na confidence hota hai aur na koi hifazati sahara.


* **Best-case scenario (Achi aur tayyar team):** Khush-khabri yeh hai ke aapki nayi team ne thori mehnat kar ke developers ke liye kaam aasan banaya hua hai.
* Module ke baare mein tafseeli aur mukammal documentation maujood hai.
* Team ne **Make** naam ka aik tool istemal kiya hua hai jis mein sari aam commands pehle se save hain, taake aapko unhein yaad rakhne ya bar bar search karne ki zaroorat na pare.
* Team ke paas kai quality control tools hain jo aapki ghaltiyan foran pakar lete hain—aur aik aisa tool bhi hai jo seedha Git ke sath jur jata hai taake code commit karne se pehle aap woh checks chalana bhool na jayein.
* Kaam shuru karna aasan hai, aur safeguards ki wajah se aapko apne banaye kaam par poora bharosa (confidence) hota hai.
* Jab aap PR banate hain, toh yeh sare quality controls khud-ba-khud chalte hain aur unka nateeja team ko dikha dete hain. Agar koi aik test bhi fail ho jaye, toh aapka PR usi waqt block ho jata hai.

Is chapter mein hum woh tamam practices, systems aur tools step-by-step seekhenge jo aapki team ko usi high-performing level tak le ja sakte hain. Hum dekhenge ke software development tools (jaise **Make**) ki madad se commands ko alag-alag systems par aik jaisa (standardize) kaise banaya jaye, built-in Terraform commands aur third-party quality control systems se standards aur best practices kaise lagoo ki jayein, aur aakhir mein PR ko automatically run aur validate kar ke yeh kaise yaqeeni banaya jaye ke modules hamesha sab se behtareen quality ke hon.

---

# 7.1 Continuous Integration Practices

**Continuous Integration (CI)** software development ki duniya se aane wala aik nihayat aham sabaq hai. Writer apna tajurba batata hai ke Terraform seekhne wale naye logon ke sath taqreeban har training session aur baat cheet mein yeh topic zaroor samne aata hai.

Aasan lafzon mein **CI** aik aisi practice hai jis mein teams apna kaam project ki main line mein aasani se aur baqaida (regularly) merge kar sakti hain, aur isi wajah se woh yeh kaam bohat baqaida karti rehti hain. Aisa karne ke liye teams code quality check karne wale tools use karti hain, aur aksar un tools ko aik **gate** (darwaze ya check-post) ki tarah laga deti hain—yani jab tak checks pass na hon, code andar merge nahi ho sakta.

**Real-world example:** GitHub par laakhon open source projects maujood hain. Un mein se bohat se projects ke andar apne test suites bane hote hain, aur woh **GitHub Actions** use karte hain taake jab bhi koi shakhs PR banaye, woh test suites khud-ba-khud chal jayein. Agar tests pass na hon, toh code merge nahi hota. Bilkul yahi practices hum apne Terraform development mein bhi la sakte hain taake hamare code ki quality behtar ho aur doosre logon ke liye hamare modules par kaam karna aasan ban jaye.

**Figure 7.1 (CI workflow)** mein is poore safar ka naqsha dikhaya gaya hai. Yeh tasweer 5 main boxes aur teeron (arrows) ki madad se dikhati hai ke code likhne se le kar merge hone tak ka safar kaise chalta hai:

<div align="center">
  <img src="./images/7.1.png" width="600"/>
</div>

* **Develop Features `-->` Push Changes:** Sab se pehle developer apni machine par naya feature ya code likhta hai, aur phir usay central repository (push) par bhej deta hai.
* **Push Changes `-->` Run Automated Tests:** Jaise hi code push hota hai, automated tests (khud-ba-khud chalne wali jaanch) shuru ho jaate hain.
* **Agar Tests Fail Hon (`Run Automated Tests` `-->` `Fix Errors` `-->` `Push Changes`):** Agar automated tests mein koi ghalti pakri jaye, toh flow wapas peeche ghoomta hai—developer ghaltiyan theek (Fix Errors) karta hai aur tabdeelian dobara push karta hai.
* **Agar Tests Pass Hon (`Run Automated Tests` `-->` `Review`):** Jab sab tests pass ho jayein, tabhi kaam insaan (team member) ke paas review ke liye jata hai.
* **Agar Reviewer Tabdeeli Mange (`Review` `-->` `Request Changes` `-->` `Push Changes`):** Agar reviewer ko koi cheez pasand na aaye ya behtar karni ho, toh woh "Request Changes" bhejta hai, jis se developer wapas ghalti/tabdeeli sudhar kar dobara push karta hai (aur phir tests dobara chalte hain).
* **Agar Sab Theek Ho (`Review` `-->` `Approve` `-->` `Merge`):** Jab reviewer Approve kar de, toh aakhir mein woh code main project mein Merge ho jata hai.



Lekin aik zaroori baat samajh lein: **CI jitna bhi aham ho, yeh poori kahani nahi hai.** Haqeeqat mein CI aik lambe safar ka **aakhiri nateeja (end result)** hai. **Jenkins, GitHub Actions, GitLab Pipelines, CircleCI**, aur is tarah ke beshumar CI systems akelay apne dum par kuch khaas nahi kar sakte. Unka bunyadi kaam sirf un tests ko chalana hai jo teams ne khud apne projects mein likhe hain, ya un third-party tools ko chalana hai jo software quality ke liye banaye gaye hain.

Doosre lafzon mein, jab tak team apne project mein aik sahih **code quality system** na bana le, tab tak woh CI istemal hi nahi kar sakti. Jab tak tests likhe hi nahi gaye, unhein automate kaise kiya ja sakta hai? Aur jo bane-banaye (off-the-shelf) code quality software milte hain, unhein bhi pehle configure (set up) karna parta hai. Isi wajah se is chapter mein hum donon cheezein seekhenge: pehle code quality tools aur best practices enforce karne ka tareeqa, aur phir aakhir mein CI systems ke zariye unhein automatically chalane ka tareeqa.

Aik bohat aam ghalat-fehmi ko yahin door kar lein: **CI ka matlab sirf yeh nahi hai ke "hum code merge karne se pehle tests chalate hain."** Language koi bhi ho, CI ka asal maqsad yeh hai ke naye features ko project ke main build mein **baqaida (regularly) shamil (integrate) kiya jaye**. Har team ke nataaij alag ho sakte hain, lekin sab se high-performing teams aam tor par rozana kai (multiple) tabdeelian apne project mein integrate karti hain.

> **Note:** Agar aap pehle se software developer hain, toh section 7.1 ke concepts aapke liye jaane-pehchane honge. Lekin agar aap systems ya operations background se aa rahe hain, toh shayad yeh baatein aap pehli baar sun rahe hon. Jo log Git, source control management, PRs, aur code reviews mein pehle se comfortable hain, woh isay revision samajh sakte hain ya seedha section 7.2 par ja sakte hain.

# 7.1.1 Source Control Management

Shayad aik sab se bari cheez jise zyada tar teams mamooli (for granted) samajh leti hain, woh unka **SCM (Source Control Management)** system hai. Zyada tar logon ke liye yeh ya toh **GitHub** hota hai ya **GitLab**.

Bunyadi tor par in systems ka kaam projects ka source code mehfooz (store) rakhna hai, lekin aaj ke daur mein yeh sirf code rakhne ki almaari nahi rahe—yeh is se kahin zyada kaam karte hain:

* Bohat se SCMs mein apna **action runner** bana hota hai, jo automated testing aur automation chalane ke kaam aata hai.
* In mein aksar **issue trackers** (kaam aur bugs ki list rakhne ka nizam) bhi shamil hote hain.
* Sath hi **security scanning** jaise izafi hifazati features bhi andar hi mil jate hain.

Terraform us waqt bana jab SCM systems pehle hi poori industry mein aam ho chuke thay. Iske ilawa aaj hum aise daur mein hain jahan **git** version control system poori duniya mein source control ka *de facto standard* (bina kisi qanooni hukam ke har kisi ka mana hua bunyadi standard) ban chuka hai. Isi wajah se Terraform ke bohat se systems—maslan **module registries**—isi soch aur mafroozay (assumption) par kaam karte hain ke aap inhi mashhoor SCMs mein se koi istemal kar rahe hain.

## 7.1.2 Branching and PRs

Har bade version control system mein **branching** ki sahulat hoti hai, aur yeh CI ka nihayat aham purza hai. Chapter 1 mein hum ne OpenTofu aur Terraform ka rishta samjhane ke liye **forks** ka zikr kiya tha. Kai lihazon se **branches** ko *miniforks* (chhote forks) samjha ja sakta hai: yeh development ki main branch ki aarzi (temporary) copies hoti hain taake developers bina kisi aur ke kaam ko chehre, alag-thalag (isolation mein) apni tabdeelian bana sakein. Bas fork se farq yeh hai ke branch wala code aam tor par wapas main line mein merge (jod) diya jata hai.

Kisi active (chalte) project mein yeh kaam din mein darjanon baar ho sakta hai: branches banti hain, un mein kaam hota hai, aur phir aam practice ke mutabiq woh ya toh merge ho jati hain ya khatam (destroy) kar di jati hain. Aik branch se doosri branch mein code merge karne ke is amal ko **PR (Pull Request)** kaha jata hai. Isay Pull Request is liye kehte hain kyunke yeh developer ki taraf se main project ko aik darkhwast hoti hai ke uski tajweez ki hui tabdeelion ko apne andar kheench (pull) le.

**Figure 7.2 (Git branching)** mein is poori kahani ko rail ki patriyon (lines) ki tarah dikhaya gaya hai. Yahan 4 horizontal lines (branches) hain—`main`, `enable_ssl`, `add_logging`, aur `autoscalling` (tasweer mein yahi exact label likha hai)—aur un par har thos (solid) dot aik commit hai jabke khokhla (white) dot aik merge commit hai:

<div align="center">
  <img src="./images/7.2.png" width="600"/>
</div>

* **Shuruaat (`main` branch par `0-69fb529`):** Yeh main line ka pehla dikhaya gaya bunyadi commit hai jahan sab kuch shuru hota hai.
* **Do alag branches ka nikalna:** Isi `0-69fb529` point se aik hi waqt mein 2 alag branches nikalti hain—`enable_ssl` aur `add_logging`—taake do kaam alag-alag chal sakein.
* **`enable_ssl` par pehla kaam:** Is branch par developer 2 commits karta hai (`1-cd717ac` aur `2-3693d9e`), aur phir yeh branch chalte hue aage intezar karti hai jab tak doosre kaam chalte hain.
* **`add_logging` ka mukammal aur merge hona:** Doosri taraf `add_logging` branch par 3 commits hote hain (`3-afa7287`, `4-ffc185a`, aur `5-d7382f8`), aur phir yeh branch upar mur kar `main` ke andar pehle khokhle (white) merge dot par jud jati hai.
* **`autoscalling` ka banna aur merge hona:** Jaise hi `add_logging` merge ho kar `main` mein shamil hoti hai, usi naye `main` point se `autoscalling` branch neeche nikalti hai. Is par 2 commits hote hain (`7-88eeca3` aur `8-823699d`), aur phir yeh bhi upar `main` ke doosre khokhle merge dot par wapas merge ho jati hai.
* **`enable_ssl` ko taza (up-to-date) karna:** Kyunke is dauran `main` mein do naye features aa chuke thay, is liye `main` ke us doosre khokhle merge dot se aik line neeche `enable_ssl` par aati hai (wahan aik khokhla merge dot banta hai). Is ka matlab hai ke `enable_ssl` ne `main` ki taza tabdeelian apne andar shaamil kar li hain.
* **Aakhiri commit aur final merge:** Is ke baad `enable_ssl` par aik aur commit (`11-84d2efb`) hota hai, aur aakhir mein yeh poori branch upar mur kar `main` ke teesre (aakhiri) khokhle merge dot par merge ho jati hai.



Is branching model ke kaam karne ke liye zaroori hai ke aik **main branch** ho jis par poori team raazi ho ke sab usi ki bunyad par kaam karenge. Yeh branch aksar SCM par hi store hoti hai. **Real-world example:** **OpenTofu** walay apni `main` branch OpenTofu repository ke andar rakhte hain, jo GitHub ki OpenTofu organization mein maujood hai. Us `main` branch mein woh tamam features hote hain jo mukammal aur agli release ke liye tayyar hain. Jab developers naye features banate hain, toh woh PR open karte hain, aur manzoori milne par woh tabdeelian `main` branch mein merge ho jati hain.

**Figure 7.3 (Pull request)** mein GitHub par aik asli Pull Request ki screen dikhayi gayi hai, jis ke har hisse ka matlab aise hai:

<div align="center">
  <img src="./images/7.3.png" width="600"/>
</div>

* **Upar ka title aur status:** Title hai `Update Documentation with more examples #4`, aur neeche hara (green) `Open` badge batata hai ke yeh PR abhi khuli hai. Sath likha hai ke `tedivm` chahta hai ke 1 commit ko `documentation_updates` branch se `main` branch mein merge kiya jaye.
* **Tabs ki patti:** Screen par 4 tabs dikhte hain—`Conversation 0` (baat cheet), `Commits 1` (is PR mein shamil commits), `Checks 4` (automated checks ka tab), aur `Files changed 1` (kitni files badli hain).
* **Author ka comment aur commit ki detail:** Box mein likha hai `tedivm commented 1 minute ago`: `"This PR is a documentation update."` Neeche commit line mein `Update Documentation with more examples`, hara `Verified` badge, aur commit ID `b858524` nazar aa raha hai.
* **Branch par mazeed push ka paigham:** Likha hai ke mazeed commits shamil karne ke liye `tedivm/terraform-aws-example` repository ki `documentation_updates` branch par push kiya ja sakta hai.
* **Sab se aham — Automated merge status box (neeche hara box):**
* Pehli line par hare tick ke sath likha hai `All checks have passed` (`10 successful checks`, aur sath `Show all checks` ka link) — yani sari automated jaanch kamyab rahi. (Upar tab mein `Checks 4` aur neeche `10 successful checks` dono is screen par isi tarah dikhaye gaye hain.)
* Doosri line par hare tick ke sath likha hai `This branch has no conflicts with the base branch` (`Merging can be performed automatically.`) — yani code ka koi aapsi takrao (conflict) nahi hai.
* Neeche hara button `Merge pull request` hai, aur uske barabar mein GitHub Desktop ya command line instructions dekhne ke links maujood hain.





Yeh branching aur PR wala model humein aik zabardast mauqa deta hai. Jab PR banti hai, toh developers ko tabdeelion ka jaiza (review) lena parta hai ke woh sahih aur munasib hain ya nahi. Is kaam ko bohat aasan banane ke liye hum PR ke andar hi **quality control tests** jor sakte hain. Chapter ke aakhir tak aapko ache se samajh aa jayega ke kaun se quality controls dalne hain aur kaise dalne hain.

## 7.1.3 Code Reviews

Jab aik baar PR ban jati hai, toh developers ko faisla karna hota hai ke naya code andar (pull) liya jaye, tabdeelion ki darkhwast (request changes) ki jaye, ya tajweez shuda feature ko seedha reject kar diya jaye. Yahan **code reviews** ka asal kirdar shuru hota hai. SCMs ke andar hi PR ke sath code review ka system bana hota hai—yani aap PR accept/reject kar sakte hain, aur code ki kisi khaas line ko highlight kar ke usi jagah (inline) comment likh sakte hain taake PR banane wale author ki rehnumai ho aur woh aik qabil-e-qabool PR bana sake.

Code reviews har programming language mein hote hain. Lekin jab aap **Terraform code** review kar rahe hon, toh **3 cheezon** par khaas dhyan dena chahiye:

* **Security:** Security har software project ke liye aham hoti hai, lekin Terraform mein is ki ahmiyat aur foriyat (urgency) bohat zyada barh jati hai. Wajah seedhi hai: Terraform ka code **seedha asli (literally) infrastructure ko control karta hai**. Agar kisi ne buri niyyat se (maliciously) code badal diya, toh bohat khatarnak nataaij nikal sakte hain. Aur sirf jaan-boojh kar hi nahi, koi anjane mein (accidentally) bhi kisi resource ko aise ghalat configure kar sakta hai ke aapka nizam insecure (gheyr-mehfooz) ho jaye. Halan ke kuch misconfigurations pakarne ke automated tareeqe maujood hain (jo is chapter mein aage aayenge), phir bhi reviewers ko security zehan mein rakh kar code parhna chahiye taake woh cheezein pakri jayein jo scanner se chhoot sakti hain.
  * **Real-world misal (AWS RDS):** Isi wajah se code review asal mein *control hone wale infrastructure ki configuration ka review* bhi hota hai. Is ke liye ho sakta hai aapko khud documentation parhni pare taake system ki kamzoriyan samajh sakein jin par nazar rakhni hai. Bohat aasan misal: **AWS Relational Database Service (RDS)** par kaam karte waqt koi shakhs database ko ghalat subnet mein daal sakta hai ya backups lagana bhool sakta hai. Is tarah ki ghaltiyan automated systems ke liye pakarna mushkil hota hai—yeh is baat par depend karta hai ke reviewer ko khud us infrastructure ki salaahiyaton (capabilities) aur zarooriyaat (requirements) ki samajh ho jo configure aur program kiya ja raha hai.


* **Best practices and consistency:** Security ke muqable mein yeh thora kam sanjeeda masla hai, magar phir bhi bohat zaroori hai. Har team waqt ke sath apna style, naming conventions (naam rakhne ke qawaaid), aur andarooni zuban bana leti hai. Woh style chahe jaisa bhi ho, **usay us module ke andar bhi yaksan (consistent) hona chahiye aur team ke baqi modules ke sath bhi milta-julta hona chahiye**.
* **Comments and documentation:** Aakhiri lekin barabar ka aham hissa documentation hai. Hamari industry ki bad-qismat haqeeqat yeh hai ke developers aksar documentation ko nazar-andaz kar dete hain. Terraform ke system mein bohat se tools maujood hain jo variable descriptions aur doosri Terraform cheezon se documentation banana aasan karte hain (hum inhein aage discuss karenge), **lekin woh descriptions likhni toh kisi insaan ko hi parti hain**. Chahe yeh kaam thora boriyat bhara (tedious) lage, achi documentation aapke modules ko unke users ke liye bohat zyada qeemti (valuable) banati hai. Iske ilawa ache comments aapke aur aapke teammates ke liye mustaqbil mein code badalna aasan karte hain. **Aik sunehri ishara:** Agar kabhi code review karte waqt aapko author se poochna pare ke yeh line kaise ya kyun kaam kar rahi hai, toh yeh saaf ishara hai ke wahan code ke andar hi woh baat aik **comment** ki shakal mein likhi honi chahiye.

Toh yeh woh baatein hain jo aapko review *karni* chahiye. Ab aik minute ruk kar dekhte hain ke kya cheezein review *nahi* karni chahiye: **agar kisi cheez ki testing automate ho sakti hai, toh usay automate kar dein**, aur phir apne CI systems par bharosa karein ke woh usay aapke liye test karenge. Is chapter ke aakhir tak aapko iski achi samajh aa jayegi—aur jab aap aisa kar lenge, toh developers aazad ho kar sirf un cheezon par tawajjah de payenge jo automate nahi ho saktin.

Document ki exact formatting test ki ja sakti hai, aur yeh bhi ke code chalta hai ya tests pass hote hain ya nahi. Is chapter ka aik bada hissa yahi batata hai ke yeh automation kaise lagani hai. Reviewers ke dimaghi bojh (*cognitive load*) ko kam karne ka yeh aik bunyadi tareeqa hai, taake code review tez aur aasan ho sake.

> **Tip:** Agar koi cheez automatically review ho sakti hai—jaise code ki formatting ya security vulnerabilities ka jaiza—toh uske liye automation par bharosa karein aur developers ko farigh rakhein taake woh un baaton par tawajjah dein jo asal mein aham hain.

Naye tests likhne aur quality checks ko automate karne par jo waqt lagta hai, woh aakhir-kaar code reviews ke dauran bach jata hai—aur aage chal kar outages (system ki bandish) aur incidents ke kam hone se bhi bohat waqt bachta hai jo warna poori team ka waqt masail hal karne mein zaya kar dete hain.

---

# 7.2 Local Development

Kisi bhi naye feature ko main codebase mein shamil (integrate) karne se pehle usay likhna parta hai. Agar hum waqai **CI (Continuous Integration)** par amal karna chahte hain—jahan teams rozana kai naye features apne main code mein jorti rehti hain—toh humein yeh yaqeeni banana hoga ke developers apne computer (local system) par **development aur testing nihayat aasani se** kar sakein. Ek misali (ideal) duniya mein tests aur quality checks chalana itna aasan hona chahiye ke woh developer ki aadat (*second nature*) ban jaye, bilkul waise hi jaise saans lena ya keyboard par type karna.

Is poore section mein hamari tawajjah usi **local development** par hai. Halan ke shuruaat mein hamara focus local machine par kaam karne ka hai, lekin yahi kaam aage is chapter mein hone wali **automatic testing (CI automation)** ki bunyad banega. Aik bohat zaroori usool samajh lo: **aapke testing aur development environments jitna zyada ho sake ek jaise (match) hone chahiye.** Agar developer ke laptop ka mahaul aur automated testing server ka mahaul alag-alag ho jaye, toh is farq (divergence) ki wajah se ghaltiyan chhup kar aage nikal sakti hain. Isi liye hum developer aur uske nazarie (perspective) se shuru kar rahe hain. Is section mein hum seekhenge ke bina bohat zyada izafi mehnat ke apne sare modules mein woh hifazati jaal (*safety nets*) kaise lagaye jayein.

## 7.2.1 Standardizing And Bootstrapping With Software Templates

Development ko aasan banane ka sab se pehla qadam yeh hai ke apne projects ko pehle din se hi ek saaf-suthra dhancha (**structure**) dein aur quality-control ke sare tools shuru mein hi configure kar dein. Jab tools set up karne ka bojh kam hota hai, toh is baat ka imkaan bohat barh jata hai ke team un tools ko waqai istemal karegi.

In tools ko samajhne aur set up karne mein bohat mehnat lagti hai, aur phir inke gird CI pipelines banane mein aur zyada mehnat lagti hai. Isi wajah se aksar dekha gaya hai ke teams in mein se kai qeemti tools ko chhor (skip) deti hain, halan ke woh bohat zyada fayda dete hain. Lekin haqeeqat yeh hai ke **in configurations aur pipelines ka bohat bada hissa alag-alag projects mein bilkul nahi badalta.** Teams ko har baar zero se (scratch se) shuru karne ki zaroorat nahi hoti—woh apne projects shuru karne ke liye **templates** (bane-banaye sanche) istemal kar sakti hain.

Template se naya project shuru (**bootstrapping**) karna koi nayi baat nahi hai. Bohat se software frameworks pehle se aise tools ke sath aate hain jo zaroori bunyadi code (**boilerplate**) pehle se tayyar kar dete hain. **Real-world misal:** Jin developers ne **React** framework par kaam kiya hai, woh shayad **`create-react-app`** tool se waqif hon—aur yeh sirf ek misal hai, aise beshumar tools maujood hain. Bilkul shuru se project banana seekhne ke liye toh bohat acha tajurba hai, lekin jab aapko teesri, chauthi aur paanchvi baar wahi kaam karna pare toh yeh sakht boriyat bhara (tedious) ban jata hai. Har baar haath se set up karte waqt kisi zaroori step ko bhool jana ya ghalat configuration kar dena bhi bohat aasan hai. Iske ilawa waqt ke sath alag-alag teams ke projects ek doosre se kaafi mukhtalif (diverge) ho jate hain, jis se mil kar kaam karna (collaboration) mushkil ho jata hai.

Shared template banane ka sab se aasan tareeqa yeh hai ke ek repository banai jaye jis mein sara boilerplate code rakha ho, aur phir jab naya project shuru karna ho toh uska data nayi repository mein copy kar liya jaye. Mashhoor SCM platforms mein iske liye bane-banaye features bhi hote hain, jaise **GitHub Template Repositories**, jin ki madad se aap kisi maujooda template se seedhi apni nayi repository bana sakte hain. Shuruaat ke liye yeh bilkul zabardast qadam hai.

Lekin aahista-aahista aapke templates mazeed pechida (complex) ho sakte hain. Shayad aap un mein user ke liye options dalna chahein ya aise alfaaz (strings) shamil karna chahein jo khud-ba-khud taiyaar hon. Sirf repository copy karne ki soorat mein developers ko khud andar ja kar kuch cheezein haath se badalni parti hain, jaise project ka naam. Jab aap is marhale par pohanch jayein, toh zyada taqatwar template tools istemal karne ka waqt aa jata hai.

Aise tools mein sab se mashhoor [Cookiecutter](https://cookiecutter.readthedocs.io/en/stable//) hai. Yeh ek open source project hai jo zyada tar systems par aasani se install ho jata hai aur templates se naye projects banane ke kaam aata hai. Iski sab se bari taqat yeh hai ke template banane wale log apne templates mein **logic** (shartein aur faisle) daal sakte hain. Misal ke tor par, template banane wala Cookiecutter chalane wale user se pooch sakta hai ke project ka naam aur license kya rakhna hai, aur naya project ban kar aayega toh woh naam aur license us mein pehle se bhara hua hoga.

Iska ek aur zabardast istemal project ke mutabiq khaas configuration files banana hai. Is chapter mein aage hum **`TFLint`** naam ka ek tool parhenge, jise alag-alag cloud providers ke liye alag plugins chahiye hote hain. Cookiecutter ke zariye aap user se pooch sakte hain ke woh kaunsa provider istemal kar raha hai, aur uske jawab ki bunyad par sirf wahi configuration likhi jayegi. Is chapter ke tamam tools Terraform modules ke liye istemal ho sakte hain—jin mein Terraform root modules aur workspaces bhi shamil hain.

**Listing 7.1 Cookiecutter template example**

Yeh file Cookiecutter template repository ke andar `.tflint.hcl` ki template file ki shakal mein rakhi jati hai. Isay seedha Terraform ya terminal se run nahi kiya jata, balkay jab Listing 7.2 ki `cookiecutter` command chalayi jati hai toh Cookiecutter user ke jawabon ki bunyad par isay parh kar naye project folder mein asli `.tflint.hcl` file banata hai.

**Project Structure**
```text	
terraform-cookiecutter-template/          <-- Template repository (Git repo)
├── cookiecutter.json                      <-- Prompts/defaults (project_slug, aws_region, etc.)
├── hooks/
│   └── post_gen_project.py                <-- Optional: cleanup/init hooks after generation
└── {{ cookiecutter.project_slug }}/       <-- Rendered output folder name
    ├── .tflint.hcl                        <-- Template file (rendered into real .tflint.hcl)
    ├── providers.tf
    ├── variables.tf
    ├── main.tf
    └── outputs.tf
```

```hcl
plugin "terraform" { #A
  enabled = true
  preset  = "all"
}

{% if cookiecutter.__short_primary_provider == "aws" %} #B
plugin "aws" {
    enabled = true
    version = "0.29.0"
    source  = "github.com/terraform-linters/tflint-ruleset-aws"
}
{% endif %}

{% if cookiecutter.__short_primary_provider == "gcp" %} #C
plugin "google" {
    enabled = true
    version = "0.27.0"
    source  = "github.com/terraform-linters/tflint-ruleset-google"
}
{% endif %}

{% if cookiecutter.__short_primary_provider == "azurerm" %} #D
plugin "azurerm" {
    enabled = true
    version = "0.25.1"
    source  = "github.com/terraform-linters/tflint-ruleset-azurerm"
}
{% endif %}

#A Since we always want this enabled it is listed without any conditional statements.
#B This block only shows up if we're using the AWS Provider.
#C This block only shows up if we're using the GCP Provider.
#D This block only shows up if we're using the AzureRM Provider.
```

**Har line ka aasan matlab:**

* **`plugin "terraform" { #A`:** Yeh `TFLint` ka bunyadi Terraform plugin block shuru karta hai; is par koi shart (`if`) nahi lagayi gayi kyunke yeh har project mein hamesha chahiye hota hai.
* **`enabled = true`:** Iska matlab hai ke yeh plugin chalu (on) rakha jaye.
* **`preset  = "all"`:** Yeh Terraform ke tamam built-in checking rules (sari recommendations) chalu kar deta hai.
* **`}`:** `terraform` plugin block ko band karta hai.
* **`{% if cookiecutter.__short_primary_provider == "aws" %} #B`:** Yeh Cookiecutter (Jinja2) ki shart hai; agar user ne primary provider AWS chuna ho tabhi iske andar ka block aakhiri file mein shamil hoga.
* **`plugin "aws" {`:** AWS ke liye khaas TFLint plugin block shuru karta hai.
* **`enabled = true`:** AWS plugin ko chalu karta hai.
* **`version = "0.29.0"`:** AWS plugin ka exact version fix karta hai taake sab ke paas ek jaisa version chale.
* **`source  = "[github.com/terraform-linters/tflint-ruleset-aws](https://github.com/terraform-linters/tflint-ruleset-aws)"`:** Batata hai ke yeh AWS ruleset plugin GitHub par kis address se download karna hai.
* **`}`:** `aws` plugin block ko band karta hai.
* **`{% endif %}`:** AWS wali shart yahan khatam hoti hai.
* **`{% if cookiecutter.__short_primary_provider == "gcp" %} #C`:** Bilkul upar jaisi shart, lekin sirf tab chalti hai jab user ne Google Cloud (GCP) chuna ho.
* **`plugin "google" {`:** GCP ke liye `google` plugin block shuru karta hai.
* **`enabled = true`:** Google plugin ko chalu karta hai.
* **`version = "0.27.0"`:** Google plugin ka exact version batata hai.
* **`source  = "[github.com/terraform-linters/tflint-ruleset-google](https://github.com/terraform-linters/tflint-ruleset-google)"`:** Google ruleset plugin ka GitHub address batata hai.
* **`}`:** `google` plugin block ko band karta hai.
* **`{% endif %}`:** GCP wali shart khatam hoti hai.
* **`{% if cookiecutter.__short_primary_provider == "azurerm" %} #D`:** Sirf tab chalta hai jab user ne Microsoft Azure (`azurerm`) provider chuna ho.
* **`plugin "azurerm" {`:** Azure ke liye `azurerm` plugin block shuru karta hai.
* **`enabled = true`:** Azure plugin ko chalu karta hai.
* **`version = "0.25.1"`:** Azure plugin ka exact version batata hai.
* **`source  = "[github.com/terraform-linters/tflint-ruleset-azurerm](https://github.com/terraform-linters/tflint-ruleset-azurerm)"`:** Azure ruleset plugin ka GitHub address batata hai.
* **`}`:** `azurerm` plugin block ko band karta hai.
* **`{% endif %}`:** Azure wali shart khatam hoti hai.

(Aur neeche di gayi `#A` se `#D` tak ki lines book ki taraf se samjhane ke liye likhi gayi wazahat hain, jo asli template file mein nahi hotin.)

Is chapter mein hum bohat se tools ki configuration dekhenge. Aakhiri nateeja dekhna aasan banane aur aapko apna template shuru karne ke liye ek bunyad dene ke liye writer ne ek Cookiecutter template bana kar usay **`TerraformInDepth`**[https://github.com/TerraformInDepth/](https://github.com/TerraformInDepth/) GitHub organization par open source kar diya hai. Yeh template [terraform-module-cookiecutter](https://mng.bz/OBMn) repository mein maujood hai aur isay seedha Cookiecutter se call kiya ja sakta hai. Aap chahein toh isay apni organization mein fork kar ke apni zaroorat ke mutabiq badal bhi sakte hain.

> **Note:** `terraform-module-cookiecutter` ek chalta hua (active) open source project hai jis mein chapters 8 aur 9 ke features bhi shamil hain. Jab aap neeche wali command chalayenge, toh asli sawalat aur output yahan dikhaye gaye output se thore mukhtalif ho sakte hain. Lekin is chapter ka maqsad sirf kisi maujooda project ka demo dena nahi hai, balkay yeh sikhana hai ke aap apna template khud kaise banayein—is liye sath-sath follow kar ke apna starting template khud taiyaar karein.

**Listing 7.2 Calling Cookiecutter with terraform-module-cookiecutter**

Yeh commands terminal mein us parent folder (directory) ke andar chalani hain jahan aap apna naya Terraform module folder banana chahte hain.

```bash
$ cookiecutter gh:TerraformInDepth/terraform-module-cookiecutter #A
  [1/6] name (): terraform-aws-test-module #B
  [2/6] Select license
    1 - All Rights Reserved
    2 - MIT license
    3 - BSD license
    4 - Apache Software License 2.0
    5 - GNU General Public License v3
    Choose from [1/2/3/4/5] (1):
  [3/6] author (): Robert Hafner
  [4/6] primary_provider (hashicorp/aws):
  [5/6] provider_min_version (5.0):
  [6/6] private_registry_url (): #C
$ ls -1a terraform-aws-test-module #D
.
..
.checkov.yml
.github
.gitignore
.opentofu-version
.pre-commit-config.yml
.terraform-docs.yml
.terraform-version
.tflint.hcl
LICENSE
README.md
main.tf
makefile
outputs.tf
providers.tf
variables.tf

#A Here we call the CookieCutter command pointing at the template on Github.
#B CookieCutter asks us questions to fill in for the template.
#C Since we're not using a private registry this is left blank.
#D Now we run "ls" to list all the generated files.
```

**Har line aur output ka aasan matlab:**

* **`$ cookiecutter gh:TerraformInDepth/terraform-module-cookiecutter #A`:** Terminal mein Cookiecutter chalaya gaya hai aur `gh:` shortcut ke zariye seedha GitHub ki `TerraformInDepth/terraform-module-cookiecutter` repository ko template ke tor par istemal kiya ja raha hai.
* **`[1/6] name (): terraform-aws-test-module #B`:** 6 sawalon mein se pehla sawal — project ya module ka naam poocha gaya, jis ke jawab mein `terraform-aws-test-module` type kiya gaya (isi naam ka folder banega).
* **`[2/6] Select license` aur options `1` se `5`:** Doosre sawal mein 5 licenses ki list di gayi (`All Rights Reserved`, `MIT license`, `BSD license`, `Apache Software License 2.0`, `GNU General Public License v3`).
* **`Choose from [1/2/3/4/5] (1):`:** Bracket mein `(1)` default choice hai; yahan kuch type na karne (Enter dabane) ka matlab option `1` (`All Rights Reserved`) chun liya gaya.
* **`[3/6] author (): Robert Hafner`:** Teesre sawal mein project banane wale author ka naam `Robert Hafner` likha gaya.
* **`[4/6] primary_provider (hashicorp/aws):`:** Chauthe sawal mein default provider `hashicorp/aws` hai; khali chorne par wahi accept ho gaya.
* **`[5/6] provider_min_version (5.0):`:** Paanchwein sawal mein provider ka kam se kam version default `5.0` accept kar liya gaya.
* **`[6/6] private_registry_url (): #C`:** Chhatte sawal mein private module registry ka URL poocha gaya; kyunke yahan private registry nahi istemal ho rahi, is liye isay khali chor diya gaya.
* **`$ ls -1a terraform-aws-test-module #D`:** Ab `ls -1a` command se naye bane folder ke andar sari files (hidden dots wali files samet, har line par ek naam) dikhayi gayi hain.
* **`.` aur `..`:** Linux/Unix directories mein mojooda folder (`.`) aur us se upar wale parent folder (`..`) ke nishan hote hain.
* **`.checkov.yml`:** Security scanner tool Checkov ki configuration file.
* **`.github`:** Folder jis mein GitHub Actions (CI workflows) aur GitHub se jurri settings rakhi jati hain.
* **`.gitignore`:** Batati hai ke kaun si files Git mein push nahi karni (jaise local temporary files).
* **`.opentofu-version`:** OpenTofu ka konsa version is project mein chalega, yeh batane wali file.
* **`.pre-commit-config.yml`:** Pre-commit hooks ki configuration file.
* **`.terraform-docs.yml`:** Automatic documentation banane wale tool Terraform Docs ki config file.
* **`.terraform-version`:** Terraform ka konsa version is project mein chalega, yeh batane wali file.
* **`.tflint.hcl`:** TFLint linter ki config file (jo Listing 7.1 wale template se bani hai).
* **`LICENSE`:** Sawal 2 mein chune gaye license ki text file.
* **`README.md`:** Module ki documentation wali main file.
* **`main.tf`, `outputs.tf`, `providers.tf`, `variables.tf`:** Terraform module ki standard bunyadi code files.
* **`makefile`:** Tamam commands ko aasan tareeqe se store aur run karne wali file.

Halan ke is chapter ki misalein aur yeh Cookiecutter template shuru karne ke liye bohat acha hai, phir bhi yeh kaafi aam (generic) hain. Jaise-jaise aap aur aapki team Terraform ke sath aage barhegi, aapki apni pasand aur tareeqe banenge. Aapko apni team ki zarooraton aur systems ka bhi khayal rakhna hoga. **Real-world misal:** Agar aapko pata hai ke aapki team ka har shakhs apne modules **`Artifactory`** ko module registry ke tor par istemal kar ke publish karta hai, toh aap us publish pipeline ko seedha apne template ke andar hi shamil karna chahenge.

## 7.2.2 Repeatable Tasks With Makefiles

Teams zyada quality-control tools apnane se is liye bhi peeche hat jati hain kyunke aise tools ki taadad bohat zyada hai. Sirf is ek chapter mein hi hum ek darjan se zyada (12+) nayi commands seekh rahe hain. Yeh bohat zyada commands hain, aur kisi bhi insaan se yeh umeed rakhna ghalat hai ke woh in sab ko zubaani yaad rakhe. Iske bajaye hum **`Make`** naam ka tool istemal karte hain taake yeh sari commands ek jagah save kar di jayein aur aasani se chalayi ja sakein.

> **Note:** Is chapter ke dauran yeh `makefile` baar-baar barhti aur phailti jayegi. Chapter ke aakhir tak aapke paas ek hi badi `makefile` hogi jis mein hamari sari commands maujood hongi. Agar aap usay poora dekhna chahein toh yeh pichle section wale GitHub Cookiecutter template mein bhi maujood hai.

**Make** kaafi purana tool hai—sab se pehle **1976** mein banaya gaya tha—lekin haal hi mein yeh dobara bohat maqbool ho raha hai. `make` command taqreeban har computer system architecture par dastyab hai aur aksar developers ki machines par pehle se install hoti hai. Iski language bhi nihayat aasan hai (kam az kam hamare istemal ke liye): doosri languages ki tarah is mein bhi advanced aur pechida features maujood hain, magar aap kai saal Make istemal kar ke bhi un se saamna kiye baghair apna kaam chala sakte hain. Har system par chalne (**portability**) aur aasan hone (**simplicity**) ka yeh mel isay reusable workflows share karne ke liye bilkul behtareen banata hai.

Isi wajah se Make un logon mein bohat mashhoor hai jo system-level languages (jaise **Go** ya **C**) par kaam karte hain, aur **DevOps** aur **platform engineering** ke logon ki bhi khaas pasand hai. Beshak doosre options bhi hain, lekin woh kisi ek khaas language tak mehdood hote hain. **Real-world misal:** JavaScript/Node packages ki **`package.json`** file mein **`scripts`** naam ka hissa hota hai jo bilkul aisa hi kaam karta hai, lekin woh sirf JavaScript ki duniya mein kaam karne walon ke kaam aata hai.

Make istemal karne ke liye aap apne **project ki root directory** mein literally **`makefile`** naam ki ek sada text file banate hain (bina kisi extension ke, yani `.txt` ya kuch bhi nahi). Iske andar aap **targets** banate hain jo commands chalate hain. Misal ke tor par, agar aapka target `test` hai toh aap terminal mein `make test` likh kar us target ki commands chala sakte hain. Iske ilawa aap `makefile` ke andar **variables** bhi bana sakte hain jin ki value command line se badli (override ki) ja sakti hai.

> **Warning:** Spaces aur Tabs ka bohat sakht khayal rakhein! Make utility apni formatting ke bare mein bohat sensitive hai. Jab aap kisi target ke neeche commands likhte hain (jaise agli misal mein), toh indent ke liye **spaces nahi balkay Tabs** istemal karna lazmi hai. Agar aap spaces istemal karenge, toh aapko error milega.

**Listing 7.3 makefile syntax**

Yeh file aap apne project ki **root directory** mein **`makefile`** ke naam se banayenge (bina extension ke). Isay run karne ke liye terminal mein usi directory se `make target` likha jata hai (yahan `target` ki jagah jo naam aap rakhein woh likhein).

```makefile
.PHONY: target #A
target: #B
	command #C

#A This line tells Make that our target isn't going to create a file.
#B Targets can be called by make from the command line.
#C When a target is called the commands under it are run.
```

**Har line ka aasan matlab:**

* **`.PHONY: target #A`:** Yeh line Make ko batati hai ke `target` naam ka kaam koi nayi file banane wala nahi hai, is liye usay har baar zaroor chalana hai.
* **`target: #B`:** Yahan target ka naam define hota hai aur colon (`:`) lagaya jata hai; isay terminal se `make target` likh kar call kiya ja sakta hai.
* **`\tcommand #C`:** Target ke neeche **Tab** de kar woh command likhi jati hai jo `make target` chalane par run hogi.

Riwayat ke mutabiq hum isay **Hello World** misal se chalta hua dekhte hain. Kitab ki text batati hai ke hum apna message ek variable mein define karte hain taake usay badla ja sake—lekin ahem baat note kar lein ke neeche di gayi book ki printed **Listing 7.4** mein variable dikhaya nahi gaya, balkay seedha `"Hello World"` likha hai.

Yahan **`.PHONY`** keyword ke istemal ko ache se samajh lein: Make shuru mein **C** jaisi languages ko compile karne ke liye banaya gaya tha, is liye iska zehan yeh maan kar chalta hai ke aap koi file bana rahe hain (jiska naam target ke naam jaisa hoga). Agar us naam ki file pehle se maujood ho, toh Make samajhta hai ke kaam pehle hi mukammal hai aur command ko chhod deta hai. **`.PHONY`** line Make ko saaf bata deti hai ke is target ka koi "asli" file output nahi hai, is liye jab bhi usay bulaya jaye, woh **har baar** chalna chahiye.

**Listing 7.4 makefile Hello World**

Yeh code aap apne project ki **root directory** mein **`makefile`** naam ki file mein rakhein. Isay run karne ke liye usi folder ke terminal mein **`make hello`** likhein. (Ehtiyat: neeche printed text mein indentation spaces jaisi dikh rahi hai, lekin asli `makefile` mein `echo` se pehle **Tab** lagana lazmi hai!)

```makefile
.PHONY: hello #A
hello: #B
      echo "Hello World" #C

#A Most of your targets are going to be phony.
#B This target can be triggered by calling "make hello" from your terminal.
#C When the hello target is called it will print "Hello World".
```

**Har line ka aasan matlab:**

* **`.PHONY: hello #A`:** Make ko batata hai ke `hello` ek phony target hai (koi `hello` naam ki file nahi banata); Terraform workflows mein aapke zyada tar targets phony hi honge.
* **`hello: #B`:** Target define kiya gaya jise terminal mein `make hello` likh kar chalaya ja sakta hai.
* **`echo "Hello World" #C`:** Jab `hello` target chalega, toh yeh command terminal par `Hello World` print karegi.

Ab kyunke hum ne file bana li hai, book ki text ke mutabiq `make hello` chalane se predefined variable istemal hota hai aur command line par apna variable pass kar ke usay override bhi kiya ja sakta hai (note: jaisa upar bataya, printed Listing 7.4 mein direct `echo "Hello World"` likha gaya hai).

**Listing 7.5 Using the makefile**

Yeh targets project ki **root directory** wali **`makefile`** mein dale jate hain. Run karne ke liye terminal se **`make chores`**, ya alag se **`make format`** aur **`make document`** chalayein. (Asli `makefile` mein `terraform fmt` aur `terraform-docs` se pehle **Tab** lagana na bhoolna.)

```makefile
.PHONY: chores
chores: format document #A

.PHONY: format
format:
	terraform fmt #B

.PHONY: document
document:
	terraform-docs -c .terraform-docs.yml . #C

#A When "make chores" is called it will run the format and document targets.
#B The built in terraform fmt command automatically formats your code. We'll talk about this more later in the chapter.
#C Terraform Docs is a great tool that we'll discuss later in the chapter.
```

**Har line ka aasan matlab:**

* **`.PHONY: chores`:** Batata hai ke `chores` target koi file nahi banata.
* **`chores: format document #A`:** Yeh **target grouping** ki asli misal hai; `chores` ke andar apni koi command nahi hai, balkay `format` aur `document` uski **dependencies** hain. Jab aap `make chores` chalate hain, toh Make pehle `format` target aur phir `document` target khud chala deta hai.
* **`.PHONY: format`:** `format` ko phony target declare karta hai.
* **`format:`:** `format` target shuru hota hai.
* **`terraform fmt #B`:** Yeh Terraform ki built-in command hai jo code ki spacing aur alignment khud seedhi (format) kar deti hai (iske baare mein is chapter mein aage tafseel aayegi).
* **`.PHONY: document`:** `document` ko phony target declare karta hai.
* **`document:`:** `document` target shuru hota hai.
* **`terraform-docs -c .terraform-docs.yml . #C`:** Yeh `terraform-docs` tool ko `.terraform-docs.yml` config file (`-c`) ke sath mojooda folder (`.`) par chalata hai taake module ki documentation ban sake (isay bhi aage chapter mein discuss kiya jayega).

Make ka ek aur bohat mufeed feature commands ko ek sath **group** karna hai. Make aapko kisi target ke liye dependencies likhne deta hai, taake ek target chalne se pehle kisi doosre target ka mukammal hona lazmi ho. Is feature ko ek khali target ke sath group banane ke liye istemal kiya ja sakta hai, taake ek hi command chalane se sare targets chal jayein. Yeh aam tor par `tests` jaise groups banane ke kaam aata hai, jahan sirf `make tests` likhne se sare tests chal jate hain.

**Listing 7.6 Target grouping with makefiles**

Yeh terminal command aur uska output usi project ki **root directory** mein chalaya jata hai jahan Listing 7.4 wali **`makefile`** rakhi ho.

```bash
$ make hello #A
echo "Hello World" #B
Hello World #C

#A Here we call the target "hello" from the previous example.
#B By default make prints out the commands that it runs, which makes debugging easier.
#C This is the output of our echo command.
```

**Har line aur output ka aasan matlab:**

* **`$ make hello #A`:** Terminal mein Listing 7.4 wala `hello` target chalaya gaya.
* **`echo "Hello World" #B`:** By default, Make jo command chalane wala hota hai usay pehle screen par print karta hai, taake masla dhoondhne (debugging) mein aasani rahe.
* **`Hello World #C`:** Yeh `echo` command chalne ka asli nateeja (output) hai jo screen par nazar aata hai.

Make ek nihayat taqatwar utility hai, aur abhi hum ne sirf iski satah (surface) ko chhoo kar dekha hai. Agle section mein hum iski thori aur taqat dekhenge. Albatta hamare istemal ke liye humein sirf un bunyadi features par tawajjah deni hai jin se teams bina documentation khole ya commands ratte bar-bar ek hi kaam aasani se chala sakein. Is poore chapter mein hum naye tools shamil karte waqt apni `makefile` ko barhate jayenge.

## 7.2.3 Installing Applications With Makefiles

Is chapter mein hum bohat sare tools install karne wale hain: code validate karne, test karne, format karne, aur mehfooz (secure) karne ke tools—yahan tak ke ek hi machine par Terraform aur OpenTofu ke mukhtalif versions sambhalne wala tool bhi. Is se hamare projects par kaam karna shuru mein thora mushkil ho sakta hai, kyunke naye developer par yeh ek izafi bojh dalta hai ke pehle sare tools install kare.

Khush-khabri yeh hai ke is masle ke hal maujood hain. Bad-qismat baat yeh hai ke hal **bohat zyada** hain, aur woh aksar is baat par depend karte hain ke koi shakhs kis qism ka computer (operating system) istemal kar raha hai. Aaj kal har jadeed operating system ka apna **package manager** hota hai:

* **Linux systems:** `apt`, `yum`, aur `apk` jaise programs software install aur manage karne ke liye istemal hote hain.
* **macOS:** Zyada tar log **`Homebrew`** (`brew`) istemal karte hain.
* **Windows:** **`Chocolatey`** (`choco`) package manager maujood hai.

Yeh sare programs aapko command line ke zariye apne computer par locally tools install karne ki ijazat dete hain.

Developers ke liye aasani paida karne ke liye hum in packages ki install commands seedhi project ki `makefile` mein daal sakte hain. Is tarah log bas **`make install`** jaisi aasan command chalayenge aur tamam zaroori tools install ho jayenge. Kyunke `makefile` ke andar bunyadi logic bhi likha ja sakta hai, is liye hum ek qadam aur aage barh kar yeh khud detect kar sakte hain ke command chalane wale system par kaunsa package manager maujood hai. Yeh us team ya organization ke liye bohat kaam ki cheez hai jahan sare developers ek hi operating system istemal nahi kar rahe.

Jab ek baar package managers dhoondhne ka logic lag jaye, toh install hone wale packages ke naam ek **variable** mein list kiye ja sakte hain. Is se packages add ya remove karna bohat aasan ho jata hai—un logon ke liye bhi jo `makefile` ke neeche wala detection logic poora nahi samajhte.

> **Note:** Yeh misal Windows aur macOS par focus karti hai kyunke wahan installation ke kuch kaafi standard tools hain. Jab aap isay Linux ke liye barhayein, toh aapko apne Linux flavor ke mutabiq specific package installer (`apt`, `yum`, `apk`, `snap`, waghera) ko dhyan mein rakhna hoga.

**Listing 7.7 Package installation with makefiles**

Yeh code aap apne project ki **root directory** wali **`makefile`** mein shamil karte hain. Run karne ke liye terminal mein **`make install`** type karein. (Asli `makefile` mein targets ke neeche commands se pehle **Tab** lagana zaroori hai.)

```makefile
BREW_PACKAGES := cosign tenv terraform-docs tflint checkov trivy #A
CHOCOLATEY_PACKAGES := cosign tenv terraform-docs tflint trivy #B

INSTALLER_PATH := $(shell { command -v brew || command -v choco; } 2>/dev/null) #C
INSTALLER := $(shell { basename $(INSTALLER_PATH) ; } 2>/dev/null) #D

.PHONY: install
install: install_$(INSTALLER) #E

.PHONY: install_brew
install_brew: #F
	brew tap tofuutils/tap #G
	brew install $(BREW_PACKAGES) #H

.PHONY: install_choco
install_choco: #I
	choco install $(CHOCOLATEY_PACKAGES) #J

.PHONY: install_
install_: #K
  echo "No package manager found."

#A This is the list of packages we want to install if brew is present.
#B This is the list of packages we install if choco is present.
#C This line checks package managers until it finds one installed and then saves the path.
#D Here we get the name of the package manager from the path.
#E The install command calls the target, which is generated from the INSTALLER variable.
#F This will get called if $INSTALLER is brew.
#G This brew specific command installs an extra registry that contains tenv.
#H We call brew, passing in our list of packages above.
#I This will get called if $INSTALLER is choco.
#J We call choco, passing in our list of packages above.
#K If no package manager is found $INSTALL will be an empty string and this will be the mapped target.
```

**Har line ka aasan matlab:**

* **`BREW_PACKAGES := cosign tenv terraform-docs tflint checkov trivy #A`:** macOS (`brew`) wale systems par jo 6 packages install honge unki list variable mein rakhi gayi hai (`:=` ka matlab value foran set kar do).
* **`CHOCOLATEY_PACKAGES := cosign tenv terraform-docs tflint trivy #B`:** Windows (`choco`) wale systems par install hone wale packages ki list hai. (Ek barik farq notice karein: book ke is code mein `CHOCOLATEY_PACKAGES` ke andar `checkov` shamil nahi hai, jabke `BREW_PACKAGES` mein hai.)
* **`INSTALLER_PATH := $(shell { command -v brew || command -v choco; } 2>/dev/null) #C`:** Yeh shell command chala kar pehle `brew` dhoondhta hai; agar `brew` na mile toh `||` ki wajah se `choco` dhoondhta hai. Jo pehle mil jaye uska poora path save kar leta hai, aur `2>/dev/null` kisi error message ko kachre (null) mein phenk deta hai taake output saaf rahe.
* **`INSTALLER := $(shell { basename $(INSTALLER_PATH) ; } 2>/dev/null) #D`:** `basename` poore path (jaise `/opt/homebrew/bin/brew`) se sirf aakhiri naam (yani `brew` ya `choco`) nikaal kar `INSTALLER` variable mein save kar deta hai.
* **`.PHONY: install`:** `install` ko phony target batata hai.
* **`install: install_$(INSTALLER) #E`:** Yeh bohot smart trick hai! `INSTALLER` ki value jod kar naya target naam banata hai—agar `brew` mila toh `install_brew` chalayega, agar `choco` mila toh `install_choco`, aur agar kuch na mila toh `install_` chalayega.
* **`.PHONY: install_brew` aur `install_brew: #F`:** Agar `INSTALLER` ki value `brew` ho toh yeh target chalega.
* **`brew tap tofuutils/tap #G`:** Yeh Homebrew ki khaas command hai jo ek izafi registry (`tofuutils/tap`) add karti hai jis mein `tenv` maujood hai.
* **`brew install $(BREW_PACKAGES) #H`:** Upar di gayi puri `BREW_PACKAGES` list `brew install` ko pass kar ke sare tools install kar deta hai.
* **`.PHONY: install_choco` aur `install_choco: #I`:** Agar `INSTALLER` ki value `choco` ho toh yeh target chalega.
* **`choco install $(CHOCOLATEY_PACKAGES) #J`:** Upar di gayi puri `CHOCOLATEY_PACKAGES` list `choco install` ko pass kar ke Windows par tools install kar deta hai.
* **`.PHONY: install_` aur `install_: #K`:** Agar machine par na `brew` mile na `choco`, toh `INSTALLER` khali string hoga aur `install_$(INSTALLER)` ban kar `install_` se match ho jayega. (Book ki `#K` comment mein halka sa typo `$INSTALL` likha hai, jabke asli variable naam `INSTALLER` hai.)
* **`echo "No package manager found."`:** User ko saaf paigham dikha deta hai ke koi package manager nahi mila.

Agar yeh thora mushkil dikh raha hai toh bilkul fikr na karein—yeh wahi boilerplate code hai jo aapke **software template** mein ek baar likha jata hai aur phir sare projects mein dobara istemal hota hai. Abhi aapko sirf itna yaad rakhne ki zaroorat hai ke jab kabhi naye packages add karne hon, toh bas upar wale variables update kar dein. Aap is se bhi zyada advanced kaam kar sakte hain—Make itna purana aur jama hua tool hai ke online is se seekhne ke liye dher sara material maujood hai.

## 7.2.4 Terraform And OpenTofu

Terraform ki duniya mein is waqt **OpenTofu** aur **HashiCorp Terraform** ke darmiyan jo taqseem (schism) hai, us se developers ke samne kuch uljhanein paida hoti hain: aap kis program ko support karein? Agar aap aise modules bana rahe hain jinhein kai mukhtalif teams istemal karti hain aur un sab ki rai alag-alag hai, toh kya karein? Aur aap apne options khule rakhne ke liye kya kar sakte hain?

Is waqt yeh sawal utna mushkil nahi hai jitna pehli nazar mein lagta hai. **OpenTofu aur Terraform aapas mein hairan-kun had tak compatible hain** aur zyada tar commands bilkul ek jaisi share karte hain. Make ke kuch features ka fayda utha kar hum apni `makefile` ko is tarah update kar sakte hain ke dono ke darmiyan switch karna nihayat aasan ho jaye. Yeh kaam seedha **`terraform`** likhne ke bajaye har jagah ek **variable** rakh kar kiya ja sakta hai. Agar user command line par khud us variable ki value set karega toh Make wahi value rakhega; warna woh hamari default value utha lega.

**Listing 7.8 Switching between OpenTofu and Terraform**

Yeh code aap apne project ki **root directory** wali **`makefile`** mein shamil karte hain. Default engine (Terraform) par chalane ke liye **`make format`** likhein, aur OpenTofu par chalane ke liye override command use karein. (Asli `makefile` mein `$(TF_BINARY) fmt` se pehle **Tab** lagana na bhoolna.)

```makefile
TF_ENGINE:=terraform #A

ifeq ($(TF_ENGINE), terraform) #B
	TF_BINARY:=terraform #C
else ifeq ($(TF_ENGINE), opentofu) #D
	TF_BINARY:=tofu #E
endif

.PHONY: format
format:
  $(TF_BINARY) fmt #F

#A Set a default value. This can be overridden from the command line.
#B Check to see if the engine is set to Terraform.
#C Set the binary name to terraform.
#D Check to see if the engine is set to OpenTofu.
#E Set the binary name to tofu.
#F Use $TF_BINARY in the command, allowing us to switch binaries easily.
```

**Har line ka aasan matlab:**

* **`TF_ENGINE:=terraform #A`:** Default value `terraform` set ki gayi hai; isay command line se badla (override kiya) ja sakta hai.
* **`ifeq ($(TF_ENGINE), terraform) #B`:** Check karta hai ke kya `TF_ENGINE` ki value `terraform` hai.
* **`TF_BINARY:=terraform #C`:** Agar haan, toh `TF_BINARY` variable ka naam `terraform` rakh do.
* **`else ifeq ($(TF_ENGINE), opentofu) #D`:** Warna check karta hai ke kya `TF_ENGINE` ki value `opentofu` hai.
* **`TF_BINARY:=tofu #E`:** Agar haan, toh `TF_BINARY` variable ka naam `tofu` (OpenTofu ki command) rakh do.
* **`endif`:** Conditional (`ifeq`) block ko band karta hai. (Agar koi ghalat value de di jaye toh dono shartein fail ho jayengi aur `TF_BINARY` khali reh jayega.)
* **`.PHONY: format` aur `format:`:** `format` naam ka phony target banata hai.
* **`$(TF_BINARY) fmt #F`:** Seedha `terraform fmt` likhne ke bajaye `$(TF_BINARY)` lagaya gaya hai; is tarah yeh `terraform fmt` ya `tofu fmt` dono mein se koi bhi command chalane mein aasani deta hai.

Is intizam ke baad teams dono versions ke darmiyan nihayat aasani se switch kar sakti hain. Agar kisi bhi waqt team apna default engine badalna chahe, toh sirf file mein `TF_ENGINE` variable ki ek line badalni parti hai. `make` chalate waqt bhi value override ki ja sakti hai—yani default `terraform` hote hue bhi aap `tofu` chala sakte hain:

```bash
make format TF_ENGINE=opentofu
```

Yeh tareeqa humein dono jahan ke fayde deta hai: hum apni team ke liye ek munasib default set kar sakte hain, lekin testing ke dauran usay foran badal bhi sakte hain. Default tabdeel karna sirf ek word (string) badalne jitna aasan hai. Aur jab hum CI system par testing automate karenge, toh bina kisi code ko badle **OpenTofu aur Terraform dono par** tests chala sakenge.

## 7.2.5 Terraform And OpenTofu Versions

Ek misali duniya mein aap hamesha Terraform ya OpenTofu ka sab se taza (latest) version hi istemal karte—lekin asli duniya misali nahi hai. Jaise-jaise Terraform aur OpenTofu ke naye versions aate hain, un mein tabdeelian hoti hain, aur baaz auqat woh **breaking changes** (purane code ko todne wali tabdeelian) hoti hain. Naye versions aane par aapko apne projects ko pehle test karna parta hai, aur yeh foran nahi ho jata. Isi wajah se yeh aam baat hai ke teams apne pasandeeda Terraform runner ke thore purane versions ko support karti hain.

Terraform ke sath abhi shuru karne wali teams ko yeh masla foran mehsoos nahi hota. Lekin waqt guzarne ke sath jab stable modules aur pipelines ban jate hain, toh unki maintenance ka kaam barh jata hai—aur developers ko alag-alag versions ke darmiyan switch karne ki zaroorat par jati hai. Maintenance ke ilawa bhi koi developer bas naya alpha release test karna chah sakta hai. Har baar version badalne ke liye purana version uninstall karna aur naya install karna bohat boriyat bhara kaam hai, is liye isay manage karne wale tools banna koi hairani ki baat nahi.

Shuru mein Terraform versions manage karne ke liye do mashhoor options thay: **`tfswitch`** aur **`tfenv`**. Waqt ke sath log zyada tar **`tfenv`** ko standard maan kar us par jama ho gaye—ek wajah yeh thi ke yeh **`rbenv`** (Ruby ka version manager) aur **`pyenv`** (Python ka version manager) jaise mashhoor tools ke pattern ko follow karta tha. Bilkul haal tak `tfenv` sab se saaf-seedhi aur aasan choice tha.

**OpenTofu** ke release ne yeh haalat badal di. Kuch bahes hui ke shayad OpenTofu ko `tfenv` mein hi shamil kar diya jaye, aur ek mukhtasir waqt ke liye **`tofuenv`** naam ka tool bhi aaya. Aakhir-kaar ek naya tool **`tenv`** banaya gaya jo **Terraform, OpenTofu, aur yahan tak ke Terragrunt** (jise hum chapter 11 mein parhenge) sab ke sath kaam karta hai. Yeh un teams ke liye zabardast hai jo dono tools ko support karna chahti hain—maslan aise module developers jo kai teams ko modules dete hain, ya aisi companies jo **vendor lock-in** (ek hi company mein phans jana) se bachna chahti hain—kyunke yeh dono programs ke versions aasani se manage aur switch karwata hai.

`tenv` ki website ([https://github.com/tofuutils/tenv](https://github.com/tofuutils/tenv)) par har bade operating system ke liye installation instructions hain, aur hum ne iski installation pehle hi apni `makefile` (Listing 7.7) mein rakh di hai. Ek baar install hone ke baad `tenv` khud `terraform`, `tofu`, aur `terragrunt` commands ka control sambhal leta hai aur unhein khamoshi se sahi version ki taraf route kar deta hai. Woh version ya toh configuration files se chunta hai ya phir system ke default se. Iska matlab hai ke agar aapke paas **teen mukhtalif projects** hain, toh teeno Terraform aur OpenTofu ke alag-alag versions use kar rahe ho sakte hain, aur yeh sab aapke liye bilkul chup-chaap (transparently) sambhala jayega.

Jab aap shell se `terraform` ya `tofu` chalate hain, toh `tenv` us call ko darmiyan mein pakar (**hijack**) leta hai aur bina shor machaye us project ke sahi version wali `terraform` ya `tofu` binary ko de deta hai. User ki nazar se yeh bilkul aam aur transparent lagta hai—ek traffic police wale ki tarah jo har gaari ko uske sahi raste par mor de. Is se har project ke liye uska expected Terraform engine version likhna bohat aasan ho jata hai.

Sahi version chunne ke liye `tenv` **`.terraform-version`** ya **`.opentofu-version`** files dhoondhta hai (is par depend karta hai ke aap kaunsa program chala rahe hain). Iski dhoondhne ki tarteeb yeh hai:

1. Pehle aapki **mojooda directory (current directory)** mein dekhta hai.
2. Phir upar wali **parent directories** mein ek-ek kar ke (recursively) dhoondhta hai jab tak file mil na jaye.
3. Agar kahin na mile, toh aapki **home directory** check karta hai.
4. Aakhir mein agar wahan bhi na mile, toh aapki **default value** istemal karta hai.

File ke andar aap yeh 4 tarah ke version options likh sakte hain:

* **Ek exact version:** Jaise `1.5.7`.
* **Ek version constraint:** Jaise `~>1.5`.
* **Taza/khaas tag:** `latest`, `latest-stable`, ya `latest-pre` (prerelease version ke liye).
* **Range wali had:** `latest-allowed` ya `min-required`.

**Listing 7.9 tenv .terraform-version**

Yeh file aap apne project ki **root directory** mein **`.terraform-version`** ke naam se banayenge. Isay direct chalana nahi hota—jab bhi aap terminal mein `terraform` chalate hain, `tenv` isay khud parhta hai. (Asli file mein sirf `1.7.2` likhein, book ki `#A` annotation na likhein.)

```text
1.7.2 #A

#A Since this is a specific version it will be used directly.
```

**Har line ka aasan matlab:**

* **`1.7.2 #A`:** Kyunke yeh ek bilkul exact (specific) version number hai, is liye `tenv` seedha Terraform ka `1.7.2` version hi chalayega.

OpenTofu ki configuration file bhi bilkul yahi version syntax istemal karti hai.

**Listing 7.10 tenv .opentofu-version**

Yeh file apne project ki **root directory** mein **`.opentofu-version`** ke naam se banayein. Jab aap terminal mein `tofu` chalayenge toh `tenv` is file ko khud parhega. (Asli file mein sirf `latest` likhein.)

```text
latest #A

#A The actually used version will change as new releases come out.
```

**Har line ka aasan matlab:**

* **`latest #A`:** Yahan exact number ke bajaye `latest` likha hai, is liye jaise-jaise naye releases aate jayenge, asal istemal hone wala OpenTofu version bhi khud badalta rahega.

Agar version file maujood bhi ho, toh bhi naye versions test karne ke liye usay **`tenv tf use VERSION`** aur **`tenv tofu use VERSION`** commands se override kiya ja sakta hai. Yeh developers ko kisi khaas project par versions ke darmiyan aasani se switch karne deta hai.

Yeh taqat us waqt aur bhi zabardast ho jati hai jab isay **`latest-allowed`** aur **`min-required`** ke sath milaya jaye. Jab aap modules bana kar un mein version ranges likhte hain, toh aap users ko bata rahe hote hain ke kaunsi range chalne ki umeed hai. Yeh khaas flags aapko sab se kam (minimum) aur sab se zyada (maximum) supported versions ke darmiyan switch karne dete hain, taake aap test kar ke tasdeeq kar sakein ke aapke likhe hue version ranges waqai durust hain.

## 7.2.6 Pre-Commit Hooks

Local environment ke liye jo aakhiri feature hum enable karna chahte hain, woh Git ka ek khaas feature hai jise **pre-commit hook** kehte hain. Yeh aisi scripts hoti hain jo jab bhi aap **Git commit** karte hain toh us se pehle khud-ba-khud chalti hain—aur agar yeh scripts fail ho jayein, toh woh **commit ko hone hi nahi detin**. Yeh developers ke liye ek behtareen safety net ka kaam karta hai aur unhein masle foran pakarne aur theek karne ka mauqa deta hai, bajaye iske ke bahar ke kisi automated system (CI) ke batane ka intezar karein.

**Real-world manzar:** Tasawur karein ke aapne ghanton lagaye ek masle ko debug karne aur updates likhne mein. Aakhir-kaar masla hal ho gaya aur aap jeet ki khushi ke sath apna change company ke SCM par push karte hain. Lekin kamyabi ke bajaye aapke PR par ek bada sa **laal X (red X)** aa jata hai jo failure dikhata hai. Baad mein pata chalta hai ke aap bas ek file ko sahi tarah **format** karna bhool gaye thay!

Is tarah ki jhallahat (frustration) roz-marra mein hoti rehti hai. Halan ke iska hal kaafi aasan hai, lekin feature merge hone mein jo deri hoti hai woh aapka focus aur flow (*zone*) tod deti hai. Yahi woh masail hain jo **pre-commit hook** mein check kiye ja sakte hain taake aap cycle ke bilkul shuru mein hi ghalti pakar kar theek kar lein.

Apne pre-commit hooks ko manage karne ke liye hum **`pre-commit` framework** ([https://pre-commit.com/](https://pre-commit.com/)) istemal karte hain. Yeh ek aasan tool hai jo humein apne pre-commit hooks ek config file mein likhne ki sahulat deta hai. Is se team ke baqi log bhi wahi hooks apne local computer par aasani se install kar sakte hain. Hum is ke zariye apne `makefile` targets ko aise checks bana sakte hain jo har commit ke waqt call hon, aur agar un mein se koi ek bhi fail ho jaye toh jab tak masla theek na ho, commit block rahega.

**Listing 7.11 .pre-commit-config.yaml to makefile**

Yeh file aapke project ki **root directory** mein **`.pre-commit-config.yaml`** ke naam se banayi jati hai. Isay chalane ke liye pehle `pre-commit install` chalaya jata hai (taake yeh har `git commit` par khud chale) ya test karne ke liye `pre-commit run`. (Zaroori warning: book ke print/copy mein YAML ki indentation bigri hui hai—asli file mein `hooks:` aur `- id:` ki spaces aur dashes ko sahi YAML indentation ke sath likhein, warna YAML error dega. Iske ilawa yahan call kiye gaye `make test_*` targets aage ke sections mein banaye jayenge.)

```yaml
repos: #A
  - repo: local #B
    hooks:
      - id: format #C
        name: Test format #D
        entry: make test_format #E
        language: system #F
        pass_filenames: false #G
      - id: validation #H
        name: Test validation
        entry: make test_validation
        language: system
        pass_filenames: false
      - id: documentation
        name: Test documentation
        entry: make test_documentation
        language: system
        pass_filenames: false
      - id: lint
        name: Test lint
        entry: make test_lint
        language: system
        pass_filenames: false
      - id: security
        name: Test security
        entry: make test_security
        language: system
        pass_filenames: false

#A Pre-Commit pulls in hooks, or plugins, from different public repositories.
#B This tells the framework that we're running local commands, not pulling from a shared repository.
#C A simple id for the hook. This should be unique under our local hooks.
#D A human friendly name that gets displayed to users when tests are run.
#E The actual command to run for the prehook.
#F The language of the command. System means it's a simple shell command.
#G Commands can be passed a list of changed files, but that isn't used here.
#H Each hook needs the same arguments.
```

**Har line ka aasan matlab:**

* **`repos: #A`:** Yahan se repositories ki list shuru hoti hai; aam tor par Pre-Commit alag-alag public repositories se hooks ya plugins kheencha karta hai.
* **`- repo: local #B`:** Framework ko batata hai ke hum kisi bahar ki shared repository se hooks nahi la rahe, balkay apni machine ki **local commands** chala rahe hain.
* **`hooks:`:** Iske neeche sare local hooks ki list shuru hoti hai.
* **`- id: format #C`:** Pehle hook ki munfarid (unique) pehchan ID `format` hai.
* **`name: Test format #D`:** Aasan aur insaan ke parhne layaq naam jo tests chalte waqt screen par nazar aata hai.
* **`entry: make test_format #E`:** Asli command jo is hook ke chalne par run hogi (`make test_format`).
* **`language: system #F`:** Command ki language `system` hai, jis ka matlab hai ke yeh ek aam shell command hai.
* **`pass_filenames: false #G`:** Pre-commit chaho toh badli hui files ki list command ko bhej sakta hai, lekin yahan hum woh use nahi kar rahe is liye `false` rakha hai.
* **`- id: validation #H` (aur iski 4 lines):** Doosra hook jo `Test validation` naam se `make test_validation` shell command chalata hai (bina file names pass kiye). Baqi sab hooks ko bhi wahi arguments chahiye hote hain.
* **`- id: documentation` (aur iski 4 lines):** Teesra hook jo `Test documentation` naam se `make test_documentation` chalata hai.
* **`- id: lint` (aur iski 4 lines):** Chautha hook jo `Test lint` naam se `make test_lint` chalata hai.
* **`- id: security` (aur iski 4 lines):** Paanchwan hook jo `Test security` naam se `make test_security` chalata hai.

Hamari `makefile` se map karne ke ilawa pehle se **published pre-commit hooks** bhi maujood hain jo aap seedha istemal kar sakte hain. Hamare liye sab se zyada mutalliqa plugin **`pre-commit-terraform`** hai, jise **Anton Babenko** ne banaya aur **Maksym Vlasov** aur **George Yermulnik** maintain karte hain. Is plugin mein is chapter ke taqreeban tamam (agar sare nahi toh) tools ke liye hooks pehle se maujood hain.

**Listing 7.12 .pre-commit-config.yaml with plugins**

Yeh code Listing 7.11 ke mutabadil (alternative) ke tor par project ki **root directory** wali **`.pre-commit-config.yaml`** mein rakha jata hai. Run karne ka tareeqa bilkul wahi hai: `pre-commit install` aur phir `git commit` ya `pre-commit run`. (Yahan bhi asli YAML file mein sahi indentation ka khayal rakhein.)

```yaml
repos:
  - repo: https://github.com/antonbabenko/pre-commit-terraform
    rev: v1.88.0 #A
    hooks:
      - id: terraform_fmt #B
      - id: terraform_validate
      - id: terraform_docs
      - id: terraform_tflint
      - id: terraform_checkov

#A Check the repo url above for the latest release version.
#B These hooks are run directly, not through our makefile.
```

**Har line ka aasan matlab:**

* **`repos:`:** Hook repositories ki list shuru karta hai.
* **`- repo: [https://github.com/antonbabenko/pre-commit-terraform](https://github.com/antonbabenko/pre-commit-terraform)`:** Local commands ke bajaye seedha GitHub par maujood `pre-commit-terraform` plugin repo ka address batata hai.
* **`rev: v1.88.0 #A`:** Is repo ka exact release tag/version fix karta hai (upar diye repo URL par latest version check kar sakte hain).
* **`hooks:`:** Is plugin repo se kaun se hooks chalane hain, unki list shuru hoti hai.
* **`- id: terraform_fmt #B`:** Formatting check hook—yeh `makefile` ke bajaye seedha plugin ke zariye chalta hai.
* **`- id: terraform_validate`:** Configuration validation check hook.
* **`- id: terraform_docs`:** Documentation check/generation hook.
* **`- id: terraform_tflint`:** TFLint linting check hook.
* **`- id: terraform_checkov`:** Checkov security scan hook.

Iske baad developers ko sirf **`pre-commit install`** chalana hota hai aur yeh hooks har **`git commit`** par khud-ba-khud chalne lagte hain. Agar aap bina commit kiye sare hooks chalana chahein, toh terminal mein **`pre-commit run`** bhi call kar sakte hain. Jaisa hum ne doosre tools ke sath kiya, hum is command ko bhi seedha apni **`makefile`** mein add kar sakte hain.

**Listing 7.13 Pre-commit makefile targets**

Yeh code aap apne project ki **root directory** wali **`makefile`** mein add karte hain. Run karne ke liye terminal se **`make precommit_install`** likhein.

```makefile
.PHONY: precommit_install
precommit_install:
	pre-commit install #A

#A This command installs the precommit hooks into the git repository.
```

**Har line ka aasan matlab:**

* **`.PHONY: precommit_install`:** Batata hai ke `precommit_install` ek phony target hai aur koi file output nahi banata.
* **`precommit_install:`:** Target ka naam jise `make precommit_install` se bulaya jayega.
* **`\tpre-commit install #A`:** Tab de kar likhi command jo aapki Git repository ke andar pre-commit hooks install kar deti hai, taake har agle commit par aapke checks khud-ba-khud chalein.

---

# 7.3 Tools For Maintaining Quality

Acha aur umda (high-quality) software likhna mushkil kaam hota hai, chahe aap koi bhi programming language istemal kar rahe hon. Pichli kai dahaiyon se log software likhte aa rahe hain, aur is lambe safar ke dauran developers ne aise **tools** aur **tareeqe (practices)** banaye hain jo is mushkil kaam mein madad karte hain. In purane tajurbon aur tareeqon se seekhne ka mauqa milna hi **IaC (Infrastructure as Code)** ke sab se bare faydon mein se aik hai.

Jab aap Terraform par kaam kar rahe hote hain, toh aapke paas do tarah ke dher sare tools maujood hote hain:

* **Terraform ke andar shamil (integrated) tools:** Jo Terraform install karne par pehle se usi ke sath mil jate hain.
* **Alag se (standalone) banaye gaye tools:** Jo bahar se alag install kiye jate hain.

Yeh dono qism ke tools aapko behtareen code likhne mein madad dete hain aur kisi bhi masle ko **production (asli chalte nizam)** mein jane se pehle hi pakar lete hain.

## 7.3.1 Terraform Validate

Apne Terraform project par chalaya jane wala sab se aasan test **`terraform validate`** command hai. Socho jaise kisi essay ko teacher ko dene se pehle uski aam spelling aur grammar check ki jati hai — bilkul usi tarah yeh command aapke code par kuch zaroori bunyadi jaanch chalati hai:

* **Syntax errors:** Sab se wazeh (seedhi) ghalti — yaani code likhne ke tareeqe mein koi ghalti (jaise bracket band karna bhool jana ya ghalat nishan laga dena).
* **Naming errors:** Naam likhne ki ghaltiyan — agar koi developer kisi function ya kisi attribute ka naam ghalat likh de, toh woh ghalti yahin pakri jati hai.

Yeh woh ghaltiyan hoti hain jo Terraform code ko **chalne (run hone) hi nahi detin**.

Aik bohat ahem baat samajh lo: `terraform validate` **sirf aapke likhe hue code ko dekhta hai** (asli cloud ya server ko nahi chhoota). Isi wajah se:

* Isay chalane ke liye kisi **backend** ka set hona zaroori nahi.
* Isay chalane ke liye koi **variables** dena zaroori nahi.
* Haan, is ke liye aik **initialized workspace** hona zaroori hai (yaani folder tayyar hona chahiye).

Jab aap **`terraform validate`** ko kisi automated system (jaise CI) mein chalate hain, toh wahan aksar backend configure nahi hota — aur shayad aap wahan backend banana bhi na chahein. Aisi soorat mein aap `init` command ko **backend saaf tor par band (disable)** kar ke chala sakte hain taake sirf workspace tayyar ho jaye:

```bash
terraform init -backend=false
```

(Yeh command apne project ki us **root directory** ke terminal mein chalani hoti hai jahan aapki `.tf` files maujood hain.)

Jab aik baar workspace initialize ho jaye, toh aap `validate` chala sakte hain:

* **Agar sab theek ho:** Command yeh exact paigham wapas karti hai: `"Success! The configuration is valid."`
* **Agar koi ghalti ho:** Yeh bilkul waisa hi error message deti hai jaisa aapko `terraform plan` ke bilkul shuru mein milta hai (lekin yahan poora plan banane ki mehnat nahi karni parti).

**Listing 7.14 terraform validate output**

Yeh command aapke project ki **root directory** (jahan `main.tf` aur `makefile` maujood hain) ke terminal mein **`make test_validation`** chalane par (ya seedha `terraform validate` chalane par) nazar aati hai.

```text
terraform validate #A
╷ #B
│ Error: Duplicate resource "terraform_data" configuration #B
│ #B
│   on main.tf line 6: #B
│    6: resource "terraform_data" "this" { #B
│ #B
│ A terraform_data resource named "this" was already declared at #B
│ main.tf:2,1-33. Resource names must be unique per type in each module. #B
╵
make: *** [test_validation] Error 1 #C

#A This line is Make showing us the command that it is running.
#B This is the same error you'd see during a plan, only without the need to generate a plan.
#C Since the command returns a failure Make also returns an error.
```

**Har line aur output ka aasan matlab:**

* **`terraform validate #A`:** Yeh line Make ki taraf se screen par dikhayi ja rahi hai taake pata chale ke woh asal mein kaunsi command chala raha hai.
* **`╷ #B`:** Terraform ke saaf-suthre error box ka upari kona (border) shuru hota hai.
* **`│ Error: Duplicate resource "terraform_data" configuration #B`:** Saaf batata hai ke ghalti yeh hai ke `"terraform_data"` qism ka resource do baar (duplicate) likh diya gaya hai.
* **`│ #B`:** Error box ko parhne mein aasan banane ke liye khali line.
* **`│   on main.tf line 6: #B`:** Batata hai ke doosri (ghalat) baar yeh resource `main.tf` file ki line number `6` par likha gaya hai.
* **`│    6: resource "terraform_data" "this" { #B`:** Line `6` ka woh exact code dikhata hai jahan ghalti pakri gayi.
* **`│ #B`:** Dobara khali border line.
* **`│ A terraform_data resource named "this" was already declared at #B`:** Wazahat deta hai ke `"this"` naam ka `terraform_data` resource pehle hi banaya ja chuka hai.
* **`│ main.tf:2,1-33. Resource names must be unique per type in each module. #B`:** Exact jagah batata hai (`main.tf` ki line `2`, column `1` se `33` tak) aur qanoon bhi samjhata hai ke aik module mein aik hi type ke har resource ka naam alag (unique) hona zaroori hai.
* **`╵`:** Error box ka neeche wala kona (border) band hota hai.
* **`make: *** [test_validation] Error 1 #C`:** Kyunke `terraform validate` fail ho kar error ke sath ruka, is liye Make ne bhi `test_validation` target ko `Error 1` de kar rok diya.

(Neeche `#A`, `#B`, aur `#C` book ki samjhane wali notes hain.)

Apni baqi tamam commands ki tarah hum isay bhi apni **`makefile`** mein shamil karna chahte hain, taake doosre developers isay aasani se istemal kar sakein aur aage is chapter mein hum isay apni CI pipelines mein bhi daal sakein.

Lekin yahan `terraform init` ke bare mein aik baat sochne wali hai: hum chahte hain ke developers apna code apne computer (local) par test aur run karein, **lekin agar woh kisi developer workspace ke sath kaam kar rahe hon toh hum unka pehle se set kiya hua backend configuration mitana (erase karna) nahi chahte.** Is ke liye achi khabar yeh hai (writer ke mutabiq) ke **`-backend=false`** flag kisi bhi pehle se configure shuda backend ko waisa ka waisa chhor deta hai. Isi wajah se hum yeh command be-jhijhak apni `makefile` mein rakh sakte hain.

Apne development cycle ko thora aur tez karne ke liye hum aik bohat **kamal ki trick** laga sakte hain: **`terraform init` ko uske apne alag target mein baant dena.** Pehle hum ne zikr kiya tha ke `Make` aksar files banane ke liye istemal hota hai. Iska aik khaas usool hai:

* Agar kisi target par **`.PHONY` na laga ho**, aur us target ke naam ki file ya directory pehle se disk par maujood ho, toh Make us command ko **skip** kar deta hai (dobara nahi chalata).
* Agar woh file ya directory **maujood na ho** aur koi doosra target us par depend kare, toh Make woh command chala kar usay bana (generate kar) deta hai.

Is baar hum `.PHONY` keyword istemal **nahi** karenge! Hum seedha disk par maujood aik asli directory — **`.terraform`** (jo `terraform init` chalne se banti hai) — ko target banayenge. Agar Make ko `.terraform` folder pehle se mil gaya, toh woh `init` dobara nahi chalayega, jis se hamari testing ki speed thori tez ho jayegi.

**Listing 7.15 terraform validate makefile**

Yeh code aap apne project ki **root directory** wali **`makefile`** (bina kisi extension ke) mein shamil karenge. Run karne ke liye usi folder ke terminal mein **`make test_validation`** type karein (aur OpenTofu par chalane ke liye `make test_validation TF_ENGINE=opentofu`). Asli `makefile` mein dono `$(TF_BINARY)` wali lines se pehle **Tab** lagana lazmi hai, aur book ki `#A`–`#D` annotations asli file mein nahi dalni.

```makefile
#A
.terraform: #B
	$(TF_BINARY) init -backend=false #C

.PHONY: test_validation
test_validation: .terraform #D
	$(TF_BINARY) validate

#A The lack of a .PHONY means that this target is expected to create a file or directory.
#B If the .terraform directly does not exist the command will run, otherwise it will be skipped.
#C This command creates the .terraform directory.
#D This command requires Terraform to have been initialized.
```

**Har line ka aasan matlab:**

* **`#A`:** Yahan `.terraform` se pehle `.PHONY` jaan-boojh kar nahi likha gaya; iska matlab Make yeh samjhega ke yeh target disk par koi asli file ya directory banane wala hai.
* **`.terraform: #B`:** Target ka naam bilkul us asli directory `.terraform` ke naam par rakha gaya hai. Agar yeh folder maujood na ho toh neeche ki command chalegi, warna Make usay chhor (skip kar) dega. (Book ki `#B` note mein chhota sa typo `"directly"` chhapa hai, jis ka asal matlab `"directory"` hai.)
* **`\t$(TF_BINARY) init -backend=false #C`:** Tab de kar likhi command jo backend ko disable rakh kar workspace initialize karti hai aur `.terraform` directory bana deti hai.
* **`.PHONY: test_validation`:** `test_validation` koi file ya folder nahi banata, is liye isay `.PHONY` mark kiya gaya taake yeh har baar zaroor chale.
* **`test_validation: .terraform #D`:** Batata hai ke `test_validation` chalne se pehle `.terraform` target ka mukammal hona (ya us folder ka mojood hona) lazmi hai.
* **`\t$(TF_BINARY) validate`:** Tab de kar likhi asal command jo code par validation run karti hai.

Ghaur karo ke hum ne seedha `terraform` nahi likha, balkay **section 7.2.4** mein banaya hua **`TF_BINARY`** variable istemal kiya hai. Is se hum OpenTofu aur Terraform ke beech aasani se switch kar sakte hain, aur jab aage is chapter mein hum CI system lagayenge toh apne validation checks dono par khud-ba-khud chala sakenge.

## 7.3.2 Terratest And Terraform Testing

Apne code ko **test** karna har software project ka aik nihayat zaroori hissa hai. Duniya ki har programming language mein kam az kam aik testing framework hota hai, aur mashhoor languages mein toh kai options maujood hote hain. Is waqt Terraform ki duniya mein testing ke **do bunyadi options** hain: **`Terratest`** aur naya **`Terraform testing framework`**.

* **Terratest:** Yeh **Gruntwork** ne banaya hai, aur **2016** mein release hone ke baad se Terraform testing ka *de facto standard* (har kisi ka mana hua bunyadi standard) raha hai. Yeh **Go** language mein bana hua hai aur Go ke apne built-in testing framework ko bunyad ke tor par istemal karta hai. Iska matlab yeh hai ke aapke tests bhi **Go** mein likhne parte hain — jo bohat si teams ke liye aik **rukawat (blocker)** ban jata hai (kyunke har kisi ko Go nahi aati). Lekin iske sath yeh nihayat **taqatwar (powerful)** bhi hai: Go jaisi aam imperative programming language mein jo bhi test socha aur likha ja sakta hai, woh Terratest se banaya ja sakta hai.
* **Terraform testing framework:** Yeh Terraform ka naya feature hai jo **version `1.6.0`** ke sath release hua tha. Yeh us masle ko hal karne ki koshish karta hai ke testing ke liye koi doosri programming language (jaise Go) seekhni pare. Is mein aap **khud Terraform ke andar hi** test suites likh sakte hain. Kyunke yeh kaafi naya feature hai, is liye yeh tezi se badal raha hai. Yeh woh jagah bhi hai jahan **OpenTofu** features mein thora peeche reh sakta hai, kyunke HashiCorp Terraform mein naye features aate rehte hain.

Is chapter ke zyada tar topics mein hum aisi standard configuration bana rahe thay jo alag-alag projects mein baar-baar use ho sakti hai — **lekin testing is se mukhtalif hai.** Testing har module ke mutabiq bohat khaas (specific) hoti hai. Testing, software development lifecycle (SDLC), aur CI aik doosre se bohat gehrai se jure hue topics hain, magar in sab ko aik hi chapter mein thoos dene se yeh chapter bohat bhaari aur ghana (dense) ho jata.

Isi liye book mein testing ke liye aik poora alag chapter (**chapter 9**) mukhtas hai. Abhi ke liye hum apni **`makefile`** mein testing ke sirf **stubs** (khali nishaan ya placeholder targets) daal rahe hain, aur phir aage chalkar (book mein yahan "next chapter" likha hai jabke usi jumle se pehle "chapter 9" bataya gaya hai) in mein asli testing ki tafseel bhari jayegi.

**Listing 7.16 Terraform test makefile stubs**

Yeh targets aap apne project ki **root directory** wali **`makefile`** mein add karte hain. Run karne ke liye terminal mein **`make terratest`** aur **`make terraform_test`** likh sakte hain. (Asli `makefile` mein `@echo` se pehle **Tab** lagana lazmi hai.)

```makefile
.PHONY: terratest
terratest:
	@echo "Not yet implemented." #A

.PHONY: terraform_test
terraform_test:
	@echo "Not yet implemented." #B

#A We'll fill this section out in Chapter 9.
#B The "@" symbol suppresses the command from being printed to the console.
```

**Har line ka aasan matlab:**

* **`.PHONY: terratest`:** Make ko batata hai ke `terratest` koi file nahi banata, har baar chalaya jana hai.
* **`terratest:`:** `terratest` target shuru hota hai (isay `make terratest` se call karenge).
* **`\t@echo "Not yet implemented." #A`:** Screen par sirf `Not yet implemented.` print karega. Is hisse ko hum chapter 9 mein mukammal bharenge.
* **`.PHONY: terraform_test`:** `terraform_test` ko bhi phony target declare karta hai.
* **`terraform_test:`:** `terraform_test` target shuru hota hai (isay `make terraform_test` se call karenge).
* **`\t@echo "Not yet implemented." #B`:** Screen par `Not yet implemented.` print karega. Ghaur se **`@` nishan** ko samajh lo: aam tor par Make command chalane se pehle khud command (`echo "Not yet implemented."`) bhi terminal par print karta hai, lekin shuru mein **`@`** laga dene se woh command print hone se ruk (suppress ho) jati hai aur sirf uska nateeja dikhta hai.

## 7.3.3 TFlint

**Linters** aise tools hote hain jo software ka **static analysis** karte hain — yaani code ko asal mein **chalaye bina** usay ghaur se parh kar us mein errors, bugs, aur style ke qawaaid (stylistic policies) dhoondhna. Bilkul jaise koi mechanic gaari start kiye bina bahar se check kare ke koi wire khuli hai ya tyre dheela hai. Aam tor par linters aapke **logic** (ke code kya maqsad poora kar raha hai) mein nahi jate, balkay code ki quality aur standards ka aik miyaar lagoo (enforce) karte hain. Taqreeban har programming language ke liye linters maujood hain aur yeh software teams ke quality sambhalne ka bohat bada hissa hote hain. Terraform ke liye sab se zyada istemal hone wala linter **`TFLint`** hai.

`TFLint` ka poora nizam **plugins** ke gird ghoomta hai: har alag plugin rules ka aik khaas set deta hai jinhein `TFLint` check aur enforce karta hai. In mein sab se zyada use hone wala plugin **`Terraform` plugin** hai. Is plugin mein kuch aam (generic) rules hote hain, maslan:

* Yeh lazmi banana ke tamam outputs aur variables mein `description` likhi ho.
* Yeh lazmi banana ke har variable ke andar `type` define ho.

Aik ajeeb magar zaroori baat: halan ke yeh plugin `TFLint` ke sath hi install hota hai, phir bhi **default tor par yeh on (enabled) nahi hota!** Isay apne project ki **root directory** mein **`.tflint.hcl`** naam ki file bana kar us mein declare karna parta hai.

**Listing 7.17 TFLint Terraform plugin**

Yeh file aap apne project ki **root directory** mein **`.tflint.hcl`** ke naam se banayenge. Chalane ke liye pehle `tflint --init` aur phir `tflint` run karein (asli file mein `#A`, `#B`, `#C` na rakhein).

```hcl
plugin "terraform" { #A
  enabled = true #B
  preset  = "recommended" #C
}

#A This plugin contains generic Terraform rules.
#B Although it seems silly to run TFLint without this plugin it is not enabled by default.
#C The default preset is "recommended", although the "all" option is also available.
```

**Har line ka aasan matlab:**

* **`plugin "terraform" { #A`:** Generic Terraform rules dene wala plugin block shuru karta hai.
* **`enabled = true #B`:** Plugin ko chalu karta hai (chahe yeh baat ajeeb lage ke is plugin ke bina TFLint chalana be-tuqa hai, lekin default tor par yeh band hota hai).
* **`preset  = "recommended" #C`:** Rules ka default set `"recommended"` rakhta hai; aap chahein toh yahan `"all"` option bhi de sakte hain.
* **`}`:** Plugin block ko band karta hai.

Default tor par `TFLint` ka Terraform plugin apne tamam rules mein se sirf aik hissa (**subset**) istemal karta hai. Writer ki rai mein `recommended` preset ke rules kaafi ache hain, lekin kuch bohat mufeed rules us mein chalu nahi hote — khaas kar woh rules jo **variables aur outputs mein descriptions likhwana** lazmi banate hain.

Is ke liye aapke paas do raste hain:

* **`all` preset** par switch kar dein taake un sab izafi rules ka fayda utha sakein.
* Ya phir **`recommended`** chun kar uske neeche apni pasand ke **izafi rules enable** kar dein — ya **`all`** chun kar jo rules nahi chahiyein unhein **exclude (disable)** kar dein.

**Listing 7.18 TFLint customizing rules**

Yeh code aap apne project ki **root directory** mein **`.tflint.hcl`** file ke andar rakhte hain. Chalane ka tareeqa `tflint --init` aur phir `tflint` hai.

```hcl
plugin "terraform" {
  enabled = true
  preset  = "recommended" #A
}

rule "terraform_comment_syntax" { #B
  enabled = enable #C
}

#A The "recommended" list only contains some of the Terraform generic rules.
#B This rule requires all comments start with # instead of //.
#C This rule is not part of the "recommended" preset, so we enable it now.
```

**Har line ka aasan matlab:**

* **`plugin "terraform" {` se `}` tak:** Terraform plugin chalu karta hai aur `recommended` preset (`#A`) select karta hai, jis mein sirf kuch bunyadi generic rules shamil hote hain.
* **`rule "terraform_comment_syntax" { #B`:** Aik khaas rule block shuru karta hai jo lazmi banata hai ke code ke tamam comments `//` ke bajaye **`#`** se shuru hon.
* **`enabled = enable #C`:** Kyunke yeh rule `recommended` preset ka hissa nahi hai, is liye writer isay alag se chalu kar raha hai. (Ahem ghaur-talab baat: book mein print ghalti se `enable` chhap gaya hai, jabke asli `.tflint.hcl` file mein `enabled` ki value boolean `true` hoti hai — agar aap `enable` likhoge toh HCL error dega.)
* **`}`:** Rule block band karta hai.

`TFLint` ki team **AWS, GCP, Azure, aur Open Policy Agent (OPA)** ke plugins bhi maintain karti hai:

* Pehle teen plugins (**AWS, GCP, aur Azure**) apne apne cloud providers ke mutabiq khaas rules dete hain — jin mein saikron rules hote hain (bil-tarteeb: AWS mein **700+**, GCP mein **200+**, aur Azure mein **100+** rules).
* **`OPA` plugin** aik khaas case hai, kyunke yeh developers ko OPA specification ke zariye apne **khud ke custom rules** likhne ki azaadi deta hai.

**Listing 7.19 TFLint cloud plugins**

Yeh plugin blocks bhi aapke project ki **root directory** wali **`.tflint.hcl`** file mein shamil kiye jate hain. Inhein download karne ke liye `tflint --init` aur check karne ke liye `tflint` chalate hain.

```hcl
plugin "aws" { #A
    enabled = true
    version = "0.30.0" #B
    source  = "github.com/terraform-linters/tflint-ruleset-aws"
}

plugin "azurerm" { #C
    enabled = true
    version = "0.25.1" #D
    source  = "github.com/terraform-linters/tflint-ruleset-azurerm"
}

plugin "google" { #E
    enabled = false #F
    version = "0.27.0" #G
    source  = "github.com/terraform-linters/tflint-ruleset-google"
}

#A This plugin is used alongside the AWS Provider.
#B This is the latest version at publish time, but there are likely new releases.
#C This plugin is used alongside the Azure Provider.
#D This is the latest version at publish time, but there are likely new releases.
#E This plugin is used alongside the Google Provider.
#F It's possible to install and then disable a plugin, although there's no real reason to.
#G This is the latest version at publish time, but there are likely new releases.
```

**Har line ka aasan matlab:**

* **`plugin "aws" { #A`:** AWS Provider ke sath istemal hone wala ruleset plugin block shuru karta hai.
* **`enabled = true`:** AWS plugin ko chalu karta hai.
* **`version = "0.30.0" #B`:** Book chhapne ke waqt yeh AWS plugin ka taza version tha (baad mein naye releases aa chuke honge; ghaur karein ke pichli Listing 7.1 wale template mein `0.29.0` likha tha).
* **`source  = "[github.com/terraform-linters/tflint-ruleset-aws](https://github.com/terraform-linters/tflint-ruleset-aws)"`:** Batata hai ke plugin GitHub ke kis address se download hoga.
* **`}`:** AWS block band karta hai.
* **`plugin "azurerm" { #C`:** Microsoft Azure Provider ke liye plugin block.
* **`enabled = true`:** Azure plugin chalu karta hai.
* **`version = "0.25.1" #D`:** Book chhapne ke waqt Azure plugin ka latest version.
* **`source  = "[github.com/terraform-linters/tflint-ruleset-azurerm](https://github.com/terraform-linters/tflint-ruleset-azurerm)"`:** Azure ruleset ka GitHub address.
* **`}`:** Azure block band karta hai.
* **`plugin "google" { #E`:** Google Cloud (GCP) Provider ke liye plugin block.
* **`enabled = false #F`:** Yeh dikhane ke liye rakha gaya hai ke plugin ko install/declare kar ke phir disable bhi kiya ja sakta hai — halan ke aisa karne ki koi khaas wajah nahi hoti.
* **`version = "0.27.0" #G`:** Book chhapne ke waqt Google plugin ka latest version.
* **`source  = "[github.com/terraform-linters/tflint-ruleset-google](https://github.com/terraform-linters/tflint-ruleset-google)"`:** Google ruleset ka GitHub address.
* **`}`:** Google block band karta hai.

Aap apna **khud ka plugin** bhi bana sakte hain. TFLint project ke paas plugins banane ka template ([Template](https://mng.bz/YDrN)) aur [documentation](https://mng.bz/GeVq) maujood hai. Lekin apna plugin banane ke liye **Go** language use karni parti hai, is liye aam tor par teams yeh bojh khud apne sar nahi letin. Custom policies likhne ka zyada aasan tareeqa **OPA plugin** hai, jis par hum isi chapter ke **section 7.5** mein tafseel se baat karenge.

Jab aik baar aap `TFLint` configure kar lein, toh apne plugins install karne ke liye **`tflint --init`** chalana zaroori hai. Bilkul `terraform init` ki tarah yeh plugins ko download kar ke aapke system par locally mehfooz kar leta hai. Hum is command ko seedha apni **`makefile`** mein rakh sakte hain taake developers ko har baar yeh alag se yaad na rakhni pare.

**Listing 7.20 TFLint makefile**

Yeh target aap apne project ki **root directory** wali **`makefile`** mein add karte hain. Run karne ke liye usi folder ke terminal mein **`make test_tflint`** likhein. (Asli file mein `tflint --init` aur `tflint` se pehle **Tab** lagana lazmi hai.)

```makefile
.PHONY: test_tflint
test_tflint:
	tflint --init #A
	tflint #B

#A It's easier to run the init each time, and doesn't take long if it has already run.
#B We don't need any arguments as our settings be read from the configuration file.
```

**Har line ka aasan matlab:**

* **`.PHONY: test_tflint`:** Make ko batata hai ke `test_tflint` koi file nahi banata.
* **`test_tflint:`:** Target ka naam jise `make test_tflint` se bulaya jayega. (Aik barik farq yaad rakhein: pichli Listing 7.11 mein pre-commit ne `make test_lint` bulaya tha, aur neeche Listing 7.21 ke error mein bhi `test_lint` chhapa hai, lekin yahan target ka naam `test_tflint` hai.)
* **`\ttflint --init #A`:** Tab ke baad plugins initialize karta hai; agar yeh pehle chal chuka ho toh dobara chalane mein zyada waqt nahi lagta, is liye har baar chalana hi aasan hai.
* **`\ttflint #B`:** Tab ke baad asal linting run karta hai. Koi izafi argument dene ki zaroorat nahi kyunke sari settings seedhi `.tflint.hcl` file se parhi jati hain.

Iske baad aap `tflint` chala kar yeh tasdeeq karne ke liye bilkul azaad hain ke aapka code tamam rules aur policies ko follow kar raha hai ya nahi.

Ab writer aik asli test (ghalti) paida kar ke dikhata hai: woh apne template se banaye gaye project mein se **`required_version`** attribute hata deta hai. `required_version` bohat aham mana jata hai kyunke yeh logon ko aapka module un Terraform versions par chalane se rokta hai jo supported nahi hain — isi liye TFLint ke paas isay check karne ka khaas rule hai. Aur kyunke is brand new project mein abhi koi asli Terraform resources nahi likhe gaye, is liye humein yeh warning bhi dikhegi ke `required_providers` mein `aws` declare kiya hua hai magar istemal nahi hua.

**Listing 7.21 TFLint usage**

Yeh command aur uska output project ki **root directory** ke terminal mein (jahan `makefile`, `.tflint.hcl`, aur `providers.tf` maujood hon) **`make test_tflint`** chalane se aata hai.

```bash
$ make test_tflint #A
tflint --init #B
tflint #C
2 issue(s) found:

Warning: terraform "required_version" attribute is required (terraform_required_version) #D

  on  line 0:
   (source code not available)

Reference: https://github.com/terraform-linters/tflint-ruleset-terraform/blob/v0.5.0/docs/rules/terraform_required_version.md

Warning: provider 'aws' is declared in required_providers but not used by the module (terraform_unused_required_providers) #E

  on providers.tf line 3:
   3:     aws = {
   4:       source  = "hashicorp/aws"
   5:       version = "~> 5.0"
   6:     }

Reference: https://github.com/terraform-linters/tflint-ruleset-terraform/blob/v0.5.0/docs/rules/terraform_unused_required_providers.md

make: *** [test_lint] Error 2 #F

#A Call out to the Make target to run tflint.
#B Since this command is really fast we run it every time.
#C Now Make runs tflint.
#D I never set a minimum Terraform version in my module.
#E SInce this was a brand new module with no resources TFLint detected that the AWS Provider was declared but not used.
#F Make exited with an error after TFLint returned its own failure.
```

**Har line aur output ka aasan matlab:**

* **`$ make test_tflint #A`:** Terminal mein Make target call kiya gaya taake TFLint chale.
* **`tflint --init #B`:** Make pehli command print aur run karta hai; kyunke yeh bohat tez chalti hai is liye har baar chalayi jati hai.
* **`tflint #C`:** Ab Make asal `tflint` check chalata hai.
* **`2 issue(s) found:`:** TFLint batata hai ke kul `2` masail mile hain.
* **`Warning: terraform "required_version" attribute is required (terraform_required_version) #D`:** Pehli warning — module mein Terraform ka kam az kam (`required_version`) version set nahi kiya gaya. Bracket mein is rule ka exact naam (`terraform_required_version`) likha hai.
* **`on  line 0:` aur `(source code not available)`:** Kyunke yeh line file mein likhi hi nahi hui thi, is liye TFLint koi khaas line number nahi dikha sakta aur `line 0` likh deta hai.
* **`Reference: [https://github.com/terraform-linters/tflint-ruleset-terraform/blob/v0.5.0/docs/rules/terraform_required_version.md](https://github.com/terraform-linters/tflint-ruleset-terraform/blob/v0.5.0/docs/rules/terraform_required_version.md)`:** Is rule ki tafseeli documentation ka direct link taake developer parh sake ke yeh rule kyun lagaya gaya hai aur kaise theek hoga.
* **`Warning: provider 'aws' is declared in required_providers but not used by the module (terraform_unused_required_providers) #E`:** Doosri warning — kyunke yeh bilkul naya module hai jis mein koi resources abhi nahi hain, TFLint ne pakar liya ke `aws` provider `required_providers` mein likha toh hai lekin istemal nahi ho raha. Bracket mein rule ka naam hai. (Book ki `#E` note mein typo se `"SInce"` chhapa hai.)
* **`on providers.tf line 3:` aur lines `3:` se `6:` tak:** Exact file (`providers.tf`) aur woh exact 4 lines (`aws = {`, `source = "hashicorp/aws"`, `version = "~> 5.0"`, `}`) dikhata hai jahan yeh unused provider likha hai.
* **`Reference: [https://github.com/terraform-linters/tflint-ruleset-terraform/blob/v0.5.0/docs/rules/terraform_unused_required_providers.md](https://github.com/terraform-linters/tflint-ruleset-terraform/blob/v0.5.0/docs/rules/terraform_unused_required_providers.md)`:** Doosre rule ki official documentation ka direct link.
* **`make: *** [test_lint] Error 2 #F`:** Kyunke TFLint masail milne par fail ho kar exit code `2` deta hai, is liye Make bhi error ke sath ruk gaya. (Note: upar `test_tflint` chalaya gaya tha lekin book mein print hone ke dauran error line mein `[test_lint]` chhapa hua hai.)

Linting koi khudaai kanoon ya perfect cheez nahi hoti — aise mauqe aa sakte hain jab aap **`TFLint`** ki baat se ittefaq na karein. Iski bohat si wajuhat ho sakti hain; misal ke tor par, kisi cloud provider par naye features badalne (jaise **nayi instance families release hone**) ke baad abhi `TFLint` ka update na aaya ho.

Jab aisa ho, toh aapke paas **do raste** hote hain:

1. **Rule ko poori tarah disable kar dein** (`.tflint.hcl` file mein).
2. **Sirf us aik jagah ko ignore kar dein** (code mein us line ke bilkul upar aik khaas comment likh kar).

Pehle tareeqe — yaani rule ko **poori tarah disable** karne — ki misal dekhte hain. Maan lo aap Terraform plugin ke tamam rules chalu karna chahte hain, siwaye aik ke. Shayad aapki team ki comments par bari sakht rai hai aur woh **`#` aur `//` dono** comment styles ko allow karna chahti hai. Yeh `terraform_comment_syntax` rule ko torta hai, jo sirf `#` lagana lazmi banata hai. Is soorat mein baqi sare rules chalu rakhte hue sirf is aik rule ko band kiya ja sakta hai.

**Listing 7.22 TFLint disable rules**

Yeh code aapke project ki **root directory** wali **`.tflint.hcl`** file mein likha jata hai. Run karne ke liye `tflint --init` (ek baar) aur phir `tflint` ya `make test_tflint` chalayein.

```hcl
plugin "terraform" {
  enabled = true
  preset  = "all" #A
}

rule "terraform_comment_syntax" { #B
  enabled = false #C
}

#A This time we are enabling ever rule of the plugin.
#B This rule requires all comments start with # instead of //.
#C This rule was enabled by the all preset but is now disabled.
```

**Har line ka aasan matlab:**

* **`plugin "terraform" {` aur `enabled = true`:** Generic Terraform plugin ko on karta hai.
* **`preset  = "all" #A`:** Is baar `recommended` ke bajaye is plugin ka har aik rule enable kar rahe hain. (Book ki `#A` note mein typo se `"ever rule"` chhapa hai, jis ka matlab `"every rule"` hai.)
* **`}`:** Plugin block band karta hai.
* **`rule "terraform_comment_syntax" { #B`:** Us rule ko target karta hai jo sare comments ko `//` ke bajaye `#` se shuru hone par majboor karta hai.
* **`enabled = false #C`:** Yeh rule `all` preset ki wajah se on ho gaya tha, lekin ab hum `false` likh kar isay band (disable) kar rahe hain.
* **`}`:** Rule block band karta hai.

Poora rule band karne ke bajaye aap kisi masle ke **sirf aik khaas mauqe (specific instance)** ko bhi ignore kar sakte hain. Yeh kaam **inline comments** se hota hai:

* **Real-world misal 1 (unreleased Git modules):** `TFLint` ka aik rule **`terraform_module_pinned_source`** aapko kisi Git repository ko bina specific version pin kiye reference karne ki ijazat nahi deta. Lekin development ke dauran ho sakta hai aap aise kuch modules par kaam kar rahe hon jinka abhi asli release hi nahi aaya — toh unhein call karte waqt aap yeh rule wahin band karna chah sakte hain.
* **Real-world misal 2 (AWS ki nayi ya beta instance types):** Aisa us waqt bhi ho sakta hai jab aap aisi nayi values test kar rahe hon jin ke bare mein `TFLint` ko abhi pata nahi hai. **AWS** baqaida nayi instance types release karta rehta hai. Jab aisa hota hai, toh us nayi type ke TFLint ruleset mein shamil hone mein thori der (lag) lag sakti hai, jis ki wajah se **`aws_instance_invalid_type`** rule trigger ho jata hai. Agar aapki team kisi **AWS Beta program** ka hissa hai, toh aapko shayad aisi instance types tak bhi rasai mil jaye jo abhi aam public ke liye release hi nahi huin. Aisi soorat mein aap seedha apne code mein us line par yeh rule ignore kar sakte hain.

**Listing 7.23 TFLint inline exceptions**

Yeh resource block aapke project (root directory ya module folder) ki Terraform code file — maslan **`main.tf`** — mein likha jata hai. Isay check karne ke liye usi project directory se **`tflint`** (ya `make test_tflint`) chalayein.

```hcl
resource "aws_instance" "this" {
  ami = "ami-867166b8518f055af"
  # tflint-ignore: aws_instance_invalid_type #A
  instance_type = "p8.48xlarge" #B
}

#A This comment tells TFLint to ignore the rule aws_instance_invalid_type on the next line
#B If you were part of an AWS Beta you might have access to instances that aren't publicly known.
```

**Har line ka aasan matlab:**

* **`resource "aws_instance" "this" {`:** Aik AWS EC2 instance resource block shuru hota hai jiska local naam `"this"` hai.
* **`ami = "ami-867166b8518f055af"`:** Instance ke liye Amazon Machine Image (AMI) ki ID set karta hai.
* **`# tflint-ignore: aws_instance_invalid_type #A`:** Yeh woh khaas comment hai jo TFLint ko hukam deta hai ke sirf **agli (next) line** par `aws_instance_invalid_type` rule ko nazar-andaz (ignore) kar de. (Asli file mein aakhir wala `#A` na lagayein — sirf `# tflint-ignore: aws_instance_invalid_type` rakhein.)
* **`instance_type = "p8.48xlarge" #B`:** Instance ki qism `p8.48xlarge` di gayi hai (jaise agar aap AWS Beta program mein hon aur aisi instance types chala rahe hon jo abhi aam logon ke liye maloom nahi). Upar wale comment ki wajah se TFLint is line par `aws_instance_invalid_type` ka error ya warning nahi dega.
* **`}`:** Resource block band hota hai.

---

# 7.4 Validating Security

Infrastructure ko code ki shakal mein likhna security ke hawale se humein aik bilkul anokha aur zabardast mauqa deta hai ke hum **pehle se hi hoshiyar aur tayyar** (proactive) ho sakein. Is farq ko bilkul aasan misal se samjho:

* **Haath se infrastructure banana (manual tareeqa):** Jab aap cloud ke web dashboard par ja kar haath se servers, databases ya networks banate aur set karte hain, toh aap security ki jaanch sirf **kaam ho jane ke baad** hi kar sakte hain — jaise makaan ban kar khara ho jaye aur phir koi dekhe ke darwaze par tala laga hai ya nahi.
* **IaC aur khaas tor par Terraform ke sath kaam karna:** Yahan aapko yeh taqat mil jati hai ke asli infrastructure banane (deploy karne) se **pehle hi code ka jaiza** le liya jaye. Is tarah security ki kharabiyan asli kamzori (vulnerability) banne aur kisi hacker ke haath lagne se pehle hi pakri ja sakti hain.

Is hifazati kaam ka bohat bada hissa woh insaan karte hain jo **PR (Pull Request) review** karte hain. Lekin is ke sath kuch aise tools bhi maujood hain jo kai security checks **khud-ba-khud** (automatically) chala dete hain. Un mein se do mashhoor open source tools **`Checkov`** aur **`Trivy`** hain, jinhein aap bina kisi paise (cost) ke apni roz-marra ki testing mein shamil kar sakte hain. Yaad rahe ke yeh tools insaani review ki jagah nahi lete, balkay developers ko aik **aur hifazati dhaal (safeguard)** de dete hain.

Yahan aapke zehan mein yeh sawal zaroor aa raha hoga: **"Hum Trivy chalayein ya Checkov?"** Writer iska bilkul seedha jawab deta hai: kyunke yeh dono tools **muft** hain, is liye **dono ko ek sath chalane mein koi nuqsan nahi hai**. Balkay hamesha is baat ka mauqa rehta hai ke aik tool woh masla pakar le jo doosre se chhoot gaya ho:

* **`Trivy`** `Checkov` ke muqable mein **zyada cloud/service providers** ko cover karta hai.
* **`Checkov`** ke paas kuch aise **rules** hain jinhein `Trivy` detect nahi karta.

Jab baat security ki ho, toh thori si **duhrái (redundancy)** — yaani aik cheez ko do alag chowkidaron se check karwana — bilkul bhi ghalat nahi hoti.

## 7.4.1 Checkov

**`Checkov`** aik open source security scanner hai jo sirf Terraform code hi nahi, balkay **Terraform plans** aur doosre IaC tools — jaise **Helm** aur **CloudFormation** — ko bhi check karne ke kaam aata hai. Bohat se doosre tools ke bar-aks, `Checkov` **poori tarah aapke apne computer (locally)** par chal sakta hai aur isay kisi darmiyani (central) online server ya service ki zaroorat nahi hoti. Is tarah yeh **do tarah se muft** hai: aik toh yeh open source hai (koi license fees nahi), aur doosra isay chalane mein aapke computer ke resources ka bhi taqreeban koi kharcha nahi aata.

Writer ke mutabiq jab aap `Checkov` istemal karte hain, toh aam tor par alag se configuration files nahi hotin, balkay sab kuch seedha **command line** se chalaya aur sambhala jata hai. (Chhoti si wazahat: pichli **Listing 7.2** mein `.checkov.yml` file bani thi aur `Checkov` haqeeqat mein `.checkov.yml` config file support bhi karta hai, lekin aam bunyadi istemal mein sab kuch seedha terminal flags se manage ho jata hai.)

Isi wajah se in commands ko save karne aur chalane ka aik **yaksan (standardized) tareeqa** rakhna aur bhi zaroori ban jata hai — kyunke jo bhi tabdeelian aap karte hain (maslan custom policies shamil karna, jo hum **section 7.5** mein seekhenge), woh seedhi unhi commands ke andar ki jati hain. (Kitab ki asli line mein ghalti se `"For that resource"` chhapa hai, jis ka asal matlab `"For that reason"` yaani "isi wajah se" hai.) Is liye hum apni **`makefile`** mein kuch naye targets jod kar shuru karte hain.

**Listing 7.24 Checkov makefile targets**

Yeh code aap apne project ki **root directory** mein mojood **`makefile`** (bina kisi extension ke) ke andar shamil karenge. Run karne ke liye usi folder ke terminal mein **`make security`** ya **`make test_checkov`** likhein. (Asli `makefile` mein `checkov --directory .` se pehle **Tab** lagana lazmi hai, aur book ki `#A`, `#B` wali aakhiri wazahat lines asli file mein nahi dalni.)

```makefile
.PHONY: security
security: test_checkov #A

.PHONY: test_checkov
test_checkov:
	checkov --directory . #B

#A A generic security target can be expanded as more tools are added.
#B Checkov is pretty simple to run, just requiring a location.
```

**Har line ka aasan matlab:**

* **`.PHONY: security`:** `Make` ko batata hai ke `security` koi nayi file banane wala target nahi hai, is liye jab bhi bulaya jaye isay zaroor chalana hai.
* **`security: test_checkov #A`:** Aik aam (generic) `security` group target banaya gaya hai jo abhi `test_checkov` ko chalata hai. Iska fayda yeh hai ke aage chalkar jab aur security tools aayenge, toh bas unke naam isi line mein jod diye jayenge.
* **`.PHONY: test_checkov`:** `test_checkov` ko bhi phony target banata hai taake yeh har baar zaroor chale.
* **`test_checkov:`:** Is target ka naam hai jis se terminal mein `make test_checkov` chalaya ja sakta hai.
* **`\tcheckov --directory . #B`:** Tab ke baad likhi asli command — `Checkov` ko chalana bohat aasan hai, isay bas batana parta hai ke kis folder ko scan karna hai. Yahan `--directory .` ka matlab hai "mojooda folder (`.`) ke andar sari files check karo."

Jab `Checkov` koi masla pakar leta hai, toh aapke paas do raste hote hain: ya toh usay **theek (correct)** karein, ya uski **wajehat (explain)** dein. Zyada tar waqt milne wale masail bilkul seedhe hote hain: ya toh nizam ko mehfooz rakhne ke liye koi feature **chalu (enable)** ya **band (disable)** karna parta hai, ya phir koi setting/option badalna parta hai.

**Real-world misal (encryption bhool jana):** Agar aap kisi storage device par **encryption** (data par tala lagana) chalu karna bhool jayein, toh scanner foran error dega. Aisi halat mein sab se behtar qadam yahi hota hai ke seedha ja kar woh masla **theek** kar diya jaye.

Lekin kuch mauqe aise bhi aate hain jab woh setting **jaan-boojh kar (intentional)** rakhi gayi hoti hai. **Real-world misalein:**

* Ho sakta hai aap koi **public dataset** bana rahe hon jo sab ke dekhne ke liye ho, is liye aap ne jaan-boojh kar encryption band rakhi ho.
* Ya ho sakta hai aapko **purane clients** ko support karna ho, jis ki wajah se thora **kam mehfooz** encryption protocol chunna par raha ho. (Book text mein yahan `"less security"` chhapa hai, jis ka matlab `"less secure"` hai.)

Jab aisa ho, toh aapko us rule ka aik **exception** (khaas chhoot) banana parta hai aur usay saaf alfaaz mein **document** (wajah likh kar darj) karna parta hai.

> **Tip:** **Listing 7.25** mein `Checkov` kai (multiple) rules par aitraz uthayega, lekin hum yahan sirf aik rule ke liye exception add kar rahe hain. Har milne wale masle (finding) ka ba-ghaur jaiza lena zaroori hai, aur exceptions sirf usi waqt lagaye jayein jab woh amal waqai aapke mutawaqqa (expected) behavior ka hissa ho. Baqi tamam masail ke liye `Checkov` ko sirf ignore karne ka hukam dene ke bajaye un masail ko asal mein **hal** karna chahiye.

**Listing 7.25 Checkov adding exceptions**

Yeh resource code aap apne project ki **root directory** (ya module folder) ki Terraform file — maslan **`main.tf`** — mein rakhenge. Isay check karne ke liye usi project directory ke terminal mein **`make security`**, **`make test_checkov`**, ya seedha **`checkov --directory .`** chalayein. (Ahem baat: asli `main.tf` file mein `#A Checkov exceptions should always include a reason.` wali kitab ki note mat likhein — sirf `#checkov:skip=CKV_AWS_88:This instance is meant to be publicly accessible.` likhein.)

```hcl
resource "aws_instance" "this" {
  ami           = "ami-867166b8518f055af"
  instance_type = "t3.large"

  #checkov:skip=CKV_AWS_88:This instance is meant to be publicly accessible. #A Checkov exceptions should always include a reason.
  associate_public_ip_address = true
}
```

**Har line ka aasan matlab:**

* **`resource "aws_instance" "this" {`:** Aik AWS EC2 server (`aws_instance`) resource block shuru hota hai jiska local naam `"this"` hai.
* **`ami           = "ami-867166b8518f055af"`:** Is server ke liye Amazon Machine Image (AMI) ki ID set karta hai.
* **`instance_type = "t3.large"`:** Server ka size ya type `t3.large` tay karta hai.
* **`#checkov:skip=CKV_AWS_88:This instance is meant to be publicly accessible. #A Checkov exceptions should always include a reason.`:** Yeh `Checkov` ko skip karne ka khaas inline comment hai. `CKV_AWS_88` woh security rule ID hai jo check karta hai ke EC2 instance ko public IP na mile. Aakhir mein colon (`:`) ke baad wajah likhi gayi hai ke yeh instance jaan-boojh kar internet se access hone ke liye banaya ja raha hai. `Checkov` ke har exception mein wajah likhna hamesha zaroori hota hai.
* **`associate_public_ip_address = true`:** Server ko aik public IP address dene ki setting chalu karta hai — upar wali line isi wajah se is setting par `CKV_AWS_88` ki warning ko maaf (skip) karti hai.
* **`}`:** Resource block ko band karta hai.

Is exception ke sath **wajah likhna (documentation wala hissa)** nihayat zaroori hai. Iske do bare fayde hote hain:

* Aapke **code reviewers** ko foran samajh aa jata hai ke yeh chhoot kyun di gayi hai.
* Mustaqbil mein jab security audit ho, toh us exception ko check aur tasdeeq (**audit**) karna bohat aasan ho jata hai.

### 7.4.2 Trivy (Formally TFSec)

(Note: Heading mein kitab ne exact lafz `"Formally"` chhapa hai, halan ke asal angrezi lafz `"Formerly"` hai — jis ka matlab hai ke is ka pehle wala purana naam `TFSec` tha.)

**`Trivy`** aik aur open source security scanner hai. Yeh `Checkov` se bohat milta-julta hai kyunke yeh Terraform ke sath-sath kai doosre tools ke sath bhi kaam karta hai — maslan CloudFormation, Kubernetes manifests, Helm charts, Dockerfile, aur Azure ARM templates. `Trivy` ke baare mein aik dilchasp baat yeh hai ke is ki IaC scanning usi team ne banayi hai jis ne pehle mashhoor tool **`TFSec`** (jo ab **deprecated** ho chuka hai) banaya tha. (Aqua Security ne February 2023 mein `tfsec` ko `Trivy` khandan mein shamil kar diya tha; ab `tfsec` mein naye checks shamil nahi kiye jate aur `trivy config .` hi active tareeqa hai.) `TFSec` apne waqt mein kaafi maqbool tool tha, aur ab `Trivy` bhi kaafi pasand kiya jata hai.

`Checkov` ki tarah `Trivy` chalane ke liye bhi lambi-chauri configuration ki zaroorat nahi hoti. Aam tor par aap isay jitne zyada rules ke sath chala sakein chalate hain aur phir jo bhi masail milen un ka jaiza (review) lete hain. Is kaam ke liye ab hum isay seedha apni **`makefile`** mein jod dete hain.

**Listing 7.26 Trivy makefile targets**

Yeh code aap apne project ki **root directory** wali **`makefile`** mein update aur add karte hain (Listing 7.24 ke `security` target ko barha kar). Run karne ke liye usi folder ke terminal mein **`make security`** (dono scanners chalane ke liye) ya sirf **`make test_trivy`** likhein. (Asli `makefile` mein `trivy config .` se pehle **Tab** lagana lazmi hai.)

```makefile
.PHONY: security
security: test_checkov test_trivy #A

.PHONY: test_trivy
test_trivy:
	trivy config . #B

#A The security target is more useful now that we have two scanners in use.
#B Trivy, like Checkov, is pretty easy to run.
```

**Har line ka aasan matlab:**

* **`.PHONY: security`:** Batata hai ke `security` koi file nahi banata, har baar chalna chahiye.
* **`security: test_checkov test_trivy #A`:** Ab `security` target aur bhi mufeed ho gaya hai kyunke `make security` chalane se dono scanners (`test_checkov` aur phir `test_trivy`) khud ek ke baad ek chal jate hain.
* **`.PHONY: test_trivy`:** `test_trivy` ko phony target declare karta hai.
* **`test_trivy:`:** Target ka naam hai jis se aap akelay `make test_trivy` chala sakte hain.
* **`\ttrivy config . #B`:** Tab ke baad likhi asli command — `Checkov` ki tarah `Trivy` bhi chalana nihayat aasan hai; `trivy config .` mojooda folder (`.`) ki sari IaC configuration files mein ghalat settings (misconfigurations) dhoondhta hai.

Bilkul `Checkov` ki tarah jab koi masla mil jaye, toh usay ya toh theek karna hota hai ya uski wajah samjhani hoti hai. `Trivy` iske liye kuch alag options deta hai. Pehla tareeqa **`.trivyignore`** file hai, jis mein aap kisi bhi rule ka naam likh kar usay band (disable) kar sakte hain. **Zaroori ehtiyat:** yeh tareeqa us rule ko **poore project** (poori scan ki gayi directory) ke liye band kar deta hai, is liye isay bohat soch-samajh kar aur ehtiyat se istemal karna chahiye. Is file mein aap **comments** bhi likh sakte hain jin se exception ki wajah wazeh ki ja sake. (Maloomat mein izafe ke liye: mojooda Trivy documentation mein ab `.trivyignore.yaml` file aur expiration date ka option bhi maujood hai, lekin yahan hum kitab ke exact `.trivyignore` tareeqe ko follow karenge.)

**Listing 7.27 Disabling rules with .trivyignore**

Yeh file aap apne project ki **root directory** mein **`.trivyignore`** ke naam se (shuru mein dot ke sath, bina kisi aur extension ke) banayenge. Isay direct run nahi kiya jata — jab aap usi folder ke terminal mein **`trivy config .`** ya **`make test_trivy`** chalate hain, toh `Trivy` is file ko khud parh leta hai. (Asli file mein `#A` wali comment lines na rakhein.)

```text
# Allow public IP addresses to be used in this module. #A

AVD-AWS-0009

#A Do not forget to add comments above the rules so people know what they are
```

**Har line ka aasan matlab:**

* **`# Allow public IP addresses to be used in this module. #A`:** Yeh comment batata hai ke neeche wala rule kyun ignore kiya gaya hai — rule ke upar wajah likhna kabhi mat bhoolein taake baqi log jaan sakein ke yeh rule kis baare mein hai.
* **(Khali line):** Parhne mein aasani aur comment ko ID se saaf alag dikhane ke liye.
* **`AVD-AWS-0009`:** `Trivy` ke us security rule ki ID jise poore module ke liye ignore karna hai. (Aik barik tehqeeqi note: asli `Trivy` rules index mein `AVD-AWS-0009` launch configuration ke public IP address wale rule ke liye jana jata hai; kitab mein writer ne isay public IP ki misal dikhane ke liye `aws_instance` ke sath istemal kiya hai.)

Doosra tareeqa **inline exceptions** ka hai — yaani bilkul `TFLint` aur `Checkov` ki tarah code mein comments laga kar rule skip karna. Yeh tareeqa aapko poore project par khuli chhoot (blanket exception) dene ke bajaye zyada **bariki (granularity)** se sirf aik khaas line ya resource par rule ignore karne ki sahulat deta hai. (Dhyan rahe ke inline ignore comments sirf us check par kaam karte hain jo kisi **maujooda resource** se juda ho; kisi resource ya line ki ghair-maujoodgi wale checks inline ignore nahi hote.)

**Listing 7.28 Trivy inline exceptions**

Yeh resource code aap apne project ki **root directory** (ya module folder) ki Terraform file — maslan **`main.tf`** — mein rakhenge. Isay test karne ke liye usi folder ke terminal mein **`make security`** (ya alag se **`checkov --directory .`** aur **`trivy config .`**) chalayein. (Asli `main.tf` file mein aakhir wali `#A`, `#B`, `#C` notes mat dalein.)

```hcl
resource "aws_instance" "this" {
  ami           = "ami-867166b8518f055af"
  instance_type = "t3.large"

  #checkov:skip=CKV_AWS_88:This instance is meant to be publicly accessible. #A
  # Trivy: Ignore Public IP address rule. #B
  #trivy:ignore:AVD-AWS-0009 #C
  associate_public_ip_address = true
}

#A Checkov and Trivy exceptions can do side by side.
#B Trivy exceptions do not take a description, so a description should be placed above it.
#C Finally we can place the exception above the line.
```

**Har line ka aasan matlab:**

* **`resource "aws_instance" "this" {`:** AWS EC2 server resource block shuru hota hai.
* **`ami           = "ami-867166b8518f055af"`:** Server ki AMI image ID set karta hai.
* **`instance_type = "t3.large"`:** Server ki type `t3.large` tay karta hai.
* **`#checkov:skip=CKV_AWS_88:This instance is meant to be publicly accessible. #A`:** `Checkov` ka exception apni wajah samet — is se pata chalta hai ke `Checkov` aur `Trivy` ke exceptions aaram se **ek sath (side by side)** reh sakte hain. (Kitab ki `#A` note mein halka sa typo `"can do side by side"` chhapa hai, jis ka asal matlab `"can go side by side"` hai.)
* **`# Trivy: Ignore Public IP address rule. #B`:** Kyunke `Trivy` ke ignore comment ke andar `Checkov` ki tarah usi line par description nahi likhi jati, is liye wajah aik alag comment bana kar **uske bilkul upar** rakhi jati hai.
* **`#trivy:ignore:AVD-AWS-0009 #C`:** `Trivy` ko hukam dene wala asal exception comment jo us line ke bilkul upar rakha jata hai jise ignore karna hai.
* **`associate_public_ip_address = true`:** Woh asli setting (public IP chalu karna) jis ke liye upar dono scanners ke exceptions lagaye gaye hain.
* **`}`:** Resource block band karta hai.

### 7.4.3 Snyk, Checkmarx, And Mend

Open source tools ke ilawa market mein bohat se **commercial (paise wale / paid)** security solutions bhi maujood hain. Un mein se teen sab se zyada mashhoor naam **`Snyk`**, **`Checkmarx`**, aur **`Mend`** hain (misal ke tor par Checkmarx One mein IaC scanning ke liye uska native KICS engine shamil hota hai aur Snyk bhi IaC scanning faraham karta hai, jabke Mend CLI `mend iac` ke zariye IaC files ko misconfigurations ke liye scan karta hai).

Yeh commercial solutions sirf akelay code scanning hi nahi dete, balkay in mein **central platforms aur dashboards** bhi shamil hote hain — jin ki madad se poori company ke kai alag-alag projects ke security masail aik hi jagah jama ho kar dekhe aur review kiye ja sakte hain. Kuch tools is se bhi aage barh kar advanced features dete hain, jaise **Software Bill of Materials (SBOM)**, jo security teams mein bohat maqbool ho raha hai.

**SBOM ko bilkul aasan zuban mein samjho:** Jaise bazaar se liye gaye kisi biscuit ya juice ke dabbe ke peeche likha hota hai ke is ke andar kaun-kaun se ajza (ingredients) mile hain, bilkul usi tarah **SBOM** aapke project ya software mein shamil har package, library aur dependency ki poori fihrist hoti hai (misal ke tor par Mend yeh fihrist SPDX aur CycloneDX formats mein banata hai). Jab kisi purani cheez mein naya security khatra samne aaye, toh security team is fihrist ko dekh kar minton mein pata laga leti hai ke kaunsa project usay istemal kar raha hai.

Aakhir mein writer apna seedha aur practical faisla deta hai:

* Agar aap abhi pehle se in mein se koi tool istemal **nahi** kar rahe, toh zyada tar halaton mein sirf **`Checkov` aur `Trivy`** bilkul kaafi hain.
* Agar aapki company ke paas pehle se in paid tools ke **licenses** maujood hain, toh un se zaroor poora fayda uthana chahiye.
* Phir bhi writer ki sifarish yeh hai ke kisi bhi paid tool ke sath **`Checkov`** ko **phir bhi** chalate rahein — kyunke hifazat ki aik izafi parat (extra layer of protection) rakhne mein kabhi koi burai nahi hoti, aur is mamle mein shuruaati setup ke baad iska kharcha bilkul zero hai.

---

# 7.5 Custom Policy Enforcement

Ab tak hum ne code ki safai aur quality ke rules dekhe thay (jaise bracket band hona, formatting theek hona, ya documentation likhi hona). Lekin asli zindagi mein team sirf code quality rules se aage barh kar apne **policy decisions** (usool aur pabandiyan) bhi lagoo karna chahti hai. Bohat si teams par kuch tay-shuda usool laagu hote hain jin ki pabandi sab ke liye lazmi hoti hai. Yeh policies alag-alag qism ki ho sakti hain:

* **Technical decisions:** Kaun si technology ya service istemal karni hai aur kaun si nahi (jaise konsa naya storage type lena hai).
* **Compliance related:** Qanooni ya security idaron ke qawaaid jinhein todna jurm ya khilaf-warzi mana jata hai.
* **Financial or contractual:** Paise bachane (budget) ya kisi company ke sath kiye gaye muaahide (contract) ki shartein.

**IaC (Infrastructure as Code)** ki sab se zabardast khoobiyon mein se aik yeh hai ke yeh aapko in mein se kai policies ko **code ki madad se** lagoo karne ki taqat deta hai. Terraform ki duniya mein pehle hi do behtareen tools maujood hain jin par hum baat kar chuke hain — **`Checkov`** aur **`Trivy`** — aur hum inhein apne code mein custom policies lagane ke liye istemal kar sakte hain.

**Real-world misal (2021 AWS GP3 aur GP2 Volume):** Is baat ko bilkul aasan misal se samjho. Saal **2021** mein **AWS** ne apni general-purpose storage devices mein aik upgrade ka elan kiya. Unhon ne purane **GP2 Volume** ki jagah naya **GP3 Volume** mutaarif karwaya. Purane GP2 ko chor kar naye GP3 par na jane ki koi maqool wajah bachi hi nahi thi, kyunke naya GP3 **tez (faster)** bhi tha aur **sasta (cheaper)** bhi! Iska matlab yeh tha ke agar koi developer ghalti se purana GP2 use kar le, toh company **zyada paise de kar kamzor (kharab) performance** khareed rahi hoti. Ab ghaur karo: purana GP2 likhna koi **code error nahi** hai — `terraform validate` usay bilkul theek maan lega aur AWS bhi usay khushi se bana dega. Lekin yeh bilkul waisi ghalti hai jise aap **code (custom policy)** ki madad se rok sakte hain.

Apne **khud ke custom rules** likh kar lagoo karna mumkin toh hai, magar yeh **chhota ya aasan kaam (trivial) nahi** hai. Iske ilawa rules lagoo karne ke liye **alag-alag jaghein** bhi hoti hain:

* **Is chapter (Chapter 7) mein:** Hamari tawajjah rules ko seedha **aapke code ke andar hi** (deploy ya plan se pehle) lagoo karne par hai.
* **Agle chapter (Chapter 8) mein:** Hum baat karenge ke policies ko **planning wali taraf** (jab Terraform plan banta hai) kaise lagoo kiya jata hai.

## 7.5.1 OPA With TFLint

**`OPA` (Open Policy Agent)** aik **declarative framework** hai — yaani aap computer ko sirf yeh batate hain ke **"kya usool hona chahiye"**, na ke yeh ke "kaise jaanch karni hai." Is ke andar developers **`Rego`** naam ki aik standard language istemal kar ke policies likhte hain. In policies se aap mukhtalif pabandiyan laga sakte hain, maslan:

* Yeh lazmi banana ke kisi resource ke **name attribute** ka aik khaas format ho.
* Kisi khaas **feature ke istemal par pabandi** lagana.
* Ya yeh lazmi banana ke jin resources par **tags** lag sakte hain, un par kuch khaas tags zaroor lage hon.

Aik framework hone ki wajah se `OPA` ko aksar doosre projects ke sath jor (integrate kar) diya jata hai jab wahan policy support chahiye ho. **`TFLint`** ke paas bhi aik aisa hi plugin hai jo aapko `OPA` ki **`Rego`** language mein apni policies likhne ki sahulat deta hai.

> **Note:** **`Rego`** seekhna **mushkil** hai. `TFLint` ke sath `OPA` istemal karne par zyada tar sirf usi waqt ghaur karna chahiye jab **aapki team pehle se kahin aur `OPA` istemal kar rahi ho**. Warna sab se behtar faisla yeh hai ke **is section (7.5.1) ko chhor kar seedha section 7.5.2 par chale jayein**, kyunke **`Checkov`** ke sath custom policies likhna kahin zyada aasan hai.

Shuru karne ke liye aapko apne project mein aik directory **`.tflint.d/policies`** banani chahiye, kyunke `OPA` plugin apni policy files yahin dhoondhne ki umeed rakhta hai. Iske sath hi aapko apni **`.tflint.hcl`** configuration file mein `OPA` plugin bhi shamil karna hoga.

**Listing 7.29 Enabling OPA plugin**

Yeh plugin block aap apne project ki **root directory** mein mojood **`.tflint.hcl`** file ke andar shamil karenge. Plugin download karne ke liye usi folder ke terminal mein **`tflint --init`** chalayein, aur checks chalane ke liye **`tflint`** (ya apni `makefile` ke zariye **`make test_tflint`**) chalayein. (Asli file mein `#A` aur `#B` wali book annotations aur neeche ke comments mat dalna.)

```hcl
plugin "opa" {
  enabled = true
  version = "0.6.0" #A
  source  = "github.com/terraform-linters/tflint-ruleset-opa" #B
}

#A This version may have changed since publication. Make sure to use the latest versions.
#B The OPA plugin, like the others, lives on Github.
```

**Har line ka aasan matlab:**

* **`plugin "opa" {`:** `TFLint` ke liye `opa` naam ka plugin block shuru hota hai taake custom Rego policies chalai ja sakein.
* **`enabled = true`:** Is `opa` plugin ko chalu (on) karta hai.
* **`version = "0.6.0" #A`:** Plugin ka exact version fix karta hai. Book chhapne ke baad yeh version badal chuka ho sakta hai, is liye hamesha latest version istemal karne ki tasdeeq kar lein.
* **`source  = "[github.com/terraform-linters/tflint-ruleset-opa](https://github.com/terraform-linters/tflint-ruleset-opa)" #B`:** Batata hai ke yeh plugin (baqi plugins ki tarah) GitHub par kis address se download hoga.
* **`}`:** Plugin block ko band karta hai.

Yahan se aap apni policies banana shuru kar sakte hain. **`Rego`** language bohat wasee aur bhari (rich) hai, aur iske upar **`TFLint` ke apne packages** bhi jure hue hain. Aik zaroori hoshiyari wali baat: **`TFLint` ka yeh `OPA` plugin abhi bhi experimental** hai — yani alag-alag versions ke darmiyan kuch cheezein badal sakti hain. Is liye sab se behtareen tareeqa yeh hai ke aap plugin ki mojooda documentation ([https://mng.bz/zZja](https://mng.bz/zZja)) parhein, jis mein policy banane ke mukhtalif hisson ki bohat shandar aur qadam-ba-qadam rehnumai di gayi hai.

**Real-world misal (S3 bucket ka naam):** `TFLint` project ki website ([https://mng.bz/0Q4x](https://mng.bz/0Q4x)) par aik misal maujood hai jis mein `OPA` ki `Rego` language istemal kar ke **S3 buckets** ke naam par aik khaas rule lagaya gaya hai.

**Listing 7.30 OPA example policy**

Yeh policy aap apne project ki **root directory** ke andar **`.tflint.d/policies`** directory mein aik **`.rego`** file bana kar rakhte hain (writer ne file ka koi exact naam tajweez nahi kiya, sirf folder ka naam bataya hai). Isay run karne ke liye project ki root directory ke terminal mein pehle **`tflint --init`** (agar pehle nahi chalaya) aur phir **`tflint`** (ya **`make test_tflint`**) chalayein. (Asli `.rego` file mein `#A` se `#D` wali annotations aur neeche ke comment blocks nahi dalne.)

```rego
package tflint

import rego.v1

deny_invalid_s3_bucket_name contains issue if { #A
	buckets := terraform.resources("aws_s3_bucket", {"bucket": "string"}, {}) #B
	name := buckets[_].config.bucket
	not startswith(name.value, "example-com-") #C

	issue := tflint.issue(`Bucket names should always start with "example-com-"`, name.range) #D
}

#A This is where the policy name comes from.
#B This call looks through resources for S3 buckets.
#C If the name starts with "example-com-" then the policy ends here and the issue isn't created.
#D This last step saves the generated issue so it gets raised by TFLint.
```

**Har line ka aasan matlab:**

* **`package tflint`:** Yeh line batati hai ke is file ke rules `tflint` package ka hissa hain — `OPA` plugin isi naam se apni policies dhoondhta aur parhta hai.
* **`import rego.v1`:** `Rego` language ke naye `v1` syntax ko chalu karta hai taake neeche `contains ... if` jaisa saaf tareeqa chal sake.
* **`deny_invalid_s3_bucket_name contains issue if { #A`:** Yahan se policy ka naam (`deny_invalid_s3_bucket_name`) aata hai. Bilkul bacchon ki tarah samjho: yeh line keh rahi hai ke *"agar is bracket ke andar di gayi sari baatein sach sabit hon, toh aik `issue` (shikayat/error) bana kar is policy ke natije mein daal do."*
* **`\tbuckets := terraform.resources("aws_s3_bucket", {"bucket": "string"}, {}) #B`:** Yeh line poore Terraform code ko chhan kar sirf **`aws_s3_bucket`** resources nikaalti hai, unke andar se `bucket` attribute (jo `string` text hona chahiye) ki maloomat mangwati hai, aur sab ko `buckets` naam ke dabbe (list) mein save kar deti hai. Aakhiri khali `{}` kisi izafi option ke liye hota hai.
* **`\tname := buckets[_].config.bucket`:** Yahan `[_]` ka matlab hai **"list mein mojood har aik bucket ko bari-bari check karo."** Har bucket ki config mein se uska `bucket` object nikaal kar `name` variable mein rakh diya jata hai (is `name` ke andar bucket ka asli naam `name.value` aur file ki jagah `name.range` dono maujood hote hain).
* **`\tnot startswith(name.value, "example-com-") #C`:** Yeh asli chowkidar line hai! Check karti hai ke kya bucket ka naam **`"example-com-"`** se shuru **nahi** (`not`) hota.
* Agar naam `"example-com-"` se shuru **hota hai** (theek hai), toh `not startswith(...)` ghalat ho jata hai — policy wahin khatam ho jati hai aur koi error (`issue`) nahi banta!
* Agar naam `"example-com-"` se shuru **nahi hota** (ghalat hai), toh yeh shart sach ho jati hai aur code agli line par barh jata hai.


* `\tissue := tflint.issue(\`Bucket names should always start with "example-com-"`, name.range) #D`:** Yeh aakhiri qadam hai — ghalti milne par `tflint.issue(...)`ke zariye shikayat (issue) bana kar save karta hai taake`TFLint` usay screen par utha (raise kar) sake. Is mein do cheezein di jati hain: pehla woh saaf paigham jo developer ko dikhega (``Bucket names should always start with "example-com-"``), aur doosra **`name.range`** jo `TFLint` ko batata hai ke yeh ghalti kis file ki kis line par hai.
* **`}`:** Policy block band hota hai.

## 7.5.2 Custom Checkov Rules

**`Checkov`** ke paas bhi custom policies lagoo karne ki taqat maujood hai, aur kai tareeqon se iske sath kaam karna **`OPA` aur `Rego` ke muqable mein bohat zyada aasan** hai. Dono ke beech ka seedha farq (trade-off) dekhein:

* **`TFLint`:** Custom policies banane ke liye aapko ya toh **`OPA` (`Rego`)** seekhna parta hai ya **`Go`** language.
* **`Checkov`:** Custom policies aik **bilkul sada `YAML` file** se parh sakta hai.

**`YAML`** ko khaas tor par is liye design kiya gaya tha ke data likhna insaanon ke liye parhne aur samajhne mein zyada aasan (human-friendly) ho. Yeh **`JSON` ka superset** hai — is ka matlab yeh hai ke `YAML` har `JSON` file ko parh sakta hai, aur iske upar apni mazeed aasan sahulaten bhi rakhta hai.

**Real-world misal (mehangi GPU wali AWS Instance Families rokna):** Aaiye ek aasan misal dekhte hain ke apni teams ko kuch khaas **AWS Instance Families** istemal karne se rokne ke liye kya karna parta hai. Kuch instance families bohat zyada mehangi ho sakti hain — jaise **`P` aur `G` lines**, jin ke andar **GPUs** lage hote hain. Agar koi developer ghalti se in mein se aik machine bhi chala (launch kar) de, toh aapka poora cloud **budget tabah** (bohat bada bill) ho sakta hai! Is liye hum `Checkov` mein aik custom policy laga kar usay pehle hi rok sakte hain.

**Listing 7.31 Checkov YAML example policy**

Yeh policy file aap apni shared custom policies wali **Git repository** (ya project ke bahar/andar rakhi kisi local policies directory) mein aik `.yaml` ya `.yml` file ki shakal mein rakhte hain — writer isay agli **Listing 7.32** mein Git repository URL ([https://github.com/YOUR_ORGANIZATION/custom_policies.git](https://github.com/YOUR_ORGANIZATION/custom_policies.git)) ke zariye `makefile` se run karta hai. Run karne ke liye terminal mein **`make test_checkov`** chalate hain.

*(Zaroori ehtiyat: bilkul pichli YAML listings ki tarah book ke text copy/print mein `definition:` ke neeche `- cond_type:` aur `- "aws_instance"` ki indentation aage-peeche chhap gayi hai. Neeche code bilkul kitab ke mutabiq as-it-is diya gaya hai, lekin apni asli `.yaml` file mein `and:` ke neeche `- cond_type:` ko aur `resource_types:` ke neeche `- "aws_instance"` ko sahih YAML spaces de kar indent zaroor kar lein, warna YAML parser error dega. Sath hi asli file mein `#A` se `#K` notes mat rakhein.)*

```yaml
---
metadata:
  # Every policy has metadata describing it.
  name: "Disable the P and G families of AWS Instances." # Human-readable policy name.
  id: "CKV2_CUSTOM_AWS_1" # Unique policy ID (consider adding your company prefix).
  category: "COST_SAVINGS" # Useful for grouping and reports.
definition:
  and:
    # Rule 1: look at a resource attribute and block p<digit>.* instance types.
    - cond_type: "attribute"
      resource_types:
        # Any listed resource type is checked; only aws_instance is relevant here.
        - "aws_instance"
      attribute: "instance_type" # Target attribute on the resource.
      operator: "not_regex_match" # Policy fails if the regex matches instance_type.
      value: '^p\d\..*$' # Matches patterns like p3., p4., p5.
    # Rule 2: same check as above, targeting g<digit>.* instance types.
    - cond_type: "attribute"
      resource_types:
        - "aws_instance"
      attribute: "instance_type"
      operator: "not_regex_match"
      value: '^g\d\..*$' # Matches patterns like g4., g5., etc.
      
#A Every policy has metadata describing it.
#B This is the human readable name of the policy.
#C Each policy needs a unique ID. Consider using your company name as part of it.
#D Categories are useful when creating reports.
#E This rule is looking at a resource attribute.
#F Any of the listed resource types will be looked at, but only one is relevant right now.
#G This is the attribute of the resource that will be looked at for the policy.
#H If the regex matches the instance type then the policy will fail.
#I This regex looks for the pattern P, a number, and a period: "p3.", "p4.", "p5." all match.
#J This rule is very similar to the above, with a different regex value.
#K This regex looks for the pattern G, a number, and a period.
```

**Har line ka aasan matlab:**

* **`---`:** Yeh `YAML` file ka standard shuruaati nishan hota hai jo batata hai ke aik naya document shuru ho raha hai.
* **`metadata: #A`:** Har policy mein uski apni pehchan aur tafseel (**metadata**) hoti hai jo usay bayan karti hai.
* **`name: "Disable the P and G families of AWS Instances." #B`:** Insaanon ke parhne layaq saaf naam jo batata hai ke yeh policy kya kar rahi hai (AWS ki `P` aur `G` families ko band karna).
* **`id: "CKV2_CUSTOM_AWS_1" #C`:** Har policy ki aik munfarid (**unique**) pehchan ID hona lazmi hai. Apni policy banate waqt is mein apni company ka naam shamil karne par ghaur karein taake ID kisi aur rule se na takraye.
* **`category: "COST_SAVINGS" #D`:** Is policy ka khana/category (`COST_SAVINGS`, yaani paise bachana). Reports banate waqt categories bohat kaam aati hain.
* **`definition:`:** Yahan se policy ka asli checking rule shuru hota hai.
* **`and:`:** Iska matlab hai ke neeche di gayi **dono** shartein ek sath poori honi chahiye — na `P` family chalegi AUR na hi `G` family chalegi! Agar koi aik bhi toot gayi, toh policy fail ho jayegi.
* **`- cond_type: "attribute" #E`:** Pehli shart — batati hai ke yeh rule resource ke kisi **attribute** (andar ki kisi setting) ko dekh raha hai.
* **`resource_types: #F` aur `- "aws_instance"`:** Jin resource types ko check karna hai unki list — list mein di gayi har type dekhi jayegi, lekin abhi hamare kaam ki sirf aik type (`"aws_instance"`) hai.
* **`attribute: "instance_type" #G`:** Us resource ke andar jis exact attribute par nazar rakhni hai, woh `instance_type` hai.
* **`operator: "not_regex_match" #H`:** Check karne ka tareeqa! Iska seedha matlab yeh hai ke **agar regex pattern `instance_type` se match ho gaya, toh policy fail ho jayegi** (aur agar match **na** hua toh pass).
* **`value: '^p\d\..*$' #I`:** Yeh woh regex pattern hai jo **`P` family** ko pakarta hai. Bilkul bacchon ki tarah har nishan tod kar samjho:
* `^` = naam ki bilkul shuruaat se dekho.
* `p` = pehla harf `p` ho.
* `\d` = uske foran baad koi aik number (`0` se `9`, jaise `3`, `4`, `5`) ho.
* `\.` = uske baad asli dot ya nuqta (`.`) ho.
* `.*` = nuqte ke baad kuch bhi aaye (jaise `xlarge` ya `24xlarge`).
* `$` = aur wahin naam khatam ho.
* Nateeja: **`"p3."`, `"p4."`, `"p5."`** (jaise `p3.2xlarge`) sab is pattern se match ho kar **block/fail** ho jayenge!


* **`- cond_type: "attribute" #J` se `operator: "not_regex_match"` tak:** Bilkul upar wali shart ki naqal hai — `aws_instance` ke `instance_type` ko check karti hai, bas aakhir mein alag regex value di gayi hai.
* **`value: '^g\d\..*$' #K`:** Yeh pattern bilkul upar jaisa hai, bas `p` ki jagah **`g`** dhoondhta hai — yaani `g`, aik number, aur dot (`.`), jis se **`"g3."`, `"g4."`, `"g5."`** wali GPU instances match ho kar **block/fail** ho jayengi!

`Checkov` mein **`Python`** ke zariye policies likhne ki sahulat bhi maujood hai. Lekin **zyada tar cases mein aapko bas `YAML` option hi istemal karna chahiye**. Wajah bilkul seedhi hai: `Python` lane se aik **izafi pechidgi (complexity)** ki parat jur jati hai jis ki zyada tar waqt bilkul zaroorat nahi hoti. `Python` sirf aik hi soorat mein sahi maani rakhta hai: jab aapko apni policy ke andar koi **`API call`** (kisi bahar ke system ya service se live maloomat mangwana) shamil karni pare.

Ab aik aham architectural baat samjho: halan ke aap apni custom policies ko apne banaye har project ke andar alag-alag copy kar ke rakh sakte hain, lekin yeh bohat bari **maintenance museebat (nightmare)** ban jata hai (kal ko aik rule badalna pare toh 50 projects mein ja kar badalna parega!). Is ka hal **`Checkov`** ke paas pehle se hai: yeh policies ko seedha kisi **Git repository** se load kar sakta hai — jin mein aapke SCM par rakhi **remote** repositories bhi shamil hain. Bohat si alag-alag azad policies sambhalne ke bajaye aap aik **mushtarka (shared) repository** bana sakte hain jis mein woh tamam policies hon jo aapke sare modules par laagu hoti hain. Jab us **aik hi repository** mein policies update hongi, toh **har repository** khud-ba-khud unhi nayi policies ko istemal karne lagegi.

Jab hum ne yeh policies aik repository mein rakh di hain, toh ab humein `Checkov` ko batana hoga ke unhein kahan se uthana hai. `TFLint` ke bar-aks (writer ke mutabiq) `Checkov` kisi aisi standard configuration file ka istemal nahi karta jahan hum yeh define karein. Iske bajaye humein apni **`makefile`** ko update kar ke aik naya **command-line flag** dalna hoga jo `Checkov` ko bataye ke policies kahan se download (pull) karni hain. Is tarah jo koi bhi `makefile` chalayega, woh khud-ba-khud sahih command run karega.

**Listing 7.32 Checkov makefile with remote policies**

Yeh code aap apne project ki **root directory** mein mojood **`makefile`** (bina kisi extension ke) ke andar dalenge — yani Listing 7.24 wale `test_checkov` target ko is naye tareeqe se update kar denge. Run karne ke liye usi folder ke terminal mein **`make test_checkov`** (ya **`make security`** agar `security` target `test_checkov` ko call kar raha ho) likhein. (Asli `makefile` mein `checkov --directory . $(CHECKOV_OPTIONS)` se pehle **Tab** lagana lazmi hai, aur book ki `#A`, `#B`, `#C` annotations asli file mein mat dalna.)

```makefile
 #A
CHECKOV_OPTIONS:=--external-checks-git https://github.com/YOUR_ORGANIZATION/custom_policies.git #B

.PHONY: test_checkov
test_checkov:
	checkov --directory . $(CHECKOV_OPTIONS) #C

#A All of the flags should be in a single line.
#B It's common to put customizable flags as variables so they can be overridden by users.
#C Now we add in our options, including the link to our custom policies.
```

**Har line ka aasan matlab:**

* **`#A`:** Yeh note upar wali khali jagah se neeche ki options line ki taraf ishara karta hai — tamam command-line flags **aik hi line** mein honay chahiye.
* **`CHECKOV_OPTIONS:=--external-checks-git [https://github.com/YOUR_ORGANIZATION/custom_policies.git](https://github.com/YOUR_ORGANIZATION/custom_policies.git) #B`:** Yahan `CHECKOV_OPTIONS` naam ka variable set kiya gaya hai (yeh aam tareeqa hai taake zaroorat parne par users command line se apni value pass kar ke isay override kar sakein). Flag **`--external-checks-git`** `Checkov` ko batata hai ke di gayi Git repository URL se custom policies uthani hain — asli kaam mein `YOUR_ORGANIZATION/custom_policies.git` ki jagah apni organization ki asli shared policies repository ka link lagta hai.
* **`.PHONY: test_checkov`:** Make ko batata hai ke `test_checkov` koi nayi file nahi banata, har baar bulane par zaroor chalna chahiye.
* **`test_checkov:`:** Target ka naam jise terminal se `make test_checkov` likh kar chalaya jata hai.
* **`\tcheckov --directory . $(CHECKOV_OPTIONS) #C`:** Tab de kar likhi asli command — yeh mojooda folder (`.`) ko scan karti hai aur sath hi `$(CHECKOV_OPTIONS)` ke zariye hamari remote Git repository wali custom policies ka link bhi `Checkov` ko de deti hai.

---

# 7.6 Automating Chores

Ghar ke chhote-mote roz-marra ke kaam (*chores*) — jaise roz kamra saaf karna ya cheezein tarteeb se rakhna — kisi ko pasand nahi hote. Bad-qismati se programming mein bhi aise hi bohat se **chores** (boriyat bhara aur baar-baar karna parne wala *busy work*) hote hain: chhoti cheezon se le kar (maslan code ki standard formatting ek jaisi rakhna) bare kaamon tak (maslan module ki mukammal documentation banana). Lekin programmers ko **automation** (kaam machine se khud-ba-khud karwana) bohat pasand hoti hai, aur aise bohat se tools maujood hain jo programming ke yeh aam chores khud chala dete hain. Terraform ke andar apni **kai built-in commands** bhi maujood hain jo yeh kaam aasan karti hain, aur poore Terraform ecosystem mein bhi bohat se bahar ke tools milte hain jinhein hum is section mein bari-bari seekhenge.

Pichle sections ki tarah yahan bhi hum apni usi **`makefile`** ko aage barhayenge aur us mein apne automated chores shamil karenge. Is maqsad ke liye hum aik naya **high-level target** banayenge jiska naam (bilkul munasib tor par) **`chores`** hoga, taake hum apni sari chore automation sirf **aik hi command** se chala sakein. (Chhoti si baat note karein: kitab ke asli text mein ghalti se `"single comment"` chhap gaya hai, jis ka asal matlab **`single command`** hai — yani **`make chores`**.) Halan ke yeh dekhne mein aik chhoti si cheez lagti hai, magar asli kaam mein yeh bohat taqatwar hai, kyunke developers ko apni documentation aur formatting update karne ke liye alag-alag commands yaad rakhne ke bajaye sirf **`make chores`** chalana hoga.

> **Tip:** Hum jo kuch targets ab banane wale hain unki jhalak pehle **listing 7.6** mein dikhai gayi thi (yaad rahe ke kitab mein listing 7.5 aur 7.6 aapas mein ulat chhap gayi thin, is liye woh code asal mein listing 7.5 mein nazar aaya tha, jahan target ka naam `document` tha). Is liye inhein dekhte aur apni file mein daalte waqt khayal rakhein ke **duplicate targets** (aik hi naam ke do targets) na ban jayein. Agar aisa ho, toh **Make** aapko warning de deta hai.

**Listing 7.33 Makefile chore target**

Yeh code aap apne project ki **root directory** mein maujood **`makefile`** (bina kisi extension ke) ke andar shamil karenge. Run karne ke liye usi folder ke terminal mein **`make chores`** likhein (dhyan rahe ke is ke andar bulaye gaye `documentation` aur `format` targets aage **Listings 7.34** aur **7.37** mein banaye jayenge, aur asli `makefile` mein `#A` wali book annotations mat dalna).

```makefile
.PHONY: chores
chores: documentation format #A

#A As new automations are added this target can be expanded.
```

**Har line ka aasan matlab:**

* **`.PHONY: chores`:** Yeh line `Make` ko batati hai ke `chores` naam ka target disk par koi asli file nahi banane wala, is liye jab bhi koi `make chores` chalaye, isay har baar zaroor chalaya jaye.
* **`chores: documentation format #A`:** Yeh aik **group target** hai — is ke neeche apni koi command nahi likhi, balkay `documentation` aur `format` ko iski **dependencies** banaya gaya hai. Jab aap `make chores` chalate hain, toh `Make` pehle `documentation` target chalata hai aur phir `format` target chalata hai. Jaise-jaise mustaqbil mein nayi chore automations aati jayein, bas is line ke aakhir mein unke naam jor kar is target ko barhaya ja sakta hai.

## 7.6.1 Terraform-Docs

Jab aap aise modules bana rahe hon jinhein baar-baar aur mukhtalif log istemal karein (**reusable modules**), toh **achi documentation likhna** us poore kaam ke sab se aham hisson mein se aik hai. Agar aap chahte hain ke log aapke modules istemal karein, toh unhein saaf-saaf dikhna aur samajh aana chahiye ke us module ko kaise chalana hai. Iska aik nihayat zaroori hissa apne **inputs** (variables) aur **outputs** ki **tafseeli descriptions** likhna hai.

Masla yeh hai ke har baar kisi user ko poora **source code** khol kar parhna pare, toh yeh koi acha tajurba (*great user experience*) nahi hota. Aur doosri taraf, code mein se descriptions ko haath se copy kar ke documentation file mein paste karna bohat **boriyat bhara (tedious)** aur **ghaltiyon se bhara (error-prone)** kaam hai (kyunke code badal jata hai aur documentation purani reh jati hai!).

**`terraform-docs`** utility is masle ko bohat khoobsurti se hal karti hai:

* Yeh aapke Terraform code ko khud parhti hai aur alag-alag formats mein khud-ba-khud documentation bana deti hai — jin mein sab se mashhoor format **`markdown table`** hai.
* Aap `terraform-docs` ko yeh bhi keh sakte hain ke woh is nayi bani documentation ko kisi **doosri documentation file ke andar daal (inject kar) de**.
* **Aam istemal:** Yeh zyada tar kisi repository ki **`README.md`** file mein istemal hota hai, taake project ki apni description, installation ki hidayat, aur author ke mutabiq doosri zaroori maloomat ke sath-sath tamam **inputs, outputs, modules, aur banaye gaye resources** khud-ba-khud us `README.md` mein aa jayein.

Yeh aik baar (one-off) ka kaam bhi nahi hai! Jaise-jaise aapke modules badalte jayein, aap **`terraform-docs`** ko baar-baar chala sakte hain — yeh pehle se maujood documentation ko **usi jagah (in place)** update kar dega, aur `terraform-docs` ke khaas hisse se **bahar** aap ne jo bhi apni custom baatein likhi hongi unhein bilkul nahi chherega.

Iske ilawa **`terraform-docs`** aik bohat kaam ka flag **`--output-check`** bhi deta hai, jis ki madad se yeh test kiya ja sakta hai ke documentation pehle se up-to-date hai aur usay dobara banane ki zaroorat nahi hai (aur agar purani ho toh yeh error de kar CI ya pre-commit ko rok sakta hai).

**Listing 7.34 Makefile targets for terraform-docs**

Yeh targets aap apne project ki **root directory** wali **`makefile`** mein add karenge. Documentation update karne ke liye usi folder ke terminal mein **`make documentation`** (ya **`make chores`**) chalayein, aur sirf yeh check karne ke liye ke documentation taza hai ya nahi (bina file badle), **`make test_documentation`** chalayein. (Asli `makefile` mein `terraform-docs` wali dono lines se pehle **Tab** lagana lazmi hai, aur `#A`, `#B` wali book annotations asli file mein mat dalna.)

```makefile
.PHONY: documentation
documentation: #A
	terraform-docs -c .terraform-docs.yml .

.PHONY: test_documentation
test_documentation: #B
	terraform-docs -c .terraform-docs.yml --output-check .

#A This target updates our documentation for us.
#B This target only tests that our documentation is up to date, but does not change anything.
```

**Har line ka aasan matlab:**

* **`.PHONY: documentation`:** `Make` ko batata hai ke `documentation` target har baar chalna hai (kyunke `README.md` pehle se mojood ho sakti hai, warna Make usay skip karne ki ghalti na kare).
* **`documentation: #A`:** Yeh target hamari documentation ko asal mein update (tabdeel) kar deta hai.
* **`\tterraform-docs -c .terraform-docs.yml .`:** Tab ke baad likhi command — `terraform-docs` tool ko **`-c .terraform-docs.yml`** ke zariye batati hai ke settings kis config file se parhni hain, aur aakhiri dot (`.`) ka matlab hai ke **mojooda folder** ka Terraform code scan karo.
* **`.PHONY: test_documentation`:** `test_documentation` ko phony target declare karta hai taake yeh har baar check zaroor chale.
* **`test_documentation: #B`:** Yeh target sirf yeh **jaanch (test)** karta hai ke documentation up-to-date hai ya nahi, magar kisi file mein **koi tabdeeli nahi karta** (yahi target pehle **Listing 7.11** ke pre-commit hook mein bhi call hua tha).
* **`\tterraform-docs -c .terraform-docs.yml --output-check .`:** Bilkul upar wali command jaisi hai, bas is mein **`--output-check`** flag juda hai taake file likhne ke bajaye sirf tasdeeq ho ke mojooda `README.md` bilkul taza hai.

**`terraform-docs`** mein aur bhi bohat se features hain jinhein **`.terraform-docs.yml`** naam ki configuration file se customize kiya ja sakta hai. Halan ke is config file mein milne wale zyada tar options command line se bhi pass kiye ja sakte hain, lekin **configuration file istemal karna achi practice hai** — is se yeh yaqeeni hota hai ke alag-alag users ke computers par banne wali documentation bilkul **aik jaisi (consistent)** rahegi. Default settings mein jo sab se aam tabdeelian ki jati hain woh yeh do hain:

* **Format set karna:** Yeh batana **lazmi (required)** hai ke documentation kis shakal mein bane.
* **Output file set karna:** Yeh batana ke bani hui documentation kis file mein rakhi jaye.

**Listing 7.35 terraform-docs basic settings**

Yeh file aap apne project ki **root directory** mein **`.terraform-docs.yml`** ke naam se banayenge (shuru mein dot ke sath). Isay direct run nahi kiya jata — jab aap terminal mein **`make documentation`**, **`make test_documentation`**, ya **`make chores`** (ya direct `terraform-docs -c .terraform-docs.yml .`) chalate hain, toh `terraform-docs` is file ko khud parhta hai. (Asli file mein `#A` se `#E` tak ki annotations aur neeche ke comment blocks nahi dalne.)

```yaml
formatter: "markdown table" #A

output:
  file: "README.md" #B
  mode: inject #C

sort:
  enabled: true #D
  by: required #E

#A There are a lot of options available, but "markdown table" is the most commonly used.
#B The file that you want to push your generated documentation to.
#C The inject mode puts the generated content between two comments while leaving the rest of the document alone.
#D Sorting is enabled by default, but if you want to have the documentation match the variables.tf file order you can disable it.
#E The default sort method is "name", but the "required" sort method prioritizes required variables.
```

**Har line ka aasan matlab:**

* **`formatter: "markdown table" #A`:** Documentation ki shakal (format) `"markdown table"` rakhi gayi hai. Bohat se doosre options bhi dastyab hain, lekin Markdown table sab se zyada istemal hone wala format hai.
* **`output:`:** Yahan se yeh setting shuru hoti hai ke bani hui documentation kahan aur kaise bhejni hai.
* **`  file: "README.md" #B`:** Us file ka naam jis ke andar generated documentation push (daali) jani hai — yahan hamari `README.md`.
* **`  mode: inject #C`:** **`inject` mode** bani hui documentation ko do khaas comments ke beech mein rakh deta hai aur baqi poore document ko bilkul waisa ka waisa (bina chhere) chhor deta hai.
* **`sort:`:** Yahan se inputs/variables ki tarteeb (sorting) ki setting shuru hoti hai.
* **`  enabled: true #D`:** Sorting default tor par bhi chalu (`true`) hoti hai; agar aap chahein ke documentation mein variables bilkul usi tarteeb mein aayein jis mein woh `variables.tf` file mein likhe hue hain, toh aap isay `false` (disable) kar sakte hain.
* **`  by: required #E`:** Sorting ka default tareeqa `"name"` (A se Z tak naam ke mutabiq) hota hai, lekin **`"required"`** method un variables ko sab se upar (tarjeeh / priority par) dikhata hai jin ki value dena **lazmi** hai — taake module use karne wale ko sab se pehle woh inputs dikhein jo dena zaroori hain!

Yeh sab set karne ke baad developers ab **`make documentation`** ya **`make chores`** chala kar apni `README.md` file khud-ba-khud update kar sakte hain. Lekin hamari settings — aur khaas tor par **`inject` mode** — ke liye zaroori hai ke hum apni `README.md` file ko sahi tarah format karein, yaani us mein **placeholder comments** daal dein taake `terraform-docs` ko exact pata chale ke usay generated content kis jagah rakhna hai.

**Listing 7.36 terraform-docs readme example**

Yeh file aapke project ki **root directory** mein **`README.md`** ke naam se hoti hai. Isay khud chalana nahi hota — jab aap usi directory ke terminal mein **`make documentation`** ya **`make chores`** chalayenge, toh `terraform-docs` dono markers ke beech ka hissa khud bhar dega. (Asli `README.md` file mein `#A`, `#B` wali book annotations aur neeche wali explanation lines mat dalna.)

```markdown
# My Module

This is where you'd put a description of the module.

## Usage

<!-- BEGIN_TF_DOCS --> #A

<!-- END_TF_DOCS --> #B

#A From here to "END_TF_DOCS" is generated and controlled by terraform-docs.
#B From "BEGIN_TF_DOCS" to is generated and controlled by terraform-docs.
```

**Har line ka aasan matlab:**

* **`# My Module`:** Markdown ki main heading (project/module ka naam) — yeh `terraform-docs` ke section se bahar hai, is liye update hone par bhi mehfooz rahegi.
* **`This is where you'd put a description of the module.`:** Woh jagah jahan aap apne module ka aam taaruf aur wazahat likhenge (yeh bhi kabhi overwrite nahi hogi).
* **`## Usage`:** Markdown ki sub-heading jahan module istemal karne ka section shuru hota hai.
* **`<!-- BEGIN_TF_DOCS --> #A`:** Yeh aik HTML comment hai (is liye jab README GitHub waghera par render hoti hai, toh yeh nazar nahi aata!). Yeh `terraform-docs` ke liye shuruaati boundary hai — yahan se le kar `"END_TF_DOCS"` tak sara mawaad `terraform-docs` khud banata aur control karta hai.
* **`<!-- END_TF_DOCS --> #B`:** Yeh `terraform-docs` ke liye aakhiri boundary hai — `"BEGIN_TF_DOCS"` se le kar yahan tak ka hissa `terraform-docs` ke kabze mein rehta hai. (Chhoti si print note: kitab ki `#B` comment line mein `"to is"` likha hua hai, jahan asal jumle mein `"to here is"` hona chahiye tha.)

## 7.6.2 Terraform Fmt

Code ki formatting ka aik standard barkarar rakhna **Terraform chalane ke liye koi lazmi shart nahi hai** — agar indentation aage-peeche ho toh bhi Terraform code chal jata hai — magar yeh aik bohat **achi practice** hai. Aik jaisi formatting aur spacing se code ke sath kaam karna zyada khushgawar lagta hai aur usay parhna bohat aasan ho jata hai. Terraform ki aik khoobsurat baat yeh hai ke iski apni aik **aasan style guide** hai, jise is ke built-in **`terraform fmt`** tool se khud-ba-khud lagaya aur lagoo (enforce) kiya ja sakta hai.

Yahan aik aham baat samajh lena zaroori hai: **`terraform fmt` har best practice ya har coding standard ko enforce nahi kar sakta**, kyunke isay **jaan-boojh kar (by design) kaafi saada aur bunyadi (rudimentary)** tool banaya gaya hai. Doosre tools — jaise **`tflint`** ya woh **security scanners** (`Checkov`, `Trivy`) jinhein hum ne discuss kiya hai — sirf aapke code ke **format** par hi nahi, balkay uske **asli mawaad (actual content)** par bhi feedback dete hain. Is sab ke bawajood `terraform fmt` kuch **`low-hanging-fruit` errors** (yaani aisi aasan aur seedhi chhoti ghaltiyan jo foran samne aa jati hain) pakar leta hai, aur aapke alag-alag projects ke beech code ko aik jaisa (consistent) bana deta hai.

**Listing 7.37 Makefile targets for terraform fmt**

Yeh targets aap apne project ki **root directory** wali **`makefile`** mein shamil/update karenge (dhyan rahe ke pichli **Listing 7.8** wale `format` target ke sath duplicate na banayein, balkay usay is naye `-recursive .` wale tareeqe se update kar dein). Run karne ke liye usi folder ke terminal mein code khud format karne ke liye **`make format`** (ya **`make chores`**), aur sirf formatting check karne ke liye **`make test_format`** chalayein. (OpenTofu ke liye section **7.2.4** ke mutabiq `TF_ENGINE=opentofu` pass kar sakte hain. Asli `makefile` mein dono `$(TF_BINARY)` lines se pehle **Tab** lagana lazmi hai, aur `#A`–`#C` annotations asli file mein nahi dalni.)

```makefile
.PHONY: format
format: #A
	$(TF_BINARY) fmt -recursive . #B

.PHONY: test_format
test_format: #C
	$(TF_BINARY) fmt -check -recursive .

#A This target makes direct changes.
#B The TF_ENGINE variable lets us switch between OpenTofu and Terraform using the technique from 7.2.4.
#C This target only tests that the formatting is right, and returns and error if it would have made changes.
```

**Har line ka aasan matlab:**

* **`.PHONY: format`:** `Make` ko batata hai ke `format` koi file output nahi banata, har baar chalna hai.
* **`format: #A`:** Yeh target seedha aapki files mein **tabdeelian (direct changes)** kar ke unhein format kar deta hai.
* **`\t$(TF_BINARY) fmt -recursive . #B`:** Tab ke baad likhi command — yahan seedha `terraform` likhne ke bajaye `$(TF_BINARY)` variable use hua hai, jis se hum **section 7.2.4** ki technique aur `TF_ENGINE` variable ke zariye **OpenTofu** aur **Terraform** ke darmiyan aasani se switch kar sakte hain. Flag **`-recursive`** ka matlab hai ke sirf upar wala folder hi nahi balkay uske andar ke tamam subfolders ki `.tf` files ko bhi format karo, aur aakhiri dot (`.`) mojooda directory batata hai.
* **`.PHONY: test_format`:** `test_format` ko phony target declare karta hai (yahi target **Listing 7.11** ke pre-commit hook mein bhi call hua tha).
* **`test_format: #C`:** Yeh target sirf yeh **test** karta hai ke formatting sahih hai ya nahi — kisi file ko badalta nahi hai. Agar usay koi aisi file mile jise format karne ki zaroorat hoti, toh woh error wapas kar deta hai. (Chhota sa print typo: kitab ki `#C` note mein `"returns and error"` chhapa hai, jis ka asal matlab **`"returns an error"`** hai.)
* **`\t$(TF_BINARY) fmt -check -recursive .`:** Bilkul upar wali command jaisi hai, bas is mein **`-check`** flag add kar diya gaya hai taake woh files ko badalne ke bajaye sirf check kare aur ghalti par fail ho jaye.

## 7.6.3 Tflint Autofix

Halan ke hum **`tflint`** par pehle hi (**section 7.3.3** mein) tafseel se baat kar chuke hain, hum ne uska aik sab se behtareen feature chhor diya tha: **milne wale bohat se masail ko khud-ba-khud theek karne ki salaahiyat (autofix)**.

`tflint` ko masail khud theek karne ke liye kehna bilkul seedha aur aasan hai — bas command mein **`--fix`** flag pass karna hota hai. Kuch aham baatein zehan mein rakhein:

* `tflint` ka **har rule** automatically fix nahi ho sakta, lekin **bohat se rules** khud-ba-khud fix ho sakte hain.
* Koi rule jitna zyada **aasan (simple)** hoga, uske automatically fix hone ka imkaan utna hi zyada hoga. **Misal:** woh rule jo khaas **comment style** (maslan `//` ki jagah `#`) lazmi banata hai, enable hone ke baad khud-ba-khud fix ho sakta hai.
* **Ahem note:** Jab `tflint` fixes lagata hai, toh woh poori **file ko dobara format (reformat)** bhi kar deta hai, jis ki wajah se kuch **ghair-mutalliqa (unrelated) cheezein bhi badal sakti hain**. Lekin wahi kaam waise bhi `terraform fmt` chalane par hota hai, is liye yeh koi bada masla nahi hona chahiye.

**Listing 7.38 Makefile targets for tflint**

Yeh targets aap apne project ki **root directory** wali **`makefile`** mein add/update karenge (pichli **Listing 7.20** wale `test_tflint` target ko duplicate hone se bachayein!). Autofix chalane ke liye usi folder ke terminal mein **`make tflint_fix`** likhein, aur sirf test karne ke liye **`make test_tflint`** chalayein. (Asli `makefile` mein `tflint` wali tamam lines se pehle **Tab** lagana lazmi hai, aur `#A`–`#C` annotations asli file mein mat dalna.)

```makefile
.PHONY: tflint_fix
tflint_fix:
	tflint --init #A
	tflint --fix #B

.PHONY: test_tflint
test_tflint:
	tflint --init
	tflint #C

#A Just like with test_tflint we want to include the init call here.
#B The fix flag means that any rules which can be automatically fixed will be.
#C Without the fix flag this command only runs tests.
```

**Har line ka aasan matlab:**

* **`.PHONY: tflint_fix`:** `Make` ko batata hai ke `tflint_fix` koi file output nahi banata, jab bhi bulaya jaye zaroor chale.
* **`tflint_fix:`:** Yeh naya target hai jo masail khud theek karne ke kaam aata hai.
* **`\ttflint --init #A`:** Bilkul `test_tflint` ki tarah hum yahan bhi `init` call shamil karte hain taake zaroori plugins pehle tayyar/download hon.
* **`\ttflint --fix #B`:** **`--fix`** flag ka matlab hai ke jin rules ko automatically fix kiya ja sakta hai, woh khud-ba-khud fix kar diye jayenge.
* **`.PHONY: test_tflint`:** `test_tflint` ko phony target declare karta hai.
* **`test_tflint:`:** Sirf checking/testing karne wala target.
* **`\ttflint --init`:** Pehle plugins initialize karta hai.
* **`\ttflint #C`:** **`--fix`** flag ke baghair yeh command kisi file ko nahi badalti, balkay sirf tests chalati hai.

Is chore aur hamare baqi chores (`documentation` aur `format`) ke beech **aik bohat aham design farq** hai: **hum `tflint_fix` ko apne `chores` alias (target) mein shamil NAHI kar rahe.** Iski wajah bilkul wazeh hai — hum code mein koi bhi tabdeelian **bina jaanch-partaal (scrutiny)** ke khud-ba-khud lagoo nahi karna chahte! Behtar tareeqa yeh hai ke pehle **`tflint`** chala kar dekha jaye ke kaun si khilaf-warziyan (*violations*) maujood hain, aur phir soch-samajh kar faisla kiya jaye ke unhein kaise hal karna hai (aur is faisle mein aksar autofix chalana bhi shamil hoga).

> **Warning:** **`tflint`** bohat taqatwar hai aur uske paas bohat sare rules hain jo woh lagoo kar sakta hai, lekin **woh hamesha sahih nahi hota.** Halan ke yeh best practices ko aage barhata hai, phir bhi aise mauqe hote hain jahan best practices sahih faisla nahi hotin. **Apne autofixes ko hamesha review karein.**

**Real-world misal (AWS ke deprecated features):** Maan lo aapke paas aik aisi application hai jo **AWS ke kuch purane / khatam kiye jane wale (deprecated) features** istemal kar rahi hai, aur `tflint` unhein aik error ke tor par pakar raha hai. Halan ke yeh aisi cheez hai jis par aapko nazar rakhni chahiye, lekin aapki us khaas application ke liye yeh koi ghair-mutawaqqa (*unexpected*) baat nahi hai. Agar aap ne bina review kiye `tflint` ka autofix tool chala diya hota, toh aap aik aisi tabdeeli kar dete jo aap waqai nahi karna chahte thay — aur is se **mumkina tor par koi chalta hua system toot (break ho) sakta tha!**

Is ke bajaye jo **sahih step-by-step tareeqa** aapko apnana chahiye, woh yeh hai:

1. Pehle **`tflint`** (yaani `make test_tflint`) chalayein.
2. Uske **nataaij (results)** ko ghaur se **review** karein.
3. Jo warnings/errors aapki khaas zaroorat ki wajah se jaan-boojh kar hain, unke liye apne code mein **exceptions** (jaise section 7.3.3 mein seekha) add karein taake `tflint` unhein ignore kar de.
4. Ab **jo kuch baqi reh jaye**, us par **`autofix`** (`make tflint_fix`) chalayein.

---

# 7.7 Enforcing Quality With CI Systems

Ab hamare paas **CI (Continuous Integration)** ke liye aik mazboot bunyad (solid foundation) tayyar ho chuki hai. Hamare paas aise bohat se tools hain jo developers ke apne computers (local machines) par chal kar high-quality software banane mein madad dete hain, aur roz-marra ke chhote-mote kaam (*chores*) bhi chala kar code ko saaf aur samajhne mein aasan rakhte hain. Halan ke hum ne abhi gehrai wale (in-depth) asli tests nahi likhe, lekin hum ne unke liye jagah (placeholders/stubs) pehle hi bana li hai taake unhein baad mein (chapter 9 mein) jora ja sake — aur jo tools abhi lag chuke hain, un se hi hamare code ki quality abhi se barh sakti hai.

Ab hum aik qadam aur aage barhne ke liye tayyar hain: **in tools ke istemal ko lazmi (enforce) banana aur apne tests ko seedha PR (Pull Request) ke process mein shamil kar dena.**

## 7.7.1 Selecting A CI System

Sab se pehla qadam yeh faisla karna hai ke **kaunsa CI system** istemal kiya jaye. Is waqt dhoondhne ke liye bohat sare options maujood hain, kyunke CI bohat arse se chala aa raha hai aur waqt ke sath kai open source aur paid (proprietary) systems banaye gaye hain.

Kyunke CI software developers ki aik bunyadi practice hai, is baat ka bohat zyada imkaan hai ke aapki team ya company ke paas **pehle hi koi CI solution maujood ho** — agar aisa hai, toh seedhi si baat hai ke usi ko istemal kar lein. Saaf aur seedhe alfaaz mein batayein toh **CI ki taraf aisa kuch bhi khaas nahi hai jo Terraform ko doosri programming languages se alag banata ho** (albatta **delivery / CD** ki taraf kahani bilkul alag hai, jo hum agle chapter mein dekhenge). Is liye jo system pehle se dastyab hai usi ke sath chalne mein koi harj nahi.

Lekin agar aapke paas pehle se koi CI system nahi hai, toh aapko kuch faisle karne honge:

* **Sab se pehle apna SCM check karein:** Dekhein ke aapka Source Control Management system khud CI operations support karta hai ya nahi. **GitHub** aur **GitLab** dono ke paas apne bane-banaye (built-in) CI solutions hain (`GitHub Actions` aur `GitLab Pipelines`) jo nihayat maqool aur ache tools hain. Agar woh dastyab hon, toh shuruaat bilkul wahin se karni chahiye. Apne SCM ke andar hi maujood tool istemal karne ke do bare fayde hain:
* Naye logon ka setup (**onboarding**) kaafi aasan ho jata hai.
* Aapko SCM aur CI ko aapas mein jorne (linking) ki tension nahi leni parti.
* Writer saaf kehta hai ke zaati tor par woh apni talash yahin khatam kar dega, kyunke `GitLab Pipelines` aur `GitHub Actions` dono is chapter ke har CI use case ko nihayat aasani se sambhal lete hain.


* **Apna khud ka system chalana (self-hosting):** Aapke paas apna CI server khud chalane ka option bhi hai — iske liye darjanon tools maujood hain. Lekin **chhoti teams** ke liye apna nizam khud chalane aur sambhalne ka kharcha (waqt aur paisa), seedha koi SaaS (cloud par bani-banayi) service khareedne ke kharche se zyada par sakta hai — is liye pehle zaroor tolein ke kya is mehnat ka fayda bhi hai ya nahi.
* **Seedha usool:** Chhoti teams ko bas cloud versions (**`GitHub.com`**, **`GitLab.com`**) istemal kar lene chahiye. Aur koi organization jo itni bari ho ke usay koi khaas apni marzi ka (bespoke) nizam chahiye ho, uske paas pehle hi usay manage karne ke liye aik alag team hoti hai. Doosre lafzon mein, khud ko bhatkane se bachein aur **jo sab se aasan system dastyab hai, bas wahi istemal kar lein.**

## 7.7.2 Building The Basic Workflows

Aaj kal zyada tar CI systems taqreeban aik hi tareeqe se kaam karte hain. Developers mukhtalif **jobs** (kaam) define karte hain jo woh chalwana chahte hain, aur har job do cheezon par mushtamil hoti hai:

* **Triggers:** Woh waqia ya ishara jis se kaam shuru hota hai (maslan kisi shakhs ka SCM par commit push karna).
* **Steps:** Woh silsila-war qadam jo us trigger ke baad chalte hain (maslan test suite install karna aur phir usay run karna).

Aam tor par har job aik **3-qadam (three-step) process** hota hai, jo **Figure 7.4 (Basic CI workflow)** mein teeno blue boxes aur teeron (`-->`) ki madad se saaf dikhaya gaya hai:

<div align="center">
  <img src="./images/7.4.png" width="600"/>
</div>

* **Box 1 (`Checkout Project Repository`):** Sab se pehle CI runner project ki repository se aapka code download (checkout) karta hai.
* **Teer (`-->`) Box 2 (`Install Task-Specific Dependencies`):** Uske baad sirf us khaas kaam ke liye zaroori tools ya dependencies install ki jati hain (jaise `TFLint`, `Terraform`, ya `OpenTofu`).
* **Teer (`-->`) Box 3 (`Run the Task-Specific Check`):** Aakhir mein us khaas kaam ki jaanch (check/test) chalai jati hai taake pata chale ke code pass hai ya fail.



Abhi ke liye hum **`GitHub Actions`** par focus kar rahe hain kyunke yeh sab se zyada mashhoor SCM aur CI ka mel hai, magar yahan seekhe gaye sare concepts baqi tamam services par bhi bilkul usi tarah laagu hote hain. Misal ke tor par, har CI solution mein **share kiye jane wale actions ya scripts** ka apna naam aur version hota hai:

* **GitHub** isay **`marketplace action`** kehta hai.
* **GitLab** isay **`component`** kehta hai.
* **CircleCI** isay **`orb`** kehta hai.

Bayaan karne ke lafz mukhtalif hain, lekin peeche ka concept bilkul aik hi hai.

**Listing 7.39 Simple GitHub action**

Yeh workflow YAML file aapke project ke andar **`.github/workflows/`** directory mein rakhi jati hai (maslan agli misal mein `.github/workflows/tflint.yml`). Isay manual run nahi kiya jata — jaise hi aap repository par code push karte hain ya PR kholte/update karte hain, GitHub Actions isay khud chala deta hai. *(Zaroori ehtiyat: book se copy hone par YAML mein `- name:` se pehle ki indentation chhoot gayi hai; apni asli `.yml` file mein `- name:` ko `steps:` ke neeche sahi spaces ke sath indent karna lazmi hai, warna YAML error dega. Sath hi asli file mein `#A`–`#J` notes mat dalna.)*

```yaml
name: Lint

on: #A
  push:
  pull_request:

jobs:
  tflint:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout source code #B
        uses: actions/checkout@v4 #C

      - name: Setup TFLint
        uses: terraform-linters/setup-tflint@v4 #D

      - name: Run TFLint
        run: make test_tflint #E

#A Is chapter ke tamam actions ke liye hum yehi same events use karenge.
#B Hum repository ko checkout karne se start karte hain.
#C Yeh reusable checkout action us commit ko identify karke hamare liye checkout kar degi jis ne is action ko trigger kiya hai.
#D Zyada tar tools ke public actions mojood hotay hain jinhein aap CI mein unhein install karne ke liye use kar sakte hain.
#E CI mein bhi wohi makefile targets use karne se jo aap local par use karte hain, yeh yaqeeni hota hai ke aapke tests bilkul same hain.
```

**Har line ka aasan matlab:**

* **`name: Hello World #A`:** Is workflow ka naam jo GitHub ki website par dikhai deta hai.
* **`on: #B`:** Yahan se woh events (waqiyat) shuru hote hain jo is workflow ko start (trigger) karte hain.
* **`  push: #C`:** Jab koi developer repository par koi commit push karega, yeh workflow chal jayega.
* **`  pull_request: #D`:** Jab koi PR khulegi ya kisi pehle se khuli PR mein naya commit update hoga, yeh workflow chal jayega.
* **`jobs: #E`:** Aik hi workflow file ke andar aik se zyada jobs rakhi ja sakti hain; yeh section unki list shuru karta hai.
* **`  hello-world: #F`:** Workflow ke andar pehli job ka naam `hello-world` hai.
* **`    runs-on: ubuntu-latest #G`:** GitHub alag-alag virtual machines (runners) deta hai (Linux, Windows, macOS); Terraform ke liye **`ubuntu-latest`** sab se behtareen option hai.
* **`    steps: #H`:** Har job mein qadam (steps) ki tarteeb hoti hai — yahin asli kaam anjaam pata hai.
* **`- name: Hello World #I`:** Pehle (aur iklaute) step ka aasan naam.
* **`        run: echo Hello World #J`:** Yeh step shell mein sirf aik command (`echo Hello World`) chalata hai.

Zahiri baat hai ke aik sada `Hello World` hamare liye zyada kaam ka nahi hota. Hum asal mein yeh chahte hain ke:

1. Apna code download karein.
2. Apna testing tool install karein.
3. Us tool ko code par chala kar tasdeeq karein ke tests pass hote hain.

Is ke liye hum **`GitHub marketplace actions`** ka fayda uthayenge — yeh woh shared, bane-banaye actions hote hain jinhein users apni pipeline mein seedha jor sakte hain. Hamari pehli asli misal mein hum yahi 3 kaam karenge: code download karna, **`TFLint`** install karna, aur apni **`makefile`** use kar ke `TFLint` chalana.

Chalein isay `TFLint` par lagate hain. Hum aik aisa workflow banana chahte hain jo har commit push aur har PR par chale. Apne project ke andar **`.github/workflows/tflint.yml`** file bana kar us mein yeh workflow likhenge.

**Listing 7.40 TFLint on GitHub Actions**

Yeh file aap apne project ki root directory ke andar **`.github/workflows/tflint.yml`** path par banayenge. Isay GitHub par repository mein push karne ya PR banane par GitHub Actions khud run karta hai. *(Asli file mein `- name:` lines ko `steps:` ke neeche sahi YAML spaces de kar indent karein, aur `#A`–`#E` book notes hata dein.)*

```yaml
name: Lint

on: #A
  push:
  pull_request:

jobs:
  tflint:
    runs-on: ubuntu-latest

    steps:
- name: Checkout source code #B
        uses: actions/checkout@v4 #C

- name: Setup TFLint
        uses: terraform-linters/setup-tflint@v4 #D

- name: Run TFLint
        run: make test_tflint #E

#A We'll use these same events for all of our actions in this chapter.
#B We start by checking out the repository.
#C The reusable checkout action will identify the commit that triggered this action and check it out for us.
#D Most tools have public actions you can use to install them in CI.
#E Using the same makefile targets on CI that you do locally ensures your tests are the same.
```

**Har line ka aasan matlab:**

* **`name: Lint`:** Workflow ka naam jo GitHub par `Lint` ke naam se dikhega.
* **`on: #A` (`push:` aur `pull_request:`):** Is chapter ke tamam GitHub Actions mein hum yahi dono trigger events istemal karenge.
* **`jobs:` aur `tflint:`:** `tflint` naam ki job banayi gayi hai.
* **`runs-on: ubuntu-latest`:** Yeh job Ubuntu ke taza GitHub runner par chalegi.
* **`steps:`:** Yahan se 3 step-by-step qadam (bilkul Figure 7.4 wale!) shuru hote hain:
* **`- name: Checkout source code #B` aur `uses: actions/checkout@v4 #C`:** Step 1 — hum apni repository ko checkout karne se shuru karte hain. Yeh reusable `checkout` action khud pehchan leta hai ke kis commit ne is workflow ko trigger kiya tha, aur wahi commit runner par utar leta hai.
* **`- name: Setup TFLint` aur `uses: terraform-linters/setup-tflint@v4 #D`:** Step 2 — zyada tar tools ke liye public marketplace actions pehle se milte hain jo CI mein unhein install kar dete hain; yahan `setup-tflint@v4` `TFLint` install kar dega.
* **`- name: Run TFLint` aur `run: make test_tflint #E`:** Step 3 — bilkul wahi `makefile` target (`make test_tflint`) CI par chalaya ja raha hai jo hum apne local computer par chalate hain! Is se yeh pakki guarantee mil jati hai ke aapke laptop aur CI server ke tests bilkul **aik jaise (identical)** hain.

Agar in mein se **koi aik step bhi kisi bhi wajah se fail ho jaye**, toh poora workflow fail mark ho jata hai. Kyunke GitHub aur GitHub Actions aapas mein gehrai se jure (tightly integrated) hue hain, is liye test ki kamyabi ya naakami seedha usi khaas **PR** ke sath jud kar nazar aati hai jis ne usay trigger kiya tha.

**Figure 7.5 (A PR with failing tests)** mein GitHub ki aik asli PR screen dikhayi gayi hai jahan tests fail hue hain:

<div align="center">
  <img src="./images/7.5.png" width="600"/>
</div>

* **Upar ka title aur commit info:** PR ka naam **`Add additional resources #3`** hai, hara **`Open`** badge laga hai, aur `tedivm` chahta hai ke 1 commit ko `additional_terraform_data_resources` branch se `main` mein merge kiya jaye. Tabs mein `Conversation 0`, `Commits 1`, `Checks 9`, aur `Files changed 1` dikh rahe hain. Author ne comment likha hai: `"This PR adds additional terraform_data resources to the main.tf file."` Neeche commit line mein `Verified` badge ke barabar laal `X` aur commit ID `c65c271` dikh raha hai.
* **Merge box ki pehli laal warning (`Review required`):** Likha hai ke nayi tabdeelion ko aakhiri push karne wale ke ilawa kisi aur shakhs ki manzoori chahiye (`New changes require approval from someone other than the last pusher.`).
* **Fail hue checks ka khulasa (`Some checks were not successful`):** Laal daire ke sath likha hai **`7 failing and 2 cancelled checks`** (kul 9 checks). Neeche 6 fail checks ki list saaf dikh rahi hai:
* `Formatting / formatting (opentofu) (pull_request)` (`Failing after 4s`)
* `Formatting / formatting (opentofu) (push)` (`Failing after 8s`)
* `Lint / tflint (pull_request)` (`Failing after 6s`)
* `Validation / validation (opentofu) (pull_request)` (`Failing after 4s`)
* `Validation / validation (opentofu) (push)` (`Failing after 5s`)
* `Formatting / formatting (terraform) (pull_request)` (`Failing after 4s`)
* (Har line ke samne `Details` ka link hai jis par click kar ke poora error log dekha ja sakta hai.)


* **Sab se neeche laal tala (`Merging is blocked`):** Saaf likha hai ke PR ko merge karna rok diya gaya hai (`Merging can be performed automatically with 1 approving review.`).



Bilkul yahi pattern hum ne banaye gaye tamam tests chalane ke liye istemal ho sakta hai. Agar un mein se koi aik bhi fail ho jaye, toh PR block ho jayegi. In tests ka status team ke har shakhs ko nazar aata hai, is liye yeh pakarna bohat aasan ho jata hai ke kya ghalat hua aur kya theek karne ki zaroorat hai.

Aap ne yeh bhi ghaur kiya hoga ke in tests ke andar kuch bhi aisa nahi jo sirf kisi **aik khaas project** tak mehdood ho. Yeh workflows kisi bhi Terraform module par chal sakte hain jis ke paas hamari jaisi `makefile` ho! Isi liye aapko yeh sare workflows bana kar apne **software template** (jaise section 7.2.1 wala Cookiecutter template) mein daal dene chahiye, taake teams naya project shuru karte hi **pehli line ka code likhne se pehle** CI ka poora fayda utha sakein.

## 7.7.3 Validating Both OpenTofu And Terraform

Hamare chalaye hue bohat se quality control checks asal mein Terraform binary par **depend hi nahi karte**. Misal ke tor par **`Checkov`**, **`TFLint`**, aur **`Terraform-Docs`** ko Terraform binary se koi lena-dena nahi hai aur na woh apne nataaij banane ke liye Terraform par munhasir hote hain — yeh sab azad (independent) programs hain jo aapke code ko khud scan karte hain.

Lekin kam az kam **3 cases** aise zaroor hain jahan humein quality control ke hisse ke tor par **asli Terraform (ya OpenTofu) binary** chahiye hoti hai:

* **Formatting** (`terraform fmt` / `tofu fmt`)
* **Validation** (`terraform validate` / `tofu validate`)
* **Testing** (chapter 9 mein)

Formatting aur validation dono tests seedha Terraform binary chala kar uske nataaij dekhte hain. **Theory (usoolein)** mein toh `OpenTofu` aur `Terraform` dono ke nataaij bilkul aik jaise aane chahiye, magar **haqeeqat** ki aadat hoti hai ke woh in theories ke raste mein aa jati hai! Halan ke umeed yahi ki jati hai ke OpenTofu aur Terraform compatible hain, phir bhi is umeed ki **jaanch kar ke tasdeeq karna** hamesha acha rehta hai. Yeh baat hamare code ke asli kaam (functionality) ki testing karte waqt aur bhi zyada aham ban jati hai — aur chahe hum iska intezar chapter 9 tak kar rahe hon, yahan sikhe gaye tareeqe wahan bhi bilkul aise hi kaam aayenge.

Is chapter ke shuru (section **7.2.4**) mein wapas jayein: hum ne apni `makefile` mein aik variable (`TF_ENGINE`) dala tha jis se hum `tofu` aur `terraform` ke darmiyan aasani se switch kar sakte thay, aur `make` call karte waqt us variable ko argument se badla ja sakta hai. Ab hum isay GitHub Actions ke aik zabardast feature **`matrix strategy`** ke sath jod sakte hain — jo humein **aik hi pipeline ko mukhtalif options ke sath kai baar** chalane ki ijazat deta hai. Hum apna workflow is tarah bhi adjust kar sakte hain ke jis run mein `OpenTofu` chahiye sirf wahi install ho, aur jis mein `Terraform` chahiye sirf `Terraform` install ho.

> **Warning:** **Apne versions ki zaroor tasdeeq karein!** Agar aap ne apne module ke `required_version` ko `v1.7` se shuru kiya hai, toh jin versions par aap test kar rahe hain un mein se **`v1.6` ko hata dein**. Kyunke yeh aik kitab hai, is baat ka bohat imkaan hai ke iske chhapne ke baad naye versions aa chuke hon jin par aap test karna chahein. Reusable modules ke liye aap aksar alag-alag Terraform versions ke sath **wasee compatibility** rakhna chahte hain, jabke jo code share nahi hota usay kisi aik specific version par lock kiya ja sakta hai. Is par hum agle chapter mein mazeed baat karenge.

**Listing 7.41 OpenTofu and Terraform in one workflow**

Yeh workflow YAML file aap apne project ki **`.github/workflows/`** directory ke andar banayenge (jaise pichle section mein `.github/workflows/tflint.yml` banayi thi). Jab `main` branch par push hoga ya koi Pull Request khulegi/update hogi, GitHub Actions isay khud chala dega.

```yaml
name: Validation

on:
  push: #A
    branches: #A
      - main #A
  pull_request: #B

jobs:
  validation: #C
    strategy: #D
      fail-fast: false #E

      matrix: #F
        engine: ["opentofu", "terraform"] #G
        version: ["1.6", "1.7", "1.8"] #H
        experimental: [false] #I

        include: #J
          - engine: "terraform" #K
            version: "1.10" #L
            experimental: false #M

          - engine: "terraform" #N
            version: "1.10" #O
            experimental: true #P

    continue-on-error: ${{ matrix.experimental }} #Q
    runs-on: ubuntu-latest
    steps: #R
      - uses: actions/checkout@v4

      - name: Install Terraform
        uses: hashicorp/setup-terraform@v3 #S
        if: ${{ matrix.engine == 'terraform' }} #T
        with:
          terraform_version: ${{ matrix.version }} #U

      - name: Install OpenTofu
        uses: opentofu/setup-opentofu@v1 #V
        if: ${{ matrix.engine == 'opentofu' }} #W
        with:
          tofu_version: ${{ matrix.version }} #X

      - name: Test Validation
        run: make test_validation TF_ENGINE=${{ matrix.engine }} #Y

#A Hum yeh job sirf main branch par run karna chahte hain—baqi branches Pull Requests ke zariye trigger hoti hain.
#B Hum yeh job pull requests par bhi run karna chahte hain.
#C Is job/step ka naam validation rakha gaya hai.
#D Strategies humein yeh control karne deti hain ke hamare GitHub Actions kaise kaam karein.
#E Agar aik test fail ho jaye to hum chahte hain ke baqi tests phir bhi chalte rahein.
#F Matrix Strategy options ki har permutation ke liye job ko aik baar chalati hai. Hamari settings ke mutabiq kul 8 tests run honge.
#G Hum dono engines ko test karna chahte hain.
#H Hum OpenTofu aur Terraform dono ke versions 1.6, 1.7, aur 1.8 ko test karna chahte hain.
#I Hum chahte hain ke yeh tests lazmi pass hon isliye is field ko false set kiya gaya hai.
#J Yeh humein values ko aik sath pass karne ki ijazat deta hai.
#K OpenTofu abhi apni 1.9 release par kaam kar raha hai, jabke Terraform aik release aage hai.
#L Chunkeh version 1.9 sirf Terraform ke liye release hua hai isliye hum yeh field apne matrix mein add karte hain.
#M Chunkeh yeh aik released version hai isliye hum iska pass hona lazmi (enforce) karna chahte hain.
#N Terraform v1.9 release karne ke baad unhon ne 1.10 ke development version ki testing shuru kar di hai.
#O Version 1.10 alpha mein hai (publish hone ke waqt), isliye hum iske liye special settings rakhna chahte hain.
#P Jab 1.10 test hoga to yeh failures ko allow karega aur merge ko block nahi karega.
#Q Jab experimental field false hogi to is test combination ko lazmi pass hona parega.
#R Yeh job matrix ki har permutation ke liye aik baar chalegi.
#S Reusable Setup Terraform action Terraform install karti hai.
#T Agar engine "terraform" ho to hum yeh step run karenge.
#U Ab hum explicitly matrix se liya hua version install karte hain.
#V Reusable Setup OpenTofu action OpenTofu install karti hai.
#W Agar engine "opentofu" ho to hum yeh step run karenge.
#X Ab hum explicitly matrix se liya hua version install karte hain.
#Y Ab hum engine ko apne makefile ke TF_ENGINE variable mein pass karte hain, jisse hamari binaries switch ho jati hain.
```

**Har line ka aasan matlab:**

* **`name: Validation`:** Workflow ka naam `Validation` rakha gaya hai.
* **`on:` / `push:` / `branches:` / `- main #A`:** Push trigger sirf **`main` branch** ke liye lagaya gaya hai; baqi branches ke tests unki PRs se trigger hote hain.
* **`pull_request: #B`:** Kisi bhi Pull Request ke khulne ya update hone par bhi yeh workflow chalega.
* **`jobs:` aur `validation: #C`:** Is job ka naam `validation` hai. (Chhoti si book note: `#C` comment mein writer ne ghalti se `"step"` likha hai, halan ke yeh **`job`** ka naam hai.)
* **`strategy: #D`:** Strategies humein GitHub Actions ke kaam karne ka tareeqa badalne deti hain.
* **`fail-fast: false #E`:** By default, agar matrix ka aik test fail ho jaye toh GitHub baqi sare cancel kar deta hai! `false` rakhne se agar aik fail bhi ho jaye toh **baqi sare tests chalte rehte hain** taake humein aik hi baar mein poori picture mil jaye.
* **`matrix: #F`:** Yeh har mumkina jod (permutation) ke liye job aik baar chalata hai. Dekho **8 tests** ka hisaab kaise banta hai:
* Base combinations: `2` engines (`opentofu`, `terraform`) `×` `3` versions (`1.6`, `1.7`, `1.8`) `×` `1` experimental (`false`) `=` **`6` tests**.
* Extra `include`combinations: **`2` tests**.
* Kul: `6 + 2 =` **`8` tests!**


* **`engine: ["opentofu", "terraform"] #G`:** Hum dono engines ko test karna chahte hain.
* **`version: ["1.6", "1.7", "1.8"] #H`:** Hum OpenTofu aur Terraform dono ke `1.6`, `1.7`, aur `1.8` versions test kar rahe hain.
* **`experimental: [false] #I`:** Hum chahte hain ke yeh sare 6 released tests lazmi pass hon, is liye inhein `false` (ghair-tajurbati) set kiya hai.
* **`include: #J`:** Yeh humein mukhtalif values ko aik sath jore (pair) ki shakal mein shamil karne deta hai. (Kitab ki `#J` comment aakhir mein adhori kat gayi thi: `"Since we define the version and eng"`.)
* **Pehla `include` block (`#K`, `#L`, `#M`):** Book ki comments `#K` aur `#L` bohat ahem baat samjha rahi hain — us waqt OpenTofu abhi `1.9` par kaam kar raha tha jabke Terraform aik release aage (`1.9`) nikal chuka tha (`#K` mein `"is will working"` typo hai, asal matlab `"is still working"` hai). **Aik bara print typo pakro:** comments **`#L`** mein saaf **`Version 1.9`** likha hai, magar code ki line `#L` mein ghalti se **`version: "1.10"`** chhap gaya hai! Choonke `1.9` released version tha, is liye `experimental: false` (`#M`) rakha gaya taake iska pass hona lazmi ho.
* **Doosra `include` block (`#N`, `#O`, `#P`):** Terraform ne `v1.9` release karne ke baad **`1.10`** ka development (alpha) version test karna shuru kar diya tha. Kyunke book chhapne ke waqt `1.10` alpha mein tha, is liye isay **`experimental: true`** (`#P`) rakha gaya taake agar yeh fail bhi ho jaye toh **merge block na kare**.
* **`continue-on-error: ${{ matrix.experimental }} #Q`:** Yeh woh jadu ki line hai jo `experimental` ko control karti hai — jab `experimental` **`false`** hoga toh test pass hona lazmi hai (error par fail hoga); jab **`true`** hoga toh error aane par bhi workflow chalta rahega aur merge block nahi hoga.
* **`runs-on: ubuntu-latest` aur `steps: #R`:** Yeh steps matrix ki har permutation (8 baar) alag runner par chalenge.
* **`- uses: actions/checkout@v4`:** Repository ka code checkout karta hai.
* **`- name: Install Terraform` / `uses: hashicorp/setup-terraform@v3 #S` / `if: ${{ matrix.engine == 'terraform' }} #T` / `with: terraform_version: ${{ matrix.version }} #U`:** Reusable Setup Terraform action sirf **tab** chalta hai jab `matrix.engine` ki value `'terraform'` ho, aur us run mein exact `matrix.version` install kar deta hai.
* **`- name: Install OpenTofu` / `uses: opentofu/setup-opentofu@v1 #V` / `if: ${{ matrix.engine == 'opentofu' }} #W` / `with: tofu_version: ${{ matrix.version }} #X`:** Bilkul upar jaisa step, magar sirf **tab** chalta hai jab `matrix.engine` ki value `'opentofu'` ho, aur exact `matrix.version` wala OpenTofu install kar deta hai.
* **`- name: Test Validation` / `run: make test_validation TF_ENGINE=${{matrix.engine}} #Y`:** Aakhir mein hamari `makefile` ka wahi target **`make test_validation`** chalta hai, aur **`TF_ENGINE`** variable ko matrix wala engine (`opentofu` ya `terraform`) pass kar deta hai — jis se binary khud-ba-khud switch ho jati hai!

Jab tak hum is `makefile` parameter ko support karte rahenge, bilkul yahi logic un tests par bhi lagayi ja sakegi jo hum chapter 9 mein likhenge. Apne workflows mein is chhoti si tabdeeli aur shuru mein `makefile` istemal karne ke faisle ne dono Terraform flavors (`OpenTofu` aur `Terraform`) ke beech compatibility barqarar rakhna bohat aasan bana diya hai. Is ka bara faida yeh hai ke hum **vendor lock-in** (kisi aik company se bandh jane) se bach jate hain, aur apne modules ke users ko majboor nahi karna parta ke woh sirf OpenTofu ya sirf Terraform hi chalayein.

## 7.7.4 Branch Protection And Required Pipelines

Agar aapke tests fail ho jayein, toh aapko code **merge nahi karna chahiye**. Yeh bilkul aam samajh (*common sense*) ki baat lagti hai — lekin merge karna bohat aasan hota hai (bas aik button dabane ki der hoti hai!), aur kabhi-kabhi log jaldi aage barhne ke lalach mein ghaltiyan baad mein theek karne ka soch kar merge kar dete hain. Jaisa aap andaza laga sakte hain, yeh bohat **bura idea** hai.

Isi wajah se aaj har SCM ke andar yeh sahulat maujood hoti hai ke jab tak kuch shartein poori na hon, **merge block** kar diya jaye. Sab se aam **2 shartein** yeh hain:

* **Tests pass hona:** Bilkul wazeh baat hai — agar tests fail ho rahe hon aur code `main` mein merge ho jaye, toh **`main` branch toot jayegi** aur baqi sare developers ke liye kaam karna mushkil ya band ho jayega.
* **Author ke ilawa kisi aur se code review:** Merge karne se pehle kam az kam **1 approval** (aur bohat si teams **2 approvals**) lazmi banana aik hi waqt mein **quality control** aur **security check** dono ka kaam karta hai — taake tasdeeq ho ke koi aisi cheez shamil nahi kar raha jo usay nahi karni chahiye.

Branch protections banane ka exact tareeqa aapke SCM par depend karta hai, lekin aam tor par yeh itna hi aasan hota hai ke repository ki **Settings** mein ja kar **`"branch protection"`** jaisi jagah dhoondhein. **Jab koi repository production mein aa jaye, toh branch protection lagana un sab se pehle kaamon mein se aik hona chahiye jo aap karein.**

**Figure 7.6 (Branch protection on GitHub)** mein GitHub ki **`Branch protection rule`** screen dikhayi gayi hai jis ke options is tarah hain:

<div align="center">
  <img src="./images/7.6.png" width="600"/>
</div>

* **`Branch name pattern *`:** Input box mein **`main`** likha hai — neeche **`Applies to 1 branch`** ke sath `main` badge batata hai ke yeh rule `main` branch par laagu hoga.
* **`Protect matching branches` section ke checkboxes:**
* **Checked — `Require a pull request before merging`:** Jab yeh on ho, toh sare commits kisi ghair-protected branch par bana kar PR ke zariye hi merge kiye ja sakte hain (seedha `main` par push mana hota hai).
* **Checked (sub-option) — `Require approvals`:** PR merge karne se pehle tay-shuda approvals aur "no changes requested" hona lazmi hai; dropdown mein **`Required number of approvals before merging: 1`** chuna hua hai.
* **Checked (sub-option) — `Dismiss stale pull request approvals when new commits are pushed`:** Agar manzoori milne ke baad author koi naya commit push kar de, toh purani approval khud khatam (dismiss) ho jati hai (kyunke naya code abhi review nahi hua!).
* **Unchecked (sub-option) — `Require review from Code Owners`:** Agar file ka koi designated code owner ho toh us se review lazmi lena (yahan band rakha gaya hai).
* **Checked (sub-option) — `Require approval of the most recent reviewable push`:** Aakhiri reviewable push ki approval kisi aise shakhs se leni hogi jo khud push karne wala **na** ho.
* **Checked — `Require status checks to pass before merging`:** Yeh chunne ke liye ke kaun se automated CI **status checks** ka pass hona merge se pehle lazmi hai (taake fail hone par merge block ho jaye).

Yahan aik bilkul jaiz sawal aapke zehan mein aa raha hoga: ***"Emergency mein kya hoga? Agar system band (outage) ho, aur test review karne ke liye koi aas-paas na ho — ya khud test suite mein hi koi kharabi aa jaye toh?"*** Yeh bilkul maqool fikrein hain. **GitHub** aur **GitLab** dono mein PR page par aik **sada checkbox** ke zariye in blocks ko override (bypass) karne ki sahulat hoti hai. Yaad rakhein: hamare CI tools teams ki **madad** karne ke liye hain, unke raste ki rukawat banne ke liye nahi — aur jab woh waqai raste mein aa jayein toh unhein emergency mein bypass kiya ja sakta hai.

## 7.7.5 Automated Updates With Dependabot

Agar aap GitHub istemal kar rahe hain, toh aapke paas **`Dependabot`** tool ka option bhi hai. Yeh automated tool aapki dependencies ko taza (up to date) rakhne ke liye nihayat mufeed hai. Jab yeh dekhta hai ke koi dependency purani (out of date) ho gayi hai, toh yeh usay update karne ke liye **khud aik PR bana deta hai** — jis se bilkul kisi aam PR ki tarah automated tests bhi chal jate hain aur developers us tabdeeli ko review bhi kar sakte hain.

Iska istemal sab se pehle hamare **GitHub Actions** ke liye kiya ja sakta hai. Hum ne `checkout` aur `setup` jaise actions istemal kiye hain, aur har jagah unka high-level version (jaise `@v4`, `@v3`, `@v1`) likha hai. Jab naye versions aayein, toh hum `Dependabot` se keh sakte hain ke woh hamari workflow files ko naye versions se update karne ki PR bana de. Isay on karne ke liye bas **`.github/dependabot.yml`** file bana kar us mein apni configuration daalni hoti hai.

**Listing 7.42 Dependabot configuration for actions**

Yeh file aap apne project ki root directory ke andar **`.github/dependabot.yml`** path par banayenge. Isay manual run nahi karna hota — GitHub isay khud schedule ke mutabiq parh kar PR banata hai. *(Asli YAML file mein `- package-ecosystem:` ke neeche `directory:` aur `schedule:` ki indentation sahih spaces ke sath rakhein, aur `#A`–`#C` notes hata dein.)*

```yaml
version: 2
updates:
  - package-ecosystem: "github-actions" #A
    directory: "/" #B
    schedule:
      interval: "weekly" #C

#A "github-actions" ecosystem GitHub Actions ko cover karta hai.
#B Yeh ecosystem root directory se start karke .github/workflows folder ko dhoondta hai.
#C Aap schedule ko apni marzi se change kar sakte hain, lekin weekly aik achi cadence (waqfa) hai.
```

**Har line ka aasan matlab:**

* **`version: 2`:** Dependabot configuration file ka standard version `2` hai.
* **`updates:`:** Yahan se un ecosystems ki list shuru hoti hai jin ke updates `Dependabot` ko dhoondhne hain.
* **`- package-ecosystem: "github-actions" #A`:** `"github-actions"` ecosystem aapke sare GitHub Actions ko cover karta hai (comment `#A` mein space ke sath `"github actions"` likha hai, magar asli YAML value hyphen wali `"github-actions"` hai).
* **`    directory: "/" #B`:** Yeh project ki root directory (`"/"`) dekhta hai, aur wahan se khud `.github/workflows` folder dhoondh leta hai.
* **`    schedule:` aur `interval: "weekly" #C`:** Check karne ka waqt (cadence) — aap isay badal bhi sakte hain, lekin hafta-waar (`"weekly"`) aik achi aur mutawazin raftaar hai.

Lekin GitHub Actions toh sirf shuruaat hai! Hamara **Terraform code** bhi **modules aur providers** ke versions istemal karta hai — aur jaise-jaise projects pechida (complex) hote jate hain, in sab alag-alag versions par nazar rakhna mushkil ho jata hai. Khush-khabri yeh hai ke **`Dependabot` Terraform ko bhi support karta hai** aur hamare liye un versions ko update karne ki PRs khud bana sakta hai.

**Listing 7.43 Dependabot configuration for modules**

Yeh file wahi **`.github/dependabot.yml`** hai jise Listing 7.42 se aage barhaya (update kiya) gaya hai. GitHub isay khud scheduled waqt par run karta hai. *(Asli YAML file mein sahi indentation rakhein aur `#A`, `#B` book notes hata dein.)*

```yaml
version: 2
updates:
  - package-ecosystem: "github-actions" #A
    directory: "/"
    schedule:
      interval: "weekly"

  - package-ecosystem: "terraform" #B
    directory: "/"
    schedule:
      interval: "weekly"

#A Aik hi waqt mein multiple ecosystems configure kiye ja sakte hain, isliye hum isay yahan rehne de sakte hain.
#B Terraform ecosystem updates ke liye modules aur providers ko check karta hai.
```

**Har line ka aasan matlab:**

* **`version: 2` aur `updates:`:** Configuration file ka version aur updates list shuru hoti hai.
* **Pehla block (`package-ecosystem: "github-actions" #A`):** Aik hi waqt mein kai ecosystems set kiye ja sakte hain, is liye hum apna GitHub Actions wala block yahin rehne dete hain.
* **Doosra block (`package-ecosystem: "terraform" #B`):** Yeh naya Terraform ecosystem project root (`"/"`) ke andar tamam **modules aur providers** ke versions dekh kar unke updates ki PR banata hai (`weekly` schedule par).

Yeh set hone ke baad `Dependabot` chalna shuru ho jata hai. Agar aapke koi actions ya modules latest version par na hon, toh unhein update karne ke liye aik PR khulne ki umeed rakhein! Yeh PR khud tests bhi trigger karti hai taake aap dekh sakein ke update ke sath koi aur tabdeeli karne ki zaroorat hai ya nahi. (Versioning strategies par hum chapter 11 mein mazeed baat karenge.)

**Figure 7.7 (Dependabot PR)** mein GitHub par `Dependabot` ki kholi hui aik asli PR dikhayi gayi hai:

<div align="center">
  <img src="./images/7.7.png" width="600"/>
</div>

* **Title aur branch info:** Title hai **`Bump terraform-linters/setup-tflint from 3 to 4 #2`**, hara **`Open`** badge hai, aur likha hai ke `dependabot` `1` commit ko `dependabot/github_actions/terraform-linters/setup-tflint-4` branch se `main` mein merge karna chahta hai. Tabs mein `Conversation 0`, `Commits 1`, `Checks 9`, aur `Files changed 1` dikh rahe hain.
* **Bot comment box:** **`dependabot [bot] commented on behalf of github 9 minutes ago`** — likha hai `"Bumps terraform-linters/setup-tflint from 3 to 4."`
* Neeche khulne wale sections hain: **`► Release notes`** aur **`► Commits`**.
* Aik badge laga hai: **`compatibility | unknown`**.
* Hidayat likhi hai ke jab tak aap khud PR ko chher kar badlein nahi, `Dependabot` kisi bhi conflict ko khud hal kar dega; aur comment mein **`@dependabot rebase`** likh kar manual rebase bhi karwaya ja sakta hai.
* Neeche **`► Dependabot commands and options`** section bhi maujood hai.


* **Commit aur labels:** Commit row par `Verified` ke barabar laal `X` aur hash `bb762a0` nazar aa raha hai (matlab CI tests chale thay!). Sab se neeche `dependabot [bot]` ne is PR par do labels lagaye hain: neela **`dependencies`** label aur kaala **`github_actions`** label (`9 minutes ago`).

Agar aap koi **private module registry** istemal kar rahe hon, toh aap usay `Dependabot` configuration ke **`registries`** section mein define kar sakte hain. Iske liye aapko apna login token apni GitHub repository ke **Settings tab** mein aik **secret** ke tor par save karna hoga. Aik bohat aham baat note kar lein: **registry ko khud GitHub ke liye qabil-e-rasai (accessible) hona zaroori hai** — yaani aisi private registries jo firewall ya private network ke peeche band hon, shayad yeh feature use na kar sakein. Is masle ko hal karne ke liye **self-hosted runners** ([https://mng.bz/KG2K](https://mng.bz/KG2K)) istemal kiye ja sakte hain.

**Listing 7.44 Dependabot configuration for private registries**

Yeh bhi aapki **`.github/dependabot.yml`** file ka updated version hai. Login token GitHub repository ke Settings mein `TERRAFORM_REGISTRY_API_TOKEN` secret ke naam se save kiya jata hai. *(Ehtiyat: copied YAML indentation ko asli file mein sahih spaces dein, aur `#A`–`#F` notes hata dein. Sath hi aik barik baat note kar lein: book ke printed snippet mein `registries:` neeche define hui hai magar `terraform` update block ke andar `registries: [terraform-private]` ki link line nahi dikhayi gayi — jab aap asli GitHub par use karein toh Dependabot documentation se tasdeeq zaroor kar lein.)*

```yaml
version: 2
updates:
  - package-ecosystem: "github-actions"
    directory: "/"
    schedule:
      interval: "weekly"

  - package-ecosystem: "terraform" #A
    directory: "/"
    schedule:
      interval: "weekly"

registries: #B
  terraform-private: #C
    type: terraform-registry #D
    url: https://my.private.registry.com #E
    token: ${{ secrets.TERRAFORM_REGISTRY_API_TOKEN }} #F

#A Terraform ko update karne ka aik masla yeh hai ke zyada tar teams apne modules ke liye private registries use karti hain.
#B Dependabot mukhtalif qisam ki private registries ko support karta hai.
#C Hum isay jo chahein naam de sakte hain, bas woh unique hona chahiye.
#D Hum type ko Terraform set karte hain.
#E Yeh registry ka URL hai. Iska Dependabot ke liye reachable hona zaroori hai, aur private networks mein yeh fail ho jayega.
#F Secrets ko kabhi Git repositories mein save nahi karna chahiye, isliye GitHub Actions secret store use karein.
```

**Har line ka aasan matlab:**

* **`version: 2`, `updates:`, aur `"github-actions"` block:** Bilkul pichli Listings 7.42 aur 7.43 wale blocks hain.
* **`- package-ecosystem: "terraform" #A` (sath `directory` aur `schedule`):** Terraform modules update karne mein aam masla yeh hota hai ke zyada tar teams apne modules ke liye **private registries** use karti hain.
* **`registries: #B`:** Dependabot mukhtalif qism ki private registries ko support karta hai — yahan unki list shuru hoti hai.
* **`  terraform-private: #C`:** Is registry ka naam aap kuch bhi rakh sakte hain, bas woh is file mein munfarid (**unique**) hona chahiye.
* **`    type: terraform-registry #D`:** Registry ki qism (type) Terraform registry set ki gayi hai.
* **`    url: [https://my.private.registry.com](https://my.private.registry.com) #E`:** Private registry ka exact web address. Zaroori shart: isay Dependabot ke liye internet se pohanchne layaq (reachable) hona chahiye, warna private networks ke andar yeh fail ho jayegi.
* **`    token: ${{secrets.TERRAFORM_REGISTRY_API_TOKEN}} #F`:** Secrets ko **kabhi bhi** Git repository mein seedha save nahi karna chahiye — is liye authentication token GitHub Actions secret store se `${{secrets.TERRAFORM_REGISTRY_API_TOKEN}}` ke zariye uthaya ja raha hai.

Halan ke `Dependabot` ki malkiyat GitHub ke paas hai, yeh aik **open source** project hai. Is ka aik **community fork** maujood hai jo **`GitLab`** ko bhi support karta hai — us Platform ke users usay istemal kar sakte hain, albatta uske shuruaati setup ko sambhalne mein thori zyada mehnat lagti hai.

Hum ne is poore chapter mein bohat sare tools cover kiye hain, aur yeh shuru mein thora bhaari aur sar par sawar hone wala (*overwhelming*) lag sakta hai. **Lekin yeh baat kabhi mat bhoolna ke aap se in sab tools ke kaam karne ka tareeqa zubaani yaad rakhne ki umeed nahi rakhi jati.** Wapas ja kar documentation dekhna bilkul aam baat hai — balkay is se bhi zyada aham yeh hai ke aapki sari aam configurations aur commands **reusable files aur templates** mein rakhi hon. Is chapter ka zyada tar hissa thori si tabdeelion ke sath aapke **tamam projects** par lagaya ja sakta hai — aur bilkul yahi wajah hai ke hum ne shuru mein **`Cookiecutter` template** aur **`makefile`** se aaghaz kiya tha.

Aik aakhiri aham sawal jo shayad aapke zehan mein ghoom raha ho: ***"Continuous Delivery (CD) kahan chali gayi?"*** CI aur CD par aksar aik sath baat hoti hai (is had tak ke inhein chalane wale systems ko aam tor par `CI/CD systems` hi kaha jata hai). Haqeeqat yeh hai ke yeh dono khud **kaafi bare topics** hain, aur khaas tor par Terraform mein **delivery** (infrastructure ko asli cloud par rollout karne) ke andar bohat si barikiyan aur pechidgiyan (*nuance*) hoti hain. Isi liye agle chapter (**Chapter 8**) mein hum khaalis Terraform ke delivery wale pehluon par tawajjah denge.

### Summary

Poore Chapter 7 ke 6 aham sabaq yeh hain:

* **Software development se seekhna:** IaC is liye itna taqatwar hai kyunke yeh humein software development ki duniya ke saalon ke tajurbon se seekhne ka mauqa deta hai.
* **Kam mehnat se behtar quality:** Linters aur security scanners jaise automated quality-control tools nihayat kam mehnat ke sath code ki quality ko bohat zyada behtar bana sakte hain.
* **Safety nets se tez raftaar:** Policies lagoo karne aur code test karne ke liye automation ka istemal developers ko hifazati jaal (*safety nets*) deta hai, jis ki wajah se woh zyada tezi aur bharose ke sath aage barh sakte hain.
* **Code reviews ka bojh kam hona:** Automation code reviews ke dimaghi bojh (*cognitive load*) ko kam karti hai, jis se developers formatting ki bajaye seedha tajweez shuda tabdeelion par tawajjah de sakte hain.
* **Aasan aur dohraye ja sakein (repeatable) workflows:** Automation aasan aur baar-baar chalane layaq honi chahiye — isi liye **`Make`** aur **`Cookiecutter`** jaise tools use kar ke projects ke beech standards banaye jate hain.
* **SCM aur CI ka jor:** CI systems source control management (SCM) systems ke sath mil kar kaam karte hain taake teams tezi se aage barhein aur sath hi code ki aala quality bhi yaqeeni rahe.