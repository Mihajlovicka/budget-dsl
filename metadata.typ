#let format_strane = "a4"
#let naslov = "Језик специфичан за домен за планирање и симулацију личног буџета"
#let autor = "Сара Михајловић"

// На енглеском
#let naslov_eng = "A Domain-Specific Language for Personal Budget Planning and Simulation"
#let autor_eng = "Sara Mihajlović"

#let indeks = "R2 25/2023"

// Име и презиме ментора
#let mentor = "Игор Дејановић"
// Звање: редовни професор, ванредни професор, доцент
#let mentor_zvanje = "редовни професор"

// Скинути коментаре са одговарајућих линија
#let studijski_program = "Софтверско инжењерство и информационе технологије"
//#let studijski_program = "Рачунарство и аутоматика"
#let stepen = "Мастер академске студије"
//#let stepen = "Основне академске студије"

#let godina = [#datetime.today().year()]

#let kljucne_reci = "Језик специфичан за домен, буџет, симулација, textX"
#let apstrakt = [
  У раду је представљен CoinGlithc, језик специфичан за домен за планирање и месечну
  симулацију личног буџета. Језик повезује рачуне, приходе, трошкове, циљеве и дуговања
  са приоритетима и условном расподелом средстава. Описани су спецификација,
  реализација употребом textX-а и Python-а и генерисање извештаја. Приказани су
  примери употребе и анализа утицаја промене рате кредита на резултате симулације.
  Размотрена су ограничења месечног модела и могућа проширења.
]

// На енглеском
#let kljucne_reci_eng = "Domain-specific language, budget, simulation, textX"
#let apstrakt_eng = [
  This thesis presents CoinGlithc, a domain-specific language for personal budget
  planning and monthly simulation. The language connects accounts, income,
  expenses, savings goals and debts with priorities and conditional allocation
  of funds. The specification, implementation using textX and Python, and report
  generation are described. Usage examples and an analysis of the effects of
  different loan payments on simulation results are presented. Limitations of
  the monthly model and possible extensions are discussed.
]

// TODO: Текст задатка добијате од ментора. Заменити доле #lorem(100) са текстом задатка.
#let zadatak = [
  *Предлог текста задатка — за потврду ментора.* Развити језик специфичан за домен
  за опис и симулацију личног буџета. Анализирати сродне приступе и алате,
  дефинисати синтаксу и семантичка ограничења језика и реализовати интерпретер
  применом алата textX. Обезбедити месечни обрачун прихода, трошкова, циљева и
  дуговања, уз подршку за валуте, приоритете и условна правила. Резултате приказати
  у извештајима и проверити на репрезентативним примерима. Документовати
  архитектуру, имплементацију, ограничења и могућа проширења решења.
]

// TODO: Датум одбране и чланове комисије добијате од ментора
#let datum_odbrane = "Накнадно се одређује"
#let komisija_predsednik = "[име се накнадно уноси]"
#let komisija_predsednik_zvanje = "[звање]"
#let komisija_clan = "[име се накнадно уноси]"
#let komisija_clan_zvanje = "[звање]"

// На енглеском уписати чланове на латиници
#let komisija_predsednik_eng = "[to be appointed]"
#let komisija_clan_eng = "[to be appointed]"
#let mentor_eng = "Igor Dejanović"


// Ово даље углавном не треба мењати.

#let zvanje_eng = (
     "редовни професор": "full professor",
     "ванредни професор": "assoc. professor",
     "доцент": "assist. professor",
     "[звање]": "[title]",
)
#let komisija_predsednik_zvanje_eng = zvanje_eng.at(komisija_predsednik_zvanje)
#let komisija_clan_zvanje_eng = zvanje_eng.at(komisija_clan_zvanje)
#let mentor_zvanje_eng = zvanje_eng.at(mentor_zvanje)


#let vrsta_rada = if stepen == "Мастер академске студије" {
    "Дипломски - мастер рад"
} else {
    "Дипломски - бечелор рад"
}

#let oblast = "Електротехничко и рачунарско инжењерство"
#let oblast_eng = "Electrical and Computer Engineering"
#let disciplina = "Софтверско инжењерство"
#let disciplina_eng = "Software engineering"

#import "funkcije.typ": *
// Поглавља/страна/цитата/табела/слика/графика/прилога
#let fizicki_opis = physical()
