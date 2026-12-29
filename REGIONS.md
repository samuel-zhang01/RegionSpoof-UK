# Region codes and test results

**This release has one target, UK `B/A`.** There is no region menu. Changing macOS Language & Region, editing this table or changing the checker does not change the installed extension. The sales code is compiled into [RegionSpoof.cpp](src/RegionSpoof.cpp). The installer and checker also expect the UK value. A different target would require a separately reviewed build, matching installer checks and new testing.

## Observed on the test Mac

| Sales suffix | Market | Flag | What actually happened |
| --- | --- | --- | --- |
| `B/A` | United Kingdom (also associated with Ireland) | **TESTED · UK 1.0.1** | M4 Pro, macOS 27.3.1 (26C91), UK English. After approval and restart, the region was B/A. All three eligibility answers were 4. The local model generated text and Siri AI answered a typed calculation correctly. |
| `LL/A` | United States (also seen in Canada) | **HISTORICAL · other build** | Earlier 1.0.0 reported LL/A. Eligibility recovered after a refresh on 27.2. This older extension also changed country of origin. No equivalent Siri conversation test was recorded. No US binary is included. |
| `CH/A` | Mainland China | **BASELINE · no override** | On 26C91, the original sales code gave GREYMATTER 4 but Siri with App Intents and Foundation Models both returned 2. The model reported deviceNotEligible. This is not a test of a CH build. |

Voice wake, all cloud features, future updates and other hardware remain unverified. The UK result does not establish that Irish units have been tested. A sales code does not change the account country, physical location, service availability or device security.

## Other reported sales suffixes

