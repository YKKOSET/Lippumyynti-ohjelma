# TicketGuru -lipunmyyntijärjestelmä


Tiimi Ykköset: <br>
Oksanen Joonis <br>
Paavolainen Arttu <br>
Salminen Sini <br>
Vastamäki Johanna <br>
Vähäkuopus Felix

## Sisällysluettelo

- [Johdanto](#johdanto)
  - [Opintojakso](#opintojakso)
  - [Tilaaja](#tilaaja)
  - [Toteutus- ja toimintaympäristö](#toteutus-ja-toimintaympäristö)
  - [Lopputulos](#lopputulos)
- [Järjestelmän määrittely](#järjestelmän-määrittely)
  - [Käyttäjäroolit](#käyttäjäroolit)
    - [Asiakas](#asiakas)
    - [Lipunmyyjä](#lipunmyyjä)
    - [Lipuntarkastaja](#lipuntarkastaja)
    - [Tapahtumajärjestäjä](#tapahtumajärjestäjä)
  - [Käyttäjätarinat](#käyttäjätarinat)
  - [Käyttötapauskaavio](#käyttötapauskaavio)
- [Käyttöliittymä](#käyttöliittymä)
  - [Alkuperäinen suunnitelma](#alkuperäinen-suunnitelma)
  - [Toteutunut käyttöliittymä](#toteutunut-käyttöliittymä)
- [Tietokanta](#tietokanta)
  - [Tietokantakaavio](#tietokantakaavio)
  - [Tietohakemisto](#tietohakemisto)
- [Tekninen kuvaus](#tekninen-kuvaus)
  - [REST-rajapinnan kuvaus](#rest-rajapinnan-kuvaus)
    - [Yleiskuvaus](#yleiskuvaus)
    - [Arkkitehtuuri](#arkkitehtuuri)
  - [Järjestäjärajapinta](#järjestäjärajapinta)
  - [Tapahtumarajapinta](#tapahtumarajapinta)
  - [Lippurajapinta](#lippurajapinta)
  - [Ostorajapinta](#ostorajapinta)
  - [Tietoturva ja tekniset ratkaisut](#tietoturva-ja-tekniset-ratkaisut)
    - [Käyttäjien tunnistautuminen ja käyttöoikeudet](#käyttäjien-tunnistautuminen-ja-käyttöoikeudet)
- [Testaus](#testaus)
- [Asennustiedot](#asennustiedot)
- [Käynnistys- ja käyttöohje](#käynnistys-ja-käyttöohje)

# Johdanto


## Opintojakso
Tämä projekti on toteutettu Haaga Helian opintojaksolle Ohjelmistoprojekti 1 - SOF005AS3A-3026 syksyllä 2026. Opintojakson tavoitteena on, että opiskelijat toimivat ohjelmistoprojektin kehitystiimin jäsenenä, toteuttavat ohjelmistorajapinnan ja tekevät yhteistyötä tilaajatahon (opettaja) kanssa. Opintojakso kestää 16 viikkoa, jonka aikana ohjelmistoprojekti kehitetään.

## Tilaaja
Projektissa tilaajana on lipputoimisto, joka tilaa tiimiltä lipunmyyntijärjestelmän (TicketGuru). Järjestelmältä halutaan mm:
* Toimisto voi määritellä itse tapahtumat
* Tukevan eri lipputyyppejä (esim. aikuinen, lapsi, eläkeläinen) eri hinnoilla
* Hintoja voidaan muokata ohjelmassa
* Pystytään tarkastella myyntiraporttia ja myyntitapahtumia
* Lipunmyyntipisteessä voidaan tulostaa liput järjestelmän kautta
* Lippuihin tulostetaan tarkistuskoodi
* Mahdollinen verkkokauppa, jotta asiakkaat pystyvät omatoimisesti ostamaan lippuja


## Toteutus- ja toimintaympäristö
Projektin tietokantana toimii SQL ja tietokannan käyttöliittymänä käytämme PostgreSQL:ää. Käytämme projektissa myös REST-ohjelmistorajapintaa Back end ja Front end -osien välillä. Ohjelmiston kehitettämiseen käytetään Spring Boot -sovelluskehystä. Front end tekniikkana toimii React.
Julkaisemme lopputuloksen toimimaan verkkosivulla.


## Lopputulos
Lopputuloksena projektille on tilaajan toiveiden mukainen tuote, jota voi käyttää tietokoneella.

<!-- Johdantoon kirjoitetaan lyhyt, ytimekäs kuvaus siitä, mikä on projektin aihe,
kuka on asiakas (käyttäjä), mitä hän haluaa ja saa järjestelmältä, mitä
tekniikoita käytetään ja mitä konkreettisesti on valmiina, kun projekti päättyy.

-   Järjestelmän tarkoitus ja tiivis kuvaus siitä, mistä on kyse ja kenelle järjestelmä on tarkoitettu.
-   Toteutus- ja toimintaympäristö lyhyesti:  
    -   Palvelinpuolen ratkaisut ja teknologiat (esim. palvelinteknologia, mikä tietokantajärjestelmä on käytössä)
    -   Käyttöliittymäratkaisut ja teknologiat (esim. päätelaitteet: puhelin,
    täppäri, desktop)
-->
<br>
<br>

# Järjestelmän määrittely
Järjestelmän määrittely kuvaa käyttäjän näkökulmasta järjestelmän keskeiset toiminnot. Käyttäjäroolit määrittelevät järjestelmää käyttävät ryhmät, ja käyttäjätarinat listaa erilaisia käyttötapauksia. Käyttötapauskaavio esittää keskeiset toiminteet järjestelmälle, jakaen ne käyttäjien vastuiden mukaisesti: mitä eri toiminteita eri käyttäjäryhmät järjestelmällä tekevät.

## Käyttäjäroolit

### Asiakas
Henkilö joka voi ostaa lipun haluamaansa tapahtumaan lipiunmyyntipisteestä tai verkkokaupasta.

Roolin käyttötapaukset:
* Tapahtumien selaaminen
* Lipun ostaminen
* Lipputyypin valinta
* Maksaminen
* Digitaalisen lipun vastaanottaminen
* Lipun palautus/vaihto

### Lipunmyyjä
Lipputoimiston työntekijä, joka myy ja hallinnoi lippuja asiakkaille. Järjestelmän operatiivinen käyttäjä.

Roolin käyttötapaukset:
* Lippujen myynti
* Lippujen tulostaminen
* Tapahtumien ja hintojen hallinta
* Myyntiraporttien tarkastelu

### Lipuntarkastaja
Tapahtuman ovella työskentelevä henkilö, joka tarkistaa asiakkaiden liput sisäänpääsyn yhteydessä.

Roolin käyttötapaukset:
* Lipun koodin lukeminen
* Lipun aitouden ja voimassaolon tarkistaminen
* Lippujen merkitseminen käytetyiksi

### Tapahtumajärjestäjä
Tapahtuman järjestäjä, joka on kiinnostunut oman tapahtumansa tiedoista ja myyntiraportista.

Roolin käyttötapaukset:
* Tapahtuman tietojen ja myyntitilastojen tarkastelu (kävijämäärät, myytyjen lippujen määrät ja tuotot)

<br>

## Käyttäjätarinat

### Vaihe 1: Perusta

#### Tarina 8: Tapahtuman tietojen ja hintojen hallinta
Lipputoimiston työntekijä saa tiedon, että tapahtumajärjestäjä on muuttanut tulevan tapahtuman lippujen hintoja. Aikuisten lipun hinta nousee 20 eurosta 25 euroon ja lasten lipun hinta 10 eurosta 12 euroon. Työntekijä kirjautuu lipunmyyntijärjestelmään ja päivittää tapahtuman hinnat sekä muut tarvittavat tapahtumatiedot. Järjestelmä tallentaa muutokset, minkä jälkeen asiakkaat näkevät verkkokaupassa uudet hinnat ja järjestelmä laskee ostoksen loppusumman niiden perusteella.


### Vaihe 2: Ydinvirta

#### Tarina 7: Lipun ostaminen verkosta
Asiakas haluaa ostaa lipun tulevana viikonloppuna järjestettävään tapahtumaan. Hän avaa lipputoimiston verkkosivut ja valitsee haluamansa tapahtuman sekä näytöksestä vapaan paikan. Asiakas valitsee aikuisten lipun, maksaa ostoksen verkkopankissa ja saa onnistuneen maksun jälkeen sähköpostiinsa vahvistuksen sekä digitaalisen lipun. Lipussa näkyvät tapahtuman tiedot ja yksilöllinen koodi, jonka hän voi näyttää puhelimestaan tapahtuman ovella. Asiakkaan ei näin tarvitse käydä lipunmyyntipisteellä tai tulostaa lippua etukäteen.

#### Tarina 3: Lipun tulostus
Lipunmyyjänä haluan, että jokaiselle myydylle lipulle tulostuu automaattisesti fyysinen lippu, jossa näkyy tapahtuman tiedot sekä yksilöllinen, helposti luettava koodi, jotta asiakas saa mukaansa toimivan pääsylipun heti oston yhteydessä. Tulostuksen tulisi onnistua sekä ennakkomyynnissä että tapahtumapäivänä ovella tapahtuvassa myynnissä. Haluan myös, että tulostusvirheen sattuessa lippua voidaan tulostaa uudelleen ilman, että asiakkaalta veloitetaan kahdesti tai että järjestelmään syntyy virheellisiä kaksoiskappaleita samasta lipusta.

#### Tarina 4: Lipun tarkastus ovella
Ovella työskentelevänä henkilönä haluan lukea lipussa olevan koodin järjestelmän avulla, jotta näen välittömästi, onko lippu aito, oikeaan tapahtumaan kuuluva ja vielä käyttämätön. Kun lippu todetaan kelvolliseksi, haluan pystyä merkitsemään sen käytetyksi yhdellä toiminnolla, jotta samaa lippua ei voida käyttää uudelleen sisäänpääsyyn. Mikäli lippu on jo käytetty tai virheellinen, haluan järjestelmän ilmoittavan siitä selkeästi, jotta voin estää asiakkaan pääsyn ja toimia tilanteen vaatimalla tavalla.

#### Tarina 1: Saman päivän esitys
Kaverukset Christian ja Laura haluavat mennä Teatterin Aave -esitykseen perjantaina. Perjantaina heidän saapuessaan lipunmyynnille myyjä kertoo, että päivä on loppuunmyyty eikä lippuja kyseiselle päivälle enää ole. Myyjä kertoo, että ensi viikon lauantaina on vielä paikkoja jäljellä. Kaverukset ostavat liput lauantain esitykseen jotka saavat heti tulostettuna, ja joutuvat keksimään muuta tekemistä illalleen. <br>
Seuraavana lauantaina Christian ja Laura saapuvat ajallaan esitykseen. Ovella valvoja tarkistaa liput, ja merkitsee ne käytetyksi kavereiden mennessä sisään.


### Vaihe 3: Eheys

#### Tarina 5: Tungos ja tuplaliput
Lipputoimisto sai ison tapahtumajärjestäjän asiakkaakseen. Tapahtuman suosio yllätti ja liput myytiin hetkessä loppuun. Ongelmaksi koitui, ettei myydyt liput päivittyneet reaaliajassa eri lipunmyyntipisteisiin, jolloin tapahtumaan myytiin liikaa lippuja. Seurauksena tilojen enimmäismäärä ylittyi. Tapahtuma sai huonoa palautetta tungoksesta, josta seurasi muitakin käytännön ongelmia. Lisäksi asiakkaille oli tulostunut tuplalippuja samoilla sarjanumeroilla. Osa asiakkaista ei päässyt paikalle ja he myivät alkuperäisiä lippujaan yksityisesti eteenpäin ennen tapahtumaa. Tapahtumapäivänä ovella oli paljon selvittelyä, oliko eteenpäin myydyt liput väärennettyjä vai alkuperäisiä ”tuplalippuja”. Tämä hidasti kaikkien sisäänpääsyä sekä lisäsi pahaa mieltä ja mainehaittaa lipputoimistolle.

### Vaihe 4: Tuki

#### Tarina 9: Aiemman ostoksen etsiminen
Lipunmyyjä saa asiakkaalta kyselyn aikaisemmin ostetusta lipusta. Asiakas ei löydä lippuaan eikä muista, milloin ostos on tehty. Lipunmyyjä etsii järjestelmästä asiakkaan ostoksen esim. tietyn tapahtuman ostotietojen perusteella. Järjestelmä näyttää löydetyn ostoksen tiedot, jolloin myyjä voi tarkistaa lipun tilanteen ja tarvittaessa auttaa asiakasta.

#### Tarina 6: Peruutusoikeus
Asiakas on ostanut lipun tapahtumaan Syysyö Sastamalassa. Alkusyksystä hän kuitenkin loukkaantuu tapaturmaisesti. Saattajan avustamana sekä raajat kipsattuna hän lähtee käymään lipunmyyntipisteellä, koska he eivät löydä mahdollisuutta asioida netin kautta, eikä puhelimitsekaan oikein osattu auttaa, että mitä lipun kanssa voisi nyt tehdä. Asiakas näyttää lipunmyyntipisteellä lääkärintodistuksen sekä ostamansa paperisen lipun. Hän toivoisi, että saisi lippua vastaan rahat takaisin taikka vaihtaa lipun toiseen, myöhemmin tulevaan tapahtumaan. Lipunmyyntipisteellä henkilökunta ei oikein tiedä miten lipun kanssa kuuluisi toimia, kun ei ole lipunmyyntijärjestelmääkään, jonne voisi kirjata lipun palautuneeksi. Lopulta he ottavat lipun kuitenkin takaisin myyntiin ja antavat samanhintaisen, tulevan tapahtuman lipun tilalle. He pahoittelevat, että asiakas joutui asian vuoksi tulemaan fyysisesti paikan päälle. Asiakas on tyytyväinen, että asia hoitui parhain päin, mutta olisi halunnut mieluummin asioida verkossa.


### Vaihe 5: Raportointi

#### Tarina 10: Tapahtuman tietojen seuranta
Tapahtumajärjestäjä haluaa nähdä, kuinka paljon tapahtumaan on vielä vapaita paikkoja ja kuinka monta lippua on jo myyty. Hän pääsee katsomaan näitä tilastoja tapahtumajärjestäjälle jaetun linkin kautta. Linkin kautta avautuu näkymä järjestelmän tietoihin kyseisestä tapahtumasta ja siihen liittyvistä tilastoista. Tapahtumajärjestäjä on tyytyväinen toiminnallisuuteen, koska hän pääsee tutkimaan ajankohtaista dataa.

#### Tarina 2: Tapahtuman kannattavuus
Erään tapahtumahallin omistaja pohtii, kannattaako Kuukauden Kirja -tapahtumaa järjestää enää. Päätöksensä tueksi hän haluaa tietää, kuinka monta kävijää edellisessä tapahtumassa on ollut ja kuinka paljon tapahtuma on tienannut, jotta voi verrata niitä tapahtuman järjestämisestä aiheutuviin kuluihin. <br>
Omistaja ottaa yhteyttä lipputoimistoon jonka kautta liput myydään ja tahtoo tietää tapahtuman tilastot. Lipputoimiston työntekijä selvittää järjestelmästään Kuukauden kirja -tapahtumaan myytyjen lippujen myyntiraportin ja osaa kertoa, että tapahtumaan ostettiin 314 aikuisten lippua ja 42 lasten lippua. Näin ollen tuottoja oli yhteensä 4020 euroa. Tämän perusteella omistaja voi pohtia, kannattaako tapahtumaa enää järjestää vai olisiko mahdollista lisätä tapahtuman houkuttelevuutta.

## Käyttötapauskaavio

![Käyttötapauskaavio](./kuvat/kayttotapauskaavio.png)


<!-- Määrittelyssä järjestelmää tarkastellaan käyttäjän näkökulmasta. Järjestelmän
toiminnot hahmotellaan käyttötapausten tai käyttäjätarinoiden kautta, ja kuvataan järjestelmän
käyttäjäryhmät.

-   Lyhyt kuvaus käyttäjäryhmistä (rooleista)
-   Käyttäjäroolit ja roolien tarvitsemat toiminnot, esim. käyttötapauskaaviona
    (use case diagram) tai käyttäjätarinoina.
-   Lyhyt kuvaus käyttötapauksista tai käyttäjätarinat

Kuvauksissa kannattaa harkita, mikä on toteuttajalle ja asiakkaalle oleellista
tietoa ja keskittyä siihen.  -->

 

# Käyttöliittymä

## Alkuperäinen suunnitelma

![Käyttöliittymäkaavio](./kuvat/kayttoliittyma.png)


## Toteutunut käyttöliittymä

Käyttöliittymä on toteutettu React-sovelluksena (Vite, React Router ja MUI-komponenttikirjasto, CSS). Ohjelmointikielenä pääasiassa JavaScript. Käyttöliittymä kommunikoi taustajärjestelmän REST-rajapinnan kanssa Basic-tunnistautumisella. Tunnukset luetaan ympäristömuuttujista `VITE_LIPPU_USER` ja `VITE_LIPPU_PASSWORD`.

### Näkymät ja siirtymät:

<!-- ```text
              Kirjautumissivu
                  |
              Etusivu (hampurilaisvalikosta, TicketGuru)
                  │
   ┌──────────────┼───────────────┐──────────┐
   ▼              ▼               ▼          ▼
Etusivu (/)   Myynti (/myynti)  Tarkistus (/tarkistus) 
   │              ▲
   └─ "Myy lippuja" (valitun tapahtuman tiedot mukana)

Tuntematon osoite → Virhe-näkymä
``` -->

![Näytöt](./kuvat/nakymat_ja_siirtymat.png)


### Valikko

Sivun yläreunassa on palkki, jossa on TicketGuru-nimi ja hampurilaisvalikko. Valikosta pääsee näkymiin Etusivu, Tarkistus ja Myynti.

### Kirjautuminen (`/*`)
Sovellusta ei pääse käyttämään, ellei ole kirjautunut sisään. Mikään verkko-osoite ei toimi, vaan käyttäjälle näytetään kirjautumisnäkymä kunnes käyttäjä on kirjautunut sisään. Tämän jälkeen käyttäjä ohjataan siihen verkko-osoitteeseen jossa hän oli.

### Etusivu (`/`)

Etusivulla listataan kaikki tapahtumat tapahtumakortteina. Kortissa näkyvät tapahtuman tulevat esityskerrat (aika, paikka, osoite, postinumero ja enimmäisosallistujamäärä). Hakukenttä "Hae tapahtumaa nimellä" suodattaa tapahtumia kirjoittaessa. Jos hakua vastaavia tapahtumia ei ole, näytetään teksti "Ei tapahtumia.".

### Myynti (`/myynti`)

Myyntinäkymä lippujen myyntiin:

- Tapahtuma- ja Esityskerta-pudotusvalikoilla rajataan näytettävät liput. "Poista valinnat" -painike tyhjentää rajaukset.
- Esityskerran liput näytetään lippukortteina (aika, tapahtuman nimi, lipputyyppi, sarjanumero ja hinta). Lipun voi lisätä myyntilistalle "Myy lippu" -painikkeella. Jo myyty lippu on merkitty myydyksi eikä sitä voi lisätä uudelleen.
- Yhteenvetorivillä näkyy rajauksen mukainen myytyjen lippujen määrä, kokonaismäärä ja myyntisumma.
- Myyntilista kokoaa valitut liput ja näyttää yhteissumman. Lipun voi poistaa listalta "Poista"-painikkeella.
- "Suorita maksu" merkitsee listan liput ostetuiksi (`PATCH /api/liput/{id}/ostettu`) ja tallentaa ostotapahtuman (`POST /api/ostot`), johon tulee yksi ostorivi jokaista lippua kohden. Jos jonkin lipun käsittely epäonnistuu, se jää myyntilistalle ja virhe näytetään.
- "Osto historia" avaa ikkunan, jossa listataan tehdyt ostotapahtumat (`GET /api/ostot`).
- "Palauta kaikki ostamattomiksi" palauttaa kaikki ladatut ostetut liput takaisin myyntiin (`PATCH /api/liput/{id}/ostamaton`). Toiminto kysyy ensin vahvistuksen.

### Tarkistus (`/tarkistus`)

Tarkistusnäkymä on lipuntarkastajan työkalu ovella. Käyttäjä kirjoittaa tai liittää lipun sarjanumeron (36 merkkiä, UUID) hakukenttään, ja haku tehdään automaattisesti, kun sarjanumero on täysi.

- Jos lippu löytyy, kentän alle tulee teksti "Lippu löytyi!" ja näkyviin lippukortti (esitysaika, sarjanumero, lipputyyppi ja hinta).
- Jos lippua ei löydy, näytetään "Lippua ei löytynyt". Muu virhe näytetään tekstillä "Haku epäonnistui".
- Lippukortin kytkimellä lippu merkitään käytetyksi (punainen, KÄYTETTY) tai käyttämättömäksi (vihreä, KÄYTTÄMÄTÖN). Muutos tallentuu heti rajapintaan (`PATCH /api/liput/{id}/kaytetty` tai `/kayttamaton`) ja onnistumisesta näytetään ilmoitus "Tiedot tallennettu!". Jos tallennus epäonnistuu, kytkin palautuu edelliseen tilaan ja näytetään virheilmoitus.

### Myyntiraportti (`/myyntiraportti`)
Myyntiraportti näyttää myyntihistorian tapahtumakohtaisesti. Jokaisen tapahtuman alla on eritelty myyntitapahtuman ajankohta, kokonaismyyntihinta ja myytyjen lippujen määrä lippukategorioittain. Lisäksi raportissa on nähtävillä myös myytyjen lippujen sarjanumerot.

### Lisää tapahtuma (`/lisaatapahtuma`)
Avaa lomakkeen, jolla tapahtumia voi tallentaa tietokantaan. Tapahtumaa tallennettaessa voidaan antaa:
<ol>
<li> Järjestäjän tiedot <br>
Järjestäjän tietojen antaminen on vapaaehtoista. Järjestäjän tiedot voidaan hakea joko valmiina tietokannassa olevien järjestäjien perusteella ("valitse järjestäjä") tai luoda uuden järjestäjän ("luo uusi järjestäjä" -painike).
<li> Tapahtuman tiedot <br>
Valitsemalla olemassa oleva tapahtuma pääsee lisäämään valitulle tapahtumalle uusia esityskertoja. Valitsemalla "luo uusi tapahtuma" annetaan uudelle tapahtumalle nimi.
<li> Esityskerrat <br>
Esityskerralle annetaan paikka, katuosoite, postinumero, postitoimipaikka, maksimiosallistujat ja alkuaika. Näistä vain alkuaika on pakollinen esityskerran lisäämiseksi tietokantaan. Painamalla painiketta "lisää esityskerta" tietokantaan voidaan tallettaa kerralla tapahtumalle useampi esityskerta.
</ol>

### Virhenäkymä

Jos käyttäjä siirtyy osoitteeseen, jota ei ole, näytetään teksti "Kyseistä sivua ei ole".

<br>

# Tietokanta
## Tietokantakaavio

![Relaatiomalli](./kuvat/relaatiomalli_090926.png)

## Tietohakemisto

> ### _Lipputyyppi_
> _Lipputyyppi-taulu sisältää eri lipputyypit, kuten peruslippu, eläkeläinen, lastenlippu, opiskelija... Yhdellä lipulla voi olla vain yksi lipputyyppi, mutta yhdellä lipputyypillä voi olla monta eri lippua._
>
> Kenttä | Tyyppi | Kuvaus
> ------ | ------ | ------
> Tyyppi_id | int PK (identity) | Lipputyypin id
> Nimi | varchar(100) |  Lipputyypin nimi (Peruslippu, lastenlippu..)

> ### _Lippu_
> _Lippu-taulu sisältää liput esityskerroille. Yhdellä lipulla voi olla vain yksi esityskerta, mutta esityskerralla on monta erilaista lippua. Lipun tunniste on järjestelmän generoima UUID, joka toimii lipun sarjanumerona ja QR-koodin sisältönä._
>
> Kenttä | Tyyppi | Kuvaus
> ------ | ------ | ------
> Tark_nro | UUID PK (generoitu) | Lipun yksilöivä sarjanumero (tarkistusnumero)
> Esityskerta_id | int FK |  Mihin esityskertaan lippu on
> Lipputyyppi_id | int FK | Mikä lipputyyppi lippu on
> Hinta | numeric(10,2) | Lipun kappalehinta
> Kaytetty | boolean | Onko lippu käytetty (merkitään tarkastuksessa)
> Ostettu | boolean | Onko lippu myyty asiakkaalle

> ### _Ostorivi_
> _Ostorivi-taulu yhdistää ostetut liput ja ostotapahtuman. Ostorivillä voi olla monta eri lippua, mutta yhdellä lipulla voi olla vain yksi ostorivi, eli ostokerta._
>
> Kenttä | Tyyppi | Kuvaus
> ------ | ------ | ------
> Ostorivi_id | int PK (identity) | Ostorivin id
> Kuitti_id | int FK |  Mihin ostoon ostorivi kuuluu
> Tarknro_id | int FK | Mikä lippu on ostettu
> Myyntihinta | numeric(10,2) | Lipun toteutunut (kappale)hinta

> ### _Osto_
> _Osto-taulu vastaa asiakkaan kuittia, eli yhtä ostotapahtumaa. Yhdellä ostolla voi olla monta ostoriviä, mutta yksi ostorivi voi kuulua vain yhteen ostotapahtumaan._
>
> Kenttä | Tyyppi | Kuvaus
> ------ | ------ | ------
> Kuitti_id | int PK (identity) | Kuitin id
> Asiakas_id | int FK |  Kuka oli ostaja
> Ostoaika | timestamp | Milloin ostettiin: pvm ja klo
> Kokonaishinta | numeric(10,2) | Oston kokonaishinta

> ### _Asiakas_
> _Asiakas-taulu on valmiiksi luotu luokka jatkokehitystä ajatellen. Asiakkaalla voi olla monta ostoa, mutta yhdellä ostolla voi olla vain yksi asiakas/ostaja._
>
> Kenttä | Tyyppi | Kuvaus
> ------ | ------ | ------
> Asiakas_id | int PK (identity) | Asiakkaan id
> Etunimi | varchar(50) |  Asiakkaan etunimi
> Sukunimi | varchar(100) |  Asiakkaan sukunimi
> Sähköposti | varchar(300) | Asiakkaan sähköpostiosoite
> Puhelin | varchar(20) | Asiakkaan puhelinnumero

> ### _Jarjestaja_
> _Jarjestaja-taulu sisältää tapahtuman yhteyshenkilön. Tarkoituksena on, että yhdellä tapahtumalla on vain yksi päävastuuhenkilö/järjestäjä. Järjestäjällä voi olla monta tapahtumaa._
>
> Kenttä | Tyyppi | Kuvaus
> ------ | ------ | ------
> Jarjestaja_id | int PK (identity) | Järjestäjän id
> Etunimi | varchar(50) |  Järjestäjän etunimi
> Sukunimi | varchar(100) |  Järjestäjän sukunimi
> Sähköposti | varchar(300) | Järjestäjän sähköpostiosoite
> Puhelin | varchar(20) | Järjestäjän puhelinnumero

> ### _Tapahtuma_
> _Tapahtuma-taulu sisältää tapahtuman tiedot. Yhdellä tapahtumalla voi olla monta esityskertaa, mutta yksi esityskerta voi kuulua vain yhteen tapahtumaan._
>
> Kenttä | Tyyppi | Kuvaus
> ------ | ------ | ------
> Tapahtuma_id | int PK (identity) | Tapahtuman id
> Nimi | varchar(200) |  Tapahtuman nimi
> Jarjestaja_id | int FK |  Tapahtuman järjestäjä

> ### _Esityskerta_
> _Esityskerta-taulu sisältää tapahtuman yhden esityksen sekä sen tapahtumapaikan, max. osallistujamäärän ja alkamisajan. Yksi esitys voi tapahtua vain yhdessä paikassa, mutta yhdellä paikalla voi olla monta esityskertaa._
>
> Kenttä | Tyyppi | Kuvaus
> ------ | ------ | ------
> Esitys_id | int PK (identity) | Esityskerran id
> Paikka_id | int FK |  Missä esitys järjestetään
> Tapahtuma_id | int FK |  Mihin tapahtumaan esityskerta kuuluu
> MaxOsallistujat | int | Esityksen maksimi osallistujamäärä
> Alkuaika | timestamp | Mikä päivä ja mihin aikaan esitys alkaa

> ### _Paikka_
> _Paikka-taulu sisältää esityskerran tapahtumapaikan osoitetietoineen._
>
> Kenttä | Tyyppi | Kuvaus
> ------ | ------ | ------
> Paikka_id | int PK (identity) | Paikan id
> Nimi | varchar(200) |  Paikan nimi
> Katuosoite | varchar(100) |  Paikan katuosoite
> Postinumero | varchar(5) FK | Paikan postinumero

> ### _Postinumero_
> _Postinumero-taulu sisältää postinumerolla löytyvän postitoimipaikan. Yhdellä postinumerolla on vain yksi postitoimipaikka. Yhdellä postitoimipaikalla voi olla monta postinumeroa._
>
> Kenttä | Tyyppi | Kuvaus
> ------ | ------ | ------
> Postinumero | varchar(5) PK | Yksilöivä postinumero
> Postitoimipaikka | varchar(50) |  Postitoimipaikan nimi


<!--
Järjestelmään säilöttävä ja siinä käsiteltävät tiedot ja niiden väliset suhteet
kuvataan käsitekaaviolla. Käsitemalliin sisältyy myös taulujen välisten viiteyhteyksien ja avainten
määritykset. Tietokanta kuvataan käyttäen jotain kuvausmenetelmää, joko ER-kaaviota ja UML-luokkakaaviota.

Lisäksi kukin järjestelmän tietoelementti ja sen attribuutit kuvataan
tietohakemistossa. Tietohakemisto tarkoittaa yksinkertaisesti vain jokaisen elementin (taulun) ja niiden
attribuuttien (kentät/sarakkeet) listausta ja lyhyttä kuvausta esim. tähän tyyliin:

> ### _Tilit_
> _Tilit-taulu sisältää käyttäjätilit. Käyttäjällä voi olla monta tiliä. Tili kuuluu aina vain yhdelle käyttäjälle._
>
> Kenttä | Tyyppi | Kuvaus
> ------ | ------ | ------
> id | int PK | Tilin id
> nimimerkki | varchar(30) |  Tilin nimimerkki
> avatar | int FK | Tilin avatar, viittaus [avatar](#Avatar)-tauluun
> kayttaja | int FK | Viittaus käyttäjään [käyttäjä](#Kayttaja)-taulussa -->

<br>
<br>

# Tekninen kuvaus

## REST-rajapinnan kuvaus

### Yleiskuvaus

TicketGuru-järjestelmän REST-rajapinta on toteutettu Java-ohjelmointikielellä käyttäen Spring Boot -sovelluskehystä. Rajapinnan tehtävänä on tarjota käyttöliittymälle ja mahdollisille ulkoisille järjestelmille pääsy tapahtuma- ja järjestäjätietoihin HTTP-protokollan välityksellä.

Rajapinta noudattaa REST-arkkitehtuurityyliä, jossa resurssit esitetään URL-osoitteina ja operaatioiden suorittamiseen käytetään HTTP-metodeja (GET, POST, PUT ja DELETE). Tietojen vaihto tapahtuu JSON-muodossa.

Tietojen tallennus toteutetaan SQL-tietokantaan Spring Data JPA -kirjaston avulla. Controller-luokat vastaanottavat HTTP-pyynnöt ja välittävät tietokantaoperaatiot repository-kerrokselle.

### Arkkitehtuuri

```text
Käyttäjä / selain
        │
        │ HTTP / HTTPS
        ▼
Spring Boot REST API
        │
        │ Spring Data JPA
        ▼
SQL-tietokanta
```

Rajapinnan toteutuksessa käytetään seuraavia teknologioita:

- Java
- Spring Boot
- Spring Web
- Spring Data JPA
- SQL-tietokanta
- Maven

---

### Järjestäjärajapinta

#### Perusosoite

```http
/ticketguru/jarjestajat
```

Järjestäjärajapinnan avulla voidaan hakea, lisätä ja yksittäistapauksissa hakea järjestäjätietoja tietokannasta.

---

#### Hae kaikki järjestäjät

Palauttaa kaikki järjestelmään tallennetut järjestäjät.

##### **Pyyntö**

```http
GET /ticketguru/jarjestajat
```

##### **Esimerkkivastaus**

```json
[
  {
    "etunimi": "Matti",
    "sukunimi": "Halminen",
    "sahkoposti": "matin@kukat.fi",
    "puhelin": "0401234567"
  },
  {
    "etunimi": "Tom",
    "sukunimi": "Aatti",
    "sahkoposti": "tom.aatti@gmail.com",
    "puhelin": "0407654321"
  },
  {
    "etunimi": "Naami",
    "sukunimi": "Puronen",
    "sahkoposti": "NewKirjailijaliitto@liitto.fi",
    "puhelin": "0501234567"
  }
]
```

##### **Toteutus**

```java
@GetMapping
public List<Jarjestaja> getAlljarjestajat()
```

---
#### Hae yksittäinen järjestäjä

Palauttaa yhden järjestäjän tunnisteen perusteella.

##### **Pyyntö**

```http
GET /ticketguru/jarjestajat/{id}
```

##### **Esimerkki**

```http
GET /ticketguru/jarjestajat/1
```

##### **Esimerkkivastaus**

```json
{
  "etunimi": "Matti",
  "sukunimi": "Halminen",
  "sahkoposti": "matin@kukat.fi",
  "puhelin": "0401234567"
}
```

<br>

---

#### Lisää uusi järjestäjä

Tallentaa uuden järjestäjän tietokantaan.

##### **Pyyntö**

```http
POST /ticketguru/jarjestajat
```

##### **Pyynnön sisältö**

```json
{
  "nimi": "Rock Events Oy"
}
```

##### **Esimerkkivastaus**

```json
{
  "id": 3,
  "nimi": "Rock Events Oy"
}
```

##### **Toteutus**

```java
@PostMapping
public Jarjestaja addJarjestaja(
        @RequestBody Jarjestaja uusiJarjestaja)
```

<br>

---

### Tapahtumarajapinta

#### Perusosoite

```http
/ticketguru/tapahtumat
```

Tapahtumarajapinta tarjoaa toiminnot tapahtumien hakemiseen, päivittämiseen ja poistamiseen.

---

#### Hae kaikki tapahtumat

Palauttaa kaikki tietokannassa olevat tapahtumat.

##### **Pyyntö**

```http
GET /ticketguru/tapahtumat
```

##### **Esimerkkivastaus**

```json
[
  {
    "nimi": "Keikkakeidas",
    "esityskerrat": [],
    "id": 1,
    "jarjestaja": null
  },
  {
    "nimi": "Teatterin Aave",
    "esityskerrat": [],
    "id": 2,
    "jarjestaja": null
  },
  {
    "nimi": "Vantaan kirjamessut",
    "esityskerrat": [],
    "id": 3,
    "jarjestaja": null
  }
]
```

##### **Toteutus**

```java
@GetMapping
public List<Tapahtuma> getAllTapahtumat()
```


#### Hae yksittäinen tapahtuma

Palauttaa yhden tapahtuman tunnisteen perusteella.

##### **Pyyntö**

```http
GET /ticketguru/tapahtumat/{id}
```

##### **Esimerkki**

```http
GET /ticketguru/tapahtumat/1
```

##### **Esimerkkivastaus**

```json
{
  "nimi": "Keikkakeidas",
  "esityskerrat": [],
  "id": 1,
  "jarjestaja": null
}
```
<br>

---

#### Hae tapahtuman kaikki liput

Palauttaa tapahtuman kaikki liput ryhmiteltynä esityskerroittain. Vastaus on JSON-olio, jossa avaimena on esityskerran id ja arvona kyseisen esityskerran liput.

##### **Pyyntö**

```http
GET /api/tapahtumat/{id}/liput
```

##### **Esimerkki**

```http
GET /api/tapahtumat/2/liput
```

##### **Esimerkkivastaus**

```json
{
  "4": [
    {
      "id": "5bc04a8b-c2ee-4337-95f8-ac9846fe3151",
      "hinta": 10,
      "kaytetty": false,
      "ostettu": false,
      "lipputyyppi": { "id_": 1, "nimi_": "Lastenlippu" },
      "esityskerta": { "id": 4, "alkuaika": "2026-12-12T13:00:00.000+00:00", "maxOsallistujat": 100, "paikka": null }
    }
  ],
  "5": []
}
```

Jos tapahtumaa ei löydy annetulla tunnisteella, vastaus on tyhjä (`null`).

##### **Toteutus**

```java
@GetMapping("/{id}/liput")
public Map<Long, List<Lippu>> getLiputByTapahtuma(@PathVariable Long id)
```

<br>

---

#### Hae esityskerran kaikki liput

Palauttaa yhden tapahtuman yhden esityskerran kaikki liput listana. Käyttöliittymän myyntinäkymä hakee liput tällä rajapinnalla jokaiselle esityskerralle.

##### **Pyyntö**

```http
GET /api/tapahtumat/{tapahtumaId}/{esityskertaId}/liput
```

##### **Esimerkki**

```http
GET /api/tapahtumat/2/4/liput
```

##### **Esimerkkivastaus**

```json
[
  {
    "id": "5bc04a8b-c2ee-4337-95f8-ac9846fe3151",
    "hinta": 10,
    "kaytetty": false,
    "ostettu": false,
    "lipputyyppi": { "id_": 1, "nimi_": "Lastenlippu" },
    "esityskerta": { "id": 4, "alkuaika": "2026-12-12T13:00:00.000+00:00", "maxOsallistujat": 100, "paikka": null }
  }
]
```

Lippu palautetaan vain, jos esityskerta kuuluu annettuun tapahtumaan. Muussa tapauksessa palautetaan tyhjä lista.

##### **Toteutus**

```java
@GetMapping("/{tapahtumaId}/{esityskertaId}/liput")
public List<Lippu> getLiputByEsityskerta(
        @PathVariable Long tapahtumaId,
        @PathVariable Long esityskertaId)
```
<br>

-----

#### Päivitä tapahtuma

Päivittää olemassa olevan tapahtuman tiedot.

##### **Pyyntö**

```http
PUT /ticketguru/tapahtumat/{id}
```

##### **Esimerkki**

```http
PUT /ticketguru/tapahtumat/1
```

##### **Pyynnön sisältö**

```json
{
  "nimi": "Summer Festival 2025"
}
```

##### **Esimerkkivastaus**

```json
{
  "nimi": "Summer Festival 2025",
  "id": 1
}
```

##### **Toteutus**

```java
@PutMapping("/{id}")
public Tapahtuma updateTapahtuma(
        @PathVariable Long id,
        @RequestBody Tapahtuma updateTapahtuma)
```

---

#### Poista tapahtuma

Poistaa tapahtuman tietokannasta.

##### **Pyyntö**

```http
DELETE /ticketguru/tapahtumat/{id}
```

##### **Esimerkki**

```http
DELETE /ticketguru/tapahtumat/1
```

##### **Esimerkkivastaus**

Poistamisen jälkeen palvelu palauttaa päivitetyn tapahtumalistan.

```json
[
  {
    "id": 2,
    "nimi": "Rock Festival"
  }
]
```

##### **Toteutus**

```java
@DeleteMapping("/{id}")
public List<Tapahtuma> deleteTapahtuma(
        @PathVariable Long id)
```
<br>

---

### Lippurajapinta

#### Perusosoite

```http
/api/liput
```

Lippurajapinnan avulla saadaan lisättyä ja muokattua lippuja tietokannassa

#### Hae lippu
```http
GET /api/liput
```
##### **Sisältö**

```json
{
  "esityskerta": {
    "alkuaika": "2028-10-01T19:00:00.000Z",
    "maxOsallistujat": 100,
    "paikka": {
      "id": 1,
      "nimi": "Esimerkkipaikka",
      "katuosoite": "Esimerkkikatu 1",
      "postinumero": {
        "postinumero": "00100",
        "postitoimipaikka": "Helsinki"
      }
    }
  },
  "lipputyyppi": {
    "id_": 1,
    "nimi_": "Lastenlippu"
  },
  "hinta": 10,
  "kaytetty": false,
  "id": "5bc04a8b-c2ee-4337-95f8-ac9846fe3151"
}
```
alareunassa oleva id voidaan lisätä osoitteeseen jolla saadaan tämä yksittäinen lippu haettua: ```api/liput/5bc04a8b-c2ee-4337-95f8-ac9846fe3151```
#### Lisää uusi lippu

Tallentaa uuden lipun tietokantaan

##### **Pyyntö**

```http
POST /api/liput
```

##### **Pyynnön sisältö**

```json
{
  "esitysId_": 1,
  "tyyppiId_": 1,
  "hinta_": 25,
  "kaytetty_": false
}
```

##### **Esimerkkivastaus**

```json
{
  "id_": 1,
  "esitysId_": 1,
  "tyyppiId_": 1,
  "hinta_" : 25,
  "kaytetty_" : false
}
```

##### **Toteutus**

​```java
@PostMapping
public Lippu lisaaLippu(@RequestBody Lippu uusiLippu)
​```

#### Muokkaa lippua

Päivittää olemassa olevan lipun tiedot

##### **Pyyntö**

```http
PUT /api/liput/{id}
```
##### **Esimerkki**

```http
PUT /api/liput/1
```

##### **Pyynnön sisältö**

```json
{
  "esitysId_": 1,
  "tyyppiId_": 1,
  "hinta_": 20,
  "kaytetty_": true
}
```
##### **Esimerkkivastaus**

```json
{
  "id_": 1,
  "esitysId_": 1,
  "tyyppiId_": 1,
  "hinta_": 20,
  "kaytetty_": true
}
```
##### **Toteutus**

```java 
@PutMapping("/{id}")
public Lippu muokkaaLippua( 
  @PathVariable Long id,
  @RequestBody Lippu paivitetty
)
```

<br>

---

#### Merkitse lippu käytetyksi/käyttämättömäksi

##### **Pyyntö**
Lippu merkitään käytetyksi
```http
PATCH /api/liput/{id}/kaytetty
```

Lippu merkitään käyttämättömäksi

```http
PATCH /api/liput/{id}/kayttamaton
```
{id} = lipun UUID

##### **Esimerkki: muutetaan lippu käyttämättömäksi**
```diff
{
  "esityskerta": {
    "alkuaika": "2028-10-01T19:00:00.000Z",
    "maxOsallistujat": 100,
    "paikka": {
      "id": 1,
      "nimi": "Esimerkkipaikka",
      "katuosoite": "Esimerkkikatu 1",
      "postinumero": {
        "postinumero": "00100",
        "postitoimipaikka": "Helsinki"
      }
    }
  },
  "lipputyyppi": {
    "id_": 1,
    "nimi_": "Lastenlippu"
  },
  "hinta": 10,
+  "kaytetty": false, 
  "id": "5bc04a8b-c2ee-4337-95f8-ac9846fe3151" //Lipun UUID 
}
```
<br>

---

### Ostorajapinta

#### Perusosoite

```http
/api/ostot
```

Ostorajapinnan avulla voidaan lisätä, hakea, muokata ja poistaa ostotapahtumia tietokannasta. Ostotapahtuma sisältää ostoajan, ostoksen kokonaishinnan sekä mahdollisen asiakkaan. Ostokseen voi liittyä useampi ostorivi.

#### Lisää uusi osto

Tallentaa uuden ostotapahtuman tietokantaan.

##### **Pyyntö**

```http
POST /api/ostot
```

##### **Pyynnön sisältö**

```json
{
  "ostoaika": "2026-09-25T10:30:00",
  "kokonaishinta": 50.0,
  "asiakas": {
    "id": 1
  }
}
```

Asiakas ei ole pakollinen tieto, joten osto voidaan tallentaa myös ilman asiakasta.

##### **Esimerkkivastaus**

```json
{
  "id": 1,
  "ostoaika": "2026-09-25T10:30:00",
  "kokonaishinta": 50.0,
  "asiakas": {
    "id": 1
  }
}
```

##### **Toteutus**

```java
@PostMapping
public Osto addOsto(@RequestBody Osto osto)
```

<br>

---

#### Hae kaikki ostot

Hakee kaikki järjestelmään tallennetut ostotapahtumat.

##### **Pyyntö**

```http
GET /api/ostot
```

##### **Esimerkkivastaus**

```json
[
  {
    "id": 1,
    "ostoaika": "2026-09-25T10:30:00",
    "kokonaishinta": 50.0,
    "asiakas": {
      "id": 1
    }
  },
  {
    "id": 2,
    "ostoaika": "2026-09-25T11:15:00",
    "kokonaishinta": 25.0,
    "asiakas": null
  }
]
```

##### **Toteutus**

```java
@GetMapping
public List<Osto> getAllOstot()
```

---

#### Hae yksittäinen osto

Hakee yhden ostotapahtuman sen tunnisteen perusteella.

##### **Pyyntö**

```http
GET /api/ostot/{id}
```

##### **Esimerkki**

```http
GET /api/ostot/1
```

##### **Esimerkkivastaus**

```json
{
  "id": 1,
  "ostoaika": "2026-09-25T10:30:00",
  "kokonaishinta": 50.0,
  "asiakas": {
    "id": 1
  }
}
```

Jos annetulla tunnisteella ei löydy ostotapahtumaa, palautetaan virhe `Ostotapahtumaa ei löytynyt`.

##### **Toteutus**

```java
@GetMapping("/{id}")
public Osto getOstoById(@PathVariable Long id)
```
<br>

---

#### Muokkaa ostoa

Päivittää olemassa olevan ostotapahtuman tiedot.

##### **Pyyntö**

```http
PUT /api/ostot/{id}
```

##### **Esimerkki**

```http
PUT /api/ostot/1
```

##### **Pyynnön sisältö**

```json
{
  "ostoaika": "2026-09-25T10:30:00",
  "kokonaishinta": 40.0,
  "asiakas": {
    "id": 1
  }
}
```

##### **Esimerkkivastaus**

```json
{
  "id": 1,
  "ostoaika": "2026-09-25T10:30:00",
  "kokonaishinta": 40.0,
  "asiakas": {
    "id": 1
  }
}
```

Jos muokattavaa ostoa ei löydy annetulla tunnisteella, palautetaan virhe `Ostotapahtumaa ei löytynyt`.

##### **Toteutus**

```java
@PutMapping("/{id}")
public Osto updateOsto(
    @PathVariable Long id,
    @RequestBody Osto updateOsto
)
```

---

#### Poista osto

Poistaa ostotapahtuman tietokannasta annetun tunnisteen perusteella.

##### **Pyyntö**

```http
DELETE /api/ostot/{id}
```

##### **Esimerkki**

```http
DELETE /api/ostot/1
```

Poiston jälkeen rajapinta palauttaa tietokannassa jäljellä olevat ostotapahtumat.

##### **Toteutus**

```java
@DeleteMapping("/{id}")
public List<Osto> deleteOsto(@PathVariable Long id)
```

<br>
<br>
<br>
<br>

## Sekvenssikaavio: uuden järjestäjän lisääminen

```text
Käyttäjä
    │
    │ POST /ticketguru/jarjestajat
    ▼
JarjestajaRestController
    │
    │ save(uusiJarjestaja)
    ▼
JarjestajaRepository
    │
    │ INSERT
    ▼
SQL-tietokanta
    │
    │ Tallennettu järjestäjä
    ▼
JarjestajaRepository
    ▼
JarjestajaRestController
    ▼
Käyttäjä
```

<br>

## Tietoturva ja tekniset ratkaisut

REST-rajapinta hyödyntää Spring Bootin annotaatiopohjaista ohjelmointimallia, joka mahdollistaa selkeän controller-rakenteen ja HTTP-pyyntöjen käsittelyn. Tietokantakerros on toteutettu Spring Data JPA:n repository-rajapintojen avulla.

Tietokantan käsittely on erotettu controller-kerroksesta repository-luokkiin, mikä parantaa ohjelmiston ylläpidettävyyttä ja vähentää koodin toistoa. Ratkaisu noudattaa kerrosarkkitehtuuria, jossa käyttöliittymä-, palvelu- ja tietokantakerrokset ovat loogisesti erotettu toisistaan.

Sovellus käyttää JSON-muotoista tiedonsiirtoa, mikä mahdollistaa rajapinnan käytön sekä selainpohjaisista käyttöliittymistä että ulkoisista järjestelmistä.

Keskeisiä tietoturvaratkaisuja ovat:

- Spring Data JPA:n käyttämät parametrisoidut tietokantakyselyt
- tietokantaoperaatioiden kapselointi repository-kerrokseen
- resurssien erottelu REST-periaatteiden mukaisesti
- mahdollisuus käyttää HTTPS-suojausta tuotantoympäristössä

Rajapinta on suojattu Spring Securityllä. Vain tapahtumalistaus (GET /api/tapahtumat) sekä kirjautuminen ja uloskirjautuminen (/login, /logout) ovat käytettävissä ilman kirjautumista. Kaikki muut rajapintapyynnöt vaativat kirjautumisen, ja käyttöoikeudet määräytyvät käyttäjän roolin ja osin käyttäjätunnuksen mukaan (ks. Käyttäjien tunnistautuminen ja käyttöoikeudet). Kirjautuminen on istuntopohjainen, salasanat tallennetaan BCrypt-tiivisteinä ja CSRF-suojaus on poistettu käytöstä, koska käyttöliittymä ja rajapinta ovat erillisiä sovelluksia.

---

### Käyttäjien tunnistautuminen ja käyttöoikeudet

Käyttöoikeuksien tarkoituksena on rajata, mitä tietoja käyttäjä voi tarkastella ja mitä toimintoja hän voi suorittaa. Käyttäjien tunnistautuminen ja käyttöoikeuksien hallinta on toteutettu Spring Securityn avulla. Frontendissa käyttäjä tunnistautuu kirjaamalla tunnuksen ja salasanan käyttöliittymän kirjautumissivustolle. Sovellus tekee pyynnön (GET: api/me) backendiin varmistaakseen, että käyttäjä on kirjautunut käyttäjä. Kirjautumaton käyttäjä ohjautuu kirjautumissivustolle.

Kehitysympäristössä alustetaan testikäyttäjät `ADMIN`, `USER` ja `MYYJA`.

Jokaisella järjestelmän käyttäjällä on käyttäjätunnus, salasana ja rooli. `ADMIN`:N rooli on admin ja käyttäjien `USER` ja `MYYJA` rooli on user. Salasanat tallennetaan tietokantaan BCryptillä muodostettuina tiivisteinä, eli niitä ei tallenneta tietokantaan selväkielisinä.

Käyttäjä kirjautuu ulos sovelluksesta painamalla lukko-kuvaketta, joka näkyy jokaisella sivulla sovelluksen oikeassa yläkulmassa.

### Käyttöoikeuksien tarkistus

Käyttöoikeudet määritellään SecurityConfig-luokassa. Käyttäjän rooli tarkistetaan Spring Securityn hasAuthority-määrityksillä.

Jos kirjautuneella käyttäjällä ei ole pyydettyyn toimintoon vaadittavia oikeuksia, järjestelmä estää pyynnön (virhe 403) ja ohjaa virhesivustolle, joka kertoo ettei tarvittavia oikeuksia ole. Tunnistautumaton käyttäjä ei voi käyttää kirjautumista vaativia rajapintoja, vaan ohjautuu kirjautumissivustolle.

#### ADMIN (ylläpitäjä)

ADMIN-roolilla on laajat käyttöoikeudet järjestelmän REST-rajapintaan. Admin voi tehdä GET-, POST-, PUT-, PATCH-, ja DELETE-pyyntöjä `/api/**`-polun alla oleviin rajapintoihin.

Adminin oikeudet mahdollistavat tietojen hakemisen, uusien tietojen lisäämisen ja olemassa olevien tietojen muokkaamisen sekä poiston. Esimerkiksi tapahtumia voidaan hakea, lisätä ja muokata rajapinnan `/api/tapahtumat` kautta.

#### USER (tavallinen käyttäjä)

USER-rooli on rajoitettu käyttäjärooli. User voi tunnistautua järjestelmään, mutta hänellä ei ole kaikkia oikeuksia GET-, POST- tai PUT-pyynnöille `/api/**`-rajapintoihin. USER ei esimerkiksi pysty tarkistelemaan myyntihistoriaa.

#### MYYJA (user lisäoikeuksilla)

MYYJA-tunnus. Tunnuksella MYYJA on tietokannassa rooli USER. Sen lisäoikeudet (myynti ja ostohistorian katselu) eivät tule roolista vaan siitä, että SecurityConfig tarkistaa käyttäjätunnuksen nimen (ADMIN tai MYYJA). Uusi myyjä ei siis saa myyntioikeuksia pelkällä roolilla USER: oikeudet vaativat joko tunnuksen nimen MYYJA tai muutoksen SecurityConfig-luokkaan.

### Kirjautuminen Postmanilla

REST-rajapintaan kirjaudutaan Postmanissa seuraavasti:

1. Valitaan pyynnön HTTP-metodi ja rajapinnan URL-osoite, esimerkiksi 
`https://lippumyynti-ohjelma.onrender.com/` (render)
`http://localhost:8080/api/tapahtumat` (paikallinen kehitys).
2. Avataan Authorization-välilehti.
3. Valitaan tyypiksi **Basic Auth**.
4. Syötetään käyttäjätunnus ja salasana.
5. Lähetetään pyyntö.

<br>

# Testaus

Ohjelmiston toimintaa varmistetaan JUnit-yksikkötesteillä, integraatiotesteillä ja Robot Frameworkilla toteutetuilla automaatiotesteillä. Rajapintaa testataan Postmanilla. Lisäksi tiimin jäsenet testaavat toiminteita manuaalisesti, muun muassa lisäämällä käyttöliittymän kautta uusia tapahtumia ja myyntejä. Tiedon tallentuminen tarkistetaan joko rajapinnasta tai tietokannasta käsin.

## JUnit-testit (yksikkötestit)

Yksikkötestien tekoon käytetään JUnitia ja Mock -olioita. Testit sijaitsevat kansiossa `lipunmyynti/src/test/java/lipunmyynti/ticketguru/`.

| Testiluokka | Mitä testataan | Testejä |
|---|---|---|
| `LippuRestControllerTest` | Lippujen haku, käytetyksi/käyttämättömäksi ja ostetuksi/ostamattomaksi merkitseminen, QR-koodin haku ja lipun poisto. Jokaisesta toiminnosta testataan onnistunut tapaus ja tilanne, jossa lippua ei löydy (404). | 15 |
| `TapahtumaRestControllerTest` | Tapahtumien haku, lisäys, muokkaus ja poisto, järjestäjän tapahtumat sekä tapahtuman ja esityskerran liput | 8 |
| `OstoRestControllerTest` | Ostojen haku, lisäys, muokkaus ja poisto sekä virhetilanteet | 7 |
| `JarjestajaRestControllerTest` | Järjestäjien haku, lisäys ja muokkaus | 5 |
| `ModelValidationTest` | Mallien validointisäännöt (mm. lipun hinta ja pakolliset kentät, esityskerran alkuaika, oston summa, asiakkaan sähköposti ja puhelinnumero) | 28 |
| `QrCodeServiceTest` | QR-koodin muodostus PNG-kuvaksi ja kuvan koko | 2 |
| `UserDetailsServiceIMPLTest` | Käyttäjän lataus ja rooli oikeutena | 2 (1 ohitettu) |

## Integraatiotestit

Integraatiotestit käynnistävät oikean Spring-kontekstin ja käyttävät H2-muistitietokantaa sekä MockMvc:tä. Niillä varmistetaan, että kontrollerit, repositoryt, validointi ja tietoturvasäännöt toimivat yhdessä. Jokainen testi ajetaan transaktiossa, joten testidata ei jää tietokantaan.

| Testiluokka | Mitä testataan | Testejä |
|---|---|---|
| `ApiIntegrationTest` | Pääsynhallinta eri rooleilla (anonyymi, USER, MYYJA, ADMIN), tapahtuman ja järjestäjän luonti (201 Created), lipun merkitseminen käytetyksi ja käyttämättömäksi, QR-koodin haku, lipun poisto (204) ja 404-tilanteet | 15 (2 ohitettu) |
| `RestSecurityTest` | ADMIN näkee tapahtumat, USER ei näe järjestäjiä (403) | 2 |
| `RepositorySmokeTest` | Kaikki repositoryt latautuvat | 1 |
| `TicketguruApplicationTests` | Spring-konteksti käynnistyy | 1 |

Testit käyttävät omia asetuksia (`src/test/resources/application.properties`), joissa tietokantana on H2. Paikallista PostgreSQL-tietokantaa ei siis tarvita.

JUnit- ja integraatiotestit ajetaan kansiossa `lipunmyynti`:

```bash
./mvnw test
```

## Automaatiotestit (Robot Framework)

Automaatiotestit on toteutettu Robot Frameworkilla, kirjastona Browser. Niiden tarkoitus on todentaa sovelluksen toiminta end-to-end käyttäjän näkökulmasta, ja niitä voidaan hyödyntää osana hyväksymistestausta.

Testit sijaitsevat kansiossa `robot-tests/`. Backend ja frontend on käynnistettävä ennen testien ajoa. Asennus- ja ajo-ohjeet ovat tiedostossa `robot-tests/README.md`. Frontend-testit avaavat selaimen osoitteeseen `http://localhost:5173`.

Tiedostoon `common.resource` on määritelty testitiedostojen yhteiset muuttujat ja avainsanat. Python-tiedosto `secrets.py` lukee sovelluksen kirjautumiseen vaadittavat tunnukset ja salasanat tiedostosta `.env` ja palauttaa arvot Robot Frameworkin salaisina muuttujina, jolloin ne eivät tulostu testilokeihin. 

.env-tiedosto on kirjoitettu avain-arvo-pareina ja se ei kuulu versionhallintaan. Esimerkki kirjoitusasusta:

```
ATUNNUS=admin
ASALASANA=salasana
UTUNNUS=user
USALASANA=salasana
```

| Testitiedosto | Mitä testataan | Testejä |
|---|---|---|
| `backend/tapahtumat.robot` | Rajapinta: `GET /api/tapahtumat` palauttaa 200 (RequestsLibrary) | 1 |
| `frontend/eioikeuksia.robot` | Userin pääsy myyntihistoriaan estyy, Ei käyttöoikeuksia-tilasta onnistuu palata etusivulle | 2 |
| `frontend/etusivu.robot` | Etusivun avautuminen, menu-valikon avautuminen ja sulkeutuminen sekä siirtyminen lipun tarkastukseen, tapahtumakortit, otsikko, logout-ikoni, hakukenttä, tapahtumahaku (ei tuloksia, yksi tulos, kaksi tulosta) ja siirtyminen myyntiin "Myy lippuja" -painikkeella | 10 |
| `frontend/login.robot` | Kirjautumissivun avautuminen, Adminin, Myyjän ja Userin kirjautuminen, virheellinen salasana, tuntematon käyttäjä, puuttuva salasana | 8 |
| `frontend/myynti.robot` | Myyntisivun avautuminen ja elementit (otsikko, pudotusvalikot, myyntilista, painikkeet), tapahtumien, esityskertojen ja lipputyyppien listautuminen sekä lippujen lisääminen ja vähentäminen myyntilistalle/-lta ja poistaminen | 10 |
| `frontend/myyntiraportti.robot` | Myyntihistorian avautuminen, latausilmoituksen poistuminen ja myyntien näkyminen myyntikortteina (sis. myynnin numero ja lipun sarjanumero) | 4 |
| `frontend/tarkistus.robot` | Tarkistussivun avautuminen, hakukenttä, lipun haku sarjanumerolla, lippu löytyy (sis. lipputyyppi, tilavalinnan painike, qr-koodi), lipun käytetyksi merkitseminen ja palauttaminen kytkimellä, hakutulos kun väärä tai väärin muotoiltu sarjanumero | 9 |

## Tunnetut ongelmat
Ohitetut testit. ApiIntegrationTest-luokassa on kolme @Disabled-merkittyä testiä ja UserDetailsServiceIMPLTest-luokassa kaksi.

Oletussalasanat. Kehitystunnusten salasanat ovat samat kuin käyttäjätunnukset.


<br>

# Asennustiedot

Järjestelmä koostuu kolmesta osasta: taustajärjestelmästä (`lipunmyynti/`, Spring Boot), käyttöliittymästä (`frontend/`, React) ja PostgreSQL-tietokannasta.

## Vaatimukset

| Työkalu | Käyttötarkoitus |
|---|---|
| Java 17 | Taustajärjestelmän ajo ja build (Dockerfile käyttää Java 17:ää) |
| Maven | Ei tarvitse asentaa erikseen, repossa on Maven Wrapper (`mvnw`, `mvnw.cmd`) |
| Node.js ja npm | Käyttöliittymän asennus ja ajo |
| PostgreSQL | Tietokanta paikallisessa kehityksessä ja tuotannossa |
| Docker (valinnainen) | Taustajärjestelmän ajo kontissa |
| Python ja Robot Framework (valinnainen) | Automaatiotestit, ks. `robot-tests/README.md` |

Yksikkö- ja integraatiotestit käyttävät H2-muistitietokantaa, joten niiden ajoon PostgreSQL:ää ei tarvita.

## Tietokanta

1. Luo PostgreSQL-tietokanta.
2. Aja tietokannan luonti- ja alustusskripti `lipunmyynti/src/main/resources/schema.sql`. Skripti poistaa ensin olemassa olevat taulut (`DROP TABLE IF EXISTS`), luo ne uudelleen ja lisää testidataa sekä käyttäjät `ADMIN`, `USER` ja `MYYJA`. Älä aja sitä tietokantaan, jonka tietoja haluat säilyttää.
3. Spring Boot ei aja `schema.sql`-tiedostoa itsestään PostgreSQL:lle oletusasetuksilla. Aja se esimerkiksi `psql`-komennolla tai ota käyttöön asetus `spring.sql.init.mode=always` omassa paikallisessa asetustiedostossasi.

## Ympäristömuuttujat

Tuotantoprofiili (`application-prod.properties`) lukee tietokantayhteyden ympäristömuuttujista:

| Muuttuja | Kuvaus |
|---|---|
| `DB_HOST` | Tietokantapalvelimen osoite |
| `DB_PORT` | Tietokannan portti |
| `DB_NAME` | Tietokannan nimi |
| `DB_USERNAME` | Tietokantakäyttäjä |
| `DB_PASSWORD` | Tietokantakäyttäjän salasana |
| `PORT` | Sovelluksen portti (oletus `8080`) |

## Profiilit ja asetustiedostot

`application.properties` asettaa aktiiviseksi profiiliksi `localPostgre`. Profiilin asetustiedosto `src/main/resources/application-localPostgre.properties` on lisätty `.gitignore`-tiedostoon eikä sitä ole repossa, joten jokaisen kehittäjän täytyy luoda se itse. Tiedostoon tulee vähintään tietokantayhteys, esimerkiksi:

```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/<tietokannan_nimi>
spring.datasource.username=<käyttäjä>
spring.datasource.password=<salasana>
spring.datasource.driver-class-name=org.postgresql.Driver
```

Tuotannossa käytetään profiilia `prod`, jonka voi ottaa käyttöön ympäristömuuttujalla `SPRING_PROFILES_ACTIVE=prod`. Profiili käyttää asetusta `spring.jpa.hibernate.ddl-auto=update`, eli Hibernate luo puuttuvat taulut itse. Käyttäjät (`users`) täytyy silti lisätä tietokantaan itse, esimerkiksi `schema.sql`:n `INSERT INTO users` -lauseella.

## Taustajärjestelmän käynnistys

Kansiossa `lipunmyynti`:

```bash
./mvnw spring-boot:run
```

(Windowsissa `mvnw.cmd spring-boot:run`.) Taustajärjestelmä käynnistyy osoitteeseen `http://localhost:8080`. Testit ajetaan komennolla `./mvnw test`.

## Käyttöliittymän käynnistys

Kansiossa `frontend`:

```bash
npm install
npm run dev
```

Käyttöliittymä käynnistyy osoitteeseen `http://localhost:5173`. Käyttöliittymä odottaa taustajärjestelmää osoitteessa `http://localhost:8080`.

## Docker

Taustajärjestelmän kontti rakennetaan kansiossa `lipunmyynti` olevalla `Dockerfile`:llä. Se rakentaa sovelluksen Java 17 -kuvassa (testit ohitetaan, `-DskipTests`) ja ajaa JAR-tiedoston Java 17 JRE -kuvassa portissa 8080.

```bash
docker build -t ticketguru .
docker run -p 8080:8080 \
  -e SPRING_PROFILES_ACTIVE=prod \
  -e DB_HOST=<host> -e DB_PORT=<port> -e DB_NAME=<nimi> \
  -e DB_USERNAME=<käyttäjä> -e DB_PASSWORD=<salasana> \
  ticketguru
```


<!-- Järjestelmän asennus on syytä dokumentoida kahdesta näkökulmasta:

-   järjestelmän kehitysympäristö: miten järjestelmän kehitysympäristön saisi
    rakennettua johonkin toiseen koneeseen

-   järjestelmän asentaminen tuotantoympäristöön: miten järjestelmän saisi
    asennettua johonkin uuteen ympäristöön.

Asennusohjeesta tulisi ainakin käydä ilmi, miten käytettävä tietokanta ja
käyttäjät tulee ohjelmistoa asentaessa määritellä (käytettävä tietokanta,
käyttäjätunnus, salasana, tietokannan luonti yms.). -->

# Käynnistys- ja käyttöohje

## Käynnistys

1. Käynnistä PostgreSQL ja varmista, että tietokanta on alustettu (ks. [Asennustiedot](#asennustiedot)).
2. Käynnistä taustajärjestelmä (`http://localhost:8080`).
3. Käynnistä käyttöliittymä (`http://localhost:5173`). Vite avaa selaimen automaattisesti.
4. Kirjaudu sisään.

## Kirjautumistunnukset (kehitysympäristö)

| Rooli / käyttö | Käyttäjätunnus | Salasana | Näkee ja voi |
|---|---|---|---|
| Ylläpitäjä | `ADMIN` | `ADMIN` | Kaikki toiminnot |
| Lipunmyyjä | `MYYJA` | `MYYJA` | Myynti, myyntiraportti, lipun tarkastus |
| Lipuntarkastaja | `USER` | `USER` | Lipun tarkastus ja tapahtumien selaus |

Toiminto, johon käyttäjällä ei ole oikeutta, näyttää `Ei käyttöoikeuksia` -näkymän.

## Tyypilliset toiminnot

**Lipun myynti** (`ADMIN`, `MYYJA`)

1. Valitse valikosta **Myynti**.
2. Rajaa liput valitsemalla Tapahtuma ja Esityskerta.
3. Lisää haluamasi liput myyntilistalle "Myy lippu" -painikkeella.
4. Tarkista myyntilistan yhteissumma ja paina "Suorita maksu". Liput merkitään ostetuiksi ja ostotapahtuma tallentuu.

**Lipun tarkistus** (`ADMIN`, `MYYJA`, `USER`)

1. Valitse valikosta **Tarkistus**.
2. Kirjoita tai liitä lipun sarjanumero (36 merkkiä). Haku tehdään automaattisesti.
3. Jos lippu löytyy, näkyviin tulee lippukortti. Merkitse lippu käytetyksi kortin kytkimellä.

**Myyntiraportti** (`ADMIN`, `MYYJA`)

1. Valitse valikosta **Myyntiraportti**. Sivu näyttää tehdyt ostotapahtumat (sivun otsikko on tällä hetkellä "Ostohistoria").

**Tapahtuman lisääminen** (`ADMIN`)

1. Valitse valikosta **Lisää tapahtuma**.
2. Lomakkeella voi lisätä järjestäjän, tapahtuman ja tapahtuman esityskerrat (paikka, osoite, postinumero, enimmäisosallistujamäärä ja alkuaika).

**Uloskirjautuminen**

Lukko-kuvake, joka näkyy jokaisella välilehdellä. Kursorin liikkuessa kuvakkeen päälle, selain antaa vihjeen "Kirjaudu ulos".


<!-- Tyypillisesti tässä riittää kertoa ohjelman käynnistykseen tarvittava URL sekä
mahdolliset kirjautumiseen tarvittavat tunnukset. Jos järjestelmän
käynnistämiseen tai käyttöön liittyy joitain muita toimenpiteitä tai toimintajärjestykseen liittyviä asioita, nekin kerrotaan tässä yhteydessä.

Usko tai älä, tulet tarvitsemaan tätä itsekin, kun tauon jälkeen palaat
järjestelmän pariin !
-->

# Pohdinta

Työhön sisällytettiin alkuperäisen relaatiomallimme mukaiset taulut sekä suhteet. Relaatiomallimme oli huolella mietitty, eikä suuria muutoksia tullut: user-luokka lisättiin vielä jälkikäteen. Lipun muodostumista ja kytkentää maksimiosallistujamäärään jouduimme pohtimaan pitkään, jotta ylimääräisten lippujen muodostuminen saataisiin estettyä. Löysimme kuitenkin toimivan tavan. Sovellus täyttää MVP-tuotteen sekä tilaajan vähimmäisvaatimukset, mutta jättää varaa jatkokehitykselle.

Käyttäjätarina 6 Peruutusoikeus sisältämät toiveet toiminnallisuudesta päätimme jättää toteuttamatta jo alkuvaiheessa. Myytyjen lippujen myynnin peruminen ei ole edellytys lippujen myymiselle ja peruminen on mahdollista toteuttaa muulla tavoin, mikäli se olisi tilaajalle välttämättömyys. Tämän toiveen lisäämme kuitenkin jatkokehitykseen. Käyttäjätarina 7 Lipun ostaminen verkosta ei ollut vielä ajankohtainen toive nyt toteutettavalle MVP-tason sovellukselle, mutta toive huomioitiin kuitenkin tietokantaa luotaessa jatkoa helpottaaksemme, tästä lisää jatkokehitys-osiossa. Käyttäjätarina 4 Lipun tarkastus ovella pyrimme täyttämään kattavasti: lipun lukemista helpottamaan on luotu qr-koodi lippuun ja värikoodi ilmaisemassa lipun tilaa. Värikoodi on punainen ja vihreä, joka on loogisesti ymmärrettävä, mutta punavihreäsokealle ongelma. Lippuun tulostuva teksti käytetty/käyttämätön auttaa saavutettavuuden osalta. Käyttäjätarinat 9 Aiemman ostoksen etsiminen, 10 Tapahtuman tietojen seuranta ja 2 Tapahtuman kannattavuus toteutettiin kaikki myyntihistorian muodossa, mutta jatkokehityksen puolelle päätyivät resurssien puutteen (aika) vuoksi erilaiset suodattimet, joilla myyntihistoria on helpompi raportoida.

Koodiin meille jäi vielä hieman siivottavaa (ns. ylimääräiset pois) sekä alkuperäinen ajatuksemme "ostosta" näkyy koodissa ja dokumentoinnissa. Käyttäjä käyttää sovellusta myyntiin, joten käyttöliittymään on rakennettu/korjattu myynti-termiä oston tilalle. 

Tiimimme on onnistunut rakentamaan määrittelyitä noudattaen toimivan sovelluksen. Tiimijäsenten osaaminen on jokseenkin eri tasoilla, joten tiettyjen ominaisuuksien rakentamiseen jouduttiin käyttämään enemmän aikaa käsien puutteen vuoksi. Kuljimme kuitenkin opintojakson mukaan luoden ensin backendin ja tämän jälkeen frontendin sovellukselle. Tulevaisuutta ajatellen näitä kahta kannattaisi kuljettaa rinnakkain, jotta tehtävät jakautuisivat tasaisemmin ja tiimin sisällä on mahdollista jakaa vastuita tasaisemmin.

Kehityksen loppumetreillä huomasimme lipuista pois jääneen hinnan muokkauksen mahdollisuuden, eli lipputyypit sisältävät vakiohinnat. Tämä on puute sovelluksessamme ja mikäli sen toteutusta ei ehditä tekemään ennen käyttöönottoa, on se ensimmäinen korjattava asia jatkokehityksessä.

## Jatkokehitys

Konkreettisena toimena jatkokehityksen suhteen backendiin ja tietokantaan on luotu valmiudet ja yhteydet asiakkaiden rekisteröintiin (Asiakas-taulu). Tilaaja on mahdollisesti lähivuosina ottamassa käyttöön verkkokauppaa, joten tämä helpottaa mahdollista tulevaa kehitystyötä. Tämän hetkisen tarpeen mukaisesti asiakas ei kuitenkaan ole pakollinen tieto myyntiä, eikä sitä ole myöskään sisällytetty frontendiin, eli ominaisuus ei näyttäydy käyttäjälle.

Muita jatkokehityksen kohteita ovat seuraavien ominaisuuksien lisääminen käyttöliittymään: esityskerran muokkaaminen, esityskerran poisto ja/tai mahdollinen arkistointi. Järjestäjän tietojen muokkaaminen ja poisto. Myyntihistorian suodattaminen myyntiajankohdan, esityskerran ja/tai tapahtuman mukaan. Eri käyttäjäryhmien roolien lisääminen ja oikeuksien määrittäminen tarpeen mukaan. Myytyjen lippujen peruminen. Lisäksi lipun värikoodit punainen ja vihreä muutetaan, mikäli tilaaja katsoo värit ongelmalliseksi.

Yksikkötesteissä löytyy tällä hetkellä vielä muutama @disabled testi tiedettyjen tietoturvapuutteiden kohdalla. Nämä tullaan korjaamaan.

Ensisijainen korjattava asia on lipputyyppien hinnan muutosten mahdollistaminen käyttöliittymästä käsin. Tätä toiminnallisuutta ei ehditty toteuttamaan tämän opintojakson puitteissa.
