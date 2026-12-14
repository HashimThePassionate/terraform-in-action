# 3. Terraform Variables And Modules

<details>
<summary><strong>📑 Table of Content</strong></summary>

<details>
<summary>🔹 <strong><a href="#3-terraform-variables-and-modules">3. Terraform Variables And Modules</a></strong></summary>

* ▫️ [<a href="#reusability-ka-bunyadi-maqsad-aur-modules-ki-ahmiyat">Reusability Ka Bunyadi Maqsad Aur Modules Ki Ahmiyat</a>]
* ▫️ [<a href="#modules-aur-providers-mein-bunyadi-farq">Modules Aur Providers Mein Bunyadi Farq</a>]
* ▫️ [<a href="#real-world-company-examples">Real-World Company Examples</a>]

</details>

<details>
<summary>🔹 <strong><a href="#31-modules">3.1 Modules</a></strong></summary>

* ▫️ [<a href="#programming-analogy-package-aur-function-ki-misal">Programming Analogy: Package Aur Function Ki Misal</a>]
* ▫️ [<a href="#terraform-modules-ki-teen-aqsam-flavors">Terraform Modules Ki Teen Aqsam (Flavors)</a>]

<details>
<summary>🔸 <strong><a href="#311-module-usage">3.1.1 Module Usage</a></strong></summary>

