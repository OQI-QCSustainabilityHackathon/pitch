# Roteiro · Parte 1: o problema

Slides 2, 3 e 4 do pitch. Tempo estimado: 3 a 4 minutos.
Fonte: *Rio Quantum Hack 2026: Challenge Descriptions*, Challenge 1 (seções 1.1 a 1.3).
O texto para falar está em inglês, como os slides. As notas entre colchetes são só para você.

---

## Slide 2 · The problem

**[Abertura: a frase que resume o desafio]**

> Imagine a public buyer in Brazil's Northeast — a state school network, or a group of municipalities in
> Pernambuco and Paraíba. It has to decide which regions will supply **beans, maize and cassava** to its
> school meals. It wants suppliers that **deliver a lot on average**, but that **do not all fail at once**
> when the next drought arrives. That is Challenge 1.

**[Contexto: PNAE, PAA e a chamada pública]**

> Brazil has two public programmes that buy food directly from **family farmers**: **PNAE**, the national
> school-meals programme, and **PAA**, the food acquisition programme. They buy through a **public call**,
> a *chamada pública*: the buyer announces what it needs, and cooperatives and associations of family
> farmers apply to supply it.

**[As três culturas e por que elas importam]**

> The food basket has three staples of the Northeast:
> - **Beans**: the protein staple, high value per kilo, and very sensitive to drought.
> - **Maize**: also very sensitive, and usually planted **in the same fields as the beans**.
> - **Cassava**: a long-cycle crop that tolerates dry spells better.

**[O que é um "fornecedor": apontar o mapa]**

> A candidate supplier is a pair: **one microregion and one crop**. It stands for the family-farming
> cooperatives of that IBGE microregion that can deliver that crop. For example, *26011-beans* is the bean
> supply of Garanhuns, in the Agreste of Pernambuco.
> On this map, each dot is a candidate: the colour is the crop, the size is the expected supply. The
> squares are the municipalities that bought from family farming for school meals in 2022.

**[A regra da chamada: cotas por cultura]**

> The rules of the call fix **how many suppliers are contracted per crop**, the quota, so the basket is
> always complete. In the full instance there are **86 candidates — 32 for beans, 32 for maize and 22 for
> cassava — and we must contract exactly 5 of each, 15 in total.**

**[O tamanho da escolha]**

> How many ways are there to choose? Five beans out of 32, times five maize out of 32, times five cassava
> out of 22. That is about **10 to the 15 possible portfolios** — a million billion.

**[A pergunta oficial do desafio]**

> So the question is: **which suppliers should the buyer contract, within the quota of each crop, so that
> the portfolio has a high expected supply and stays resilient to climate shocks that hit several regions
> at the same time?**

**[A fórmula, se der tempo, apontando o canto direito do slide]**

> We write it as one objective: expected supply, μᵀx, minus λ/2 times the risk, xᵀΣx. λ = 0.5 sets how much
> supply we are willing to give up for less risk. Minimising risk alone would just pick the smallest farms.

---

## Slide 3 · What the risk measures

**[Por que o problema é difícil: os três pontos do enunciado]**

> The challenge highlights three things that make this hard:
> 1. **Large and risky versus small and safe.** The biggest producers are often in regions that fail
>    together; the safest regions are often small.
> 2. **Risk lives in pairs.** Two neighbouring regions of the Sertão, or the beans and the maize of the same
>    region, tend to fail in the same years. Contracting both adds much more risk than two suppliers whose
>    bad years do not coincide.
> 3. **The quotas couple the choices.** A portfolio has to be good as a whole: the best bean supplier on its
>    own can be a poor choice next to the maize supplier you already picked.

**[Os dados: de onde vêm]**

> All the data are public and official. They come from **PAM, the Municipal Agricultural Production survey
> of IBGE**, table 1612 on the SIDRA platform: planted area and production of beans, maize and cassava, in
> every microregion of Pernambuco and Paraíba, for **35 harvests, from 1990 to 2024**.

**[Como o risco é construído: os passos do enunciado]**