The following index covers the other entries in the [general Model Regions table](https://theapplewiki.com/wiki/Model_Regions). It includes historical and non-Mac products. Market associations can overlap and change by product and year. Apple does not provide a universal list of valid spoof targets here. **Untested** means no local runtime trial and no claim of Mac compatibility. The product-specific entries at the end are particularly weak evidence for Macs.

The left column is an Apple part-number suffix. The right column includes **ISO country codes** in parentheses. For example, Apple CH/A denotes mainland China (CN), whereas ISO CH means Switzerland. Neither column is a language setting.

| Suffix | Reported markets (ISO) | Test flag |
| --- | --- | --- |
| `A/A` | Canada (CA) | UNTESTED |
| `AA/A` | United Arab Emirates (AE) | UNTESTED |
| `AB/A` | Egypt (EG), Jordan (JO), Saudi Arabia (SA), United Arab Emirates (AE) | UNTESTED |
| `AE/A` | Bahrain (BH), Kuwait (KW), Qatar (QA), Saudi Arabia (SA), United Arab Emirates (AE) | UNTESTED |
| `AH/A` | Bahrain (BH), Kuwait (KW) | UNTESTED |
| `AM/A` | United States (US), Canada (CA) | UNTESTED |
| `BR/A` | Brazil (BR) (Brazilian assembly) | UNTESTED |
| `BZ/A` | Brazil (BR) (Chinese assembly) | UNTESTED |
| `C/A` | Canada (CA) | UNTESTED |
| `CL/A` | Canada (CA), Chile (CL) | UNTESTED |
| `CN/A` | Slovakia (SK) | UNTESTED |
| `CT/A` | Taiwan (TW) | UNTESTED |
| `CZ/A` | Czechia (CZ) | UNTESTED |
| `D/A` | Germany (DE) | UNTESTED |
| `DN/A` | Austria (AT), Germany (DE), Netherlands (NL) | UNTESTED |
| `E/A` | Mexico (MX) | UNTESTED |
| `EE/A` | Estonia (EE) | UNTESTED |
| `F/A` | France (FR) | UNTESTED |
| `FB/A` | France (FR), Luxembourg (LU) | UNTESTED |
| `FD/A` | Austria (AT), Liechtenstein (LI), Switzerland (CH) | UNTESTED |
| `FN/A` | France (FR), Netherlands (NL) | UNTESTED |
| `FS/A` | Finland (FI) | UNTESTED |
| `GR/A` | Greece (GR) | UNTESTED |
| `HB/A` | Israel (IL) | UNTESTED |
| `HN/A` | India (IN) | UNTESTED |
| `HU/A` | Ukraine (UA) | UNTESTED |
| `IP/A` | Italy (IT) | UNTESTED |
| `J/A` | Japan (JP) | UNTESTED |
| `KH/A` | China mainland (CN), South Korea (KR) | UNTESTED |
| `KN/A` | Denmark (DK), Norway (NO), United Kingdom (GB) | UNTESTED |
| `KS/A` | Finland (FI), Sweden (SE) | UNTESTED |
| `LA/A` | Colombia (CO), Ecuador (EC), El Salvador (SV), Guatemala (GT), Honduras (HN), Peru (PE) | UNTESTED |
| `LE/A` | Argentina (AR) | UNTESTED |
| `LP/A` | Poland (PL) | UNTESTED |
| `LT/A` | Lithuania (LT) | UNTESTED |
| `LV/A` | Latvia (LV) | UNTESTED |
| `LW/A` | United States (US) (Watch-specific example) | UNTESTED |
| `LZ/A` | Chile (CL), Paraguay (PY), Uruguay (UY) | UNTESTED |
| `MG/A` | Hungary (HU) | UNTESTED |
| `MO/A` | Macao (MO) (Hong Kong attribution uncertain) | UNTESTED |
| `MY/A` | Malaysia (MY) | UNTESTED |
| `N/A` | Netherlands (NL) | UNTESTED |
| `NF/A` | Belgium (BE), France (FR), Luxembourg (LU), Netherlands (NL) | UNTESTED |
| `PA/A` | Australia (AU), Hong Kong (HK) | UNTESTED |
| `PK/A` | Finland (FI), Poland (PL) | UNTESTED |
| `PL/A` | Poland (PL) | UNTESTED |
| `PM/A` | Poland (PL) | UNTESTED |
| `PO/A` | Portugal (PT) | UNTESTED |
| `PP/A` | Philippines (PH) | UNTESTED |
| `QA/A` | United Arab Emirates (AE) (source incomplete) | UNTESTED |
| `QF/A` | France (FR), Netherlands (NL) | UNTESTED |
| `QL/A` | Italy (IT), Spain (ES), Portugal (PT) | UNTESTED |
| `QN/A` | Denmark (DK), Norway (NO), Sweden (SE), Iceland (IS), United Kingdom (GB), Israel (IL) | UNTESTED |
| `RK/A` | Kazakhstan (KZ) | UNTESTED |
| `RM/A` | Russia (RU), Kazakhstan (KZ) | UNTESTED |
| `RO/A` | Romania (RO) | UNTESTED |
| `RP/A` | Russia (RU) | UNTESTED |
| `RR/A` | Russia (RU) | UNTESTED |
| `RS/A` | Russia (RU) | UNTESTED |
| `RU/A` | Russia (RU) | UNTESTED |
| `SA/A` | Vietnam (VN) (reported on Macs and iPads) | UNTESTED |
| `SE/A` | Serbia (RS) | UNTESTED |
| `SL/A` | Slovakia (SK) | UNTESTED |
| `SO/A` | South Africa (ZA) | UNTESTED |
| `SU/A` | Ukraine (UA) | UNTESTED |
| `T/A` | Italy (IT) | UNTESTED |
| `TA/A` | Taiwan (TW) | UNTESTED |
| `TH/A` | Thailand (TH) | UNTESTED |
| `TU/A` | Türkiye (TR) | UNTESTED |
| `TY/A` | Italy (IT), France (FR), Netherlands (NL) | UNTESTED |
| `UA/A` | Ukraine (UA) | UNTESTED |
| `VC/A` | Canada (CA) | UNTESTED |
| `VN/A` | Vietnam (VN) | UNTESTED |
| `X/A` | Australia (AU), New Zealand (NZ) | UNTESTED |
| `Y/A` | Spain (ES) | UNTESTED |
| `Z/A` | United Arab Emirates (AE), United Kingdom (GB) | UNTESTED |
| `ZA/A` | Singapore (SG), Hong Kong (HK) | UNTESTED |
| `ZD/A` | Germany (DE), Belgium (BE), Luxembourg (LU), Netherlands (NL), Austria (AT), France (FR), Switzerland (CH), Monaco (MC), United Kingdom (GB) | UNTESTED |
| `ZF/A` | France (FR), United Kingdom (GB) | UNTESTED |
| `ZM/A` | France (FR), United Kingdom (GB) | UNTESTED |
| `ZP/A` | Hong Kong (HK), Macao (MO), Australia (AU), Taiwan (TW) | UNTESTED |
| `ZS/A` | United Arab Emirates (AE) | UNTESTED |

### Additional phone-only observations in the reference

These five extra suffixes come from the iPhone 17 Pro table. They have no confirmed Mac mapping here. Overlapping suffixes above retain their general associations.

| Suffix | Reported markets (ISO) | Test flag |
| --- | --- | --- |
| `AF/A` | Armenia (AM), Azerbaijan (AZ), Egypt (EG), Georgia (GE), Iraq (IQ), Kenya (KE), Lebanon (LB), Malta (MT), Moldova (MD), Morocco (MA), Namibia (NA), South Africa (ZA), Ukraine (UA), Uzbekistan (UZ) | UNTESTED |
| `BE/A` | Argentina (AR), Brazil (BR), Chile (CL), Costa Rica (CR), Panama (PA), Peru (PE) | UNTESTED |
| `HX/A` | Bulgaria (BG), Estonia (EE), Greece (GR), Hungary (HU), Latvia (LV), Lithuania (LT), Poland (PL), Romania (RO) | UNTESTED |
| `ID/A` | Indonesia (ID) | UNTESTED |
| `SX/A` | Bosnia & Herzegovina (BA), Croatia (HR), Czechia (CZ), Montenegro (ME), North Macedonia (MK), Serbia (RS), Slovakia (SK), Slovenia (SI) | UNTESTED |

## Recording a result

1. Record the Mac family, macOS build, language and extension version. Omit serial numbers, account details and raw logs.
2. Verify the active region independently of the intended value. Record the loaded extension and the three answers from [Check UK.command](<Check UK.command>). The script's expected label is UK-specific.
3. Record model availability separately. A pending download is inconclusive. Once ready, try a new typed Siri request and check its answer. Record voice activation and cloud tests separately if performed.
4. Repeat after a normal restart before claiming persistence. Include negative outcomes and distinguish a stock device from a modified build.

[Apple feature availability](https://www.apple.com/macos/feature-availability/) · [Market code lookup](https://www.iso.org/obp/ui/) · [Installation and rollback](README.md)