* ▫️ [<a href="#modules-ke-teen-khas-meta-arguments">Modules Ke Teen Khas Meta-Arguments</a>]
* ▫️ [<a href="#real-world-example-vpc-mein-vpn-service-shamil-karna">Real-World Example: VPC Mein VPN Service Shamil Karna</a>]
  * ◦ [<a href="#listing-31-using-a-public-module">Listing 3.1 Using a public module</a>]
  * ◦ [<a href="#listing-31-ki-har-line-ki-tafseeli-wazahat">Listing 3.1 Ki Har Line Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#modern-standard-ke-mutabiq-mukammal-runnable-example">Modern Standard Ke Mutabiq Mukammal Runnable Example</a>]
  * ◦ [<a href="#step-1-directory-aur-files-banayein">Step 1: Directory Aur Files Banayein</a>]
  * ◦ [<a href="#modern-code-ki-har-line-ki-wazahat">Modern Code Ki Har Line Ki Wazahat</a>]
  * ◦ [<a href="#step-2-commands-chalane-ka-tareeqa">Step 2: Commands Chalane Ka Tareeqa</a>]

</details>

<details>
<summary>🔸 <strong><a href="#312-module-file-structure">3.1.2 Module File Structure</a></strong></summary>

  * ◦ [<a href="#table-31-terraform-module-files">Table 3.1 Terraform module files</a>]
  * ◦ [<a href="#table-31-ki-har-row-ki-aasan-tafseel">Table 3.1 Ki Har Row Ki Aasan Tafseel</a>]

</details>

* ▫️ [<a href="#313-root-module">3.1.3 Root Module</a>]
* ▫️ [<a href="#314-submodules">3.1.4 Submodules</a>]

<details>
<summary>🔸 <strong><a href="#315-module-registries">3.1.5 Module Registries</a></strong></summary>

* ▫️ [<a href="#public-registries-aur-un-ke-istemal-ki-ehtiyatein">Public Registries Aur Un Ke Istemal Ki Ehtiyatein</a>]
* ▫️ [<a href="#private-registries-aur-authentication-workflow">Private Registries Aur Authentication Workflow</a>]

</details>

</details>

<details>
<summary>🔹 <strong><a href="#32-input-output-and-local-variables">3.2 Input, Output, And Local Variables</a></strong></summary>

* ▫️ [<a href="#terraform-variables-ki-teen-aqsam-ka-tafseeli-jaiza">Terraform Variables Ki Teen Aqsam Ka Tafseeli Jaiza</a>]
* ▫️ [<a href="#programming-function-ki-aasan-misal-mental-model">Programming Function Ki Aasan Misal (Mental Model)</a>]
* ▫️ [<a href="#module-scope-aur-figure-31-ka-step-by-step-breakdown">Module Scope Aur Figure 3.1 Ka Step-By-Step Breakdown</a>]
* ▫️ [<a href="#terraform-variables-asal-mein-constants-kyun-hote-hain">Terraform Variables Asal Mein Constants Kyun Hote Hain?</a>]

<details>
<summary>🔸 <strong><a href="#modern-standard-ke-mutabiq-mukammal-runnable-example-1">Modern Standard Ke Mutabiq Mukammal Runnable Example</a></strong></summary>

  * ◦ [<a href="#step-1-project-directory-aur-submodule-folder-banayein">Step 1: Project Directory Aur Submodule Folder Banayein</a>]
  * ◦ [<a href="#step-2-child-module-ki-files-banayein-modulesinstance">Step 2: Child Module Ki Files Banayein (modules/instance/)</a>]
  * ◦ [<a href="#step-3-root-module-ki-files-banayein-terraform-scope-lab">Step 3: Root Module Ki Files Banayein (~/terraform-scope-lab/)</a>]
  * ◦ [<a href="#har-file-aur-line-ki-tafseeli-wazahat">Har File Aur Line Ki Tafseeli Wazahat</a>]
  * ◦ [<a href="#step-4-commands-chalane-ka-tareeqa-aur-console-output">Step 4: Commands Chalane Ka Tareeqa Aur Console Output</a>]
  * ◦ [<a href="#console-output-ki-line-by-line-tafseel">Console Output Ki Line-By-Line Tafseel</a>]

</details>

</details>

<details>
<summary>🔹 <strong><a href="#33-input-variables">3.3 Input Variables</a></strong></summary>

* ▫️ [<a href="#input-variables-ka-bunyadi-kirdar-aur-real-world-misalein">Input Variables Ka Bunyadi Kirdar Aur Real-World Misalein</a>]

<details>
<summary>🔸 <strong><a href="#331-defining-and-using-inputs">3.3.1 Defining And Using Inputs</a></strong></summary>

  * ◦ [<a href="#listing-32-example-variables">Listing 3.2 Example variables</a>]
  * ◦ [<a href="#listing-32-ki-har-line-ki-tafseeli-wazahat">Listing 3.2 Ki Har Line Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#module-ke-andar-variable-ko-istemal-karne-ka-tareeqa">Module Ke Andar Variable Ko Istemal Karne Ka Tareeqa</a>]
  * ◦ [<a href="#listing-33-example-variable-usage">Listing 3.3 Example variable usage</a>]
  * ◦ [<a href="#listing-33-ki-har-line-ki-tafseeli-wazahat">Listing 3.3 Ki Har Line Ki Tafseeli Wazahat</a>]

</details>

<details>
<summary>🔸 <strong><a href="#332-marking-variables-as-sensitive">3.3.2 Marking Variables As Sensitive</a></strong></summary>

* ▫️ [<a href="#terraform-ka-loud-hona-aur-security-khatra">Terraform Ka "Loud" Hona Aur Security Khatra</a>]
* ▫️ [<a href="#sensitive--true-aur-sensitivity-ka-aagay-phailna-propagation">sensitive = true Aur Sensitivity Ka Aagay Phailna (Propagation)</a>]
  * ◦ [<a href="#listing-34-marking-variables-as-sensitive">Listing 3.4 Marking variables as sensitive</a>]
  * ◦ [<a href="#listing-34-ki-har-line-ki-tafseeli-wazahat">Listing 3.4 Ki Har Line Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#state-file-ki-security-ek-nihayat-zaroori-intibah">State File Ki Security: Ek Nihayat Zaroori Intibah</a>]

</details>

<details>
<summary>🔸 <strong><a href="#333-using-types-for-robust-code">3.3.3 Using Types For Robust Code</a></strong></summary>

* ▫️ [<a href="#type-checking-se-code-robust-aur-debug-karne-mein-aasan-kaise-banta-hai">Type Checking Se Code Robust Aur Debug Karne Mein Aasan Kaise Banta Hai?</a>]
  * ◦ [<a href="#listing-35-defining-variables-with-types">Listing 3.5 Defining variables with types</a>]
  * ◦ [<a href="#listing-35-ki-har-line-ki-tafseeli-wazahat">Listing 3.5 Ki Har Line Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#loosely-typed-default-behavior-aur-high-quality-code-ki-nishani">Loosely Typed Default Behavior Aur High-Quality Code Ki Nishani</a>]
* ▫️ [<a href="#modern-standard-ke-mutabiq-mukammal-runnable-example-2">Modern Standard Ke Mutabiq Mukammal Runnable Example</a>]
  * ◦ [<a href="#step-1-project-directory-banayein">Step 1: Project Directory Banayein</a>]
  * ◦ [<a href="#step-2-standard-terraform-files-banayein">Step 2: Standard Terraform Files Banayein</a>]
  * ◦ [<a href="#har-file-aur-line-ki-tafseeli-wazahat-1">Har File Aur Line Ki Tafseeli Wazahat</a>]
  * ◦ [<a href="#step-3-commands-chalane-ka-tareeqa-aur-console-output">Step 3: Commands Chalane Ka Tareeqa Aur Console Output</a>]
  * ◦ [<a href="#console-output-ki-line-by-line-tafseel-1">Console Output Ki Line-By-Line Tafseel</a>]

</details>

</details>

<details>
<summary>🔹 <strong><a href="#34-outputs">3.4 Outputs</a></strong></summary>

* ▫️ [<a href="#listing-36-example-outputs">Listing 3.6 Example outputs</a>]
* ▫️ [<a href="#listing-36-ki-har-line-ki-tafseeli-wazahat">Listing 3.6 Ki Har Line Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#distributed-systems-mein-outputs-ka-kirdar">Distributed Systems Mein Outputs Ka Kirdar</a>]

<details>
<summary>🔸 <strong><a href="#341-defining-and-using-outputs">3.4.1 Defining And Using Outputs</a></strong></summary>

* ▫️ [<a href="#listing-37-adding-outputstf-to-our-module">Listing 3.7 Adding outputs.tf to our module</a>]
* ▫️ [<a href="#listing-37-ki-har-line-ki-tafseeli-wazahat">Listing 3.7 Ki Har Line Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#module-outputs-ko-bahir-access-karne-ka-tareeqa">Module Outputs Ko Bahir Access Karne Ka Tareeqa</a>]
* ▫️ [<a href="#github-repository-naming-convention-aur-real-world-security-group-example">GitHub Repository Naming Convention Aur Real-World Security Group Example</a>]
* ▫️ [<a href="#listing-38-using-module-outputs">Listing 3.8 Using module outputs</a>]
* ▫️ [<a href="#listing-38-ki-har-line-ki-tafseeli-wazahat">Listing 3.8 Ki Har Line Ki Tafseeli Wazahat</a>]

</details>

<details>
<summary>🔸 <strong><a href="#342-sensitive-outputs">3.4.2 Sensitive Outputs</a></strong></summary>

* ▫️ [<a href="#listing-39-adding-variablestf-to-our-module">Listing 3.9 Adding variables.tf to our module</a>]
* ▫️ [<a href="#listing-39-ki-har-line-ki-tafseeli-wazahat">Listing 3.9 Ki Har Line Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#sensitivity-propagation-aur-state-file-ki-do-ahem-shartein">Sensitivity Propagation Aur State File Ki Do Ahem Shartein</a>]

</details>

<details>
<summary>🔸 <strong><a href="#343-output-dependencies">3.4.3 Output Dependencies</a></strong></summary>

* ▫️ [<a href="#listing-310-output-dependencies">Listing 3.10 Output dependencies</a>]
* ▫️ [<a href="#listing-310-ki-har-line-ki-tafseeli-wazahat">Listing 3.10 Ki Har Line Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#modern-standard-ke-mutabiq-mukammal-runnable-example-3">Modern Standard Ke Mutabiq Mukammal Runnable Example</a>]
  * ◦ [<a href="#step-1-project-directory-aur-child-module-folder-banayein">Step 1: Project Directory Aur Child Module Folder Banayein</a>]
  * ◦ [<a href="#step-2-child-module-ki-files-banayein-modulesweb_service">Step 2: Child Module Ki Files Banayein (modules/web_service/)</a>]
  * ◦ [<a href="#step-3-root-module-ki-files-banayein-terraform-outputs-lab">Step 3: Root Module Ki Files Banayein (~/terraform-outputs-lab/)</a>]
  * ◦ [<a href="#har-file-aur-code-ki-tafseeli-wazahat">Har File Aur Code Ki Tafseeli Wazahat</a>]
  * ◦ [<a href="#step-4-commands-chalane-ka-tareeqa-aur-console-output-1">Step 4: Commands Chalane Ka Tareeqa Aur Console Output</a>]
  * ◦ [<a href="#console-output-ki-line-by-line-tafseel-2">Console Output Ki Line-By-Line Tafseel</a>]

</details>

</details>

<details>
<summary>🔹 <strong><a href="#35-locals">3.5 Locals</a></strong></summary>

* ▫️ [<a href="#locals-ka-bunyadi-maqsad-aur-bahir-expose-karne-ka-tareeqa">Locals Ka Bunyadi Maqsad Aur Bahir Expose Karne Ka Tareeqa</a>]

<details>
<summary>🔸 <strong><a href="#351-defining-and-using-locals">3.5.1 Defining And Using Locals</a></strong></summary>

* ▫️ [<a href="#aik-locals-block-ke-andar-kayi-arguments">Aik `locals` Block Ke Andar Kayi Arguments</a>]
  * ◦ [<a href="#listing-311-locals-blocks">Listing 3.11 locals blocks</a>]
  * ◦ [<a href="#listing-311-ki-har-line-ki-tafseeli-wazahat">Listing 3.11 Ki Har Line Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#multiple-files-aur-duplicate-declaration-error-ka-qanoon">Multiple Files Aur Duplicate Declaration Error Ka Qanoon</a>]
  * ◦ [<a href="#listing-312-locals-block-duplicate-declaration-error">Listing 3.12 locals block duplicate declaration error</a>]
  * ◦ [<a href="#listing-312-ki-har-line-ki-tafseeli-wazahat">Listing 3.12 Ki Har Line Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#local-keyword-aur-dry-principle-reusable-tags-ki-misal">`local.` Keyword Aur DRY Principle (Reusable Tags Ki Misal)</a>]
  * ◦ [<a href="#listing-313-locals-usage">Listing 3.13 locals usage</a>]
  * ◦ [<a href="#listing-313-ki-har-line-ki-tafseeli-wazahat">Listing 3.13 Ki Har Line Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#modern-standard-ke-mutabiq-mukammal-runnable-example-4">Modern Standard Ke Mutabiq Mukammal Runnable Example</a>]
  * ◦ [<a href="#step-1-project-directory-banayein-1">Step 1: Project Directory Banayein</a>]
  * ◦ [<a href="#step-2-standard-modern-terraform-files-banayein">Step 2: Standard Modern Terraform Files Banayein</a>]
  * ◦ [<a href="#har-file-aur-code-ki-tafseeli-wazahat-1">Har File Aur Code Ki Tafseeli Wazahat</a>]
  * ◦ [<a href="#step-3-commands-chalane-ka-tareeqa-aur-console-output-2">Step 3: Commands Chalane Ka Tareeqa Aur Console Output</a>]
  * ◦ [<a href="#console-output-ki-line-by-line-tafseel-3">Console Output Ki Line-By-Line Tafseel</a>]

</details>

</details>


<details>
<summary>🔹 <strong><a href="#36-value-types">3.6 Value Types</a></strong></summary>

<details>
<summary>🔸 <strong><a href="#361-strings">3.6.1 Strings</a></strong></summary>

  * ◦ [<a href="#listing-314-string-type-constraint">Listing 3.14 String type constraint</a>]
  * ◦ [<a href="#listing-314-ki-tafseeli-wazahat">Listing 3.14 Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#string-interpolation-aur-bari-strings-banane-ka-behtar-tareeqa">String Interpolation Aur Bari Strings Banane Ka Behtar Tareeqa</a>]
  * ◦ [<a href="#listing-315-interpolated-string-example">Listing 3.15 Interpolated string example</a>]
  * ◦ [<a href="#listing-315-ki-tafseeli-wazahat">Listing 3.15 Ki Tafseeli Wazahat</a>]

</details>

<details>
<summary>🔸 <strong><a href="#362-numbers">3.6.2 Numbers</a></strong></summary>

  * ◦ [<a href="#listing-316-numeric-type-constraint">Listing 3.16 Numeric type constraint</a>]
  * ◦ [<a href="#listing-316-ki-tafseeli-wazahat">Listing 3.16 Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#architectural-nuance-aik-hi-number-type-hone-ka-khatra">Architectural Nuance: Aik Hi `number` Type Hone Ka Khatra</a>]

</details>

<details>
<summary>🔸 <strong><a href="#363-booleans">3.6.3 Booleans</a></strong></summary>

  * ◦ [<a href="#listing-317-boolean-type-constraint">Listing 3.17 Boolean type constraint</a>]
  * ◦ [<a href="#listing-317-ki-tafseeli-wazahat">Listing 3.17 Ki Tafseeli Wazahat</a>]

</details>

<details>
<summary>🔸 <strong><a href="#364-lists">3.6.4 Lists</a></strong></summary>

  * ◦ [<a href="#listing-318-list-type-constraint">Listing 3.18 List type constraint</a>]
  * ◦ [<a href="#listing-318-ki-tafseeli-wazahat">Listing 3.18 Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#lists-ki-sab-se-bari-pabandi-tamam-elements-ka-aik-hi-type-ka-hona">Lists Ki Sab Se Bari Pabandi: Tamam Elements Ka Aik Hi Type Ka Hona</a>]
  * ◦ [<a href="#listing-319-list-type-limitations">Listing 3.19 List type limitations</a>]
  * ◦ [<a href="#listing-319-ki-tafseeli-wazahat-aur-terraform-type-unification-nuance">Listing 3.19 Ki Tafseeli Wazahat Aur Terraform Type Unification Nuance</a>]

</details>

<details>
<summary>🔸 <strong><a href="#365-sets">3.6.5 Sets</a></strong></summary>

  * ◦ [<a href="#listing-320-set-type-constraint">Listing 3.20 Set type constraint</a>]
  * ◦ [<a href="#listing-320-ki-tafseeli-wazahat">Listing 3.20 Ki Tafseeli Wazahat</a>]

</details>

<details>
<summary>🔸 <strong><a href="#366-tuples">3.6.6 Tuples</a></strong></summary>

  * ◦ [<a href="#listing-321-tuple-type-constraint">Listing 3.21 Tuple type constraint</a>]
  * ◦ [<a href="#listing-321-ki-tafseeli-wazahat">Listing 3.21 Ki Tafseeli Wazahat</a>]

</details>

<details>
<summary>🔸 <strong><a href="#367-objects">3.6.7 Objects</a></strong></summary>

  * ◦ [<a href="#listing-322-simple-object-type-constraint">Listing 3.22 Simple object type constraint</a>]
  * ◦ [<a href="#listing-322-ki-tafseeli-wazahat">Listing 3.22 Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#object-attributes-ko-optional-banana-optional-modifier">Object Attributes Ko Optional Banana (`optional()` Modifier)</a>]
  * ◦ [<a href="#listing-323-object-with-optional-values">Listing 3.23 Object with optional values</a>]
  * ◦ [<a href="#listing-323-ki-tafseeli-wazahat">Listing 3.23 Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#nested-objects-aur-complexity-se-bachne-ki-architectural-naseehat">Nested Objects Aur Complexity Se Bachne Ki Architectural Naseehat</a>]
  * ◦ [<a href="#listing-324-nested-objects">Listing 3.24 Nested objects</a>]
  * ◦ [<a href="#listing-324-ki-tafseeli-wazahat">Listing 3.24 Ki Tafseeli Wazahat</a>]

</details>

<details>
<summary>🔸 <strong><a href="#368-maps">3.6.8 Maps</a></strong></summary>

  * ◦ [<a href="#listing-325-map-type-constraint">Listing 3.25 Map type constraint</a>]
  * ◦ [<a href="#listing-325-ki-tafseeli-wazahat">Listing 3.25 Ki Tafseeli Wazahat</a>]

</details>

<details>
<summary>🔸 <strong><a href="#369-null">3.6.9 Null</a></strong></summary>

  * ◦ [<a href="#listing-326-setting-a-default-of-null">Listing 3.26 Setting a default of null</a>]
  * ◦ [<a href="#listing-326-ki-tafseeli-wazahat">Listing 3.26 Ki Tafseeli Wazahat</a>]

</details>

<details>
<summary>🔸 <strong><a href="#3610-any">3.6.10 Any</a></strong></summary>

  * ◦ [<a href="#listing-327-allowing-any">Listing 3.27 Allowing any</a>]
  * ◦ [<a href="#listing-327-ki-tafseeli-wazahat">Listing 3.27 Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#listany-aur-mapany-ki-ahem-pabandi">`list(any)` Aur `map(any)` Ki Ahem Pabandi</a>]
  * ◦ [<a href="#listing-328-maps-and-lists-of-any">Listing 3.28 Maps and lists of any</a>]
  * ◦ [<a href="#listing-328-ki-tafseeli-wazahat">Listing 3.28 Ki Tafseeli Wazahat</a>]

</details>

<details>
<summary>🔸 <strong><a href="#modern-standard-ke-mutabiq-mukammal-runnable-example-5">Modern Standard Ke Mutabiq Mukammal Runnable Example</a></strong></summary>

  * ◦ [<a href="#step-1-project-directory-banayein-2">Step 1: Project Directory Banayein</a>]
  * ◦ [<a href="#step-2-standard-modern-terraform-files-banayein-1">Step 2: Standard Modern Terraform Files Banayein</a>]
  * ◦ [<a href="#har-file-aur-code-ki-tafseeli-wazahat-2">Har File Aur Code Ki Tafseeli Wazahat</a>]
  * ◦ [<a href="#step-3-commands-chalane-ka-tareeqa-aur-console-output-3">Step 3: Commands Chalane Ka Tareeqa Aur Console Output</a>]
  * ◦ [<a href="#console-output-ki-line-by-line-tafseel-4">Console Output Ki Line-By-Line Tafseel</a>]

</details>

</details>

<details>
<summary>🔹 <strong><a href="#37-validating-inputs">3.7 Validating Inputs</a></strong></summary>

* ▫️ [<a href="#web-services-vs-terraform-mein-input-validation-ka-maqsad">Web Services vs Terraform Mein Input Validation Ka Maqsad</a>]
* ▫️ [<a href="#validation-subblock-ki-sakht-aur-do-bunyadi-fields">`validation` Subblock Ki Sakht Aur Do Bunyadi Fields</a>]
* ▫️ [<a href="#terraform-190-se-pehle-aur-baad-ka-bara-architectural-farq">Terraform 1.9.0 Se Pehle Aur Baad Ka Bara Architectural Farq</a>]
* ▫️ [<a href="#error_message-ke-likhnay-ki-pabandi-aur-documentation-ka-qanoon">`error_message` Ke Likhnay Ki Pabandi Aur Documentation Ka Qanoon</a>]
  * ◦ [<a href="#listing-329-simple-validation">Listing 3.29 Simple validation</a>]
  * ◦ [<a href="#listing-329-ki-har-line-ki-tafseeli-wazahat">Listing 3.29 Ki Har Line Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#validation-block-ke-char-baray-amli-istemalat">`validation` Block Ke Char Baray Amli Istemalat</a>]
* ▫️ [<a href="#aik-hi-variable-mein-kayi-validation-blocks-ko-milana">Aik Hi Variable Mein Kayi `validation` Blocks Ko Milana</a>]
  * ◦ [<a href="#listing-330-multiple-validations">Listing 3.30 Multiple validations</a>]
  * ◦ [<a href="#listing-330-ki-har-line-ki-tafseeli-wazahat">Listing 3.30 Ki Har Line Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#aakhri-architectural-naseehat">Aakhri Architectural Naseehat</a>]

<details>
<summary>🔸 <strong><a href="#modern-standard-ke-mutabiq-mukammal-runnable-example-6">Modern Standard Ke Mutabiq Mukammal Runnable Example</a></strong></summary>

  * ◦ [<a href="#step-1-project-directory-banayein-3">Step 1: Project Directory Banayein</a>]
  * ◦ [<a href="#step-2-standard-modern-terraform-files-banayein-2">Step 2: Standard Modern Terraform Files Banayein</a>]
  * ◦ [<a href="#har-file-aur-code-ki-tafseeli-wazahat-3">Har File Aur Code Ki Tafseeli Wazahat</a>]
  * ◦ [<a href="#step-3-commands-chalane-ka-tareeqa-aur-console-outputs-valid-aur-invalid-dono-tests">Step 3: Commands Chalane Ka Tareeqa Aur Console Outputs (Valid Aur Invalid Dono Tests)</a>]
  * ◦ [<a href="#console-output-ki-line-by-line-tafseel-5">Console Output Ki Line-By-Line Tafseel</a>]

</details>

</details>

<details>
<summary>🔹 <strong><a href="#38-a-reusable-instance-module">3.8 A Reusable Instance Module</a></strong></summary>

<details>
<summary>🔸 <strong><a href="#381-refactoring-into-a-module">3.8.1 Refactoring Into A Module</a></strong></summary>

* ▫️ [<a href="#root-level-ka-asal-matlab-aur-cjava-ki-misal">"Root-Level" Ka Asal Matlab Aur C/Java Ki Misal</a>]
* ▫️ [<a href="#code-ko-dubara-tarteeb-dena-aur-figure-32-ka-step-by-step-breakdown">Code Ko Dubara Tarteeb Dena Aur Figure 3.2 Ka Step-By-Step Breakdown</a>]
* ▫️ [<a href="#root-level-module-aur-reusable-child-module-mein-bunyadi-farq">Root-Level Module Aur Reusable Child Module Mein Bunyadi Farq</a>]
  * ◦ [<a href="#listing-331-providerstf-changes">Listing 3.31 Providers.tf changes</a>]
  * ◦ [<a href="#listing-331-ki-har-line-ki-tafseeli-wazahat">Listing 3.31 Ki Har Line Ki Tafseeli Wazahat</a>]

</details>

<details>
<summary>🔸 <strong><a href="#382-using-input-variables-to-customize-behavior">3.8.2 Using Input Variables To Customize Behavior</a></strong></summary>

* ▫️ [<a href="#ghaltiyon-se-bachne-ke-liye-input-restrictions-aur-regex-validation">Ghaltiyon Se Bachne Ke Liye Input Restrictions Aur Regex Validation</a>]
  * ◦ [<a href="#listing-332-adding-variablestf-to-our-module">Listing 3.32 Adding variables.tf to our module</a>]
  * ◦ [<a href="#listing-332-ki-har-line-ki-tafseeli-wazahat">Listing 3.32 Ki Har Line Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#module-ke-andar-input-variables-ko-istemal-karna">Module Ke Andar Input Variables Ko Istemal Karna</a>]
  * ◦ [<a href="#listing-333-using-input-variables">Listing 3.33 Using input variables</a>]
  * ◦ [<a href="#listing-333-ki-har-line-ki-tafseeli-wazahat">Listing 3.33 Ki Har Line Ki Tafseeli Wazahat</a>]

</details>

<details>
<summary>🔸 <strong><a href="#383-adding-output-variables-to-encourage-reuse">3.8.3 Adding Output Variables To Encourage Reuse</a></strong></summary>

  * ◦ [<a href="#listing-334-adding-outputstf-to-our-module">Listing 3.34 Adding outputs.tf to our module</a>]
  * ◦ [<a href="#listing-334-ki-har-line-ki-tafseeli-wazahat">Listing 3.34 Ki Har Line Ki Tafseeli Wazahat</a>]

</details>

<details>
<summary>🔸 <strong><a href="#384-testing-our-changes">3.8.4 Testing Our Changes</a></strong></summary>

* ▫️ [<a href="#naye-workspace-ki-zaroorat-kyun-pari">Naye Workspace Ki Zaroorat Kyun Pari?</a>]
* ▫️ [<a href="#example-folder-aur-root-level-test-workspace-banana">`example` Folder Aur Root-Level Test Workspace Banana</a>]
  * ◦ [<a href="#listing-335-providers-for-our-test-workspace">Listing 3.35 Providers for our test workspace</a>]
  * ◦ [<a href="#listing-335-ki-har-line-ki-tafseeli-wazahat">Listing 3.35 Ki Har Line Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#test-workspace-mein-module-ko-call-karna-examplemaintf">Test Workspace Mein Module Ko Call Karna (`example/main.tf`)</a>]
  * ◦ [<a href="#listing-336-testing-our-local-module">Listing 3.36 Testing our local module</a>]
  * ◦ [<a href="#listing-336-ki-har-line-ki-tafseeli-wazahat">Listing 3.36 Ki Har Line Ki Tafseeli Wazahat</a>]
* ▫️ [<a href="#test-workspace-ko-chalane-ka-tareeqa">Test Workspace Ko Chalane Ka Tareeqa</a>]

</details>

<details>
<summary>🔸 <strong><a href="#385-publishing">3.8.5 Publishing</a></strong></summary>

* ▫️ [<a href="#github-repository-naming-convention-aur-double-slash--syntax">GitHub Repository Naming Convention Aur Double-Slash (`//`) Syntax</a>]
  * ◦ [<a href="#listing-337-using-our-published-module">Listing 3.37 Using our published module</a>]
  * ◦ [<a href="#listing-337-ki-har-line-ki-tafseeli-wazahat">Listing 3.37 Ki Har Line Ki Tafseeli Wazahat</a>]

<details>
<summary>🔸 <strong><a href="#modern-standard-ke-mutabiq-mukammal-runnable-example-7">Modern Standard Ke Mutabiq Mukammal Runnable Example</a></strong></summary>

  * ◦ [<a href="#step-1-mukammal-project-directory-structure-banayein">Step 1: Mukammal Project Directory Structure Banayein</a>]
  * ◦ [<a href="#step-2-reusable-module-ki-files-banayein-modulesec2_instance">Step 2: Reusable Module Ki Files Banayein (modules/ec2_instance/)</a>]
  * ◦ [<a href="#step-3-root-level-test-workspace-ki-files-banayein-examplesbasic">Step 3: Root-Level Test Workspace Ki Files Banayein (examples/basic/)</a>]
  * ◦ [<a href="#har-file-aur-modern-standard-ki-tafseeli-wazahat">Har File Aur Modern Standard Ki Tafseeli Wazahat</a>]
  * ◦ [<a href="#step-4-commands-chalane-ka-tareeqa-aur-console-output-4">Step 4: Commands Chalane Ka Tareeqa Aur Console Output</a>]
  * ◦ [<a href="#console-output-ki-line-by-line-tafseel-6">Console Output Ki Line-By-Line Tafseel</a>]

</details>

</details>

</details>

<details>
<summary>🔹 <strong><a href="#summary">Summary</a></strong></summary>

* ▫️ [<a href="#summary">Chapter 3 Summary</a>]

</details>

</details>

Is chapter mein hum yeh tamam ahem topics seekhein ge:

* **Modules** ke zariye dobara istemal hone wale (**reusable**) infrastructure components banana.
* Terraform mein variables ki teen mukhtalif aqsam: **local**, **input**, aur **output**.
* Terraform data types (**typing**) ko kis tarah handle karta hai.
* Code ko zyada mazboot aur ghaltiyon se paak banane ke liye inputs ki **validation** karna.
* **Sensitive data** (jaise passwords, API tokens, aur secret keys) ko mehfooz tareeqay se sambhalna.
* **Variable files** aur **workspaces** ka istemal.

### Reusability Ka Bunyadi Maqsad Aur Modules Ki Ahmiyat

Infrastructure as Code (IaC) ka sab se bara wada aur faida **reusability** hai — yani ek hi dafa achi tarah code likho aur phir pooray project ya poori company mein usay baar baar istemal karo. Jab ek component ek martaba ban kar dobara istemal ke qabil ho jata hai, toh is ke teen baray faiday samne aate hain:

1. **Aam Developers Ke Liye Aasani:** Developers aise complex infrastructure components ko bhi aasani se launch aur istemal kar sakte hain jin ki andaruni gehri technical details unhein maloom nahi hotin.
2. **Experts Ke Liye Behtareen Control:** Senior engineers ya infrastructure experts zaroorat barhne par unhi components ko behtareen tareeqay se expand aur configure kar sakte hain, aur is ka faida sab ko milta hai.
3. **Mukammal Shafafiyat (Visibility):** Team ke har fard ko saaf nazar aata hai ke poora system kis tarah jor kar banaya ja raha hai.

Terraform yeh reusability **modules** ke zariye faraham karta hai.

### Modules Aur Providers Mein Bunyadi Farq

* **Khalis HCL Code:** Modules aur providers mein bara farq yeh hai ke modules bilkul khalis Terraform **HashiCorp Configuration Language (HCL)** mein likhe jate hain. In ke liye kisi alag **Go provider** binary ki zaroorat nahi hoti.
* **Naye Resource Types Nahi Banate:** Ek module khud se koi naya infrastructure type ya resource define nahi kar sakta, balkay woh unhi `resource` aur `data` blocks ko istemal karta hai jo mukhtalif providers ne pehle se faraham kiye hote hain.
* **Multi-Provider Azadi:** Modules kisi ek cloud vendor tak mehdood nahi hote — ek hi module ke andar AWS, Kubernetes, aur GitHub jaise mukhtalif providers ke resources ko ikatha karke istemal kiya ja sakta hai.
* **Low-Level vs High-Level Abstraction:** Providers jo resources dete hain woh intehai **low-level** hote hain (maslan ek akela subnet, ek security group, ya ek virtual machine), jo kisi aik chote component se jure hote hain. Is ke bar-aks, modules un chote components ko aapas mein jor kar ek **higher-level abstraction** (ek mukammal system ka tayyar shuda block) banate hain.

### Real-World Company Examples

* **Network Stack Module:** Pichle chapter ke hawale se, companiyan apne pooray network stack (VPC, public/private subnets, route tables, aur gateways) ko ek reusable building block mein band kar deti hain taake poori company ke har project mein wahi standard network istemal ho.
* **Kubernetes Cluster Module:** Isi tarah companiyan services ke liye bhi modules banati hain — maslan ek aisa module jo ek hi call mein poora **Kubernetes cluster** launch kar deta hai, jise developers aasani se istemal kar sakte hain. Is tarah teams chote building blocks ko aapas mein jor kar ek bara platform tayyar karti hain.

> **Note:** Module development aur management ek gehra aur wasee topic hai jise is poori kitab mein aagay chal kar mazeed tafseel se khola gaya hai.

---

# 3.1 Modules

Modules mukhtalif projects ke darmiyan Terraform code ko share karne ka standard tareeqa hain. Providers ke bar-aks, modules Terraform language (HCL) mein banaye jate hain aur inhein doosre Terraform programs call karte hain.

### Programming Analogy: Package Aur Function Ki Misal

* **Python Package / JavaScript Module Ki Tarah:** Ek Terraform module bilkul **Python ke package** ya **JavaScript ke module** jaisa hota hai. In teeno sooraton mein tumhare paas ek hi kaam se jura hua code ek jagah jama hota hai jise pooray software project mein baar baar istemal kiya ja sakta hai.
* **Function Ki Behtar Misal:** Writer ke mutabiq package wali misal 100% mukammal nahi hai, kyunke modules ko ek **function** ki tarah samajhna zyada behtar hai. Jis tarah ek programming function mein:
1. **Input parameters** hote hain (bahir se values lene ke liye),
2. **Internal logic** hoti hai (andar asal kaam aur resources banne ka amal), aur
3. **Return statements (outputs)** hote hain (kaam mukammal hone par result bahir wapas bhejne ke liye) — bilkul wahi kaam Terraform module karta hai.

> **Definition:** Bunyadi tor par ek module **data sources**, **resources**, aur kisi bhi zaroori **assets** (jaise configuration files aur templates) ka ek majmooa (collection) hai jinhein ikatha karke ek reusable component mein band kar diya jata hai. Yeh aisi reusable libraries hain jinhein package karke dobara istemal ke liye distribute kiya ja sakta hai.

### Terraform Modules Ki Teen Aqsam (Flavors)

1. **Root Modules:** Har Terraform project yahin se shuru hota hai. Yeh providers ko configure karte hain aur jin doosre modules ki zaroorat ho unhein call karte hain. Jab kisi root module ke andar `terraform init` command chalayi jati hai, toh yeh ek **workspace** banata hai. Hamara pichla "Hello World" example ek root module hi tha.
2. **Shared Modules:** Yeh woh modules hain jinhein kisi **Git repository** ya **Terraform Module Registry** se download (pull) kiya jata hai. Yeh public modules bhi ho sakte hain (jo third-party developers ne banaye hon) ya kisi private registry ka hissa ho sakte hain jinhein tumhari apni team banati aur maintain karti hai.
3. **Submodules:** Yeh woh modules hain jo kisi doosre baray module ke andar hi shamil hote hain aur usi ke sath distribute kiye jate hain. Yeh kisi root module ya shared module ka hissa ho sakte hain. Aam tor par yeh apne parent module ke sath mazbooti se jure (**coupled**) hote hain, isi liye inhein alag se distribute nahi kiya jata.

## 3.1.1 Module Usage

Modules ko istemal karne aur un ke andar ke resources banane ke liye Terraform mein ek apna khaas block type hota hai jise `module` block kehte hain. Yeh block dekhne mein `resource` block se milta julta hai aur kuch wahi meta-arguments (jaise `count`, `for_each`, `depends_on`) bhi qubool karta hai, lekin farq yeh hai ke modules developers khud Terraform HCL mein likhte hain.

### Modules Ke Teen Khas Meta-Arguments

Modules ke paas kuch aise naye meta-arguments hote hain jo kisi doosre block type mein istemal nahi hote:

* **`source` (Lazmi / Required Argument):** Yeh Terraform ko batata hai ke module kahan se uthana hai. Yeh kisi hosted registry mein maujood module ka URL/address bhi ho sakta hai aur tumhare apne computer ke filesystem par kisi folder ka path bhi.
* **`version`:** Yeh Terraform ko batata hai ke module ke kaun se versions istemal karne ki ijazat hai. Yeh sirf tab istemal hota hai jab `source` koi registry ho, aur developer ko ek khaas version range lock karne ki sahulat deta hai. Is tarah developers control rakh sakte hain ke un ke modules kab update hon taake achanak aane wali nayi tabdeeli un ke system ko kharab na kare.
* **`providers`:** Yeh developer ko ijazat deta hai ke woh bahir wale (**outer**) module ke mukhtalif provider aliases ko andar call kiye jane wale (**called**) module ke andar pass kar sake.

### Real-World Example: VPC Mein VPN Service Shamil Karna

Farz karo hum apne Virtual Private Cloud (**VPC**) mein ek Virtual Private Network (**VPN**) service lagana chahte hain taake hum apne laptop se apne cloud account ke andar maujood resources se mehfooz tareeqay se connect ho sakein. Khud zero se poora VPN infrastructure likhne ke bajaye, hum kisi aur ka banaya hua module istemal kar sakte hain aur usay **Terraform Public Registry** se pull kar sakte hain.

Is ke liye hum ek `module` block banate hain aur `source` aur `version` meta-parameters ke zariye Terraform ko batate hain ke module kaise download karna hai. `source` mukhtalif jagahon ka ho sakta hai — local filesystem se le kar Git repositories aur special registries tak. Is misal mein hum `tedivm/cloudinit` module (registry address `tedivm/cloudinit/general`, jo cloud-init ke zariye machine configuration tayyar karta hai) istemal karte hain jo Terraform Public Registry par publish hai. Modules ko third-party registries (jaise **Artifactory**) ya seedha **GitHub** par bhi publish kiya ja sakta hai.

#### Listing 3.1 Using a public module

```hcl
module "vpn" {
  source  = "tedivm/cloudinit/general" #A
  version = "~> 1.0" #B

  services = ["consul", "nomad"] #C
}

#A This tells Terraform to download the tedivm/cloudinit/general module from the public registry.
#B Modules can have version specifications, just like Providers.
#C Modules have their own arguments, in this case is a list of services to launch.
```

#### Listing 3.1 Ki Har Line Ki Tafseeli Wazahat

* **`module "vpn" {`**: Yeh ek naya `module` block shuru karta hai jis ka local naam `"vpn"` rakha gaya hai. Agar is module ka koi output bahir istemal karna ho, toh hum `module.vpn.<output_name>` likh kar usay access karein ge.
* **`source = "tedivm/cloudinit/general" #A`**: Yeh required argument Terraform ko batata hai ke Terraform Public Registry se namespace `tedivm`, module naam `cloudinit`, aur provider `general` wala module download karna hai.
* **`version = "~> 1.0" #B`**: Pessimistic constraint operator `~> 1.0` ka matlab hai ke version `1.0` ya us se bara koi bhi `1.x` version (maslan `1.1.0`, `1.2.0`) qubool hai, lekin `2.0.0` (major breaking release) har-giz download nahi hoga.
* **`services = ["consul", "nomad"] #C`**: Yeh is module ka apna custom input argument hai jo andar `variable "services"` ke tor par define hai. Is ke zariye hum module ko bata rahe hain ke machine boot hote waqt `consul` aur `nomad` services ko enable/launch kare.
* **`}`**: `module` block yahan band hota hai.

### Modern Standard Ke Mutabiq Mukammal Runnable Example

Chunke `tedivm/cloudinit/general` module sirf cloud-init ka `user_data` text generate karta hai aur koi cloud credentials ya paid AWS resource nahi banata, is liye hum isay apne local Linux/WSL terminal par bina kisi cloud cost ke chala kar dekh sakte hain.

#### Step 1: Directory Aur Files Banayein

Apne workspace mein ek nayi directory `~/terraform-modules-lab` banayein aur us ke andar do files `terraform.tf` aur `main.tf` create karein:

```bash
mkdir -p ~/terraform-modules-lab && cd ~/terraform-modules-lab
```

**File 1:** `~/terraform-modules-lab/terraform.tf`

```hcl
terraform {
  required_version = ">= 1.5.0"
}
```

**File 2:** `~/terraform-modules-lab/main.tf`

```hcl
module "vpn" {
  source  = "tedivm/cloudinit/general"
  version = "~> 1.0"

  services = ["consul", "nomad"]
}

output "cloudinit_userdata" {
  description = "Generated cloud-init configuration output from the vpn module"
  value       = module.vpn.rendered
}
```

#### Modern Code Ki Har Line Ki Wazahat

* **`terraform { required_version = ">= 1.5.0" }`**: Yeh modern Terraform CLI ka kam az kam version `1.5.0` ya us se naya lock karta hai.
* **`module "vpn" { ... }`**: Public registry se `tedivm/cloudinit/general` module (`1.x` series) call karta hai aur `services` list pass karta hai.
* **`output "cloudinit_userdata" { ... }`**: Module ke andar se nikalne wale `rendered` attribute (`module.vpn.rendered`) ko terminal par print karne ke liye bahir expose karta hai.

#### Step 2: Commands Chalane Ka Tareeqa

Is directory mein rehte hue pehle module download karne ke liye `terraform init` aur phir execution plan dekhne ke liye `terraform plan` chalayein:

```bash
terraform init
terraform plan
```

> **Ahem Nuqta:** Modules ko apne arguments (inputs) `variable` block se milte hain aur un ke bahir aane wale attributes `output` block se milte hain — jin par hum aagay tafseel se baat karein ge.

## 3.1.2 Module File Structure

Modules aam tor par ek hi directory ke andar maujood kayi `.tf` files par mushtamil hote hain. Terraform ek khaas file structure tajweez karta hai jise poori community follow karti hai, lekin technical tor par Terraform ko is structure ki koi sakht pabandi nahi hoti. Kabhi kabhi developers sirf ek hi file wale modules (**one-file modules**) bana kar is structure ko tor dete hain, aur woh bhi bilkul baqi modules ki tarah kaam karte hain.

Agar tum standard format ke sath chalna chahte ho, toh tumhein **Table 3.1** mein diye gaye naamon ke mutabiq files aur folders banane chahiye.

#### Table 3.1 Terraform module files

| File | Purpose |
| :--- | :--- |
| variables.tf | Module ke tamam inputs yahan define kiye jaane chahiyein. |
| output.tf | Module ke tamam outputs yahan define kiye jaane chahiyein. |
| main.tf | Module ke liye main entry point. Simple modules resources define karne ke liye sirf is file ka istemal kar sakte hain. |
| *.tf | Terraform files jo resources define karti hain. In ke naam khaas project par munhasir hote hain. |
| README.md | Project ke liye documentation. Jab module kisi module registry mein publish kiya jaayega to yeh wahan pull ho kar aa jaayegi. |
| modules/ | Is project ka hissa banne wale submodules ke apne folders yahan hone chahiyein jo isi structure ko follow karein. |
| templates/ | Agar project templates istemal karta hai, to woh apne folder mein hone chahiyein. |
| examples/ | Module ko istemal karne ke tareeqon ki misalein yahan store ki jaani chahiyein. |

#### Table 3.1 Ki Har Row Ki Aasan Tafseel

* **`variables.tf`:** Module ke tamam **input variables** (`variable` blocks) isi file mein define hone chahiye taake koi bhi user ek hi jagah dekh kar samajh sake ke is module ko kya inputs chahiye.
* **`output.tf`:** Module ke tamam **outputs** (`output` blocks) yahan likhe jate hain jo module ke bahir values bhejte hain. *(Modern Standard Note: Book mein `output.tf` likha gaya hai, jabke HashiCorp ki official documentation mein plural naam `outputs.tf` zyada standard hai — dono bilkul ek jaisa kaam karte hain kyunke Terraform directory ki har `.tf` file ko parhta hai).*
* **`main.tf`:** Yeh module ka bunyadi **entry point** hota hai. Chote aur sada modules mein tamam resources isi aik file mein bana diye jate hain.
* **`*.tf`:** Jab module bara ho jaye toh resources ko alag alag theme wali `.tf` files (jaise `network.tf`, `security.tf`, `iam.tf`) mein taqseem kar diya jata hai. In ke naam project ki zaroorat ke mutabiq rakhe jate hain.
* **`README.md`:** Yeh module ki documentation hoti hai. Jab bhi tum apna module kisi public ya private registry par publish karte ho, toh registry is file ka text utha kar module ke page par dikhati hai.
* **`modules/`:** Agar is project ke andar koi chote **submodules** hain, toh un ke apne alag folders is `modules/` directory ke andar banaye jate hain aur har submodule folder bhi bilkul yahi file structure follow karta hai.
* **`templates/`:** Agar module mein configuration files ya scripts ke templates (jaise `.tftpl` ya cloud-init templates) istemal ho rahe hain, toh unhein alag se is folder mein rakhna chahiye.
* **`examples/`:** Doosre developers ko yeh dikhane ke liye ke is module ko asal mein kaise call aur istemal karna hai, working examples is folder mein rakhe jate hain.

## 3.1.3 Root Module

* **Entry Point:** Root-level module tumhare Terraform code ka bunyadi **entry point** (shuruati darwaza) hota hai.
* **Kaise Banta Hai:** Jab tum terminal mein `terraform init` ya `terraform apply` jaisi commands chalate ho, toh Terraform tumhari **current working directory** mein maujood tamam `.tf` files ko talaash karta hai — aur wahi tamam files mil kar tumhara root-level module banati hain.
* **Provider Configuration Ki Akeli Jagah:** Root-level module is lihaz se khaas hota hai ke pooray project mein yeh **akeli jagah** hai jahan tum `provider` block ke zariye cloud providers (jaise AWS region, credentials waghera) ko configure karte ho.
* **Andaruni Tarteeb:** Ek root-level module ke andar aam tor par direct `resource` blocks aur mukhtalif child `module` blocks ka majmooa hota hai jinhein woh control karta hai.

## 3.1.4 Submodules

* **Kya Hote Hain:** Submodules woh modules hain jo kisi baray parent module ke andar hi maujood hote hain.
* **Folder Location:** Inhein parent module ki `modules/` directory ke andar store kiya jata hai (technical tor par is folder mein rakhna zaroori nahi hai, lekin yeh ek bohat mazboot **convention** hai).
* **Maqsad:** In ka asal maqsad bari aur pechida functionality ko chote, aasan aur sambhalne layak hisson (**manageable pieces**) mein taqseem karna hota hai.
* **Structure Aur Alag Testing:** Submodules bilkul kisi bhi doosre aam module jaisa file structure follow karte hain (`main.tf`, `variables.tf`, `outputs.tf`). In se bhi kuch had tak documentation (`README.md`) ki tawaqqu ki jati hai, aur inhein alag se call aur test bhi kiya ja sakta hai.
* **Deep Nesting Se Parhez (Architectural Best Practice):** Nazariyati tor par (**in theory**) ek submodule ke andar bhi mazeed submodules banaye ja sakte hain, lekin isay ek **bad practice** samjha jata hai kyunke is se project ki complexity (pechidgi) bohat zyada barh jati hai aur code ko samajhna ya debug karna mushkil ho jata hai.

## 3.1.5 Module Registries

Modules ko seedha Git mein store kiya ja sakta hai ya local filesystem par rakha ja sakta hai, lekin sab se zyada aam aur behtar tareeqa **module registry** istemal karna hai. Module registries aam tor par version control system (jaise GitHub ya GitLab) ke sath juri hoti hain aur jab bhi repository mein koi naya **Git tag** (maslan `v1.0.0`) banaya jata hai, registry khud-ba-khud us ki nayi release jari kar deti hai.

### Public Registries Aur Un Ke Istemal Ki Ehtiyatein

* **Terraform Public Registry:** Sab se bari public module registry **Terraform.io** ([https://registry.terraform.io/browse/modules](https://registry.terraform.io/browse/modules)) par maujood hai, jahan yeh provider registry ke sath hi kaam karti hai. Is par hazaron modules (book likhe jane tak taqreeban 12,000 aur ab 25,000 se bhi zyada) maujood hain. In mein se kuch official companiyan banati aur maintain karti hain aur kuch individual open-source developers ke projects hote hain.
* **Public Module Uthane Se Pehle 4 Zaroori Cheezein:** Jab tum public registry se koi package istemal karo, toh yeh samajhna bohat zaroori hai ke tum kya use kar rahe ho:
  1. **Update Frequency:** Package kitni baqaidgi (**regularly**) se update hota hai (kahin purana aur abandoned project toh nahi?).
  2. **Backward Compatibility Aur Upgrade Docs:** Kya yeh module **backward compatibility** ka wada karta hai aur kya is ke paas mazboot **upgrade documentation** maujood hai?
  3. **Maintenance Ownership:** Kya isay koi zimmedar team/group chala raha hai ya sirf ek akela shakhs?
  4. **Code Quality Aur Security:** Kya is ke code ki quality achi hai aur woh kisi bhi **malicious** (nuqsan deh/khatarnak) ya ajeeb-o-ghareeb design decision se paak hai?

### Private Registries Aur Authentication Workflow

* **Companiyon Ka Andaruni Nizam:** Private registries aam tor par companiyan apni development teams ke liye chalati hain. Kabhi yeh khud ke servers par (**self-hosted**) lagayi jati hain, lekin zyada tar yeh **Terraform Cloud (HCP Terraform)** ya **Spacelift** jaisi specialty Terraform services ke zariye milti hain.
* **Download Aur Publish Kaise Hota Hai:** Private registry se modules download karne ke liye terminal mein `terraform login` command chalayi jati hai jo system par ek authentication token save karti hai. Jabke naye versions registry par publish (**push**) karne ka amal aam tor par company ke Git provider ke sath connection ke zariye manage hota hai aur naya **Git tag** lagane par khud-ba-khud trigger ho jata hai.

---

# 3.2 Input, Output, And Local Variables

Zyada tar programming languages ki tarah, Terraform mein bhi **variables** aisi khali jaghein (**placeholders**) hote hain jin mein dobara istemal hone wali values (**reusable values**) rakhi jati hain taake ek hi cheez ko baar baar haath se na likhna pare. Terraform ke andar teen mukhtalif components hain jinhein yeh variables kehta hai, aur in teeno ke darmiyan asal farq is baat par mabni hai ke har variable kisi **module** ke sath kis tarah rabta (**interact**) karta hai.

### Terraform Variables Ki Teen Aqsam Ka Tafseeli Jaiza

* **1. Input Variables (Inputs — Bahir Se Andar Data Bhejne Ka Rasta):**
  * **Buniadi Kaam:** Input variables, jinhein aam tor par sirf **inputs** kaha jata hai, developers is liye istemal karte hain taake woh kisi module ke **andar** bahir se maloomat (**information**) bhej sakein.
  * **Kitab Ki Real-World Misal:** Writer chapter ke example ka hawala deta hai ke wahan input variables is liye istemal kiye gaye thay taake module ko istemal karne wale users khud bata sakein ke woh apni virtual machine (instance) ko kis **subnet** se jorna chahte hain aur us machine ka **instance type** (maslan choti machine `t3.micro` ya bari machine `t3.large`) kya hona chahiye.
  * **Istemal Ka Tareeqa:** Inputs aise parameters banate hain jinhein hum kisi `module` block par bilkul usi tarah likh kar pass kar sakte hain jis tarah hum `resource` aur `data` blocks par parameters pass karte hain.

* **2. Output Variables (Outputs — Andar Se Bahir Data Nikalne Ka Rasta):**
  * **Buniadi Kaam:** Output variables, ya **outputs**, module banane wale developers is liye istemal karte hain taake woh module ke **andar se** tayyar shuda maloomat **bahir** nikal sakein.
  * **Attributes Ke Tor Par Zahir Hona:** Output variables module ke user ke samne **attributes** ke tor par zahir (**expose**) hote hain, jinhein user aagay chal kar doosre resources ke parameters ke sath jor (**map**) sakta hai — bilkul usi tarah jaise aam resources apne attributes bahir dikhate hain.
  * **Kitab Ki Real-World Misal:** Chapter ke example mein output variables ka istemal is liye kiya gaya hai taake banayi gayi machine (instance) ka **IP address** aur **instance ID** bahir share kiya ja sake. In attributes ko bilkul usi tarah access kiya jata hai jis tarah kisi resource ya data source ke attributes ko access kiya jata hai (yani `module.<module_name>.<output_name>` likh kar).
* **3. Local Variables (Locals — Module Ki Chaar-Deewari Ke Andar Ki Duniya):**
  * **Buniadi Kaam:** Local variables, ya **locals**, sirf ek module ke **andar** hi maujood rehte hain; bahir se koi bhi inhein directly dekh ya badal nahi sakta.
  * **Do Baray Faiday:** In ke bohat se istemalat hain, jin mein se do sab se ahem hain:
    1. **Intermediary Logic Variables:** Yani darmiyani hisab-kitab, string jorne, ya sharton (**conditions**) ko hal karke ek naya natija tayyar karne wale variables ke tor par kaam karna.
    2. **Reusable Internal Values:** Aisi values ko ek jagah mehfooz karna jinhein ek hi module ke andar kayi jagahon par baar baar dobara istemal (**reuse**) karna parta hai.
  * **Block Aur Circular Dependency Ki Pabandi:** Inhein `locals` block ke zariye define kiya jata hai. Bilkul resources ki tarah, local variables mein bhi **circular dependencies** (yani `local.a` apni value ke liye `local.b` par aur `local.b` wapas `local.a` par munhasir ho kar gol chakkar banana) nahi ho saktin  — jis par hum aagay Chapter 5 mein mazeed tafseel se baat karein ge.



### Programming Function Ki Aasan Misal (Mental Model)

Agar tum aisi programming languages (jaise Python, JavaScript, ya C++) se waqif ho jin mein **functions** istemal hote hain, toh tum is poore nizam ko ek bohat hi aasan tareeqay se samajh sakte ho:

* **Input Variables = Function Arguments:** Jis tarah ek function mein **function arguments** hote hain jin ke zariye bahir se data function ke andar bheja jata hai, Terraform mein **input variables** bilkul wahi function arguments hain.
* **Output Variables = Return Values:** Jis tarah ek function mein **return value** hoti hai jo kaam mukammal hone ke baad natija bahir wapas bhejti hai, Terraform mein **output variables** bilkul wahi return values hain.
* **Local Variables = Function Ke Andaruni Variables:** Jis tarah ek function ke andar banne wale aam variables sirf usi function ke andar zinda rehte hain aur bahir se nazar nahi aate, Terraform mein **local variables** bilkul wahi andaruni variables hain jo sirf module ke andar maujood rehte hain.

### Module Scope Aur Figure 3.1 Ka Step-By-Step Breakdown

Module ke bahir se sirf **input variables** hi dastiyab (available) hote hain, aur module ke andaruni variables mein se sirf **outputs** ko hi bahir se access kiya ja sakta hai. **Locals** ko sirf aur sirf usi module ke andar hi access kiya ja sakta hai.

**Figure 3.1 (`Module scope for inputs, outputs, and locals`)** is pooray bahao 
(**data flow**) ko ek tasweer ki shakal mein bilkul saaf dikhati hai:

<div align="center">
  <img src="./images/3.1.png" width="600"/>
</div>

1. **Module Ki Chaar-Deewari (Outer Box):** Figure 3.1 mein ek bara mustateel dabba (**box**) hai jis par **Module** likha hai; yeh dabba is baat ki had (**boundary/scope**) hai ke andar kya hai aur bahir kya hai.


2. **Bahir Se Andar Dakhila (Left Side Arrow `-->`):** Module ke bahir baayein taraf **parameters** ka dabba bana hai, jis se ek seedha teer (`-->`) module ki deewar ko paar karke andar **Variable Block** ke dabbe tak jata hai — is ka matlab hai ke bahir ka caller sirf `variable` block ke zariye hi module ke andar apni values bhej sakta hai.


3. **Andaruni Raste Aur Encapsulation (Center Dashed Arrows `-->`):** Module ke andar **Variable Block** se do dotted teer (`-->`) nikalte hain: pehla teer seedha oopar se hota hua **Output Block** tak jata hai, aur doosra teer neeche **Local Variables** ke dabbe mein jata hai, jahan processing ke baad ek aur dotted teer **Output Block** tak jata hai — aur ghaur karne wali sab se zaroori baat yeh hai ke **Local Variables** ka koi bhi teer module ki bahiri deewar ko paar nahi karta, jo sabit karta hai ke locals bahir ki duniya se mukammal tor par chupay hue rehte hain.


4. **Andar Se Bahir Nikalne Ka Rasta (Right Side Arrow `-->`):** Module ke andar daayein taraf **Output Block** se ek seedha teer (`-->`) module ki bahiri deewar ko paar karke bahir **attributes** ke dabbe tak jata hai — is ka matlab hai ke module ke andar banne wali sirf wahi maloomat bahir duniya ko mil sakti hai jise `output` block ke zariye bahir bheja gaya ho.



### Terraform Variables Asal Mein Constants Kyun Hote Hain?

Terraform variables ki ek aur anokhi khasoosiyat hai jo unhein zyada tar doosri programming languages se bilkul mukhtalif banati hai: **Terraform ke tamam variables asal mein constants hote hain**.

* **Ek Hi Baar Value Set Hona:** Is ka matlab yeh hai ke ek dafa Terraform run chalne ke dauran kisi variable ki value sirf **ek hi baar** set ki ja sakti hai, aur phir us pooray run ke dauran us value ko tabdeel (**change**) ya badla (**alter**) nahi ja sakta (jaise Python mein `x = 10` likh kar agli line mein `x = 20` kar dete hain, Terraform mein aisa karna namumkin hai).
* **Declarative vs Imperative Architecture:** Aisa is liye hai kyunke Terraform ek **declarative language** hai, na ke **imperative language**. Imperative languages mein code oopar se neeche line-by-line chalta hai, is liye program ko pata hota hai ke pehle value kya thi aur baad mein kya badli gayi. Is ke bar-aks, Terraform apna code us tarteeb (**order the code was written**) mein nahi chalata jis mein tum ne file likhi hai, balkay **dependencies ki tarteeb (order of dependencies)** ke mutabiq chalata hai. Agar variables ko run ke beech mein badalne ki ijazat hoti, toh Terraform ke paas yeh janne ka koi tareeqa hi na hota ke variable ki tabdeeli ko kis tarteeb mein apply ya istemal kare.
* **Logic Aur Transformations Ka Hal:** Writer tasalli deta hai ke is se ghabrane ki zaroorat nahi hai — agar hamein kisi input value par koi logic lagani ho ya usay tabdeel (**transform**) karna ho, toh hum `locals` block mein ek naya local variable bana kar yeh kaam aasani se kar sakte hain.

### Modern Standard Ke Mutabiq Mukammal Runnable Example

Is concept ko apne laptop/WSL terminal par bina kisi AWS account ya cloud kharch ke practically chalane ke liye hum Terraform ka modern built-in `terraform_data` resource (jo Terraform `1.4` aur is se naye versions mein built-in aata hai) istemal karein ge. Is example mein ek **child module** (`modules/instance`) aur ek **root module** hoga jo bilkul Figure 3.1 ki tarah inputs le ga, locals mein logic lagaye ga, aur outputs bahir bheje ga.

#### Step 1: Project Directory Aur Submodule Folder Banayein

Apne terminal mein `~/terraform-scope-lab` directory aur us ke andar `modules/instance` folder banayein:

```bash
mkdir -p ~/terraform-scope-lab/modules/instance && cd ~/terraform-scope-lab
```

#### Step 2: Child Module Ki Files Banayein (`modules/instance/`)

**File 1:** `~/terraform-scope-lab/modules/instance/variables.tf`

```hcl
variable "subnet_id" {
  description = "Subnet ID jahan instance ko attach karna hai"
  type        = string
}

variable "instance_type" {
  description = "Virtual machine ka size"
  type        = string
  default     = "t3.micro"
}
```

**File 2:** `~/terraform-scope-lab/modules/instance/locals.tf`

```hcl
locals {
  server_label = "web-${var.instance_type}-${var.subnet_id}"
  simulated_ip = "10.0.1.25"
}
```

**File 3:** `~/terraform-scope-lab/modules/instance/main.tf`

```hcl
resource "terraform_data" "vm" {
  input = {
    name          = local.server_label
    subnet_id     = var.subnet_id
    instance_type = var.instance_type
    private_ip    = local.simulated_ip
  }
}
```

**File 4:** `~/terraform-scope-lab/modules/instance/outputs.tf`

```hcl
output "instance_id" {
  description = "Banaye gaye instance ki unique ID"
  value       = terraform_data.vm.id
}

output "private_ip" {
  description = "Banaye gaye instance ka private IP address"
  value       = terraform_data.vm.output.private_ip
}
```

#### Step 3: Root Module Ki Files Banayein (`~/terraform-scope-lab/`)

**File 5:** `~/terraform-scope-lab/terraform.tf`

```hcl
terraform {
  required_version = ">= 1.5.0"
}
```

**File 6:** `~/terraform-scope-lab/main.tf`

```hcl
module "app_server" {
  source = "./modules/instance"

  subnet_id     = "subnet-0a1b2c3d"
  instance_type = "t3.small"
}

output "deployed_instance_id" {
  description = "Child module se bahir aane wali instance ID"
  value       = module.app_server.instance_id
}

output "deployed_instance_ip" {
  description = "Child module se bahir aane wala IP address"
  value       = module.app_server.private_ip
}
```

#### Har File Aur Line Ki Tafseeli Wazahat

* **`modules/instance/variables.tf` (Input Interface):**
* `variable "subnet_id"`: Yeh bahir se aane wala lazmi input parameter hai kyunke is mein `default` nahi hai, aur `type = string` isay text tak mehdood rakhta hai.
* `variable "instance_type"`: Yeh doosra input parameter hai jis ki default value `"t3.micro"` rakhi gayi hai, lekin bahir se caller isay tabdeel kar sakta hai.


* **`modules/instance/locals.tf` (Andaruni Logic):**
* `locals { ... }`: Yeh block module ke andar rehne wali values banata hai; is mein `server_label` input variables (`var.instance_type` aur `var.subnet_id`) ko jor kar ek naya naam tayyar karta hai (intermediary logic), aur `simulated_ip` ek andaruni constant value rakhta hai.


* **`modules/instance/main.tf` (Resource Creation):**
* `resource "terraform_data" "vm"`: Yeh `var.` (inputs) aur `local.` (locals) dono ko mila kar resource tayyar karta hai.


* **`modules/instance/outputs.tf` (Bahir Jane Wale Attributes):**
* `output "instance_id"` aur `output "private_ip"`: Yeh dono blocks module ke andar se sirf ID aur IP address ko bahir ki duniya ke liye expose karte hain, jabke `local.server_label` andar hi chupa rehta hai.


* **`main.tf` (Root Module Caller):**
* `module "app_server"`: Yeh `./modules/instance` ko call karta hai, `subnet_id` aur `instance_type` pass karta hai, aur phir `module.app_server.instance_id` aur `module.app_server.private_ip` ke zariye child module ke outputs ko access karta hai.

#### Step 4: Commands Chalane Ka Tareeqa Aur Console Output

`~/terraform-scope-lab` directory mein rehte hue yeh commands chalayein:

```bash
terraform init
terraform apply -auto-approve
```

**Expected Console Output:**

```text
Initializing modules...
- app_server in modules/instance

Initializing the backend...

Initializing provider plugins...

Terraform has been successfully initialized!
terraform_data.vm: Creating...
module.app_server.terraform_data.vm: Creation complete after 0s [id=8f3c21a0-4b19-9d2e-7a11-3c5e8b9012af]

Apply complete! Resources: 1 added, 0 changed, 0 destroyed.

Outputs:

deployed_instance_id = "8f3c21a0-4b19-9d2e-7a11-3c5e8b9012af"
deployed_instance_ip = "10.0.1.25"
```

#### Console Output Ki Line-By-Line Tafseel

* **`Initializing modules... - app_server in modules/instance`**: Terraform sab se pehle local path `./modules/instance` se hamare child module ko register karta hai.
* **`module.app_server.terraform_data.vm: Creation complete after 0s [id=...]`**: Terraform `app_server` module ke andar maujood `vm` resource banata hai aur usay ek unique ID deta hai.
* **`Outputs: deployed_instance_id = ...` aur `deployed_instance_ip = "10.0.1.25"`**: Child module ke `output` blocks ke zariye bahir bheji gayi dono values root module ke terminal par print ho jati hain.

---

# 3.3 Input Variables

**Input variables** woh zariya hain jo kisi module ko is qabil banate hain ke hum us ke andar ke asal **source code** ko chhere ya tabdeel kiye baghair us ki configuration ko apni marzi ke mutabiq dhaal (**customize**) sakein.

### Input Variables Ka Bunyadi Kirdar Aur Real-World Misalein

* **Module Developer vs Module User:** Jo developer module banata hai woh us mein input variables rakh deta hai, aur jo user us module ko istemal karta hai woh un variables mein mukhtalif values bhej kar module se mukhtalif kaam (**behavior**) le sakta hai.
* **Sada Misal (Simple Configuration):** Aksar auqat yeh ek choti si tabdeeli hoti hai — maslan hamari kitab ki misal mein hum ne input variables ka istemal is liye kiya taake hum apne AWS EC2 instance ka size (**instance type**, jaise `t3.micro` ya `t3.large`) badal sakein.
* **Pechida Misal (Complex Behavior):** Input variables ke zariye bohat bade aur pechida faislay bhi control kiye ja sakte hain — maslan ek boolean flag (`true` ya `false`) ke zariye module ko batana ke kya is infrastructure ke sath optional tor par **load balancers** ya **autoscaling rules** bhi shamil karne hain ya nahi, jo is baat par munhasir hai ke module developer ne kya zaroorat rakhi hai (is tarah ke complex use cases par hum aagay Chapter 8 mein tafseel se baat karein ge).

## 3.3.1 Defining And Using Inputs

Module ke andar ek developer input variables ko `variable` block ke zariye define karta hai. Har `variable` block ka ek unique naam hota hai jo us ke **label** (maslan `variable "ami"`) ke tor par likha jata hai, aur is block ke andar kayi ahem arguments diye ja sakte hain:

* **`description` (Optional Argument):** Yeh variable ke baare mein mukhtasar wazahat aur documentation likhne ke liye istemal hota hai ke yeh variable kis kaam aata hai aur kis tarah ki value mangta hai. Is ka bara faida yeh hai ke bahir ke automation tools, jaise **Terraform Docs** ([https://terraform-docs.io/](https://terraform-docs.io/)), is description ko khud-ba-khud parh kar Markdown, JSON, ya YAML formats mein mukammal documentation tayyar kar lete hain.
* **`type` (Type Constraint):** Yeh is baat par pabandi lagata hai ke is variable mein kis qisam ki value (maslan text, number, ya list) bheji ja sakti hai. Agar tum `type` nahi likhte, toh by default Terraform har qisam ki value (`any`) qubool kar leta hai. (Mukhtalif variable types par hum isi chapter mein aagay tafseel se baat karein ge).
* **`default` (Fallback Value):** Yeh ek pehle se tay shuda value set karne ke liye istemal hota hai jo tab kaam aati hai jab module ko call karne wala user khud se koi value na bheje. Jis variable mein `default` likha ho woh optional ban jata hai, aur jis mein `default` na ho us ki value dena lazmi hota hai.
* **`sensitive` (Security Flag):** Yeh Terraform ko khabardar karta hai ke woh is variable ki value ko kisi bhi terminal output ya log mein zahir na kare aur chupa kar rakhe. Is ki default value `false` hoti hai.
* **`nullable` (Null Permission):** Yeh batata hai ke kya is variable ko khaas `null` value (yani "koi value nahi") di ja sakti hai ya nahi. Is ki default value `true` hoti hai (is ka matlab hai ke agar `nullable = true` ho aur user jaan boojh kar `null` bhej de, toh woh `default` value ko override karke variable ko `null` bana deta hai; jabke `nullable = false` rakhne se `null` pass karne par error aata hai ya default istemal hota hai).
* **`validation` (Special Subblock):** Yeh ek khaas andaruni block hai jis ke zariye user ki bheji gayi value par izafi shartein (**custom checks**) lagayi jati hain. Is se module developers ko yeh tahaffuz milta hai ke agar user koi ghalat format (maslan ghalat subnet ID ya had se zyada server count) bheje, toh cloud API tak pohnchne se pehle hi shuruati marhalay (`terraform plan`) mein error pakra jaye.

#### Listing 3.2 Example variables

```hcl
variable "ami" {
  type        = string #A
  description = "The Amazon Machine Image to use when launching the EC2 Instance."
}

variable "subnet_id" {
  type        = string
  description = "The ID of the Subnet to launch the instance into."
}

variable "instance_type" {
  type        = string
  description = "The type of instance to launch." #B
  default     = "t3.micro" #C
}

#A Variables can be restricted to specific data types, such as strings.
#B Inputs can have descriptions, and it's a good practice to always add them.
#C Inputs can have default values so users don't have to explicitly define all of them.
```

#### Listing 3.2 Ki Har Line Ki Tafseeli Wazahat

* **`variable "ami" {`**: Yeh pehla input variable block shuru karta hai jis ka unique naam `"ami"` hai. Chunke is mein `default` nahi hai, is liye user ko is ki value lazmi deni ho gi.
* **`type = string #A`**: Yeh pabandi lagata hai ke `ami` mein sirf text (`string`, maslan `"ami-0c55b159cbfafe1f0"`) hi pass kiya ja sakta hai.
* **`description = "The Amazon Machine Image to use when launching the EC2 Instance."`**: Yeh batata hai ke is variable ka maqsad EC2 machine ke liye operating system image (AMI) ki ID lena hai.
* **`variable "subnet_id" { ... }`**: Yeh doosra lazmi (`required`) input variable hai jo `string` type ka hai aur batata hai ke machine ko kis VPC subnet mein launch karna hai.
* **`variable "instance_type" {`**: Yeh teesra input variable shuru karta hai jis ka naam `"instance_type"` hai.
* **`type = string`**: Is ki value bhi text (`string`) honi chahiye.
* **`description = "The type of instance to launch." #B`**: Yeh variable ka maqsad wazeh karta hai, aur writer yaad dilata hai ke har variable mein description likhna ek behtareen aadat (**good practice**) hai.
* **`default = "t3.micro" #C`**: Yeh fallback value set karta hai — agar user koi `instance_type` na bataye, toh Terraform khud-ba-khud sasta aur chota `"t3.micro"` instance chun le ga.

### Module Ke Andar Variable Ko Istemal Karne Ka Tareeqa

Module ke andar kisi input variable ki value uthane ke liye `var` keyword ke baad dot (`.`) aur phir variable ka naam likha jata hai (`var.<variable_name>`). Hamari misal mein jab hum `aws_instance` resource ko subnet batate hain, toh hum `var.subnet_id` likh kar usay pass karte hain.

#### Listing 3.3 Example variable usage

```hcl
resource "aws_instance" "hello_world" {
  ami           = var.ami #A
  subnet_id     = var.subnet_id #A
  instance_type = var.instance_type #A
}
#A The three variables defined above are each used here to configure out instance.
```

#### Listing 3.3 Ki Har Line Ki Tafseeli Wazahat

* **`resource "aws_instance" "hello_world" {`**: Yeh AWS provider ka ek virtual machine (`aws_instance`) resource banata hai jis ka Terraform ke andar local naam `"hello_world"` hai.
* **`ami = var.ami #A`**: Oopar Listing 3.2 mein define kiye gaye `ami` variable ki value utha kar EC2 instance ke `ami` parameter mein daalta hai.
* **`subnet_id = var.subnet_id #A`**: `subnet_id` input variable ki value ko instance ke network subnet ke tor par lagata hai.
* **`instance_type = var.instance_type #A`**: `instance_type` input variable ki value (jo user ne di ho ya default `"t3.micro"`) machine ke hardware size ke tor par set karta hai.
* **`}`**: Resource block yahan mukammal hota hai.

## 3.3.2 Marking Variables As Sensitive

Terraform istemal karte waqt aksar aise mauqay aate hain jab developer ko **sensitive data** (khufiya maloomat) ke sath kaam karna parta hai. Is mein database passwords, API keys, ya cloud providers ko authenticate karne wale credentials shamil ho sakte hain. Terraform ke paas aise khaas tools maujood hain jo sensitive data ko sambhalna aasan aur mehfooz banate hain.

### Terraform Ka "Loud" Hona Aur Security Khatra

* **Planning Phase Mein Zyada Maloomat Dikhana:** Terraform khud kaafi **"loud"** (yani bohat zyada bolne aur dikhane wala) hota hai; is ka matlab yeh hai ke `terraform plan` aur `terraform apply` ke dauran yeh bohat saari maloomat logs aur terminal screen par print karta hai, jis mein har parameter ki purani aur nayi tabdeeli shamil hoti hai. Aam halat mein yeh bohat achi baat hai kyunke is se engineer ko har tabdeeli verify karne mein aasani hoti hai.
* **Security Breach Ka Khatra:** Lekin is ke kuch bade security nuqsanat bhi hain. Agar kisi variable mein aisa data ho jise khufiya (**private**) rehna chahiye — maslan password ya API key — toh terminal par usay dikhana (aur CI/CD logs mein mehfooz karna) ek bohat bara security breach samjha ja sakta hai.

### `sensitive = true` Aur Sensitivity Ka Aagay Phailna (Propagation)

Terraform developers ko yeh sahulat deta hai ke woh input variables ko `sensitive = true` mark kar dein, jo modern Terraform versions ko hukam deta hai ke woh is value ko display aur log karne se guraiz karein.

* **Taint Tracking / Value Ke Sath Chipak Jana:** Terraform is `sensitive` property ko sirf variable block tak mehdood nahi rakhta, balkay khud us **value** ke sath jor kar track karta hai. Is ka matlab yeh hai ke jab woh sensitive input variable kisi resource argument mein pass kiya jata hai ya us se koi naya `local` variable ya `output` banaya jata hai, toh woh naya banne wala natija bhi khud-ba-khud sensitive ban jata hai aur logs mein `(sensitive value)` likh kar chupa diya jata hai.

#### Listing 3.4 Marking variables as sensitive

```hcl
variable "logging_api_key" {
  description = "The API Key for our logging service."
  type        = string
  sensitive   = true #A
}

#A This prevents Terraform from printing or logging the API Key.
```

#### Listing 3.4 Ki Har Line Ki Tafseeli Wazahat

* **`variable "logging_api_key" {`**: Ek input variable banata hai jo kisi external logging service ki khufiya API key lene ke liye hai.
* **`description = "The API Key for our logging service."`**: Variable ka maqsad wazeh karta hai.
* **`type = string`**: Tasdeeq karta hai ke API key text format mein ho gi.
* **`sensitive = true #A`**: Yeh Terraform ko sakhti se mana karta hai ke woh is API key ki asal value ko `plan`, `apply`, ya error logs mein print na kare — is ki jagah screen par sirf `(sensitive value)` likha nazar aaye ga.

### State File Ki Security: Ek Nihayat Zaroori Intibah

> **Security Warning:** Yeh baat yaad rakhna bohat zaroori hai ke `sensitive = true` lagane ke bawajood yeh sensitive value **abhi bhi Terraform state file (`terraform.tfstate`) ke andar plain text mein mehfooz hoti hai**. Yeh un sab se badi wajohaat mein se ek hai jin ki bina par apni state file ki security (jaise encrypted remote backend istemal karna, sakht IAM access control lagana, aur `.tfstate` ya secret `.tfvars` files ko kabhi Git mein commit na karna) itni ahem hoti hai. Hum is topic par Chapter 6 mein mukammal gehrayi ke sath wapas aayein ge.

## 3.3.3 Using Types For Robust Code

Terraform input values ko un ki **data type** ke mutabiq mehdood karne ki ijazat deta hai. **Types** bunyadi tor par data ki categories hoti hain: Terraform mein kisi bhi value ki type in mein se koi ek ho sakti hai:

* **Primitive Types (Sada Aqsam):** `String` (text), `Number` (ginti ya ashariya wale adad), aur `Boolean` (`true` ya `false`).
* **Complex Types (Majmooi Aqsam):** `List` (tarteeb-war fehrist), `Object` (mukhtalif aqsam ke attributes ka dhancha), `Maps` (key-value joray), `Sets` (bina tarteeb ke unique values), aur `Tuples` (mukhtalif aqsam ki fixed-length list).
* **Special Type:** Khaas `Null` type (jo kisi value ki ghair-maujoodgi ko zahir karti hai).

### Type Checking Se Code Robust Aur Debug Karne Mein Aasan Kaise Banta Hai?

* **Fori Error Pakarna:** Agar koi user kisi variable ke liye ghalat type dene ki koshish kare — maslan jahan `boolean` (`true`/`false`) chahiye wahan ghalti se `string` (`"yes"`) de de — toh Terraform foran error de kar ruk jata hai.
* **Wazeh Error Message:** Types ka istemal Terraform programs ko zyada mazboot (**robust**) aur debug karne mein aasan banata hai. Agar kisi provider ko boolean chahiye aur usay string mil jaye, toh Terraform ek saaf error message dikhata hai jis mein yeh dono baatein likhi hoti hain ke **usay kya tawaqqu thi (expected)** aur **usay asal mein kya mila (received)**.
* **Type Constraints:** `variable` block ke andar `type` argument **type constraints** qubool karta hai. Type constraint ek khaas Terraform construct hai jo variable ki type tay karta hai. Kuch type constraints bohat sada hote hain — maslan agar tum string rakhna chahte ho toh bas `string` likh dete ho — jabke doosre constraints, jaise `object` ke liye, kaafi pechida ho sakte hain (Section 3.7 mein hum har ek type ke constraints ko tafseel se dekhein ge).

#### Listing 3.5 Defining variables with types

```hcl
variable "strings_only" {
  type    = string #A
  default = "This has to be a string."
}

variable "numbers_only" {
  type    = number
  default = 3.14
}

variable "booleans_only" {
  type    = bool
  default = true
}

variable "list_of_strings" {
  type    = list(string) #B
  default = ["list", "of", "strings"]
}

#A The type argument is used to restrict the kinds of values accepted.
#B Some types are more complex and allow for subtypes.
```

#### Listing 3.5 Ki Har Line Ki Tafseeli Wazahat

* **`variable "strings_only" { type = string #A default = "This has to be a string." }`**: Yeh sirf text (`string`) qubool karta hai aur is ki default value double quotes mein ek jumla hai.
* **`variable "numbers_only" { type = number default = 3.14 }`**: Yeh sirf adad (`number`) qubool karta hai; ghaur karo ke Terraform mein `number` type mukammal adad (integers, jaise `10`) aur ashariya wale adad (floats, jaise `3.14`) dono ko ek hi tarah sambhalti hai.
* **`variable "booleans_only" { type = bool default = true }`**: Yeh sirf `true` ya `false` qubool karta hai.
* **`variable "list_of_strings" { type = list(string) #B default = ["list", "of", "strings"] }`**: Yahan `list(string)` ek complex type constraint hai jo batata hai ke yeh ek list (`[...]`) ho gi aur us list ke andar mojood har ek element ka `string` hona lazmi hai.

### Loosely Typed Default Behavior Aur High-Quality Code Ki Nishani

By default, Terraform mein koi bhi variable kisi bhi type (`any`) ka ho sakta hai kyunke Terraform `type` likhna lazmi qarar nahi deta. Is lihaz se kaha ja sakta hai ke Terraform — kam az kam module ke satah par — ek **loosely typed** language hai. Type constraints lagana optional zaroor hai, lekin yeh **high-quality, professional code** ki ek ahem pehchan hai. Is ke ilawa inputs par custom validation rules lagana bhi mumkin hai, jis par hum Section 3.8 mein guftagu karein ge.


### Modern Standard Ke Mutabiq Mukammal Runnable Example

Hum in tamam concepts — yani typed input variables (`string`, `number`, `bool`, `list(string)`), `default` values, aur `sensitive = true` masking — ko apne local Linux/WSL terminal par bina kisi cloud account ke `terraform_data` ke zariye chala kar live verify kar sakte hain.

#### Step 1: Project Directory Banayein

Apne terminal mein ek nayi directory `~/terraform-input-vars-lab` banayein aur us mein jayein:

```bash
mkdir -p ~/terraform-input-vars-lab && cd ~/terraform-input-vars-lab
```

#### Step 2: Standard Terraform Files Banayein

**File 1:** `~/terraform-input-vars-lab/terraform.tf`

```hcl
terraform {
  required_version = ">= 1.5.0"
}
```

**File 2:** `~/terraform-input-vars-lab/variables.tf`

```hcl
variable "instance_type" {
  description = "Virtual machine ka hardware size"
  type        = string
  default     = "t3.micro"
}

variable "instance_count" {
  description = "Launch kiye jane wale servers ki tadad"
  type        = number
  default     = 2
}

variable "enable_monitoring" {
  description = "Detailed monitoring on ya off karne ka flag"
  type        = bool
  default     = true
}

variable "allowed_services" {
  description = "Server par chalne wali services ki list"
  type        = list(string)
  default     = ["nginx", "prometheus-node-exporter"]
}

variable "logging_api_key" {
  description = "External logging service ki khufiya API key"
  type        = string
  sensitive   = true
}
```

**File 3:** `~/terraform-input-vars-lab/main.tf`

```hcl
locals {
  auth_header = "Bearer ${var.logging_api_key}"
}

resource "terraform_data" "app_cluster" {
  input = {
    instance_type     = var.instance_type
    instance_count    = var.instance_count
    enable_monitoring = var.enable_monitoring
    services          = var.allowed_services
    auth_token        = local.auth_header
  }
}
```

**File 4:** `~/terraform-input-vars-lab/outputs.tf`

```hcl
output "cluster_summary" {
  description = "Cluster configuration aur masked sensitive token"
  value       = terraform_data.app_cluster.output
  sensitive   = true
}
```

#### Har File Aur Line Ki Tafseeli Wazahat

* **`terraform.tf`**: Modern Terraform CLI version `>= 1.5.0` ko enforce karta hai.
* **`variables.tf`**: Is mein hum ne teeno primitive types (`string`, `number`, `bool`), ek complex type (`list(string)`), aur ek `sensitive = true` variable (`logging_api_key`) define kiya hai. Notice karein ke `logging_api_key` mein `default` nahi hai, is liye Terraform run karte waqt us ki value mange ga.
* **`main.tf`**:
* `locals { auth_header = "Bearer ${var.logging_api_key}" }`: Yahan hum sensitive input ko ek local variable ke sath jor rahe hain; Terraform khud-ba-khud `local.auth_header` ko bhi sensitive mark kar de ga.
* `resource "terraform_data" "app_cluster"`: Tamam variables aur local header ko resource mein pass karta hai.


* **`outputs.tf`**: Chunke `terraform_data.app_cluster.output` ke andar ek sensitive attribute (`auth_token`) shamil hai, is liye Terraform hamein majboor karta hai ke hum `output` block par bhi `sensitive = true` lagayein taake ghalti se bhi secret terminal par leak na ho.

#### Step 3: Commands Chalane Ka Tareeqa Aur Console Output

`~/terraform-input-vars-lab` directory mein rehte hue environment variable (`TF_VAR_logging_api_key`) ke zariye secret pass karke `terraform init` aur `terraform plan` chalayein:

```bash
terraform init
TF_VAR_logging_api_key="super-secret-key-999" terraform plan
```

**Expected Console Output:**

```text
Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # terraform_data.app_cluster will be created
  + resource "terraform_data" "app_cluster" {
      + id     = (known after apply)
      + input  = (sensitive value)
      + output = (known after apply)
    }

Plan: 1 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + cluster_summary = (sensitive value)
```

#### Console Output Ki Line-By-Line Tafseel

* **`TF_VAR_logging_api_key="super-secret-key-999"`**: Yeh shell environment variable ke zariye `logging_api_key` ko value deta hai taake password kisi code file mein hardcode na ho.
* **`+ input = (sensitive value)`**: Chunke `input` object ke andar `local.auth_header` (jo `var.logging_api_key` se bana tha) shamil tha, Terraform ne sensitivity ko aagay phaila kar pooray `input` ko logs mein chupa diya.
* **`+ cluster_summary = (sensitive value)`**: Output mein bhi secret key dikhane ke bajaye `(sensitive value)` likh kar security ko mehfooz rakha gaya.

---

# 3.4 Outputs

Modules is liye banaye jate hain taake un ke andar tayyar hone wale infrastructure resources ko doosre modules aur resources ke sath mila kar istemal kiya ja sake. Aisa karne ke liye developers ko is baat ki zaroorat hoti hai ke woh kisi module ke andar se zaroori maloomat bahir nikal (**pull**) sakein. `output` block yeh kaam mumkin banata hai kyunke yeh module banane wale developers ko ek saaf tareeqa deta hai jis ke zariye woh wazeh tor par define kar sakte hain ke un ka module kaun si values bahir wapas (**return**) kare ga.

### Listing 3.6 Example outputs

```hcl
output "aws_instance_arn" {
  value = resources.aws_instance.arn #A
}

output "my_favorite_string" {
  value = "Hello World" #B
}

#A Outputs let us pass information out of our module back to the user.
#B Any expression or value can be an output.
```

### Listing 3.6 Ki Har Line Ki Tafseeli Wazahat

* **`output "aws_instance_arn" {`**: Yeh ek naya `output` block shuru karta hai jis ka unique naam `"aws_instance_arn"` rakha gaya hai. Module ke bahir se is value ko isi naam se bulaya jaye ga.
* **`value = resources.aws_instance.arn #A`**: Yeh block ka sab se zaroori argument (`value`) hai jo batata hai ke kaun si maloomat module ke bahir bhejni hai. *(Asal HCL Syntax Note: Kitab mein misal samjhane ke liye `resources.aws_instance.arn` likha gaya hai, lekin asli Terraform code mein shuru mein `resources.` nahi lagate aur resource ka local naam bhi likhte hain — maslan `aws_instance.hello_world.arn`)*.
* **`output "my_favorite_string" {`**: Yeh doosra output block hai jis ka naam `"my_favorite_string"` hai.
* **`value = "Hello World" #B`**: Yeh sabit karta hai ke output ki value hamesha kisi cloud resource se aana zaroori nahi — koi bhi seedhi static value (jaise `"Hello World"`) ya koi bhi valid Terraform expression output ke tor par bahir bheji ja sakti hai.

### Distributed Systems Mein Outputs Ka Kirdar

Outputs Terraform ka ek bunyadi aur lazmi hissa hain:

* **VPC Modules:** Ek VPC module apne outputs ke zariye banaye gaye **subnets** ki IDs bahir wapas karta hai taake doosre modules un subnets ke andar virtual machines launch kar sakein.
* **Instance Modules:** Ek EC2 instance module (jaise hamari kitab ki example) banayi gayi machine ke **IP addresses** aur **machine IDs** bahir return karta hai taake doosri services un ka hawala (**reference**) de sakein.
* **Microservices Aur Platform Linking:** Distributed systems ko design aur tameer karne ka ek bara hissa yeh hota hai ke in azaad (**independent**) services ko aapas mein jor kar ek bara platform banaya jaye — aur is ka matlab hai **ek module ke output ko utha kar doosre module ke input ke tor par istemal karna**.

## 3.4.1 Defining And Using Outputs

Module developers apne module ke andar se data wapas bhejne ke liye `output` block ka istemal karte hain. Yeh block input `variable` block ke muqablay mein bohat kam pechida (**much less complex**) hota hai, aur is mein sirf chand bunyadi arguments hote hain:

* **`description` (Optional Argument):** Yeh developer ko sahulat deta hai ke woh apne outputs ki mukhtasar wazahat aur documentation likh sake. Bahir ke external tools (jaise `terraform-docs`) is description ko utha kar mukhtalif formats mein mukammal documentation tayyar kar sakte hain.
* **`value` (Required Argument):** Yeh module ki asal return value hoti hai. Aam tor par is mein module ke andar banaye gaye resources ke attributes (jaise IP address, ARN, ya ID) daale jate hain.
* **`sensitive` (Optional Boolean):** Yeh Terraform ko batata hai ke woh is value ko terminal par print karne ya logs mein likhne se guraiz kare. Taham yeh value phir bhi state files mein mehfooz rehti hai.
* **`depends_on` (Optional List):** Yeh argument module developer ko ijazat deta hai ke woh kisi output aur kisi doosre resource/object ke darmiyan wazeh (**explicit**) dependency bana sake.

> **Modern Terraform Note:** Modern Terraform versions mein `output` block ke andar `type` constraint, `deprecated` message, `precondition` check, aur Terraform 1.10+ mein `ephemeral` argument bhi support kiye jate hain.

`output` blocks dekhne mein bohat sada hote hain. In ke sath kuch advanced features bhi istemal kiye ja sakte hain jinhein **preconditions** kaha jata hai, jin par hum Chapter 10 mein baat karein ge. Standard file structure ke mutabiq outputs ko aam tor par `outputs.tf` naam ki file mein rakha jata hai, is liye aayein apne module mein `outputs.tf` bana kar us mein kuch output blocks shamil karein.

### Listing 3.7 Adding outputs.tf to our module

```hcl
output "aws_instance_arn" {
  description = "The AWS Resource Name for the instance." #A
  value       = aws_instance.hello_world.arn #B
}

output "aws_instance_ip" {
  description = "The IP Address for the private network interface on the instance."
  value       = aws_instance.hello_world.private_ip
}

output "aws_instance" {
  description = "The entire instance resource."
  value       = aws_instance.hello_world
}

#A Like Inputs, Outputs can also have descriptions.
#B Outputs can take in any value local to the module, including resource attributes.
```

### Listing 3.7 Ki Har Line Ki Tafseeli Wazahat

* **`output "aws_instance_arn" { ... }`**: Pehla output block hai jo `aws_instance.hello_world` resource ka `.arn` (Amazon Resource Name) attribute bahir bhejta hai aur `description` ke zariye batata hai ke yeh kya hai.
* **`output "aws_instance_ip" { ... }`**: Doosra output block hai jo machine ke private network interface ka IP address (`aws_instance.hello_world.private_ip`) bahir expose karta hai.
* **`output "aws_instance" { ... }`**: Teesri misal nihayat dilchasp hai — yahan kisi ek attribute ke bajaye poora ka poora resource object (`aws_instance.hello_world`) hi output kar diya gaya hai. Is ka matlab hai ke module ko call karne wala user bahir se is instance ke kisi bhi attribute (jaise `module.my_instance.aws_instance.id` ya `module.my_instance.aws_instance.tags`) tak rasayi hasil kar sakta hai.

### Module Outputs Ko Bahir Access Karne Ka Tareeqa

* **Koi Khaas Keyword Nahi:** Jis tarah input variables ke liye `var.` aur local variables ke liye `local.` likhna parta hai, `output` blocks ko istemal karne ke liye kisi khaas keyword ki zaroorat nahi hoti.
* **Module Block Ke Attributes:** Is ke bajaye, kisi module ke outputs ko us `module` block ke **attributes** ke tor par access kiya jata hai jis ne us module ko call kiya hai — yani `module.<MODULE_NAME>.<OUTPUT_NAME>` likh kar.
* **Resource Aur Data Blocks Jaisa Sulook:** Yeh output attributes bilkul usi tarah kaam karte hain jaise `data` aur `resource` blocks ke attributes kaam karte hain. Ek martaba jab tum `module` block bana lete ho, toh tum us ke output ko ek attribute ke tor par utha kar kisi bhi doosre resource ke andar istemal kar sakte ho.

### GitHub Repository Naming Convention Aur Real-World Security Group Example

Writer hamein hidayat deta hai ke hum apna yeh module code GitHub par push karein. Is soorat mein hamein apni GitHub repository ka naam **`terraform-aws-instance`** (`terraform-<PROVIDER>-<NAME>`) ke pattern par rakhna chahiye taake naam se hi wazeh ho jaye ke yeh module kis provider ke liye hai aur kya kaam karta hai.

Agli misal (Listing 3.8) mein hum apne module se nikalne wala private IP address lete hain aur usay ek **AWS Security Group** par lagate hain — jo ke AWS ka woh firewall resource hai jo mukhtalif systems ke darmiyan network traffic ko ijazat dene (**allow**) ya rokne (**deny**) ke liye istemal hota hai.

### Listing 3.8 Using module outputs

```hcl
module "my_instance" {
  source    = "github.com/YOU_USERNAME/terraform-aws-instance" #A
  subnet_id = var.subnet_id
}

resource "aws_security_group" "allow_instance_access" {
  name   = "my_instance_access"
  vpc_id = aws_vpc.main.id
}

resource "aws_vpc_security_group_ingress_rule" "allow_access" { #B
  security_group_id = aws_security_group.allow_instance_access.id
  description       = "Allow traffic on port 443 from MyInstance"
  from_port         = 443 #C
  to_port           = 443 #C
  ip_protocol       = "tcp"
  cidr_ipv4         = "${module.my_instance.aws_instance_ip}/32" #D
}

#A We're using our published module from earlier in the chapter.
#B This is a security group rule that allows our instance to access machines using this security group.
#C This is the port for HTTPS Traffic.
#D We take the output from our module and use it to make a new string.
```

### Listing 3.8 Ki Har Line Ki Tafseeli Wazahat

* **`module "my_instance" { source = "[github.com/YOU_USERNAME/terraform-aws-instance](https://github.com/YOU_USERNAME/terraform-aws-instance)" #A subnet_id = var.subnet_id }`**: Yeh GitHub par maujood hamare published module ko download karke chalata hai (jahan `YOU_USERNAME` ki jagah apna GitHub username jaise `HashimThePassionate` likha jata hai) aur usay `subnet_id` pass karta hai.
* **`resource "aws_security_group" "allow_instance_access" { ... }`**: Yeh `aws_vpc.main.id` ke andar ek naya Security Group (firewall) banata hai jis ka naam `"my_instance_access"` hai.
* **`resource "aws_vpc_security_group_ingress_rule" "allow_access" { #B`**: Yeh modern AWS provider ka standalone inbound rule resource hai (jo purane inline rules ke muqablay mein zyada mehfooz aur behtar hai).
* **`security_group_id = aws_security_group.allow_instance_access.id`**: Is rule ko oopar banaye gaye security group ke sath jorta hai.
* **`description = "Allow traffic on port 443 from MyInstance"`**: Rule ki wazahat likhta hai.
* **`from_port = 443 #C` aur `to_port = 443 #C` aur `ip_protocol = "tcp"**`: Yeh TCP protocol par port `443` (jo ke mehfooz **HTTPS** traffic ka port hai) kholta hai.
* **`cidr_ipv4 = "${module.my_instance.aws_instance_ip}/32" #D`**: Yeh line sab se ahem hai! Yahan hum ne `module.my_instance` ke output `aws_instance_ip` ko string interpolation (`${...}`) ke zariye uthaya aur us ke aakhir mein `/32` laga kar ek single-IP CIDR block bana diya — taake sirf hamari usi EC2 machine ke IP address ko port 443 par aane ki ijazat mile!

## 3.4.2 Sensitive Outputs

Bilkul input variables ki tarah, outputs ko bhi **sensitive** qarar diya ja sakta hai. Kisi output ko sensitive declare karke tum wazeh tor par is baat ko rokte ho ke us ki asal value command line interface (CLI) par print ho ya logs mein zahir ho. Misal ke tor par, ek aisa module jo koi database ya admin password tayyar karta hai, woh us output ko lazmi tor par `sensitive = true` mark kare ga taake Terraform us password ko screen par na dikhaye.

### Listing 3.9 Adding variables.tf to our module

*(Book Note: Kitab mein writer ne ghalti se Listing 3.9 ke caption mein `variables.tf` likha hai, jabke asal mein yeh code `outputs.tf` ka hissa hai).*

```hcl
output "super_secret_password" {
  description = "The password created by this module"
  value       = resource.random_password.id #A
  sensitive   = true #B
}

#A The Random Provider can be used to generate random data like passwords.
#B Terraform will avoiding displaying this value.
```

### Listing 3.9 Ki Har Line Ki Tafseeli Wazahat

* **`output "super_secret_password" {`**: Ek output block banata hai jo module ke andar tayyar shuda khufiya password ko bahir bhejne ke liye hai.
* **`description = "The password created by this module"`**: Output ka maqsad samjhata hai.
* **`value = resource.random_password.id #A`**: Yeh HashiCorp ke `random` provider ke `random_password` resource ka hawala deta hai. *(Real HCL Syntax Note: Asli Terraform code mein `resource.` prefix nahi lagate, resource ka local label bhi likhte hain, aur password ki value `.id` ke bajaye `.result` attribute se milti hai — yani `random_password.db_password.result`)*.
* **`sensitive = true #B`**: Yeh flag Terraform ko paband karta hai ke woh terminal par password ki asal value print na kare aur us ki jagah `(sensitive value)` likh kar chupa de.

### Sensitivity Propagation Aur State File Ki Do Ahem Shartein

1. **Sensitive Source Se Aane Wale Output Ko Sensitive Mark Karna Lazmi Hai:** Agar kisi output ki value kisi doosre sensitive variable ya sensitive resource attribute se aa rahi ho, toh us output par `sensitive = true` lagana intehai zaroori hai. Agar tum aisa nahi karte, toh Terraform samjhe ga ke tum ghalti se khufiya data bahir leak karne ja rahe ho, aur foran ek error (`Output refers to sensitive values`) de kar execution rok de ga.
2. **State File Mein Plain-Text Storage:** Yeh baat bhi nihayat ahem hai ke `sensitive = true` lagane ke bawajood sensitive values **abhi bhi Terraform state file (`terraform.tfstate`) ke andar plain text mein store hoti hain**. Aagay aane wale chapters mein hum is khatray ko kam karne ki techniques (jaise encrypted remote backends aur modern Terraform mein write-only arguments / ephemeral outputs) dekhein ge, lekin yeh hamesha yaad rakhna zaroori hai ke `sensitive = true` lagana Terraform ko state file mein woh value yaad rakhne se nahi rokta.

## 3.4.3 Output Dependencies

Outputs ki apni `value` par pehle se hi ek qudrati (**implicit**) dependency hoti hai — yani jab tak us value ka hisab-kitab mukammal nahi ho jata, output usay bahir return nahi kar sakta.

Lekin kabhi kabhi aisi zaroorat paish aati hai ke hum chahte hain ke ek output kisi **doosre resource** ke mukammal hone ka bhi intezar kare. Misal ke tor par, ek module developer yeh chah sakta hai ke us ka module EC2 instance ka output tab tak bahir return na kare jab tak us instance ke firewall rules configure na ho jayein ya usay load balancer ke target group ke sath jor na diya jaye.

### Listing 3.10 Output dependencies

```hcl
output "load_balanced_aws_instance" {
  description = "The entire instance resource."
  value       = aws_instance.hello_world

  depends_on = [
    aws_lb_target_group_attachment.instance_attachement #A
  ]
}

#A This prevents the output from being returned until the instance_attachement resource finishes processing.
```

### Listing 3.10 Ki Har Line Ki Tafseeli Wazahat

* **`output "load_balanced_aws_instance" { ... value = aws_instance.hello_world }`**: Yeh output block `aws_instance.hello_world` resource ko bahir return karta hai.
* **`depends_on = [ aws_lb_target_group_attachment.instance_attachement #A ]`**: Yeh explicit dependency Terraform ke Dependency Graph (DAG) ko hukam deti hai ke beshak `aws_instance.hello_world` pehle ban chuka ho, lekin jab tak `aws_lb_target_group_attachment.instance_attachement` resource mukammal tor par create aur attach nahi ho jata, tab tak is output ko evaluate ya return na kiya jaye (aur na hi koi doosra module is output ko parh kar aagay barhe).

Writer aakhir mein ek amli mashwara deta hai ke output mein `depends_on` ka istemal ek **edge case** (bohat hi nadir/khaas surat-e-haal) hai, aur mumkin hai ke tum saalon tak Terraform istemal karne ke bawajood is feature se mukammal tor par bache raho. Is ke bawajood, is ka ilm hona bohat mufeed hai taake agar kabhi aisi zaroorat paish aa jaye toh tumhein foran hal maloom ho.

### Modern Standard Ke Mutabiq Mukammal Runnable Example

Aayein is poore section ke teeno concepts — yani **Child Module Outputs (`outputs.tf`)**, **Sensitive Outputs (`random_password`)**, aur **Output Dependencies (`depends_on`)** — ko ek mukammal, modern, aur 100% runnable project mein jor kar dekhte hain jise tum apne Linux/WSL terminal par bina kisi cloud account ya kharch ke foran chala sakte ho.

#### Step 1: Project Directory Aur Child Module Folder Banayein

Apne terminal mein `~/terraform-outputs-lab` directory aur us ke andar `modules/web_service` folder banayein:

```bash
mkdir -p ~/terraform-outputs-lab/modules/web_service && cd ~/terraform-outputs-lab
```

#### Step 2: Child Module Ki Files Banayein (`modules/web_service/`)

**File 1:** `~/terraform-outputs-lab/modules/web_service/terraform.tf`

```hcl
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}
```

**File 2:** `~/terraform-outputs-lab/modules/web_service/variables.tf`

```hcl
variable "service_name" {
  description = "Service ka naam jis ke liye credentials aur setup tayyar ho raha hai"
  type        = string
}
```

**File 3:** `~/terraform-outputs-lab/modules/web_service/main.tf`

```hcl
resource "random_password" "db_admin" {
  length           = 20
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

resource "terraform_data" "app_instance" {
  input = {
    name       = var.service_name
    private_ip = "10.0.2.45"
  }
}

resource "terraform_data" "firewall_attachment" {
  input = "firewall-attached-to-${terraform_data.app_instance.id}"
}
```

**File 4:** `~/terraform-outputs-lab/modules/web_service/outputs.tf`

```hcl
output "instance_private_ip" {
  description = "Banaye gaye instance ka private IP address"
  value       = terraform_data.app_instance.output.private_ip
}

output "super_secret_password" {
  description = "Module ke andar generate kiya gaya database admin password"
  value       = random_password.db_admin.result
  sensitive   = true
}

output "ready_instance_id" {
  description = "Instance ki ID jo firewall attachment mukammal hone ke baad return ho gi"
  value       = terraform_data.app_instance.id

  depends_on = [
    terraform_data.firewall_attachment
  ]
}
```

#### Step 3: Root Module Ki Files Banayein (`~/terraform-outputs-lab/`)

**File 5:** `~/terraform-outputs-lab/terraform.tf`

```hcl
terraform {
  required_version = ">= 1.5.0"
}
```

**File 6:** `~/terraform-outputs-lab/main.tf`

```hcl
module "payments_service" {
  source = "./modules/web_service"

  service_name = "payments-api"
}

resource "terraform_data" "security_group_rule" {
  input = {
    description = "Allow HTTPS traffic on port 443 from payments_service"
    protocol    = "tcp"
    port        = 443
    cidr_ipv4   = "${module.payments_service.instance_private_ip}/32"
  }
}
```

**File 7:** `~/terraform-outputs-lab/outputs.tf`

```hcl
output "configured_firewall_rule" {
  description = "Child module ke IP output ko istemal karke banaya gaya firewall rule"
  value       = terraform_data.security_group_rule.output
}

output "ready_service_id" {
  description = "Firewall mukammal hone ke baad milne wali instance ID"
  value       = module.payments_service.ready_instance_id
}

output "db_password" {
  description = "Child module ka sensitive password output"
  value       = module.payments_service.super_secret_password
  sensitive   = true
}
```

#### Har File Aur Code Ki Tafseeli Wazahat

* **`modules/web_service/terraform.tf`**: Modern Terraform `>= 1.5.0` aur official `hashicorp/random` (`~> 3.6`) provider lock karta hai.
* **`modules/web_service/main.tf`**:
* `random_password.db_admin`: Cryptographically mehfooz 20 characters ka random password banata hai jis ki `.result` value qudrati tor par sensitive hoti hai.
* `terraform_data.app_instance` aur `terraform_data.firewall_attachment`: Ek virtual machine aur us ke firewall attachment ki simulation karte hain.


* **`modules/web_service/outputs.tf`**:
* `instance_private_ip`: Machine ka IP bahir return karta hai.
* `super_secret_password`: `random_password.db_admin.result` ko `sensitive = true` ke sath bahir bhejta hai.
* `ready_instance_id`: `depends_on` ke zariye is baat ko yaqeeni banata hai ke `firewall_attachment` mukammal hone se pehle yeh ID bahir return na ho.


* **`main.tf` Aur `outputs.tf` (Root Module)**:
* `module.payments_service.instance_private_ip` ko `${...}/32` ke sath jor kar `security_group_rule` banata hai (bilkul Listing 3.8 ki tarah), aur `db_password` output ko dubara `sensitive = true` mark karke sensitivity propagation ke rule ko poora karta hai.



#### Step 4: Commands Chalane Ka Tareeqa Aur Console Output

`~/terraform-outputs-lab` directory mein rehte hue yeh commands chalayein:

```bash
terraform init
terraform plan -out tfplan
terraform apply tfplan
```

**Expected Console Output:**

```text
Apply complete! Resources: 4 added, 0 changed, 0 destroyed.

Outputs:

configured_firewall_rule = {
  "cidr_ipv4" = "10.0.2.45/32"
  "description" = "Allow HTTPS traffic on port 443 from payments_service"
  "port" = 443
  "protocol" = "tcp"
}
db_password = (sensitive value)
ready_service_id = "2b7e91c4-6d10-4f8a-9c31-7e5a1209b4f1"
```

#### Console Output Ki Line-By-Line Tafseel

* **`Apply complete! Resources: 4 added, 0 changed, 0 destroyed.`**: Terraform ne child module ke 3 resources aur root module ka 1 security group rule resource mukammal kar diya.
* **`configured_firewall_rule = { "cidr_ipv4" = "10.0.2.45/32", ... }`**: Yeh dikhata hai ke child module se nikalne wala `instance_private_ip` output kamyabi se `/32` ke sath jur kar firewall rule mein lag gaya.
* **`db_password = (sensitive value)`**: `sensitive = true` ki wajah se generated password terminal par leak hone se bach gaya.
* **`ready_service_id = "..."`**: `firewall_attachment` mukammal hone ke baad `depends_on` wala output bhi safe tareeqay se return ho gaya.

---

# 3.5 Locals

**Local variables** (jinhein aam tor par sirf **locals** kaha jata hai) sirf aur sirf usi module ke andar maujood rehte hain jahan unhein define kiya jata hai. Is chapter ke shuru mein hum ne modules ko doosri programming languages ke **functions** se tashbeeh di thi, jahan **inputs** function arguments ka kirdar ada karte hain aur **outputs** return values ka kirdar ada karte hain. Agar hum usi misal ko mazeed aagay barhayein, toh **locals** woh andaruni variables hain jo sirf un functions ke apne andar hi maujood rehte hain aur function khatam hote hi ya function ke bahir kisi ko nazar nahi aate.

### Locals Ka Bunyadi Maqsad Aur Bahir Expose Karne Ka Tareeqa

* **Andaruni Logic Aur Processing:** Local variables is liye banaye gaye hain taake modules apni andaruni processing, hisab-kitab, aur logic khud hi mukammal kar sakein. Chunke yeh module ke apne andar ke kaam ke liye hote hain, is liye unhein module ke bahir se accessible banane ki koi wajah nahi hoti.
* **Bahir Bhejne Ka Wahid Rasta (`output` Block):** Agar kisi khaas wajah se module banane wala author kisi local variable ki value ko module ke bahir zahir (**expose**) karna chahta hai, toh woh usay seedha bahir se call nahi kar sakta — balkay usay us local variable ko ek `output` block ki `value` ke tor par pass karna pare ga.

## 3.5.1 Defining And Using Locals

Locals ko HCL mein `locals` block ke zariye define kiya jata hai. Doosre Terraform aur HCL components ke muqablay mein yeh ek bohat hi **ajeeb block** (**very weird block**) hai, aur is ki teen khaas wajohaat hain:

1. **Koi Naam Ya Label Nahi Hota:** Zyada tar Terraform blocks (jaise `resource "aws_instance" "web"`, `variable "ami"`, ya `output "ip"`) ke bar-aks, `locals` block koi **naam ya label nahi leta** — yani sirf `locals { ... }` likha jata hai, `locals "mera_block" { ... }` nahi likh sakte.
2. **Ek Hi Module Mein Jitni Baar Chahein Istemal Karein:** Is block ko ek module ke andar **jitni baar chahein** dubara istemal kiya ja sakta hai.
3. **Apni Qisam Ka Akela Block:** Filhaal Terraform language mein is jaisa koi aur block maujood nahi hai.

### Aik `locals` Block Ke Andar Kayi Arguments

Har `locals` block ke andar tum jitne chaaho utne arguments likh sakte ho. Block ke andar likha gaya har argument ek bilkul azaad (**independent**) local variable samjha jata hai aur usay barabar (`=`) ke baad di gayi value assign ho jati hai. Doosre lafzon mein, agar tumhare paas ek `locals` block hai jis mein `alpha`, `bravo`, aur `charlie` arguments likhe hain, toh tum ne unhi naamon ke teen alag local variables bana liye hain.

#### Listing 3.11 locals blocks

```hcl
locals {
  alpha   = 1 #A
  bravo   = "two" #A
  charlie = false #A
}

locals { #B
  delta = ["four", "five"] #B
  echo = { #B
    "foxtrot" = "six", #B
    "golf"    = "seven" #B
  }
}

locals {
  hotel = local.bravo #C
}

#A Each of these locals will be available through the whole module.
#B These locals will also be available throughout the whole module.
#C Local variables can reference other local variables.
```

#### Listing 3.11 Ki Har Line Ki Tafseeli Wazahat

* **`locals {` (Pehla Block):** Yahan pehla `locals` block shuru hota hai aur ghaur karo ke is ke aagay koi double-quoted label nahi hai.
* **`alpha = 1 #A`**: Pehla local variable `alpha` banta hai jis mein number `1` mehfooz hai.
* **`bravo = "two" #A`**: Doosra local variable `bravo` banta hai jis mein string `"two"` mehfooz hai.
* **`charlie = false #A`**: Teesra local variable `charlie` banta hai jis mein boolean `false` mehfooz hai — yeh teeno local variables is pooray module ki har file mein dastiyab hon ge.
* **`locals { #B` (Doosra Block):** Ek hi file (ya usi module ki kisi doosri file) mein doosra `locals` block khola gaya hai.
* **`delta = ["four", "five"] #B`**: Is mein `delta` naam ka local variable banta hai jo ek `list` (ya tuple) hai jis mein do strings hain.
* **`echo = { "foxtrot" = "six", "golf" = "seven" } #B`**: Is mein `echo` naam ka local variable banta hai jo ek key-value `map` (ya object) hai.
* **`locals { hotel = local.bravo #C }` (Teesra Block):** Yeh sabit karta hai ke ek local variable doosre local variable ka hawala (**reference**) de sakta hai — yahan `hotel` ki value wahi ho jaye gi jo `local.bravo` (yani `"two"`) ki hai.

### Multiple Files Aur Duplicate Declaration Error Ka Qanoon

* **Mukhtalif Files Mein Phailana:** Local variables ko jitne marzi blocks mein banaya ja sakta hai. `alpha`, `bravo`, aur `charlie` ko ek hi block mein define karne ke bajaye, unhein teen alag alag blocks mein — balkay ek hi module ki mukhtalif `.tf` files mein phaila kar — bhi define kiya ja sakta hai. Is se un ke kaam karne ke tareeqay (**behavior**) mein koi farq nahi parta kyunke Terraform execution se pehle tamam `locals` blocks ko ikatha karke ek hi jagah jor leta hai.
* **Duplicate Naam Ki Sakht Mumaniat:** Taham, tum ek hi block mein ya kisi doosre block mein **argument names ko dobara istemal (reuse/duplicate)** nahi kar sakte; agar ek hi module ke andar ek hi naam ke do locals banao ge toh Terraform foran error throw kare ga.

#### Listing 3.12 locals block duplicate declaration error

```hcl
locals {
  alpha   = 1 #A
  bravo   = "two"
  charlie = false
}

locals {
  alpha = 2 #B
}

#A Even though this is in the top block it will still conflict with the other alpha.
#B Since there are two alpha values an error will be thrown.
```

#### Listing 3.12 Ki Har Line Ki Tafseeli Wazahat

* **`locals { alpha = 1 #A ... }`**: Oopar wale block mein `alpha` ko `1` assign kiya gaya hai.
* **`locals { alpha = 2 #B }`**: Neeche wale alag `locals` block mein dobara `alpha` ko `2` assign karne ki koshish ki gayi hai. Chunke Terraform ek hi module ke tamam `locals` blocks ko ek hi namespace mein mila deta hai, is liye yeh dono aapas mein takra (`conflict`) jate hain aur Terraform `Duplicate local value` ka error de kar ruk jata hai.

### `local.` Keyword Aur DRY Principle (Reusable Tags Ki Misal)

Terraform kisi local variable ko bulane (**refer**) ke liye singular **`local`** keyword ke baad dot (`.`) aur phir variable ka naam istemal karta hai — yani `local.alpha`, `local.bravo`, `local.charlie`. *(Yaad rakhne ki ahem baat: block banate waqt plural **`locals`** likhte hain, lekin value istemal karte waqt singular **`local.<naam>`** likhte hain)*. Locals sirf apne hi module ke andar nazar aate (**visible**) hain.

#### Listing 3.13 locals usage

```hcl
locals {
  tags = { "Author" : "Rob", "ManagedBy" : "Terraform" } #A
}

resource "aws_instance" "first_instance" {
  subnet_id     = var.subnet_id
  instance_type = "t3.micro"
  tags          = local.tags #B
}

resource "aws_instance" "second_instance" {
  subnet_id     = var.subnet_id
  instance_type = "t3.small"
  tags          = local.tags #C
}

#A Here we use a local variable to define a reusable object to reference below.
#B Here we use the local tags variable we created above.
#C We also use it here.
```

#### Listing 3.13 Ki Har Line Ki Tafseeli Wazahat

* **`locals { tags = { "Author" : "Rob", "ManagedBy" : "Terraform" } #A }`**: Yahan `tags` naam ka ek reusable map/object banaya gaya hai taake har resource par baar baar wahi tags copy-paste na karne parein (ise software engineering mein **DRY — Don't Repeat Yourself** kehte hain).
* **`resource "aws_instance" "first_instance" { ... tags = local.tags #B }`**: Pehli EC2 machine (`t3.micro`) banate waqt `tags` argument ko `local.tags` de diya gaya hai.
* **`resource "aws_instance" "second_instance" { ... tags = local.tags #C }`**: Doosri EC2 machine (`t3.small`) banate waqt bhi wahi `local.tags` dobara istemal kiya gaya hai — kal ko agar `"Author"` ka naam badalna ho toh sirf `locals` block mein aik jagah tabdeeli karni ho gi aur dono machines update ho jayein gi.

### Modern Standard Ke Mutabiq Mukammal Runnable Example

Aayein is section ke tamam concepts — yani **multiple `locals` blocks ko alag files mein rakhna (`locals.tf` aur `main.tf`)**, **ek local ka doosre local ko reference karna (`local.bravo`)**, **reusable `local.tags` ko multiple resources par lagana**, aur **ek local ko `output` block ke zariye bahir expose karna** — ko ek mukammal, modern, aur 100% runnable project mein jor kar apne Linux/WSL terminal par chala kar dekhte hain (bina kisi cloud account ya paid resource ke).

#### Step 1: Project Directory Banayein

Apne terminal mein ek nayi directory `~/terraform-locals-lab` banayein aur us mein jayein:

```bash
mkdir -p ~/terraform-locals-lab && cd ~/terraform-locals-lab
```

#### Step 2: Standard Modern Terraform Files Banayein

**File 1:** `~/terraform-locals-lab/terraform.tf`

```hcl
terraform {
  required_version = ">= 1.5.0"
}
```

**File 2:** `~/terraform-locals-lab/variables.tf`

```hcl
variable "subnet_id" {
  description = "Subnet ID jahan instances launch kiye jayein ge"
  type        = string
  default     = "subnet-0987654321fedcba0"
}
```

**File 3:** `~/terraform-locals-lab/locals.tf`

```hcl
locals {
  alpha   = 1
  bravo   = "two"
  charlie = false
}

locals {
  delta = ["four", "five"]
  echo = {
    foxtrot = "six"
    golf    = "seven"
  }
}

locals {
  hotel = local.bravo
  tags = {
    Author    = "Rob"
    ManagedBy = "Terraform"
    Batch     = local.hotel
  }
}
```

**File 4:** `~/terraform-locals-lab/main.tf`

```hcl
locals {
  first_instance_type  = "t3.micro"
  second_instance_type = "t3.small"
}

resource "terraform_data" "first_instance" {
  input = {
    subnet_id     = var.subnet_id
    instance_type = local.first_instance_type
    tags          = local.tags
  }
}

resource "terraform_data" "second_instance" {
  input = {
    subnet_id     = var.subnet_id
    instance_type = local.second_instance_type
    tags          = local.tags
  }
}
```

**File 5:** `~/terraform-locals-lab/outputs.tf`

```hcl
output "exposed_shared_tags" {
  description = "Local variable ko output block ke zariye bahir expose karna"
  value       = local.tags
}
```

#### Har File Aur Code Ki Tafseeli Wazahat

* **`terraform.tf`:** Modern Terraform CLI `>= 1.5.0` ki shart lagata hai.
* **`variables.tf`:** `subnet_id` input variable define karta hai jis ki default value di gayi hai taake code foran chal sake.
* **`locals.tf`:** Is file mein teen alag `locals` blocks banaye gaye hain — pehle mein primitive values (`alpha`, `bravo`, `charlie`), doosre mein `delta` list aur `echo` map, aur teesre mein `hotel = local.bravo` (ek local ka doosre local ko reference karna) aur reusable `tags` object.
* **`main.tf`:** Is file mein ek chautha `locals` block bhi rakha gaya hai jo sabit karta hai ke ek hi module ki mukhtalif files mein jitne marzi `locals` blocks banaye ja sakte hain, aur phir `first_instance` aur `second_instance` dono resources mein `local.tags` ko baar baar reuse kiya gaya hai.
* **`outputs.tf`:** Section 3.5 ke aakhri usool ke mutabiq, `local.tags` ko `output` block ki `value` bana kar module ke bahir zahir kiya gaya hai.

#### Step 3: Commands Chalane Ka Tareeqa Aur Console Output

`~/terraform-locals-lab` directory mein rehte hue yeh commands chalayein:

```bash
terraform init
terraform plan -out tfplan
terraform apply tfplan
```

**Expected Console Output:**

```text
terraform_data.first_instance: Creating...
terraform_data.second_instance: Creating...
terraform_data.first_instance: Creation complete after 0s [id=5a1f8c22-1d3e-4b79-8a01-9c4e2f1078bd]
terraform_data.second_instance: Creation complete after 0s [id=9e4b2a10-7c8f-4e12-9b34-1a6d8c5032ef]

Apply complete! Resources: 2 added, 0 changed, 0 destroyed.

Outputs:

exposed_shared_tags = {
  "Author" = "Rob"
  "Batch" = "two"
  "ManagedBy" = "Terraform"
}
```

#### Console Output Ki Line-By-Line Tafseel

* **`terraform_data.first_instance: Creating...` aur `second_instance: Creating...**`: Terraform dono resources ko ek hi waqt mein create karta hai aur dono mein `local.tags` lagata hai.
* **`Apply complete! Resources: 2 added, 0 changed, 0 destroyed.`**: Dono simulated instances kamyabi se tayyar ho gaye hain.
* **`exposed_shared_tags = { "Author" = "Rob", "Batch" = "two", "ManagedBy" = "Terraform" }`**: Yeh output sabit karta hai ke `local.hotel` ne `local.bravo` se `"two"` uthaya, `local.tags` mein shamil kiya, aur `output` block ke zariye terminal par bahir zahir kar diya.

Is topic ke bunyadi aur amli pehluon ko video ki shakal mein dohrane ke liye [Terraform Basics: Local Values](https://www.youtube.com/watch?v=7Ju9k1KmVdk) dekhna mufeed rahe ga kyunke is mein `locals` block aur input variables ke farq aur DRY coding ke tareeqon ko practically dikhaya gaya hai.

---

# 3.6 Value Types

Jaisa ke hum ne pichle hisson mein dekha, Terraform ke andar maujood har ek value ki koi na koi khas **data type** hoti hai. **Types** Terraform mein programming ko bohat zyada mazboot (**robust**) aur mehfooz banate hain kyunke yeh teen ahem kaam karte hain:

1. **Expected Data Types Aur Structure Ki Pabandi:** Yeh pehle se tay shuda data types aur dhanchay (**structures**, khaas tor par objects ke mamlay mein) ko sakhti se nafiz (**enforce**) karte hain.
2. **Ghaltiyon Ko Pehle Hi Rokna:** Kisi bhi ghalat data ki wajah se cloud par nuqsan hone ya execution crash hone se pehle hi code ko rok dete hain.
3. **Wazeh Aur Tafseeli Error Messages:** Jab kabhi koi masla paish aaye, toh yeh behtareen aur tafseeli error messages dikhate hain jin se foran pata chal jata hai ke kahan aur kya ghalti hui hai.

Agar tum ne pehle kisi aur programming language mein kaam kiya hai, toh tum ne in mein se zyada tar types ko dekha ho ga, lekin Terraform mein in ke sath kuch aisi bareekiyan (**nuances**) juri hain jinhein samajhna bohat zaroori hai. Aayein ek ek karke Terraform ki tamam supported types ka tafseeli jaiza lete hain.


## 3.6.1 Strings

* **String Kya Hai:** String sifar (**zero**) ya us se zyada characters (haroof, adad, ya alamat) ka ek majmooa hota hai jo mil kar ek text ka tukra banata hai. Strings bilkul sada naamon/labels (jaise `"web-server"`), pechida configuration files, ya encoded data (jaise Base64 ya JSON text) ki shakal mein ho sakti hain.
* **Unicode Support:** Terraform strings **Unicode** mein encode hoti hain, jis ka matlab hai ke tumhari strings mein Angrezi ke ilawa doosri zabanon ke characters aur zaroorat parne par Unicode **emojis** bhi shamil ho sakte hain.
* **Keyword:** Terraform mein strings ke liye istemal hone wala keyword bilkul sada `string` hai.

### Listing 3.14 String type constraint

```hcl
variable "name" {
  type        = string
  description = "The name to apply to resources in the module."
}
```

#### Listing 3.14 Ki Tafseeli Wazahat

* **`variable "name" {`**: Yeh ek naya input variable block shuru karta hai jis ka naam `"name"` hai.
* **`type = string`**: Yeh pabandi lagata hai ke is variable mein sirf text (`string`) value hi pass ki ja sakti hai.
* **`description = "The name to apply to resources in the module."`**: Yeh documentation ke tor par batata hai ke yeh naam module ke andar banne wale resources par lagaya jaye ga.

### String Interpolation Aur Bari Strings Banane Ka Behtar Tareeqa

Terraform **string interpolation** ki ijazat deta hai — is ka matlab hai ke jab tum koi nayi string bana rahe hote ho, toh tum `"${...}"` ke andar kisi bhi variable ya expression ki value ko us string ke beech mein piro (**embed**) sakte ho. Is se choti dynamic strings banana bohat aasan ho jata hai. Taham, agar tumhein bohat bari aur pechida multi-line strings (jaise poori configuration files ya scripts) banani hon, toh un ke liye behtar aur aasan tareeqay maujood hain — maslan **`templatefile`** function, jis par hum Chapter 4 mein baqi string manipulation functions ke sath tafseel se baat karein ge.

### Listing 3.15 Interpolated string example

```hcl
variable "prefix" {
  type        = string
  description = "A prefix to be added to the identifiers used in the modules."
}

locals {
  identifier = "${var.prefix}-service" #A
}

#A The prefix variable is used to create a new local that can be reused in the module.
```

#### Listing 3.15 Ki Tafseeli Wazahat

* **`variable "prefix" { ... }`**: Yeh bahir se ek string prefix (maslan `"prod"` ya `"auth"`) qubool karta hai.
* **`locals {`**: Module ke andar ek local variable block kholta hai.
* **`identifier = "${var.prefix}-service" #A`**: Yahan `${var.prefix}` string interpolation ke zariye bahir se aane wale prefix ko `"-service"` ke sath jor kar ek naya local variable `local.identifier` (maslan `"prod-service"`) banata hai, jise module ke andar har jagah dobara istemal kiya ja sakta hai.

## 3.6.2 Numbers

Terraform ke paas tamam numeric values ke liye sirf **ek hi type** maujood hai — chahe woh mukammal adad (**whole numbers / integers**), ashariya wale adad (**fractions / floats**), ya manfi adad (**negative numbers**) hon. In sab ke liye istemal hone wala ek hi keyword **`number`** hai.

### Listing 3.16 Numeric type constraint

```hcl
variable "any_number" {
  type    = number
  default = 1 #A
}

variable "another_number" {
  type    = number
  default = 1.31 #B
}

variable "a_negative_number" {
  type    = number
  default = -1 #C
}

#A Numbers can be integers.
#B Numbers can also be floats.
#C Numbers can even be negative.
```

#### Listing 3.16 Ki Tafseeli Wazahat

* **`variable "any_number" { type = number default = 1 #A }`**: Yahan `1` ek mukammal adad (integer) hai jo `number` type ke tehat bilkul durust hai.
* **`variable "another_number" { type = number default = 1.31 #B }`**: Yahan `1.31` ek ashariya wala adad (floating-point number) hai, aur Terraform is ke liye bhi wahi `number` type istemal karta hai.
* **`variable "a_negative_number" { type = number default = -1 #C }`**: Yahan `-1` ek manfi (negative) adad hai, aur yeh bhi baghair kisi alag keyword ke `number` type mein qubool hota hai.

### Architectural Nuance: Aik Hi `number` Type Hone Ka Khatra

Doosri programming languages (jaise Go, Java, ya C++) ke muqablay mein tamam adad ke liye sirf ek hi type hona kaafi nadir (**rare**) baat hai, kyunke aam languages mein mukammal adad (`int`) aur ashariya wale adad (`float`) ke liye alag alag types hoti hain. Terraform mein yeh cheez **ghaltiyon ka sabab (source of errors)** ban sakti hai jab koi module kisi parameter (maslan `instance_count` ya port number) ke liye `type = number` toh rakh deta hai, lekin aagay `validation` block ke zariye yeh check nahi lagata ke user ne kahin `2.5` servers ya `-3` port toh nahi de diya!

## 3.6.3 Booleans

Ek **boolean** — jise aam tor par mukhtasaran **"a bool"** kaha jata hai — ek aisi value hoti hai jo sirf do halaton mein se ek ho sakti hai: **`true`** (sach/on) ya **`false`** (jhoot/off). Terraform mein booleans ke liye istemal hone wala keyword **`bool`** hai.

### Listing 3.17 Boolean type constraint

```hcl
variable "enable_flag" {
  type    = bool #A
  default = true #B
}

variable "enable_flag_disabled" {
  type    = bool
  default = false #C
}

#A Booleans can be either "true" or "false".
#B If no value is passed this variable will be true.
#C If no value is passed this variable will be false.
```

#### Listing 3.17 Ki Tafseeli Wazahat

* **`variable "enable_flag" { type = bool #A default = true #B }`**: Yeh variable sirf `true` ya `false` qubool karta hai (bina double quotes ke); agar user koi value pass na kare toh yeh by default `true` rahe ga.
* **`variable "enable_flag_disabled" { type = bool default = false #C }`**: Is variable ki default value `false` rakhi gayi hai, yani agar caller kuch na bheje toh yeh feature band (`false`) rahe ga.

## 3.6.4 Lists

* **Lists Kya Hain:** Lists aisi values hain jin ke andar ek se zyada values hoti hain jinhein **elements** kaha jata hai. List ke har element ka ek khaas number hota hai jise **index** kehte hain, jo list mein us element ki jagah batata hai — aur yeh ginti hamesha **sifar (`0`)** se shuru hoti hai (yani pehla element `[0]`, doosra `[1]`, waghera).
* **Keyword Aur Backward Compatibility:** Lists ke liye keyword `list` hai. Jab isay type constraint ke tor par istemal kiya jata hai, toh isay `list(type)` (maslan `list(string)`) ki shakal mein likhna hota hai; taham purane code ke sath **backward compatibility** barqarar rakhne ke liye Terraform akela `list` likhne ko bhi qubool kar leta hai aur khud-ba-khud usay `list(any)` mein tabdeel kar deta hai.

### Listing 3.18 List type constraint

```hcl
variable "list_of_anything" {
  type = list(any) #A
  default = [
    "string",
  ]
}

variable "list_of_strings" {
  type = list(string) #B
  default = [
    "us-east-1",
    "us-west-2",
  ]
}

variable "list_of_lists" {
  type = list(list(string)) #C
  default = [
    ["one", "two", "three"],
    ["red", "green", "blue"]
  ]
}

#A Lists can be flexible and allow the any keyword, but this is generally discouraged.
#B In this case only strings will be allowed in the list.
#C This variable expects a list of lists, with strings in the sublists.
```

#### Listing 3.18 Ki Tafseeli Wazahat

* **`variable "list_of_anything" { type = list(any) #A ... }`**: Yahan `list(any)` lagaya gaya hai jo lachak (**flexibility**) deta hai, lekin writer ke mutabiq aisa karne ki hosla-shikni (**discouraged**) ki jati hai kyunke is se type safety kamzor ho jati hai.
* **`variable "list_of_strings" { type = list(string) #B default = ["us-east-1", "us-west-2"] }`**: Yeh sirf strings ki list qubool kare ga — maslan AWS regions ki fehrist.
* **`variable "list_of_lists" { type = list(list(string)) #C ... }`**: Yeh nested list hai, yani ek bari list jis ke andar mojood har element khud ek `list(string)` hai.

### Lists Ki Sab Se Bari Pabandi: Tamam Elements Ka Aik Hi Type Ka Hona

Lists mein yeh sakht shart hoti hai ke list ke andar maujood **har ek element ka ek hi data type ka hona lazmi hai**. Tum strings ki list (`list(string)`), numbers ki list (`list(number)`), ya yahan tak ke lists ki list ya objects ki list bana sakte ho — lekin tum aisi list nahi bana sakte jis mein ek hi waqt mein numbers aur strings (ya incompatible types) mix hon.

### Listing 3.19 List type limitations

```hcl
variable "list_of_anything" { #A
  type = list(any) #B
  default = [
    "string", #C
    2.3 #C
  ]
}

#A All elements in a list have to be the same.
#B This list can have any subtype as long as all elements are the same.
#C Mixing a string and a number will cause an error.
```

#### Listing 3.19 Ki Tafseeli Wazahat Aur Terraform Type Unification Nuance

* **Writer Ka Bunyadi Usool:** Listing 3.19 mein writer yeh samjha raha hai ke `list(any)` likhne ka yeh matlab har-giz nahi hai ke tum ek hi list mein `"string"` aur `2.3` (number) ko mila kar rakh lo — Terraform ke usool ke mutabiq ek list ke tamam elements ka ek hi type ka hona zaroori hai.
* **Terraform Engine Ki Ek Ahem Bareeki (Type Coercion Nuance):** Yahan ek dilchasp baat yaad rakhna ke Terraform ke andar `string`, `number`, aur `bool` ke darmiyan automatic type conversion hoti hai — is liye agar tum literal `["string", 2.3]` likho ge toh Terraform `2.3` ko khamoshi se string `"2.3"` mein badal kar `list(string)` bana de ga; lekin agar tum do aisi types mix karo jo aapas mein convert nahi ho saktin (maslan `["string", ["ek_aur_list"]]` ya `[true, { a = 1 }]`), toh Terraform foran error de kar execution rok de ga kyunke woh dono elements ko kisi ek common type mein unify nahi kar sakta!

## 3.6.5 Sets

Sets dekhne mein bilkul lists jaise lagte hain, lekin in mein **do bohat baray farq** hote hain:

1. **Koi Duplicate Elements Nahi Hote:** Sets mein ek hi value dobara nahi aa sakti. Agar tum ghalti se kisi set mein ek hi value do ya teen baar daalne ki koshish karo ge, toh Terraform izafi duplicates ko khud-ba-khud nikal (**discard**) de ga.
2. **Koi Tarteeb (Order) Nahi Hoti:** Sets mein elements ki koi khas tarteeb mehfooz nahi rehti (aur na hi tum `var.set_of_names[0]` likh kar index se element utha sakte ho). Agar tum kisi khaas tarteeb mein elements daalte ho, toh zaroori nahi ke woh wapas usi tarteeb mein bahir aayein (Terraform unhein lexicographical/sorting order mein rakh deta hai).

**Kab Istemal Karein:** Sets tab nihayat mufeed hote hain jab tumhein aise elements ka group chahiye ho jin mein koi takrar (**repeats/duplicates**) na ho aur tumhein un ki aagay-peeche ki tarteeb (**order**) ki koi parwah na ho — maslan unique CIDR blocks, unique security group IDs, ya unique usernames.

Sets ke liye keyword **`set`** hai, aur bilkul `list` ki tarah is ke constraint mein bhi andar ki type dena zaroori hai (`set(type)`).

### Listing 3.20 Set type constraint

```hcl
variable "set_of_names" {
  type = set(string)
  default = [
    "Natalya",
    "Serena",
    "Angelica",
    "Brayden",
    "Maddison",
    "Ulises",
    "Blaze",
    "Margaret",
    "Cailyn",
    "Leonel",
    "Caylee",
    "Brooks",
  ]
}
```

#### Listing 3.20 Ki Tafseeli Wazahat

* **`variable "set_of_names" { type = set(string) ... }`**: Yeh variable strings ka ek unique set qubool karta hai.
* **`default = [ ... ]`**: Ghaur karo ke Terraform mein set likhne ke liye koi alag brackets nahi hote, balkay square brackets `[...]` hi likhe jate hain jinhein Terraform `type = set(string)` dekh kar khud-ba-khud ek unique, unordered `set` mein tabdeel kar deta hai.

## 3.6.6 Tuples

Ek **tuple** elements ki ek aisi tarteeb-war (**ordered**) series hai jo dekhne mein list se milti julti hai. Tuple ke har element ka bhi ek **index** hota hai jo sifar (`0`) se shuru hota hai, aur inhein bilkul usi tarah access kiya jata hai jis tarah lists ko access kiya jata hai (maslan `var.example_typle[0]`).

Lekin **tuples lists se do ahem tareeqon se mukhtalif hote hain**:

1. **Muqarrar Lambai (Fixed / Set Length):** Tuples ki lambai pehle se tay shuda hoti hai. In mein bilkul utne hi elements hone chahiye jitne un ke type constraint mein define kiye gaye hain — na ek kam, na ek zyada.
2. **Har Element Ki Mukhtalif Type:** Tuple ke andar har jagah (**position**) par maujood element ki apni alag data type ho sakti hai (maslan pehla string, doosra number, teesra boolean). Yeh tamam types type constraint mein tarteeb se define ki jati hain, aur di gayi values ko har position par usi constraint se match karna lazmi hota hai.

### Listing 3.21 Tuple type constraint

```hcl
variable "example_typle" {
  type    = tuple([string, string, number]) #A
  default = ["alpha", "bravo", 42]
}

#A This Tuple is required to have three elements, with the first two being strings and the third a number.
```

#### Listing 3.21 Ki Tafseeli Wazahat

* **`variable "example_typle" {`**: *(Book Note: Kitab mein writer ke haath se spelling mein halki si typo `example_typle` ho gayi hai, jo variable ke naam ke tor par bilkul valid HCL hai).*
* **`type = tuple([string, string, number]) #A`**: Yeh type constraint square brackets ke andar teen types batata hai — is ka matlab hai ke is tuple mein lazmi tor par **3 elements** hon ge: index `0` par `string`, index `1` par `string`, aur index `2` par `number`.
* **`default = ["alpha", "bravo", 42]`**: Pehla element `"alpha"` (string), doosra `"bravo"` (string), aur teesra `42` (number) hai — jo constraint ke sath 100% match karta hai.


## 3.6.7 Objects

* **Objects Kya Hain:** Objects data ke aise majmooe (**collections**) hote hain jinhein **keys** (naamon) ke zariye munazzam (**organize**) kiya jata hai. Object ke andar har key ke samne us ki ek value hoti hai, aur keys hamesha **unique strings** hoti hain. Sab se bari khasoosiyat yeh hai ke ek object ke andar **har key ke paas mukhtalif data types ki values ho sakti hain**.
* **Sab Se Pechida Type Constraint:** Objects ke liye keyword **`object`** hai, aur Terraform ki tamam types mein se sab se pechida type constraints isi ke hote hain. Object type constraints ijazat dete hain ke har key ke liye ek khaas type define ki jaye aur ek object ke andar mazeed **nested objects** bhi banaye ja sakein.
* **Syntax Aur Misal:** Object type constraint khud ek object `{ ... }` ko apne argument ke tor par leta hai (`object({ ... })`). Is constraint mein input variable ki har key ke liye ek key likhi jati hai aur barabar (`=`) ke baad us ki expected type batayi jati hai. Maslan `object({name=string, count=number})` ek aise object ka dhancha batata hai jis mein `"name"` key ek string hai aur `"count"` key ek number hai.

### Listing 3.22 Simple object type constraint

```hcl
variable "my_object" {
  type = object({
    name    = string, #A
    enabled = bool #B

  })

  default = { #C
    name    = "default"
    enabled = false
  }
}

#A Objects contain one or more keys, each with their own type.
#B The keys in an object do not have to be the same type.
#C Object values are declared with brackets.
```

#### Listing 3.22 Ki Tafseeli Wazahat

* **`type = object({ name = string, #A enabled = bool #B })`**: Yeh batata hai ke `my_object` mein do attributes lazmi hon ge: `name` (jo `string` ho ga) aur `enabled` (jo `bool` ho ga).
* **`default = { #C name = "default" enabled = false }`**: Curly braces `{}` ke andar dono keys ko un ki mutabiq default values di gayi hain.

### Object Attributes Ko Optional Banana (`optional()` Modifier)

Terraform (version 1.3 aur is se naye versions) mein yeh sahulat maujood hai ke kisi object ke andar kuch keys ko **optional** mark kiya ja sake. Is ke liye `optional(...)` type modifier istemal hota hai:

* Agar tum sirf `optional(string)` likhte ho aur caller woh key nahi bhejta, toh us attribute ki value khud-ba-khud **`null`** set ho jati hai.
* Agar tum doosra argument bhi dete ho — maslan `optional(string, "default_string")` — toh jab caller woh key nahi bhejta, toh Terraform us ki jagah tumhari di gayi default value istemal kar leta hai.

### Listing 3.23 Object with optional values

```hcl
variable "optional_keys" {
  type = object({
    alpha   = string,
    bravo   = optional(string)
    charlie = optional(string, "default_string")
  })

  default = {
    alpha = "example" #A
  }
}

locals {
  delta   = var.optional_keys.alpha #B
  echo    = var.optional_keys.bravo #C
  foxtrot = var.optional_keys.charlie #D
}

#A Only alpha is defined as the other two are optional.
#B Delta will be "example" or a user provided value.
#C echo will be null or a user provided value.
#D foxtrot will be "default_string" or a user provided value.
```

#### Listing 3.23 Ki Tafseeli Wazahat

* **`alpha = string`**: Yeh required key hai, is liye `default` object mein isay dena lazmi tha (`alpha = "example"` #A).
* **`bravo = optional(string)`**: Yeh optional key hai jis ki koi fallback default value nahi di gayi, is liye jab isay chora gaya toh `local.echo` ki value `null` ho gi (#C).
* **`charlie = optional(string, "default_string")`**: Yeh optional key hai jis ke sath fallback value `"default_string"` di gayi hai, is liye jab user isay pass nahi karta toh `local.foxtrot` ki value `"default_string"` ban jati hai (#D).

### Nested Objects Aur Complexity Se Bachne Ki Architectural Naseehat

Objects ke andar aisi keys bhi ho sakti hain jo mazeed doosre objects ki taraf ishara (**point**) karti hain. Is se kayi sathon (**multiple levels**) wale pechida data structures banaye ja sakte hain.

### Listing 3.24 Nested objects

```hcl
variable "nested_object" {
  type = object({
    key = object({ #A
      subkey = object({ #B
        nested_string = string #C
        nested_tuple  = tuple([string, string, string]) #D
      })
    })
  })

  default = {
    key = {
      subkey = {
        nested_string = "hello world",
        nested_tuple  = ["one", "two", "three"]
      }
    }
  }
}

#A Keys can reference other objects.
#B Which can also reference other objects.
#C This allows for arbitrarily complex data structures.
#D Including mixing in other complex types.
```

#### Listing 3.24 Ki Tafseeli Wazahat

* **`key = object({ #A subkey = object({ #B ... }) })`**: Yahan ek object ke andar doosra object aur us ke andar teesra object banaya gaya hai, aur sab se andar `nested_string` (string) aur `nested_tuple` (3 strings ka tuple) ko mix kiya gaya hai (#C, #D).

> **Architectural Best Practice:** Writer ek nihayat ahem mashwara deta hai ke aam tor par tumhein apne variables ko **bohat zyada pechida (too complex) banane se guraiz karna chahiye**. Gehri nesting (**deep nesting**) aur pechida objects code ko parhne, samajhne, aur baad mein tabdeel karne mein mushkil bana dete hain. Agar tum dekho ke tum bohat pechida inputs define kar rahe ho, toh is baat par zaroor ghaur karo ke kya is ek baray input ko **kayi chote aur sada inputs** mein tor dene se code zyada saaf aur wazeh ho jaye ga.

## 3.6.8 Maps

Maps dekhne mein bilkul objects jaise lagte hain, khaas tor par jab unhein likhne ke format ki baat aaye — yani curly brackets `{}` aur key-value joray (`key = value`). Taham Terraform ke inhein handle karne ke tareeqay mein **do baray bunyadi farq** hain:

1. **Tamam Values Ka Aik Hi Type Ka Hona:** Objects ke bar-aks, ek map ke andar maujood **tamam values ek hi data type ki hoti hain**. Agar tumhara map strings ka map (`map(string)`) hai, toh us ki har ek value bina kisi istisna (**without exception**) ke lazmi tor par string hi ho gi.
2. **Dynamic Keys (Koi Muqarrar Structure Nahi):** Doosra farq yeh hai ke Terraform map ke andar keys ke naamon ya tadad par koi pabandi (**structure enforce**) nahi lagata jaisa ke woh object par lagata hai. Agar tumhare object ka ek defined constraint ho, toh Terraform kisi bhi aisi izafi key ko khatam (**drop**) kar deta hai jo us constraint mein na likhi ho. Is ke bar-aks, maps ke sath Terraform tumhein **jitni marzi aur kisi bhi naam ki keys (arbitrary number of keys)** rakhne ki ijazat deta hai. Yeh tab bohat mufeed hota hai jab tum aisi fields ke liye input variables bana rahe ho jaise cloud resources ke **`tags`**, jo aam tor par strings ke key-value pairs hote hain aur har team apni marzi ke mutabiq kam ya zyada tags lagati hai.

In do farqon ke ilawa, maps aur objects ek hi hain — inhein ek hi syntax se likha jata hai aur bilkul ek hi tareeqay se access kiya jata hai. Jab tum Terraform ki official website par documentation parho ge, toh tumhein aksar `"map"` aur `"object"` lafz ek doosre ki jagah (**interchangeably**) istemal hote nazar aayein ge.

Chunke maps sirf ek hi value type ki ijazat dete hain, is liye un ke constraints likhna bohat aasan hota hai: in ka keyword **`map`** hai aur yeh sirf ek subtype ko apne argument ke tor par lete hain — yani `map(type)`.

### Listing 3.25 Map type constraint

```hcl
variable "map_of_strings" {
  type        = map(string) #A
  description = "This value takes in a map where all values are strings."
}

variable "map_of_objects" {
  type = map(object({ #B
    string_key = string,
    number_key = number
  }))
}

#A This map will only allow strings.
#B Maps can refer to complex objects, but each element will need to match this.
```

#### Listing 3.25 Ki Tafseeli Wazahat

* **`variable "map_of_strings" { type = map(string) #A ... }`**: Yeh kisi bhi tadad mein keys qubool kare ga, bashart-e-ke har key ki value `string` ho.
* **`variable "map_of_objects" { type = map(object({ string_key = string, number_key = number })) #B }`**: Yeh ek bohat mashhoor production pattern hai — is mein keys ke naam (maslan `"web_server"`, `"db_server"`) kuch bhi ho sakte hain, lekin har key ke samne maujood value ka dhancha wahi `object` hona chahiye jis mein `string_key` aur `number_key` hon.

## 3.6.9 Null

* **`null` Kya Hai:** `null` type ek bohat hi khaas type hai jo sirf **ek hi value** par lagu hoti hai: **`null`**. Yeh is baat ki nishandahi karti hai ke **koi value set nahi ki gayi (absence of a value)**. Jis variable ya resource argument ko `null` set kar diya jaye, Terraform us ke sath bilkul aisa sulook karta hai jaise usay kabhi likha ya set hi na kiya gaya ho.
* **Optional Variables Mein Aam Istemal:** Optional input variables ki `default` value ko `null` rakhna bohat aam aur behtareen tareeqa hai. Is se module developers ko yeh check karna bohat aasan ho jata hai ke user ne koi value di hai ya nahi: agar variable ki value `null` ke ilawa kuch bhi ho (`var.flag != null`), toh developer ko foran pata chal jata hai ke user ne yeh property khud set ki hai.

### Listing 3.26 Setting a default of null

```hcl
variable "description" {
  type        = string
  default     = null #A
  description = "A description field to apply to resources."
}

variable "flag" {
  type        = bool
  default     = null #B
  description = "A flag that can be disabled, enabled, or unset."
}

locals {
  flag = var.flag != null ? tostring(var.flag) : "default" #C
}

#A This makes the field optional without setting an explicit value.
#B The default isn't true or false even though this is a boolean.
#C Use the string version of the boolean or the string "default".
```

#### Listing 3.26 Ki Tafseeli Wazahat

* **`variable "description" { type = string default = null #A ... }`**: Yeh field ko optional bana deta hai baghair koi zabardasti ki text value set kiye.
* **`variable "flag" { type = bool default = null #B ... }`**: Ghaur karo ke is ki type `bool` hai, lekin `null` lagane se hamare paas do (`true`/`false`) ke bajaye **teen halatein (three states)** aa gayin: `true` (enabled), `false` (disabled), ya `null` (unset).
* **`locals { flag = var.flag != null ? tostring(var.flag) : "default" #C }`**: Yeh ternary conditional expression check karta hai ke kya `var.flag` `null` nahi hai? Agar user ne `true` ya `false` diya hai toh `tostring(var.flag)` usay `"true"` ya `"false"` string mein badal deta hai, aur agar `null` chora hai toh `"default"` string istemal karta hai.

## 3.6.10 Any

* **`any` Keyword Ka Maqsad:** `any` keyword yeh batane ke liye istemal hota hai ke kisi bhi type ki value qubool ki ja sakti hai. Isay seedha `type = any` ke tor par istemal karke yeh zahir kiya ja sakta hai ke data type par koi pabandi nahi hai, aur isay doosre type constraints (jaise `list(any)` ya `map(any)`) ke andar bhi likha ja sakta hai.
* **Default Behavior:** Variable types ke liye aur lists, objects, sets waghera ke child types ke liye `any` hi Terraform ka default hota hai. Is lihaz se technical tor par tumhein `type = any` likhne ki zaroorat nahi hoti, lekin isay wazeh tor par likh dene se code parhne wale ke liye zyada saaf (**clear**) ho jata hai ke developer ne jaan boojh kar har type ki ijazat di hai.

### Listing 3.27 Allowing any

```hcl
variable "json_blob" {
  type        = any
  description = "This can be any value at all."
}
```

#### Listing 3.27 Ki Tafseeli Wazahat

* **`variable "json_blob" { type = any ... }`**: Yeh variable kisi bhi qisam ka decoded JSON data (chahe woh string ho, number ho, list ho, ya koi bhi nested object ho) qubool kar sakta hai.

### `list(any)` Aur `map(any)` Ki Ahem Pabandi

`any` keyword ko lists aur maps par lagaya ja sakta hai, lekin **is se yeh haqeeqat nahi badalti ke in dono types ke andar maujood tamam elements ka ek hi type ka hona lazmi hai**. Is ka matlab yeh hai ke ek aisi list jis ki child type `any` (`list(any)`) ho, woh ya toh mukammal tor par strings ki list ho sakti hai ya mukammal tor par numbers ki list ho sakti hai — lekin woh strings aur numbers ko ek hi list mein mila (**combine**) nahi sakti.

### Listing 3.28 Maps and lists of any

```hcl
variable "map_of_anything" {
  type        = map(any)
  description = "This can be a map of any type as long as all elements are the same type."
}

variable "list_of_anything" {
  type        = list(any)
  description = "This can be a list of any type as long as all elements are the same type."
}
```

#### Listing 3.28 Ki Tafseeli Wazahat

* **`variable "map_of_anything" { type = map(any) ... }`**: Is map ki values strings bhi ho sakti hain, numbers bhi, ya objects bhi — lekin jo bhi type chuni jaye, map ki har key ke samne wahi ek type honi chahiye.
* **`variable "list_of_anything" { type = list(any) ... }`**: Is list ke elements kisi bhi ek type ke ho sakte hain, lekin tamam elements ka aapas mein ek hi type ka hona shart hai.

### Modern Standard Ke Mutabiq Mukammal Runnable Example

Aayein Section 3.6 ki tamam 10 data types (`string`, `number`, `bool`, `list`, `set`, `tuple`, `object` with `optional()`, `map`, `null`, aur `any`) ko ek hi modern, 100% runnable Terraform project mein ikatha karke apne Linux/WSL terminal par chala kar dekhte hain (bina kisi AWS account ya cloud kharch ke).

#### Step 1: Project Directory Banayein

Apne terminal mein `~/terraform-value-types-lab` directory banayein aur us mein jayein:

```bash
mkdir -p ~/terraform-value-types-lab && cd ~/terraform-value-types-lab
```

#### Step 2: Standard Modern Terraform Files Banayein

**File 1:** `~/terraform-value-types-lab/terraform.tf`

```hcl
terraform {
  required_version = ">= 1.5.0"
}
```

**File 2:** `~/terraform-value-types-lab/variables.tf`

```hcl
variable "prefix" {
  description = "String type: Resources ke naam ke shuru mein lagne wala prefix"
  type        = string
  default     = "payment"
}

variable "replica_ratio" {
  description = "Number type: Integer ya float adad"
  type        = number
  default     = 2.5
}

variable "enable_backups" {
  description = "Bool type: True ya false flag"
  type        = bool
  default     = true
}

variable "availability_zones" {
  description = "List type: Tarteeb-war aur same-type elements"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b", "us-east-1a"]
}

variable "unique_zones" {
  description = "Set type: Duplicates khud khatam aur tarteeb sorted ho jaye gi"
  type        = set(string)
  default     = ["us-east-1b", "us-east-1a", "us-east-1a"]
}

variable "endpoint_tuple" {
  description = "Tuple type: Fixed 3 elements [string, string, number]"
  type        = tuple([string, string, number])
  default     = ["https", "api.internal", 443]
}

variable "service_config" {
  description = "Object type: Mixed types aur optional() attributes ke sath"
  type = object({
    name        = string
    environment = optional(string)
    tier        = optional(string, "standard")
  })
  default = {
    name = "billing-worker"
  }
}

variable "resource_tags" {
  description = "Map type: Arbitrary keys lekin sab values string honi chahiye"
  type        = map(string)
  default = {
    Author    = "Hashim"
    ManagedBy = "Terraform"
  }
}

variable "maintenance_flag" {
  description = "Null type: Unset halat check karne ke liye"
  type        = bool
  default     = null
}

variable "flexible_payload" {
  description = "Any type: Koi bhi structure qubool karta hai"
  type        = any
  default = {
    mode    = "hybrid"
    retries = 3
  }
}
```

**File 3:** `~/terraform-value-types-lab/main.tf`

```hcl
locals {
  service_identifier = "${var.prefix}-service"
  resolved_flag      = var.maintenance_flag != null ? tostring(var.maintenance_flag) : "default"
}

resource "terraform_data" "type_showcase" {
  input = {
    identifier       = local.service_identifier
    replica_ratio    = var.replica_ratio
    enable_backups   = var.enable_backups
    ordered_list     = var.availability_zones
    deduplicated_set = var.unique_zones
    endpoint         = "${var.endpoint_tuple[0]}://${var.endpoint_tuple[1]}:${var.endpoint_tuple[2]}"
    object_resolved  = var.service_config
    tags             = var.resource_tags
    maintenance      = local.resolved_flag
    payload          = var.flexible_payload
  }
}
```

**File 4:** `~/terraform-value-types-lab/outputs.tf`

```hcl
output "all_evaluated_types" {
  description = "Tamam 10 Terraform value types ka evaluated natija"
  value       = terraform_data.type_showcase.output
}
```

#### Har File Aur Code Ki Tafseeli Wazahat

* **`variables.tf`:** Is file mein har ek value type ka amali namoona rakha gaya hai — ghaur karein ke `availability_zones` (`list(string)`) mein `"us-east-1a"` do baar hai aur dono barqarar rahein ge, jabke `unique_zones` (`set(string)`) mein se duplicate `"us-east-1a"` khud-ba-khud nikal jaye ga. Isi tarah `service_config` mein `environment` `null` ho ga aur `tier` ko `"standard"` mil jaye ga.
* **`main.tf`:** `locals` block mein string interpolation (`"${var.prefix}-service"`) aur `null` check ternary expression (`var.maintenance_flag != null ? ...`) chalaya gaya hai, aur `endpoint_tuple` ke elements ko index `[0]`, `[1]`, `[2]` ke zariye jora gaya hai.
* **`outputs.tf`:** Tamam evaluated values ko ek hi jagah terminal par dikhata hai.

#### Step 3: Commands Chalane Ka Tareeqa Aur Console Output

`~/terraform-value-types-lab` directory mein rehte hue yeh commands chalayein:

```bash
terraform init
terraform apply -auto-approve
```

**Expected Console Output:**

```text
terraform_data.type_showcase: Creating...
terraform_data.type_showcase: Creation complete after 0s [id=3e9a1c74-8b20-4d5f-a192-6c8e4b0192d3]

Apply complete! Resources: 1 added, 0 changed, 0 destroyed.

Outputs:

all_evaluated_types = {
  "deduplicated_set" = toset([
    "us-east-1a",
    "us-east-1b",
  ])
  "enable_backups" = true
  "endpoint" = "https://api.internal:443"
  "identifier" = "payment-service"
  "maintenance" = "default"
  "object_resolved" = {
    "environment" = tostring(null)
    "name" = "billing-worker"
    "tier" = "standard"
  }
  "ordered_list" = tolist([
    "us-east-1a",
    "us-east-1b",
    "us-east-1a",
  ])
  "payload" = {
    "mode" = "hybrid"
    "retries" = 3
  }
  "replica_ratio" = 2.5
  "tags" = tomap({
    "Author" = "Hashim"
    "ManagedBy" = "Terraform"
  })
}
```

#### Console Output Ki Line-By-Line Tafseel

* **`"deduplicated_set" = toset(["us-east-1a", "us-east-1b"])`**: Dekhein ke `set(string)` ne duplicate `"us-east-1a"` ko khud khatam kar diya aur tarteeb ko alphabetical kar diya, jabke `"ordered_list"` mein teeno elements apni asal tarteeb mein maujood hain.
* **`"endpoint" = "[https://api.internal:443](https://api.internal:443)"`**: Tuple ke index `0` (string), `1` (string), aur `2` (number `443`) kamyabi se ek URL mein jur gaye.
* **`"object_resolved" = { "environment" = tostring(null), "name" = "billing-worker", "tier" = "standard" }`**: `optional(string)` wala `environment` `null` bana aur `optional(string, "standard")` wala `tier` khud-ba-khud `"standard"` set ho gaya.
* **`"maintenance" = "default"`**: `var.maintenance_flag` ke `null` hone ki wajah se ternary expression ne `"default"` chun liya.

---

# 3.7 Validating Inputs

Programming ki duniya mein sab se ahem cheezon mein se ek **input validation** hai — yani bahir se aane wale data ko istemal karne se pehle us ki jaanch partal karna ke woh durust aur mehfooz hai ya nahi.

### Web Services vs Terraform Mein Input Validation Ka Maqsad

* **Web Services Aur Server Daemons Ka Khatra:** Web services aur background mein chalne wale server daemons mein input validation ek bohat bara **security concern** (hifazati masla) hota hai, kyunke agar koi ghalat ya ghair-mutawaqqa (**unexpected**) input system ke andar chala jaye toh woh system ke hack hone ya **compromise** hone ka sabab ban sakta hai.
* **Terraform Ka Khatra (Misconfiguration, Outages, Aur Waqt Ka Zaya):** Terraform ke mamlay mein asal fikar yeh hoti hai ke ghalat input ki wajah se infrastructure systems **misconfigure** (ghalat tarteeb) ho sakte hain — jis ka natija service band hone (**outages**), **security incidents**, ya phir ek nihayat thaka dene wale (**frustrating**) tajurbay ki shakal mein nikalta hai jab koi ghair-mutawaqqa value kisi jagah ja kar baith jati hai aur baad mein yeh pata lagana mushkil ho jata hai ke yeh ghalat value asal mein kahan se aayi thi (**traced back to the source**).
* **Plan Aur Apply Ki Sust Raftaar Aur Chupay Hue Errors:** Yeh masla khaas tor par is liye bhi zyada takleef-deh hota hai kyunke Terraform ke `plan` aur `apply` marahil chalne mein kaafi waqt lete hain, aur kuch ghaltiyan toh `plan` phase mein pakri hi nahi jatin (woh tab samne aati hain jab 10 minute baad cloud API unhein reject karti hai). Isi wajah se ghalat configurations ko shuru mein hi pakar lena (**catch misconfigurations early**) intehai mufeed sabit hota hai.

### `validation` Subblock Ki Sakht Aur Do Bunyadi Fields

Terraform ke paas input validation ke liye ek khaas mechanism maujood hai jis ka naam bilkul munasib tor par **`validation` subblock** rakha gaya hai.

* **Kahan Aur Kitni Baar Likha Jata Hai:** Yeh subblock `variable` block ka hissa hota hai aur ek hi `variable` block ke andar **jitni baar zaroorat ho (as many times as needed)** istemal kiya ja sakta hai.
* **Do Lazmi Fields:** Har `validation` block ke andar sirf do fields hoti hain:
1. **`condition`:** Yeh ek aisi shart (boolean expression) hoti hai jis ka natija lazmi tor par **`true`** ya **`false`** mein nikalna chahiye. Agar natija `true` aaye toh input qubool ho jata hai.
2. **`error_message`:** Yeh woh paigham (text) hai jo screen par tab dikhaya jaye ga jab `condition` fail (yani `false`) ho jaye, aur Terraform foran execution rok de ga.


### Terraform 1.9.0 Se Pehle Aur Baad Ka Bara Architectural Farq

* **Terraform 1.9.0 Se Pehle Ki Bari Pabandi:** Terraform version `1.9.0` se pehle `validation` blocks par ek bohat bari pabandi thi ke ek `validation` block **sirf aur sirf apni hi variable ke attributes** (`var.<apna_naam>`) tak rasayi hasil kar sakta tha — woh kisi doosre input variable, local variable, data source, ya resource ke attributes ko access nahi kar sakta tha. Is pabandi ki wajah se aisi pechida validations likhna mushkil ho jata tha jahan do ya do se zyada variables ek doosre par munhasir (**interact**) hote hain (maslan "agar `create_database = true` ho toh `db_password` khali nahi hona chahiye").
* **Terraform 1.9 Aur Is Ke Baad Ki Azadi:** Terraform `1.9` ke aane ke baad se `condition` field taqreeban koi bhi aisa expression qubool kar sakti hai jo boolean (`true` ya `false`) natija de — jis mein doosre input variables, `locals`, `data` sources, aur `resources` ka hawala dena bhi shamil hai. Is mein sirf ek hi shart (**caveat**) baqi rakhi gayi hai ke **us expression ke andar us variable ka zikar (`var.<khud_ka_naam>`) bhi lazmi shamil hona chahiye jis par yeh validation lagayi ja rahi hai**.

### `error_message` Ke Likhnay Ki Pabandi Aur Documentation Ka Qanoon

`error_message` likhne ke gird bhi kuch qawaid aur hudood maujood hain:

* **Official Documentation Ki Shart:** Terraform documentation ke mutabiq, error message mein *"at least one full English sentence starting with an uppercase letter and ending with a period or question mark"* hona chahiye — yani kam az kam ek mukammal Angrezi jumla jo **baray harf (uppercase letter)** se shuru ho aur **nuqtay (period `.`) ya sawaliya nishan (question mark `?`)** par khatam ho.
* **Practical Haqeeqat:** Agarche is baat ka imkan kam hai ke Terraform is shart ke "Angrezi zaban" wale hissay ki sakhti se jaanch kare (aur Terraform 1.2+ mein is sakht format check mein narmi bhi ki gayi hai), lekin is ka matlab yeh zaroor hai ke tum error message mein istemal hone wale characters aur format ke mamlay mein ek standard dhanchay ke paband hote ho — is liye hamesha apna `error_message` capital letter se shuru karna aur aakhir mein `.` lagana behtareen aadat hai.

### Listing 3.29 Simple validation

```hcl
variable "description" {
  description = "An optional description to apply to resources."
  type        = string
  default     = "" #A

  validation { #B
    condition     = length(var.description) <= 125
    error_message = "The name can not be longer than 125 characters."
  }
}

#A By default this is an empty string.
#B Restrict the name to keep it from being too long.
```

#### Listing 3.29 Ki Har Line Ki Tafseeli Wazahat

* **`variable "description" {`**: Ek naya input variable block shuru karta hai jis ka naam `"description"` hai.
* **`description = "An optional description to apply to resources."`**: Documentation ke tor par batata hai ke yeh optional description module ke resources par lagayi jaye gi.
* **`type = string`**: Tasdeeq karta hai ke input value text (`string`) honi chahiye.
* **`default = "" #A`**: Agar user koi value na de, toh yeh variable khud-ba-khud ek khali string (`""`) ban jaye ga (jis ki lambai `0` hoti hai).
* **`validation { #B`**: Variable ke andar pehla validation subblock kholta hai taake text ki had se zyada lambai ko roka ja sake.
* **`condition = length(var.description) <= 125`**: Terraform ka built-in `length()` function `var.description` mein maujood characters ki ginti karta hai aur check karta hai ke kya woh `125` ya us se kam hain (`<= 125`). Agar characters `125` se zyada hue, toh yeh condition `false` ho jaye gi.
* **`error_message = "The name can not be longer than 125 characters."`**: Jab `condition` `false` ho gi, toh Terraform `plan` ko wahin rok kar yeh saaf jumla screen par dikhaye ga (ghaur karo ke yeh capital `'T'` se shuru ho raha hai aur nuqtay `'.'` par khatam ho raha hai).
* **`}` (Validation Block Aur Variable Block Band):** Pehle `validation` subblock aur phir `variable` block mukammal hota hai.

### `validation` Block Ke Char Baray Amli Istemalat

Writer batata hai ke `validation` block ko khasoosi tor par in char baray maqasid ke liye istemal kiya ja sakta hai:

* **String Ya List Ki Kam Az Kam Lambai Check Karna:** Kisi string ya list par kam az kam (**minimal length**) ya zyada se zyada lambai ki shart lagana (maslan `length(var.password) >= 12` ya `length(var.subnets) >= 2`).
* **Regular Expression (Regex) Se String Ki Tasdeeq Karna:** Kisi string ko ek khaas pattern ya **regular expression** se match karke confirm karna (maslan `can(regex("^ami-[a-z0-9]+$", var.ami_id))` taake sirf durust AMI ID format hi qubool ho).
* **Number Ke Mukammal Adad (Integer) Hone Ki Tasdeeq Karna:** Is baat ki tasdeeq karna ke diya gaya `number` ashariya wala float (`3.14`) nahi balkay ek mukammal adad (**integer**, jaise `5`) hai.
* **Number Ko Ek Khaas Had (Range) Ke Andar Rakhna:** Yeh test karna ke koi adad ek muqarrar had (**specific range**) ke andar hi rahe (maslan port number `1` se `65535` ke darmiyan ho, ya server count `0` se `10` ke beech ho).

### Aik Hi Variable Mein Kayi `validation` Blocks Ko Milana

Chunke ek hi `variable` block ke andar `validation` block ko **kayi baar** istemal kiya ja sakta hai, is liye in mukhtalif checks ko aapas mein mila kar (**mix and match**) lagana bilkul mumkin hai. Maslan, ek developer pehle `validation` block mein yeh shart laga sakta hai ke ek list ki lambai kam az kam 2 elements honi chahiye, aur doosre `validation` block mein yeh check laga sakta hai ke us list ke andar maujood tamam values ek khaas regular expression se match karti hon. *(Yaad rakhne ki baat: jab ek variable par multiple `validation` blocks hon, toh un sab ka `true` hona lazmi hota hai — agar ek bhi fail ho jaye toh Terraform error de deta hai).*

### Listing 3.30 Multiple validations

```hcl
variable "my_integer" {
  description = "An integer between 0 and 10 inclusive."
  type        = number

  validation { #A
    condition     = var.my_integer <= 10
    error_message = "The value must not be greater than 10."
  }

  validation { #B
    condition     = var.my_integer >= 0
    error_message = "The value must not be less than 0."
  }

  validation { #C
    condition     = can(parseint(tostring(var.my_integer), 10))
    error_message = "The value must be an integer."
  }
}

#A Our first rule displays an error if the value is too high.
#B Our second rule displays an error if the value is too low.
#C Our last rule displays an error if the number is not an integer.
```

#### Listing 3.30 Ki Har Line Ki Tafseeli Wazahat

* **`variable "my_integer" { description = "An integer between 0 and 10 inclusive." type = number }`**: Yeh ek `number` variable banata hai jis mein `0` se le kar `10` tak (dono shamil — *inclusive*) sirf mukammal adad qubool kiye jayein ge.
* **Pehla `validation` Block (`#A` — Oopri Had Ka Check):**
* `condition = var.my_integer <= 10`: Check karta hai ke adad `10` se bara na ho.
* `error_message = "The value must not be greater than 10."`: Agar user `11` ya `50` de de toh yeh error message dikhaye ga.


* **Doosra `validation` Block (`#B` — Nichli Had Ka Check):**
* `condition = var.my_integer >= 0`: Check karta hai ke adad `0` se chota (yani manfi/negative, jaise `-1`) na ho.
* `error_message = "The value must not be less than 0."`: Agar user `-5` bhej de toh yeh error message dikhaye ga.


* **Teesra `validation` Block (`#C` — Integer Hone Ka Gehra Check):**
* `condition = can(parseint(tostring(var.my_integer), 10))`: Yeh line Terraform ka ek nihayat mashhoor aur smart trick hai! Aayein isay andar se bahir (**inside-out**) teen hisson mein samajhte hain:
1. **`tostring(var.my_integer)`**: Pehle number ko string mein badalta hai (maslan `5` ban jata hai `"5"`, aur `5.5` ban jata hai `"5.5"`).
2. **`parseint(..., 10)`**: Yeh function kisi string ko base-10 (ashari nizam) ke mukammal adad (integer) mein parhne ki koshish karta hai. Agar string `"5"` ho toh `parseint("5", 10)` kamyabi se `5` wapas karta hai; lekin agar string `"5.5"` ho toh beech mein ashariya (`.`) aane ki wajah se `parseint` crash hokar error de deta hai kyunke ashariya integer ka hissa nahi hota!
3. **`can(...)`**: Terraform ka `can()` function kisi expression ko chalata hai aur agar woh expression baghair error ke chal jaye toh `true` deta hai, aur agar andar error aa jaye toh crash hone ke bajaye khamoshi se `false` wapas kar deta hai. Is tarah `5` ke liye `can(...)` `true` deta hai aur `5.5` ke liye `false`!


* `error_message = "The value must be an integer."`: Agar user `3.5` jaisa float adad pass kare toh yeh message dikh kar run ruk jata hai.



### Aakhri Architectural Naseehat

Gehri validation rules aur wazeh (**descriptive**) error messages likhna ek **behtareen aur high-quality module** ki sab se numayan pehchanon mein se ek hai. Validation rules masail ko nuqsan pohnchane se pehle hi pakarna aasan banate hain aur unhein debug karne ka amal bohat hi sada kar dete hain.

### Modern Standard Ke Mutabiq Mukammal Runnable Example

Aayein Section 3.7 ke tamam concepts — yani **string length validation (Listing 3.29)**, **multiple numeric validations (`<= 10`, `>= 0`, aur `can(parseint(tostring(...), 10))` — Listing 3.30)**, **regex pattern validation**, aur **Terraform 1.9+ cross-variable validation** — ko ek mukammal, modern, aur 100% runnable project mein tayyar karke apne Linux/WSL terminal par chala kar test karte hain (bina kisi AWS account ya cloud kharch ke).

#### Step 1: Project Directory Banayein

Apne terminal mein `~/terraform-validation-lab` directory banayein aur us mein jayein:

```bash
mkdir -p ~/terraform-validation-lab && cd ~/terraform-validation-lab
```

#### Step 2: Standard Modern Terraform Files Banayein

**File 1:** `~/terraform-validation-lab/terraform.tf`

```hcl
terraform {
  required_version = ">= 1.9.0"
}
```

**File 2:** `~/terraform-validation-lab/variables.tf`

```hcl
variable "description" {
  description = "Resources par lagne wali optional description (zyada se zyada 125 characters)"
  type        = string
  default     = ""

  validation {
    condition     = length(var.description) <= 125
    error_message = "The description can not be longer than 125 characters."
  }
}

variable "my_integer" {
  description = "0 se 10 ke darmiyan ek mukammal adad (integer)"
  type        = number
  default     = 5

  validation {
    condition     = var.my_integer <= 10
    error_message = "The value must not be greater than 10."
  }

  validation {
    condition     = var.my_integer >= 0
    error_message = "The value must not be less than 0."
  }

  validation {
    condition     = can(parseint(tostring(var.my_integer), 10))
    error_message = "The value must be an integer."
  }
}

variable "ami_id" {
  description = "AWS AMI ID jo ami- se shuru honi chahiye"
  type        = string
  default     = "ami-0c55b159cbfafe1f0"

  validation {
    condition     = can(regex("^ami-[a-z0-9]{8,17}$", var.ami_id))
    error_message = "The AMI ID must start with ami- followed by lowercase alphanumeric characters."
  }
}

variable "enable_custom_banner" {
  description = "Kya custom banner dikhana zaroori hai"
  type        = bool
  default     = false
}

variable "banner_text" {
  description = "Terraform 1.9+ cross-variable validation: agar banner enabled ho toh text khali nahi ho sakta"
  type        = string
  default     = ""

  validation {
    condition     = !var.enable_custom_banner || length(trimspace(var.banner_text)) > 0
    error_message = "The banner_text must not be empty when enable_custom_banner is true."
  }
}
```

**File 3:** `~/terraform-validation-lab/main.tf`

```hcl
resource "terraform_data" "validated_deployment" {
  input = {
    description          = var.description
    my_integer           = var.my_integer
    ami_id               = var.ami_id
    enable_custom_banner = var.enable_custom_banner
    banner_text          = var.banner_text
  }
}
```

**File 4:** `~/terraform-validation-lab/outputs.tf`

```hcl
output "validated_configuration" {
  description = "Tamam validation rules pass karne ke baad mehfooz configuration"
  value       = terraform_data.validated_deployment.output
}
```

#### Har File Aur Code Ki Tafseeli Wazahat

* **`terraform.tf`:** `required_version = ">= 1.9.0"` rakha gaya hai taake `banner_text` ke andar maujood cross-variable validation (`!var.enable_custom_banner || ...`) bilkul sahi kaam kare.
* **`variables.tf`:**
* `description`: Listing 3.29 ki tarah `length(var.description) <= 125` check lagata hai.
* `my_integer`: Listing 3.30 ke teeno `validation` blocks (`<= 10`, `>= 0`, aur `can(parseint(tostring(...), 10))`) ikathe chalata hai.
* `ami_id`: `can(regex("^ami-[a-z0-9]{8,17}$", var.ami_id))` ke zariye pattern matching karta hai.
* `banner_text`: Terraform 1.9+ ki cross-variable capability dikhata hai — agar `var.enable_custom_banner` `true` ho toh `var.banner_text` mein kam az kam ek character hona lazmi hai.


* **`main.tf` Aur `outputs.tf`:** Validated inputs ko `terraform_data` resource mein pass karke output ke tor par print karte hain.

#### Step 3: Commands Chalane Ka Tareeqa Aur Console Outputs (Valid Aur Invalid Dono Tests)

**Test 1: Pehle Valid Inputs Ke Sath `terraform init` Aur `terraform plan` Chalayein:**

```bash
terraform init
terraform plan
```

**Expected Console Output (Valid Run):**

```text
Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  + create

Terraform will perform the following actions:

  # terraform_data.validated_deployment will be created
  + resource "terraform_data" "validated_deployment" {
      + id     = (known after apply)
      + input  = {
          + ami_id               = "ami-0c55b159cbfafe1f0"
          + banner_text          = ""
          + description          = ""
          + enable_custom_banner = false
          + my_integer           = 5
        }
      + output = (known after apply)
    }

Plan: 1 to add, 0 to change, 0 to destroy.
```

**Test 2: Ab Jaan Boojh Kar Ghalat Values (`my_integer=4.5` aur `enable_custom_banner=true`) Pass Karke Validation Error Dekhein:**

```bash
terraform plan -var="my_integer=4.5" -var="enable_custom_banner=true"
```

**Expected Console Output (Validation Caught Early):**

```text
╷
│ Error: Invalid value for variable
│
│   on variables.tf line 13:
│   13: variable "my_integer" {
│     ├────────────────
│     │ var.my_integer is 4.5
│
│ The value must be an integer.
│
│ This was checked by the validation rule at variables.tf:27,3-13.
╵
╷
│ Error: Invalid value for variable
│
│   on variables.tf line 49:
│   49: variable "banner_text" {
│     ├────────────────
│     │ var.banner_text is ""
│     │ var.enable_custom_banner is true
│
│ The banner_text must not be empty when enable_custom_banner is true.
│
│ This was checked by the validation rule at variables.tf:54,3-13.
╵
```

#### Console Output Ki Line-By-Line Tafseel

* **`Error: Invalid value for variable` (`variables.tf line 13`)**: `var.my_integer` ki value `4.5` hone ki wajah se pehle do checks (`<= 10` aur `>= 0`) toh pass ho gaye, lekin teesra check `can(parseint(tostring(var.my_integer), 10))` fail ho gaya aur exact `error_message` (`The value must be an integer.`) print hua.
* **`Error: Invalid value for variable` (`variables.tf line 49`)**: Doosra error Terraform 1.9+ cross-variable validation ne pakra — jis mein us ne saaf dikhaya ke `var.enable_custom_banner is true` hone ke bawajood `var.banner_text is ""` khali chora gaya hai, aur cloud par koi ghalat resource banne se pehle hi plan rok diya.

---

# 3.8 A Reusable Instance Module

Ab jab ke hum ne Terraform modules, variables, outputs, aur types ke baare mein kaafi ilm hasil kar liya hai, toh ab waqt aa gaya hai ke hum is ilm ko amli maidan (**practice**) mein utarein. Pichle chapter mein hum ne ek sada Terraform program banaya tha jo ek AWS EC2 instance launch karta tha. Us program ko seedha chala kar dobara istemal toh kiya ja sakta tha, lekin zara sochein: agar hum ek hi system ke hissay ke tor par **kayi instances (multiple instances)** launch karna chahein ya mukhtalif workloads ke liye **mukhtalif instance types** chunna chahein, toh kya ho ga?

Hamare pichle program ke sath hamein un mein se har ek instance ke liye alag-alag **workspaces** banane parte, jo ke ek **ghair-mufeed (not ideal)** tareeqa hai. Is ki bunyadi wajah yeh hai ke hamara purana code sirf **ek hi qisam ka aik akela instance** bana sakta tha aur us ke paas khud ko phelane (**expand**) ka koi rasta maujood nahi tha.

Is chapter ke baqi hissay mein hamari poori tawajjoh us sada program ko ek **reusable module** mein tabdeel karne par ho gi. Hamara bunyadi maqsad ek aisa module banana hai jise koi bhi dobara istemal kar sake, aur is ke liye pehle yeh samajhna zaroori hai ke hamara maujooda code hamein kahan rok raha hai (**holding us back**). Is mamlay mein hamein teen baray aur ahem changes karne ki zaroorat hai:

* **Custom Subnet Chunne Ki Azadi:** Hum chahte hain ke module ke users hamesha default subnet istemal karne ke bajaye khud apni marzi ka **subnet** bata sakein. Is tareeqay se woh log jin ke paas apne custom VPC setups hain woh bhi is module ko aasani se istemal kar sakein ge.
* **Instance Type Ko Selectable Banana:** `instance_type` — jo is baat ki numaindagi karta hai ke machine ki taqat aur salahiyatein (jaise CPU cores aur memory/RAM ki hudood) kya hon gi — filhaal code ke andar **hardcoded** tha. Mukhtalif qisam ke workloads (jaise choti web app banaam bari database) ko mukhtalif machine types se faida hota hai, is liye isay ek selectable option banane ka matlab hai ke hamara module zyada workloads ko support kar sake ga.
* **Instance Ki Metadata Bahir Dena:** Ek martaba jab EC2 instance ban jaye, toh module ko istemal karne wale users ko us instance ke baare mein zaroori maloomat (**metadata**), maslan us ki **ID**, **ARN**, ya **IP address**, ki zaroorat pare gi. Is se developers ko yeh sahulat milti hai ke woh apni banayi gayi machine ko apne system ke doosre hisson (jaise firewalls, load balancers, ya DNS records) ke sath jor (**integrate**) sakein.

## 3.8.1 Refactoring Into A Module

Hamara asal (purana) program ek **root-level module** tha. Is ka matlab yeh hai ke woh ek aisa module tha jise seedha ek workspace mein tabdeel karke direct chalaya jata hai. Root-level modules hi workspaces bante hain aur tumhare Terraform program mein dakhil hone ka bunyadi darwaza (**entry point**) hote hain.

### "Root-Level" Ka Asal Matlab Aur C/Java Ki Misal

* **Folder Ki Jagah Nahi, Shuruati Nuqta:** "Root-level module" is baat ki taraf ishara nahi karta ke woh module tumhari repository ke folders mein kahan para hai; balkay is ka matlab woh module hai **jahan se Terraform apna kaam shuru karta hai** (yani woh directory jahan kharay ho kar tum `terraform init` aur `terraform apply` chalate ho).
* **Programming Analogy (`main` Method):** Agar tum ne kabhi **C** ya **Java** languages mein programming ki hai, toh tum root-level module ko un languages ke **`main` method ya `main()` function** se tashbeeh de sakte ho — jis tarah C ya Java ka program hamesha `main()` function se chalna shuru hota hai aur wahan se doosre functions ko call karta hai, bilkul usi tarah Terraform hamesha root-level module se shuru hota hai aur wahan se child modules ko call karta hai.

### Code Ko Dubara Tarteeb Dena Aur Figure 3.2 Ka Step-By-Step Breakdown

Is chapter mein hum apne code ko dubara tarteeb (**restructure / refactor**) dene ja rahe hain taake woh ek reusable module ke tor par kaam kar sake. Is amal mein kuch nayi files banana, purane blocks ko idhar udhar muntaqil karna (**moving blocks around**), aur is module ko istemal karne ka ek chota sa example banana shamil hai. Is sab ke aakhir mein hamare project ka dhancha bilkul **Figure 3.2** jaisa dikhna chahiye.

<div align="center">
  <img src="./images/3.2.png" width="300"/>
</div>

**Figure 3.2 (`Module file structure`)** hamare refactored project ke files aur folders ki mukammal tarteeb ko do sathon (**levels**) par dikhati hai:

1. **Reusable Module Ki Apni Core Files (Root Directory Level):** Tasweer mein baayein taraf oopar se neeche chaar bunyadi `.tf` files ke dabbe dikhaye gaye hain jo hamare reusable module ka asal hissa hain: `main.tf` (jahan asal `aws_instance` resource aur `aws_ami` data lookup ho ga), `providers.tf` (jahan sirf `required_providers` ki shart rahe gi), `output.tf` (jahan module se bahir jane wale outputs hon ge), aur `variables.tf` (jahan bahir se aane wale input variables hon ge).


2. **Test Workspace Ka Alag Folder (`examples` Directory):** Tasweer mein sab se oopar `examples` naam ka ek folder dikhaya gaya hai (jise diagram mein double-bar folder symbol se zahir kiya gaya hai), aur is folder se do teer (`-->`) nikal kar is ke andar maujood do alag files ki taraf ishara karte hain: pehla teer `providers.tf` ki taraf (jo test workspace ke liye AWS provider aur region configure kare ga) aur doosra teer `main.tf` ki taraf (jo default VPC/subnets talaash karke hamare parent module ko `source = "../"` ke zariye call kare ga).



### Root-Level Module Aur Reusable Child Module Mein Bunyadi Farq

Root-level modules aur aam reusable modules ke darmiyan kuch bareek lekin intehai ahem farq hote hain, is liye hamein kuch sada changes karne hon ge:

* **Pehla Qadam (`providers.tf` Ko Update Karna):** Sab se pehle hamein apni `providers.tf` file ko update karna ho ga — yeh wahi file hai jahan hum ne apne required providers aur un ki configuration define ki thi.
* **`required_providers` Block Rahe Ga:** `terraform` block ke andar maujood `required_providers` wala hissa **wahin rahe ga**, kyunke yeh Terraform ko batata hai ke is module ko kaam karne ke liye kis provider (maslan `hashicorp/aws`) ke kaun se versions ki zaroorat hai.
* **`provider` Block Ko Delete Karna Lazmi Hai:** Taham hamein **`provider "aws" { ... }` blocks ko mukammal tor par hatana (remove karna)** pare ga, kyunke `provider` blocks sirf aur sirf **root-level module** mein hi istemal kiye ja sakte hain (reusable child modules apni provider configuration apne parent/root module se virasat mein lete hain).

### Listing 3.31 Providers.tf changes

```hcl
terraform { #A
  required_providers {
    aws = { #B
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" { #C
  region = var.aws_region #C
} #C

#A This block should stay.
#B Modules should also specify their required providers.
#C This whole block should be deleted as Provider blocks should only be in the Root module.

#A Our workspace needs to set its own required providers.
#B We add a single variable to configure the provider.
#C Since this is a root level module we can use the provider blocks.
#D Our region variable gets passed to AWS.
```

#### Listing 3.31 Ki Har Line Ki Tafseeli Wazahat

* **`terraform { #A`**: Yeh top-level `terraform` settings block shuru karta hai aur yeh reusable module mein **wahin rahe ga**.
* **`required_providers {`**: Is block ke andar module apni provider requirements declare karta hai taake Terraform jaan sake ke yeh module kis plugin par chalta hai.
* **`aws = { #B source = "hashicorp/aws" version = "~> 5.0" }`**: Yeh batata hai ke is module ko HashiCorp ke official AWS provider (`hashicorp/aws`) ke `5.x` version (`~> 5.0`, yani `5.0.0` ya is se bara koi bhi `5.x` version, lekin `6.0.0` se chota) ki zaroorat hai. Reusable modules mein bhi `required_providers` likhna lazmi hota hai.
* **`}` (Do Closing Braces):** Pehle `required_providers` aur phir `terraform` block band hota hai.
* **`provider "aws" { #C region = var.aws_region #C } #C`**: Yeh poora `provider` block **delete** kar diya jaye ga! Wajah yeh hai ke agar kisi reusable module ke andar `provider` block hardcode ya define kar diya jaye, toh woh module kisi doosre region ya alias ke sath flexible nahi rehta aur Terraform ki best practices ke khilaf jata hai — `provider` block hamesha root module ki zimmedari hota hai.
* *(Kitab Ke Print Layout Ka Nuqta: Listing 3.31 ke neeche jo doosra `#A` se `#D` tak ka hissa dikhaya gaya hai, woh darasal aagay aane wali Listing 3.35 ke annotations hain jo printing ke dauran yahan bhi shamil ho gaye hain — hum ne tumhari shart ke mutabiq unhein bilkul as-it-is dikhaya hai).*

## 3.8.2 Using Input Variables To Customize Behavior

Chapter ke shuru mein tay ki gayi apni zarooriyat (**requirements**) ke mutabiq, hamein apne module ke users ko yeh salahiyat deni hai ke woh `instance_type` aur `subnet` ko apni marzi se tabdeel kar sakein. Yeh kaam **input variables** ke zariye kiya jata hai, jinhein `variable` block se define kiya jata hai. Input variables developers ko yeh rasta dete hain ke woh module ke asal code ko edit kiye baghair us ke kaam karne ke tareeqay (**behavior**) aur configuration ko tay kar sakein. Hum apne module ke liye do variables banane ja rahe hain: ek `instance_type` ke liye aur doosra `subnet_id` ke liye.

### Ghaltiyon Se Bachne Ke Liye Input Restrictions Aur Regex Validation

Hum chahte hain ke hamara module istemal karne mein aasan ho, lekin sath hi hum apne inputs par kuch **pabandiyan (restrictions)** bhi lagane ja rahe hain taake log ghaltiyan karne se bach sakein:

1. **Data Type Ki Pabandi (`type = string`):** Sab se pehla kaam hum yeh karein ge ke hum qubool ki jane wali values ki **type** ko mehdood karein ge. By default, kisi variable ki value Terraform mein istemal hone wali koi bhi cheez ho sakti hai — string, number, boolean, object, ya list. Taham, woh AWS resources jin ke sath hum in variables ko istemal karne wale hain, woh in values ke liye sirf **strings** ki tawaqqu rakhte hain, is liye hum yahan `type = string` likhein ge. Is se agar koi ghalat type pass ki gayi toh Terraform foran ek mufeed error message de ga.
2. **Format Ki Tasdeeq (`validation` Subblock Aur Regular Expression):** Yeh akeli pabandi nahi hai jo hum laga sakte hain. `subnet_id` variable ke liye hamein pehle se maloom hai ke AWS ek khas pattern wali string ki tawaqqu rakhta hai (jo hamesha `subnet-` se shuru hoti hai aur us ke baad letters ya digits aate hain). Hum apne variable declaration mein ek **`validation` subblock** shamil kar sakte hain taake is baat ko yaqeeni banaya ja sake ke di gayi string bilkul wahi hai jis ki AWS ko zaroorat hai. Is kaam ke liye hum Terraform ke **`length`** aur **`regexall`** (text mein `regex` ka zikar hai) functions istemal karein ge taake tasdeeq ho sake ke string hamare likhe hue regular expression se match karti hai. Chapter 4 mein hum functions aur expressions par bohat zyada tafseel se baat karein ge, lekin filhaal tumhein variables shamil karne ke liye `variables.tf` file banani chahiye.

### Listing 3.32 Adding variables.tf to our module

```hcl
variable "instance_type" {
  type        = string #A
  description = "The type of instance to launch." #B
  default     = "t3.micro" #C
}

variable "subnet_id" {
  type        = string #D
  description = "The ID of the Subnet to launch the instance into."

  validation { #E
    condition     = length(regexall("^subnet-[\\d|\\w]+$", var.subnet_id)) == 1 #F
    error_message = "The subnet_id must match the pattern ^subnet-[\\d|\\w]+$" #G
  }
}

#A We limit the possible values to the string type.
#B A description helps users know what our input does.
#C Providing a default value makes this input optional.
#D We also want a string here.
#E This validation block lets us ensure the subnet id is the right format.
#F Here we use functions to run a regular expression check. Functions are covered in the next chapter.
#G This message is displayed if the validation check fails.
```

#### Listing 3.32 Ki Har Line Ki Tafseeli Wazahat

* **`variable "instance_type" {`**: Pehla input variable shuru hota hai jo EC2 machine ka size tay kare ga.
* **`type = string #A`**: Mumkina values ko sirf text (`string`) type tak mehdood karta hai.
* **`description = "The type of instance to launch." #B`**: Users ko batata hai ke yeh input kis maqsad ke liye hai.
* **`default = "t3.micro" #C`**: Default value `"t3.micro"` dene se yeh input **optional** ban jata hai — yani agar user koi value na de toh Terraform khud `"t3.micro"` istemal kar le ga.
* **`variable "subnet_id" {`**: Doosra input variable shuru hota hai; chunke is mein koi `default` value nahi hai, is liye yeh **required (lazmi)** input hai.
* **`type = string #D`**: Yahan bhi hamein sirf string chahiye.
* **`description = "The ID of the Subnet to launch the instance into."`**: Batata hai ke yeh us VPC subnet ki ID hai jis ke andar instance launch ho ga.
* **`validation { #E`**: Yeh subblock is baat ki zamanat deta hai ke `subnet_id` ka format bilkul durust ho.
* **`condition = length(regexall("^subnet-[\\d|\\w]+$", var.subnet_id)) == 1 #F`**: Aayein is expression ko step-by-step khol kar samajhte hain:
* `regexall(pattern, string)`: Yeh function `var.subnet_id` ke andar diye gaye regular expression pattern ko talaash karta hai aur jitne bhi matches milein un ki ek **list** wapas karta hai.
* Pattern `^subnet-[\\d|\\w]+$`: `^` ka matlab hai string ka aaghaz; `subnet-` ka matlab hai ke shuru mein bilkul yahi lafz hona chahiye; `[\\d|\\w]+` ka matlab hai ke is ke baad kam az kam ek ya zyada digits (`\d`) ya word characters (`\w` — letters/numbers/underscore) hone chahiye (HCL string ke andar backslash ko double `\\` likha jata hai); aur `$` ka matlab hai string ka ikhtitam.
* `length(...) == 1`: Agar `var.subnet_id` (maslan `"subnet-0a1b2c3d"`) is pattern se mukammal match kare ga, toh `regexall` 1 element wali list wapas kare ga aur `length(...)` `1` ke barabar (`true`) ho jaye ga; agar match nahi ho ga toh empty list `[]` mile gi jis ki length `0` ho gi aur shart `false` ho jaye gi!


* **`error_message = "The subnet_id must match the pattern ^subnet-[\\d|\\w]+$" #G`**: Agar validation check fail ho jaye toh terminal par yeh wazeh error message dikhaya jaye ga.

### Module Ke Andar Input Variables Ko Istemal Karna

Ek martaba jab hamare inputs define ho jayein, toh hum apne module ke andar kahin bhi `var.<naam>` likh kar un ka hawala (**refer**) de sakte hain. Hamare khaas case mein, hum in variables ko apne `aws_instance` resource mein pass karna chahte hain taake hamare module ke users khud resource ko bata sakein ke kis subnet mein launch hona hai aur kaun sa instance type istemal karna hai. Is tareeqay se hamare module ko zabardast **reusability** hasil hoti hai kyunke users kisi ek fixed configuration mein qaid (**locked**) nahi rehte.

### Listing 3.33 Using input variables

```hcl
resource "aws_instance" "hello_world" {
  ami           = data.aws_ami.ubuntu.id
  subnet_id     = var.subnet_id #A
  instance_type = var.instance_type #B
}


#A The subnet_id input has to be provided by our module users and then gets passed to our resource.
#B The instance_type input could be our default value or a custom value from our module users.
```

#### Listing 3.33 Ki Har Line Ki Tafseeli Wazahat

* **`resource "aws_instance" "hello_world" {`**: AWS provider ka EC2 instance resource block shuru karta hai.
* **`ami = data.aws_ami.ubuntu.id`**: Yeh machine ke operating system (Ubuntu) ki image ID uthata hai jo module ke andar maujood `data "aws_ami" "ubuntu"` block se dynamic tor par dhoondi gayi hai (taki user ko har region ki alag AMI ID yaad na rakhni pare).
* **`subnet_id = var.subnet_id #A`**: Yeh lazmi input hai jo module ke users ko dena hi parta hai, aur phir yeh seedha `aws_instance` resource ke `subnet_id` argument mein pass ho jata hai.
* **`instance_type = var.instance_type #B`**: Yeh ya toh hamari default value (`"t3.micro"`) ho sakti hai ya phir module user ki taraf se bheji gayi koi custom value (maslan `"t3.large"`).
* **`}`**: Resource block mukammal hota hai.

## 3.8.3 Adding Output Variables To Encourage Reuse

Is marhalay tak, hamara module kisi bhi subnet mein aur kisi bhi instance type ke sath AWS EC2 instances banane ke qabil ho chuka hai. Taham, **module ke bahir se abhi bhi yeh janne ka koi rasta nahi hai ke kaun sa resource bana hai**. Agar koi user apne doosre resources (maslan security groups, DNS records, ya load balancers) ka rukh hamare is instance ki taraf morna (**point**) chahe, toh filhaal us ke paas aisa karne ka koi zariya nahi hai.

Yahin par **output variables** kaam aate hain:

* **Attributes Ke Tor Par Data Bahir Bhejna:** Output variables module developers ko ijazat dete hain ke woh apne module ke andar se data ko **attributes** ke tor par bahir export karein.
* **Chote Modules Se Bara System Banana:** Is se doosre developers ko yeh sahulat milti hai ke woh un attributes ko utha kar kisi aur jagah istemal kar sakein — maslan kisi doosre module ko configure karte waqt. Is tareeqay se developers chote-chote reusable modules ko aapas mein jor kar (**tying them together**) apne project ki zaroorat ke mutabiq bade aur mukammal systems tameer (**compose**) kar sakte hain.

### Listing 3.34 Adding outputs.tf to our module

```hcl
output "aws_instance_arn" { #A
  value = aws_instance.hello_world.arn
}

output "aws_instance_ip" { #B
  value = aws_instance.hello_world.private_ip
}

output "aws_instance" { #C
  value = aws_instance.hello_world
}

#A This output lets module users access and reuse the instance identifier.
#B This output exposes the IP address for the instance.
#C It is also possible to return the entire resource, not just an attribute.
```

#### Listing 3.34 Ki Har Line Ki Tafseeli Wazahat

* **`output "aws_instance_arn" { #A value = aws_instance.hello_world.arn }`**: Yeh pehla output block hai jo module users ko banaye gaye EC2 instance ke **ARN (Amazon Resource Name)** yani unique cloud identifier tak rasayi deta hai taake woh usay IAM policies ya CloudWatch alarms mein dubara istemal kar sakein.
* **`output "aws_instance_ip" { #B value = aws_instance.hello_world.private_ip }`**: Yeh doosra output block hai jo EC2 instance ke **private IP address** ko bahir zahir (**expose**) karta hai taake doosre servers ya firewall rules is IP se connect ho sakein.
* **`output "aws_instance" { #C value = aws_instance.hello_world }`**: Yeh teesra output block nihayat taqatwar hai — yeh sabit karta hai ke sirf kisi ek attribute ke bajaye **poora ka poora resource object (`aws_instance.hello_world`)** bhi bahir return kiya ja sakta hai, jis se caller ko instance ke tamam attributes (jaise `.id`, `.public_ip`, `.availability_zone`, `.tags`) ek hi jagah mil jate hain.


## 3.8.4 Testing Our Changes

Terraform ki testing ek bohat wasee topic hai (jise aagay **Chapter 9** mein apni mukammal alag jagah di jaye gi), lekin filhaal hum sab se bunyadi aur ahem test aasan tareeqay se karna chahte hain: **asal mein module ko chala kar dekhna (actually running the module)**.

### Naye Workspace Ki Zaroorat Kyun Pari?

Pichle chapter mein hum apne module ko seedha chala sakte thay kyunke hum usi folder ko ek **workspace** ke tor par bhi istemal kar rahe thay. Taham, ab hum ne apne reusable module se **`provider` blocks hata diye hain** aur kuch aise **input variables (`subnet_id`) shamil kar diye hain jinhein set karna lazmi hai**. Is wajah se hum us module folder mein seedha `terraform apply` nahi chala sakte — hamein is ke liye ek **naye workspace** ki zaroorat ho gi.

### `example` Folder Aur Root-Level Test Workspace Banana

* **Folder Banana:** Apne project ke andar **`example`** (ya Figure 3.2 ke mutabiq `examples`) naam ka ek naya folder banayein. Hum is folder ke andar apna naya **root-level module** tameer karein ge aur phir usay apne code ko chalane ke liye istemal karein ge.


* **Provider Configure Karna (`example/providers.tf`):** Sab se pehla kaam jo hamein karna hai woh hai apne provider ko configure karna, kyunke ab yeh kaam hamare reusable module mein nahi ho raha. Is ka matlab hai ke hamein `terraform { required_providers { ... } }` block bhi lagana hai aur sath hi ek `variable` aur `provider` block bhi shamil karna hai taake hum apni marzi ka AWS region chun sakein. Is ke liye hum apne `example` folder ke andar ek nayi **`providers.tf`** file banayein ge.
* **Provider Values Ke Liye Input Variables Kyun Istemal Hote Hain?** Hum provider ki values (jaise region) set karne ke liye input variables ka istemal kar rahe hain, jo ke ek hi code base ke zariye mukhtalif workspaces mein mukhtalif values rakhne ka ek bohat aam tareeqa hai. Yeh values ek martaba kisi khaas environment ke liye set ho jayein toh phir kabhi nahi badaltin: misal ke tor par, ek dafa resources launch karne ke baad tum achanak woh AWS region tabdeel nahi karte jis mein provider login karke deployments karta hai.

### Listing 3.35 Providers for our test workspace

```hcl
terraform {
  required_providers {
    aws = { #A
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

variable "region" { #B
  type        = string
  default     = "us-east-1"
  description = "The AWS Region to connect and run the tests in."
}

provider "aws" { #C
  region = var.region #D
}

#A Our workspace needs to set its own required providers.
#B We add a single variable to configure the provider.
#C Since this is a root level module we can use the provider blocks.
#D Our region variable gets passed to AWS.
```

#### Listing 3.35 Ki Har Line Ki Tafseeli Wazahat

* **`terraform { required_providers { aws = { #A source = "hashicorp/aws" version = "~> 4.0" } } }`**: Hamare test workspace ko apni `required_providers` khud set karni hoti hain. *(Ahem Technical Nuqta: Kitab mein Listing 3.31 mein `~> 5.0` aur yahan `~> 4.0` likha gaya hai; asli project mein child module aur root workspace dono ke provider versions ka aapas mein compatible hona zaroori hai, is liye dono jagah `~> 5.0` rakhna best practice hai).*
* **`variable "region" { #B type = string default = "us-east-1" description = "The AWS Region to connect and run the tests in." }`**: Hum provider ko configure karne ke liye ek akela input variable `"region"` shamil karte hain jis ki default value `"us-east-1"` hai.
* **`provider "aws" { #C region = var.region #D }`**: Chunke yeh `example` folder hamara **root-level module** hai, is liye yahan `provider` block istemal karna bilkul durust hai, aur hamara `var.region` variable seedha AWS provider ko pass ho jata hai.

### Test Workspace Mein Module Ko Call Karna (`example/main.tf`)

Agla qadam yeh hai ke hum apne module ko call karein. Apne test workspace ke andar **`main.tf`** naam ki ek file banayein aur us mein `module` block shamil karein:

* **Relative Path (`../`):** Module ke `source` ke liye hum ek **relative path** (`"../"`) istemal kar sakte hain jo ek directory oopar ja kar hamare reusable module ki taraf ishara karta hai, aur kuch arguments (jaise `instance_type`) ke liye hum default values par bharosa kar sakte hain.
* **`subnet_id` Kaise Hasil Karein?** Taham yahan hamein ek chote se maslay ka samna karna parta hai: hum `subnet_id` ko kaise populate karein? Is ka hal yeh hai ke hum test workspace ke andar **default VPC aur us ke subnets par ek `data` lookup** laga sakte hain — bilkul waise hi jaise hum ne shuru mein apne asal module ke andar rakha tha — aur pehla milne wala subnet apne module ko pass kar sakte hain.

### Listing 3.36 Testing our local module

```hcl
data "aws_vpc" "default" { #A
  default = true #A
} #A
 #A

data "aws_subnets" "default" { #A
  filter { #A
    name   = "vpc-id" #A
    values = [data.aws_vpc.default.id] #A
  } #A
} #A

module "test_instance" {
  source    = "../"
  subnet_id = data.aws_subnets.default.ids[0] #B
}

output "aws_instance_arn" { #C
  value = module.test_instance.aws_instance_arn
}

#A These are the same data lookups we did before, only now we're calling it from our workspace.
#B We pass the first subnet found to the module, which then passes it our resource.
#C Root level outputs are displayed when Terraform runs.
```

#### Listing 3.36 Ki Har Line Ki Tafseeli Wazahat

* **`data "aws_vpc" "default" { default = true } #A`**: Yeh read-only data block AWS account mein pehle se maujood default VPC ko talaash karta hai.
* **`data "aws_subnets" "default" { filter { name = "vpc-id" values = [data.aws_vpc.default.id] } } #A`**: Yeh data block us default VPC ke andar maujood tamam subnets ki IDs ki fehrist (`ids`) nikal kar lata hai. Ghaur karo ke ab yeh data lookups reusable module ke andar nahi balkay hamare test workspace mein ho rahe hain.
* **`module "test_instance" { source = "../" subnet_id = data.aws_subnets.default.ids[0] #B }`**: Yeh ek directory peeche (`../`) maujood hamare reusable module ko call karta hai, aur `data.aws_subnets.default.ids` list mein se sab se pehla subnet (`[0]`) utha kar `subnet_id` variable mein pass karta hai.
* **`output "aws_instance_arn" { #C value = module.test_instance.aws_instance_arn }`**: Yeh root-level output hai — jab Terraform run mukammal ho ga toh child module se nikalne wala `aws_instance_arn` seedha terminal screen par print ho ga.

### Test Workspace Ko Chalane Ka Tareeqa

Ab hum bilkul tayyar hain! Apne test workspace (`example` folder) ke andar ja kar:

1. **`terraform init`** chalayein taake yeh folder ek baqaida Terraform workspace mein tabdeel ho jaye (aur AWS provider download ho jaye).
2. **`terraform apply`** chalayein taake execution plan tayyar ho, aur us ka jaiza (**review**) lene ke baad usay apply kar dein.

## 3.8.5 Publishing

Apne module ko mukammal tor par reusable banane ka aakhri qadam yeh hai ke usay kisi aisi jagah **publish** kiya jaye jahan se doosre log aur projects usay aasani se utha (**grab**) sakein. Terraform mukhtalif sources se modules download kar sakta hai — jaise module registries, local filesystems, Git repositories, aur Git hosting platforms maslan **GitHub**, **GitLab**, ya **Bitbucket**. Filhaal hum **GitHub** istemal karein ge kyunke is ke sath shuruat karna bohat aasan hai, jabke Chapter 8 mein hum packages publish karne ki bareekiyon (**nuances**) par tafseeli waqt lagayein ge.

### GitHub Repository Naming Convention Aur Double-Slash (`//`) Syntax

* **Repository Naming Best Practice:** Apne GitHub account mein ek nayi public repository banayein. Module repositories ka naam **`terraform-PROVIDER-NAME`** ke format par rakhna ek behtareen aadat (**best practice**) samjha jata hai, jahan `PROVIDER` us cloud provider ka naam hota hai jis par module markooz hai (maslan `aws`). Hamare case mein, chunke hum aagay chal kar ek hi repository ke andar kayi mukhtalif modules rakhein ge, is liye hum is repository ka naam **`terraform-aws-in-depth`** rakhein ge.
* **Code Push Karna:** Ab apne local computer se apna code GitHub par push karein. Jab tum GitHub par nayi repository banate ho, toh GitHub tumhein local repository upload karne ke commands (`git init`, `git add`, `git commit`, `git remote add origin`, `git push`) khud dikhata hai. Un hidayat par amal karke apna code GitHub par push kar dein.
* **Kisi Bhi Project Se Module Ko Call Karna:** Ab jab ke hamara module publish ho chuka hai, hum usay kisi bhi Terraform project ke andar `module` block ke zariye call aur istemal kar sakte hain. Jab hum `terraform init` chalayein ge, toh Terraform khud-ba-khud us module ko GitHub se download aur install kar le ga.

### Listing 3.37 Using our published module

```hcl
variable "subnet_id" { #A
  type        = string
  description = "The Subnet to launch this resource in."
}

module "my_instance" {
  source        = "github.com/YOU_USERNAME/terraform-aws-in-depth//modules/ec2_instance" #B
  subnet_id     = var.subnet_id #C
  instance_type = "t3.large" #D
}

output "instance_arn" {
  value = module.my_instance.aws_instance_arn
}

#A We previously used the data object to look this up, but it's also common to use variables for things like network settings.
#B Point this at your git repository, and make sure you keep the folder to point at the ec2_instance module. The double slash is used to reference a submodule inside of the repository.
#C We left this as a variable this time so you can set it to any subnet in you the aws region.
#D The instance type is configurable now.
```

#### Listing 3.37 Ki Har Line Ki Tafseeli Wazahat

* **`variable "subnet_id" { type = string description = "The Subnet to launch this resource in." } #A`**: Pichli misal mein hum ne subnet talaash karne ke liye `data` block istemal kiya tha, lekin real-world projects mein network settings (jaise subnet IDs) ko bahir se input `variable` ke zariye lena bhi bohat aam hai.
* **`module "my_instance" {`**: Ek naya module block shuru hota hai jis ka naam `"my_instance"` hai.
* **`source = "[github.com/YOU_USERNAME/terraform-aws-in-depth//modules/ec2_instance](https://github.com/YOU_USERNAME/terraform-aws-in-depth//modules/ec2_instance)" #B`**: Yeh line nihayat ahem hai!
* `[github.com/YOU_USERNAME/terraform-aws-in-depth](https://github.com/YOU_USERNAME/terraform-aws-in-depth)` tumhari GitHub repository ka address hai (jahan `YOU_USERNAME` ki jagah apna GitHub username likha jata hai).
* **Double Slash (`//`) Ka Raaz:** Repository ke naam ke baad lagaya gaya **double slash (`//`)** Terraform ke liye ek khaas isharah (**separator**) hai — yeh Terraform ko batata hai ke yahan Git repository ka root khatam ho gaya hai aur ab is ke aagay (`modules/ec2_instance`) us repository ke **andar maujood ek khaas subdirectory (submodule)** ka rasta shuru ho raha hai! Agar yahan single slash `/` lagayein toh Terraform isay ghalat samajh kar error de deta hai.


* **`subnet_id = var.subnet_id #C`**: Is martaba hum ne isay variable ke tor par chora hai taake tum us AWS region ke kisi bhi custom subnet ki ID pass kar sako.
* **`instance_type = "t3.large" #D`**: Ab instance type mukammal tor par configurable hai — default `"t3.micro"` ke bajaye hum ne yahan ek bari machine `"t3.large"` chuni hai.
* **`output "instance_arn" { value = module.my_instance.aws_instance_arn }`**: Remote module se banne wale instance ka ARN bahir return karta hai.

Agle chapter mein hum yeh seekhein ge ke **operators** aur **functions** ka istemal karke pechida (**complex**) expressions kaise likhe jate hain. Is se tumhein apne inputs par mazeed gehri validations lagane ka tareeqa aaye ga aur tum apne data ko mufeed tareeqon se tabdeel (**transform**) karna seekho ge.

### Modern Standard Ke Mutabiq Mukammal Runnable Example

Aayein Section 3.8 ke poore architecture — yani **ek reusable `ec2_instance` child module** aur **ek `examples/basic` root-level test workspace** — ko modern Terraform standards (`required_version >= 1.5.0`, `hashicorp/aws ~> 5.0`, `us-east-1`, modern `can(regex(...))` validation, aur descriptions) ke mutabiq mukammal tayyar karein taake tum isay LocalStack (`lstk terraform ...`) ya apne AWS account par foran chala kar test kar sako.

#### Step 1: Mukammal Project Directory Structure Banayein

Apne terminal mein `~/terraform-aws-in-depth` repository directory aur us ke andar `modules/ec2_instance` aur `examples/basic` folders banayein:

```bash
mkdir -p ~/terraform-aws-in-depth/modules/ec2_instance ~/terraform-aws-in-depth/examples/basic
```

#### Step 2: Reusable Module Ki Files Banayein (`modules/ec2_instance/`)

**File 1:** `~/terraform-aws-in-depth/modules/ec2_instance/terraform.tf`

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
```

**File 2:** `~/terraform-aws-in-depth/modules/ec2_instance/variables.tf`

```hcl
variable "instance_type" {
  type        = string
  description = "Launch kiye jane wale EC2 instance ki type (CPU aur memory size)"
  default     = "t3.micro"
}

variable "subnet_id" {
  type        = string
  description = "Us VPC Subnet ki ID jis ke andar EC2 instance launch karna hai"

  validation {
    condition     = can(regex("^subnet-[a-z0-9]+$", var.subnet_id))
    error_message = "The subnet_id must match the pattern ^subnet-[a-z0-9]+$."
  }
}
```

**File 3:** `~/terraform-aws-in-depth/modules/ec2_instance/main.tf`

```hcl
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "hello_world" {
  ami           = data.aws_ami.ubuntu.id
  subnet_id     = var.subnet_id
  instance_type = var.instance_type

  tags = {
    Name      = "reusable-ec2-instance"
    ManagedBy = "Terraform"
  }
}
```

**File 4:** `~/terraform-aws-in-depth/modules/ec2_instance/outputs.tf`

```hcl
output "aws_instance_arn" {
  description = "Banaye gaye EC2 instance ka Amazon Resource Name (ARN)"
  value       = aws_instance.hello_world.arn
}

output "aws_instance_ip" {
  description = "EC2 instance ke private network interface ka IP address"
  value       = aws_instance.hello_world.private_ip
}

output "aws_instance" {
  description = "Mukammal EC2 instance resource object"
  value       = aws_instance.hello_world
}
```

#### Step 3: Root-Level Test Workspace Ki Files Banayein (`examples/basic/`)

**File 5:** `~/terraform-aws-in-depth/examples/basic/terraform.tf`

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
```

**File 6:** `~/terraform-aws-in-depth/examples/basic/providers.tf`

```hcl
variable "region" {
  type        = string
  default     = "us-east-1"
  description = "AWS Region jahan connect karke tests chalane hain"
}

provider "aws" {
  region = var.region
}
```

**File 7:** `~/terraform-aws-in-depth/examples/basic/main.tf`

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

module "test_instance" {
  source        = "../../modules/ec2_instance"
  subnet_id     = data.aws_subnets.default.ids[0]
  instance_type = "t3.micro"
}
```

**File 8:** `~/terraform-aws-in-depth/examples/basic/outputs.tf`

```hcl
output "aws_instance_arn" {
  description = "Child module se bahir aane wala EC2 instance ARN"
  value       = module.test_instance.aws_instance_arn
}

output "aws_instance_private_ip" {
  description = "Child module se bahir aane wala EC2 instance private IP"
  value       = module.test_instance.aws_instance_ip
}
```

#### Har File Aur Modern Standard Ki Tafseeli Wazahat

* **`modules/ec2_instance/terraform.tf`:** Child module mein sirf `required_providers` (`hashicorp/aws ~> 5.0`) rakha gaya hai aur koi `provider` block nahi hai — jo Section 3.8.1 ke usool ke mutabiq 100% durust hai.
* **`modules/ec2_instance/variables.tf`:** `subnet_id` par modern `can(regex("^subnet-[a-z0-9]+$", var.subnet_id))` validation lagayi gayi hai jo AWS ki asli lowercase hexadecimal subnet IDs ko check karti hai.
* **`modules/ec2_instance/main.tf`:** Canonical (`099720109477`) ke taza-tareen Ubuntu 22.04 LTS AMI ko `data "aws_ami" "ubuntu"` ke zariye talaash karke `aws_instance.hello_world` create karta hai.
* **`examples/basic/providers.tf`:** Root-level test workspace mein `provider "aws"` aur `var.region` define kiye gaye hain.
* **`examples/basic/main.tf`:** `data.aws_vpc.default` aur `data.aws_subnets.default` ke zariye default subnet dhoond kar `source = "../../modules/ec2_instance"` ko pass karta hai.

#### Step 4: Commands Chalane Ka Tareeqa Aur Console Output

`~/terraform-aws-in-depth/examples/basic` directory mein jayein aur LocalStack (`lstk terraform ...`) ya AWS par yeh commands chalayein:

```bash
cd ~/terraform-aws-in-depth/examples/basic
lstk terraform init
lstk terraform plan -out tfplan
lstk terraform apply tfplan
```

**Expected Console Output:**

```text
Initializing modules...
- test_instance in ../../modules/ec2_instance

Initializing the backend...

Initializing provider plugins...
- Finding hashicorp/aws versions matching "~> 5.0"...
- Installing hashicorp/aws v5.82.2...
- Installed hashicorp/aws v5.82.2

Terraform has been successfully initialized!
module.test_instance.aws_instance.hello_world: Creating...
module.test_instance.aws_instance.hello_world: Creation complete after 3s [id=i-0a9b8c7d6e5f43210]

Apply complete! Resources: 1 added, 0 changed, 0 destroyed.

Outputs:

aws_instance_arn = "arn:aws:ec2:us-east-1:000000000000:instance/i-0a9b8c7d6e5f43210"
aws_instance_private_ip = "172.31.18.42"
```

#### Console Output Ki Line-By-Line Tafseel

* **`Initializing modules... - test_instance in ../../modules/ec2_instance`**: Terraform local path se hamare reusable child module ko load karta hai.
* **`module.test_instance.aws_instance.hello_world: Creation complete after 3s [id=i-...]`**: Root workspace ke default subnet aur Ubuntu AMI ke sath EC2 instance kamyabi se ban jata hai.
* **`Outputs: aws_instance_arn = ...` aur `aws_instance_private_ip = ...**`: Child module ke `outputs.tf` se export kiye gaye attributes root workspace ke terminal par print ho jate hain.

---

## Summary

Is poore Chapter 3 ke nichor aur ahem sabaq ko hum in saat bunyadi nuqaat mein samait sakte hain:

* **Modules Code Sharing Ka Bunyadi Zariya Hain:** Terraform istemal karne wale developers ke darmiyan infrastructure code ko share karne aur dobara istemal karne ka sab se bunyadi tareeqa **modules** hi hain.
* **Input Variables Module Ki Customization Karte Hain:** Input variables (`variable` blocks) module ke andar bahir se data bhej kar us ke kaam karne ke tareeqay (**behavior**) ko tabdeel karne ke liye istemal hote hain — bina module ke asal source code ko chheray.
* **Output Variables Maloomat Bahir Nikalte Hain:** Output variables (`output` blocks) module users ko is baat ki ijazat dete hain ke woh kisi module ke andar banne wale resources ki zaroori maloomat (jaise IDs, ARNs, aur IPs) bahir nikal kar doosre resources ya modules mein dubara istemal kar sakein.
* **Local Variables Andaruni Processing Ke Liye Hote Hain:** Local variables (`locals` blocks) sirf unhi modules ke andar maujood rehte hain jahan unhein banaya jata hai, aur yeh module ke andaruni data aur logic ki processing ke liye istemal hote hain.
* **Har Value Ki Ek Type Hoti Hai:** Terraform mein har value ki koi na koi data type hoti hai, aur input variables ko `type` constraints ke zariye ek khaas type tak mehdood kiya ja sakta hai taake ghalat data shuru mein hi pakra ja sake.
* **Terraform Ki Mukhtalif Data Types:** Terraform ke paas kayi mufeed data types maujood hain, jin mein `strings`, `numbers`, `booleans`, `lists`, `sets`, `tuples`, `objects`, aur `maps` (aur in ke sath `null` aur `any`) shamil hain.
* **Input Variables Par Custom Validation Checks:** `variable` block ke andar `validation` subblocks aur custom logic (`condition` aur `error_message`) laga kar inputs par izafi jaanch partal ki ja sakti hai taake code zyada mazboot aur ghaltiyon se mehfooz rahe.