> For every candidate, the organisers built:
> - the **yield per planted hectare**, not per harvested hectare. If a field is planted and nothing is
>   harvested, the yield is zero, which is exactly the event a buyer fears. The official yield hides the
>   worst droughts.
> - a **quadratic trend** over the 35 years, for technology and long-term change, never below 25 % of the
>   average yield;
> - the **relative deviation** from that trend each year: −0.6 means 60 % below the expected harvest, −1 means
>   total loss.

**[Os dois mapas]**

> On the left, the **own risk** of each region: how far it falls below its trend in bad years. The Sertão loses
> 40 to 50 % in a typical bad year; the coastal Mata, 16 to 20 %.
> On the right, the **shared risk**: the regions whose bean harvests fail in the same years as Garanhuns, the
> star. Neighbours fail together.

**[A nossa escolha de risco: o que o desafio deixa em aberto]**

> The challenge leaves the risk measure to each team. We chose the **downside risk**: only the losses count, so
> a good harvest in one region never cancels a failure in another. The risk of a portfolio is the **squared
> total shortfall of the chosen contracts, averaged over the 35 years**. When contracts fail together, their
> losses stack up.

---

## Slide 4 · One problem, three sizes

**[Como a oferta esperada é medida]**

> The expected supply of each candidate is in **reais, not tonnes**, because the targets of the programme
> are financial and a tonne of beans is worth about five tonnes of cassava. It is 5 % of the planted area
> times the trend yield times the 2024 producer price. The 5 % is the share assumed to be offered to the
> public call; it only sets the scale.

**[Elegibilidade]**

> A candidate is eligible if it plants at least **500 hectares**: smaller series are too noisy. **86 of the
> 126 series** are eligible.

**[As três instâncias: apontar as três matrizes]**

> The challenge gives three instances of the same problem:
> - **Small**: 12 suppliers, four microregions of Pernambuco — Araripina and Pajeú in the Sertão, Vale do
>   Ipojuca and Garanhuns in the Agreste — times three crops. Quotas 1, 1 and 2: **96 portfolios**, small
>   enough to check by hand.
> - **Medium**: the 26 largest suppliers of Pernambuco. Quotas 2, 2 and 3: **59,400 portfolios**, at the edge of
>   what exact simulation of quantum circuits handles comfortably.
> - **Full**: all **86 eligible suppliers** of Pernambuco and Paraíba, in 40 microregions. Quotas 5, 5 and 5:
>   about **10¹⁵ portfolios**. A state-vector simulation of 86 qubits is out of reach, so this instance tests
>   how a method scales.
>
> Each matrix shows how often two candidates lose their harvest in the same years. The structure is the
> same at every size: beans and maize fail together; cassava is more independent. The two small instances
> are subsets of the full one, so we can solve them exactly and check every method.

**[O que é real e o que é suposição: transparência]**

> To be clear about the data: planted area, production and prices are **real**, from IBGE. The yields,
> trends and deviations are **derived** from them. Three things are **assumptions** of the challenge: that
> one microregion and crop stands for its family farmers, the 5 % offered to the call, and the 500-hectare
> threshold. The quotas are a rule of the call.

**[Transição para a solução]**

> The challenge asks each team to decide how to measure supply and risk, how to combine them with the quotas,
> and how to map the model onto a quantum or hybrid method. Here is what we did.

---

## Números para ter na ponta da língua

| Item | Valor |
|---|---|
| Programas | PNAE (merenda escolar) e PAA (aquisição de alimentos) |
| Estados | Pernambuco (19 microrregiões) e Paraíba (23) |
| Culturas | feijão, milho, mandioca |
| Dados | IBGE PAM, SIDRA tabela 1612, 1990–2024 (35 safras) |
| Séries | 126 no total, 86 elegíveis (≥ 500 ha) |
| Oferta esperada | 5 % × área plantada × produtividade de tendência × preço 2024, em R$ 10 mil/ano |
| Pequena | 12 fornecedores, cotas 1/1/2, 96 carteiras |
| Média | 26 fornecedores, cotas 2/2/3, 59.400 carteiras |
| Completa | 86 fornecedores (32/32/22), cotas 5/5/5, ≈ 1,07 × 10¹⁵ carteiras |
| Nosso risco | perdas apenas (semicovariância de queda), 35 anos; λ = 0,5 |
| Risco típico | Sertão 40–50 %, Zona da Mata 16–20 % num ano ruim |
