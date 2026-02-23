# Desafio de Projeto: Analisando Dados de Redes Sociais com Base em Consultas de Grafos

## 📌 Problema:
Uma startup de análise de mídias sociais deseja criar um novo produto que ofereça insights sobre o engajamento e as conexões entre os usuários em uma plataforma.
Eles precisam de um protótipo funcional que possa responder a perguntas complexas sobre:
- Interações de usuários.
- Popularidade de conteúdo.
- Comunidades de interesse.

Você deverá projetar, construir e consultar um banco de dados de grafos para essa rede social.

## 🔗 Modelagem de Dados em Grafos:
![img](relationship.png)
*Modelo do diagrama, baseado em grafos, utilizado no projeto.*

O modelo inclui:
- Nós:
  - *User*
    - **ID: UNIQUE**.
    - **@: UNIQUE**.
    - Representa os usuários da plataforma que podem seguir outros usuários, e artistas.
  - *Artist*
    - **ID: UNIQUE**.
    - **@: UNIQUE**.
    - Perfis públicos que publicam conteúdo consumido pelos usuários.
  - *Post*
    - Conteúdo publicado pelos artistas.
  - *Tag*
    - **ID: UNIQUE**.
    - **#: UNIQUE**.
    - Hashtags usadas para agrupar os conteúdos por interesses.
- Relacionamentos:
  - **FOLLOWS**.
  - **LIKED_TO**.
  - **PUBLISHED**.
  - **CREATED_AT**.
  - **HASHTAG**.
  - **INTERESTED_IN**.
- Consultas e Queries:
  - [Baseado nos usuários que se seguem, quais usuários não se seguem, mas têm **amigos em comum que se seguem**? Logo, deveriam se conhecer.](/research/results/COMMON_FRIENDS.json)
  - [Baseado nos artistas da rede, qual o **ranking dos artistas com mais popularidade**? Com base na quantidade de usuários que os seguem.](/research/results/ARTISTS_RANKING.json)
  - [Baseado nas hashtags da rede, qual o **ranking das hashtags mais populares entre os usuários**?](/research/results/HASHTAGS_RANKING.json)

## 🔎 Screenshots:
![img1](/screenshots/bloom-visualisation_1.png)
- ***Imagem 1:** Screenshot da rede de grafos completa.*

![img2](/screenshots/bloom-visualisation_2.png)
- ***Imagem 2:** Screenshot ampliada de uma das partes da rede de grafos.*

![img3](/screenshots/research_1.png)
- ***Imagem 3:** Screenshot dos usuários que deveriam se conhecer, com base nos amigos em comum de cada usuário.*

![img4](/screenshots/research_2.png)
- ***Imagem 4:** Screenshot do ranking dos artistas mais populares, com base na quantidade de usuários que os seguem.*

![img5](/screenshots/research_3.png)
- ***Imagem 5:** Screenshot do ranking das hashtags com mais popularidade entre os usuários.*

## 📊 Resultados:
- Um banco de dados de uma **rede social**, baseado em grafos, foi criado com sucesso.
- O projeto inclui o diretório `/research` que contém as **consultas** e seus respectivos **resultados**.
- Foi possível identificar os ***Artistas*** com **maior alcance na rede**.
- A análise de **amigos em comum** permite implementar **sistemas de recomendação**.
- As ***Hashtags*** mais populares revelam comunidades de interesse emergentes.