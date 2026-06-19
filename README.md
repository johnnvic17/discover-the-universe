<h1 align="center">Discover the Universe</h1>

<p align="center">A ideia foi criar um explorador espacial para os amantes e entusiastas da astronomia. Trazendo incríveis registros fotográficos sobre astros, planetas e suas curiosidades.</p>

![Dart](https://img.shields.io/badge/Dart-3.x-blue)
![Flutter](https://img.shields.io/badge/Flutter-3.x-blue)

## 🛰️ Dados utilizados

Os dados utilizados na aplicação foram fornecidos pelas APIs da [NASA Open APIs](https://api.nasa.gov/)

Foram utilizadas as seguintes `APIs`:

- `APOD` (Astronomy Picture of the Day) - API responsável pelo fornecimento de registros diários sobre astronomia, acompanhado de metadados e informações autorais.
- `EPIC` (Earth Polychromatic Imaging Camera) - API responsável pelo fornecimento de registros fotográficos recentes do planeta Terra capturados pela câmera EPIC, além de dados e coordenadas.
- `NASA Image and Video Library` - API que disponibiliza uma extensa biblioteca de imagens e vídeos produzidos pela NASA, permitindo pesquisas e acesso aos respectivos metadados.

## 📱 Telas e suas funcionalidades

### Presentation Page

Tela de entrada da aplicação, responsável por iniciar o fluxo de navegação.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/f9e9d2e1-b0df-4bb1-8296-35f2270d3092" />
</p>

### Home Page

Tela principal da aplicação onde podemos escolher entre diferentes fluxos de navegação.

Funcionalidades:
- `BottomNavigationBar` - responsável por controlar a navegação entre as principais seções da aplicação. Podendo navegar entre as abas **Home**, **Explorer**, **Earth Real-Time** ou **Gallery**

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/8001daf4-2239-4710-a65d-c291792c5de6" />
</p>

### Home Content

Conteúdo principal da aba **Home**, sendo dividida em duas seções. A primeira traz uma apresentação visual com o nome do aplicativo e uma imagem de fundo. Ao deslizar a tela temos a segunda parte apresentando as **principais funcionalidades da aplicação**.

Funcionalidades:
- Introduzir o usuário a aplicação e apresentar suas principais funcionalidades.
- Ao fim da página, na seção **Credits** possui um botão responsável por direcionar para a página **CreditsPage**.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/5185b532-c186-4946-8894-12c90e64a504" />
  <img width="280" src="https://github.com/user-attachments/assets/fbcf467a-4566-41a0-bb05-8a15801cd614" />
  <img width="280" src="https://github.com/user-attachments/assets/7ae06f4d-1157-476b-b4b1-f4ccd24e99e2" />
</p>

### Explorer Page

Conteúdo principal da aba **Explorer**, responsável por organizar as principais funcionalidades da aplicação em categorias. A página foi dividida em três seções: 

- `Categories` - Permite navegar para as funcionalidades **ImageOfDay**, **Earth Real-Time** e **Gallery**.
- `Explorer` - Exibe uma lista de buscas pré-determinadas para a página **GalleryExplorerPage**
- `Discover` - Realiza uma busca aleatória e direciona o usuário para a página **GalleryExplorerPage**

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/9b04b22f-bdd2-4f16-8d6f-8ad51463f102" />
  <img width="280" src="https://github.com/user-attachments/assets/818e5d47-51fa-4817-ab4d-80256ae8d83a" />
</p>

### Earth Real-Time Page

Conteúdo principal da aba **Earth Real-Time**, responsável por consumir a API `EPIC` da NASA, buscando os registros mais recentes do planeta Terra.

 A página disponibiliza registros fotográficos feitos pela **NASA's EPIC camera**, informações como coordenadas geográficas, horário e data do registro.

Funcionalidades:
- Consumo da API **EPIC**.
- Exibição de imagens mais recentes do planeta Terra.
- Exibição de metadados, como coordenadas, data e hora do registro.
- `Paginação`: Navegação entre os registros mais recentes e mais antigos através dos botões **Previous** e **Next**.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/214974c6-0708-418b-8032-653a1764e5ef" />
  <img width="280" src="https://github.com/user-attachments/assets/976e9752-dfa9-4823-bb59-6a0757514c5d" />
</p>

#### Validações e Estados
- Loading durante a requisição;
- Tratamento de falhas na comunicação com a API;
- Botão de `Refresh` para fazer uma nova requisição.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/bc58806c-82a6-4798-8483-2d445711373e" />
  <img width="280" src="https://github.com/user-attachments/assets/1a28cb8b-e6b3-4efe-84c3-58ff78816a55" />
</p>

### Gallery

Responsável por consumir a API `NASA Image and Video Library` e exibir uma galeria de imagens relacionadas à astronomia. **A galeria foi dividida em duas formas de navegação**:

- **GalleryPage** - Oferece maior autonomia, permitindo buscas personalizadas e navegar livremente pela galeria.
- **GalleryExplorerPage** - Oferece uma navegação guiada, apresentando opções de buscas e dicas de exploração de conteúdo.

### Gallery Page

Conteúdo principal da aba **Gallery**. Permite uma navegação livre pela galeria, permitindo a busca por diferentes conteúdos por meio de uma `SearchBar`.

Funcionalidades:
- `SearchBar`: Responsável por realizar buscas na API.
- `GridView`: Responsável por exibir os dados da pesquisa.
- Ao clicar no item da galeria, direciona para a página **GalleryDetailsPage** que contem informações detalhadas sobre os itens.
- `Paginação`: Navegação entre as páginas da galeria através dos botões **Previous** e **Next**.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/a6348b60-28e8-470c-a64e-15530dc94e67" />
  <img width="280" src="https://github.com/user-attachments/assets/d241b7a4-6675-4eb9-b8cc-1a41a02f9996" />
</p>

#### Validações e Estados
- Loading durante a requisição;
- Tratamento de falhas na comunicação com a API;
- Botão de `Refresh` para fazer uma nova requisição.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/b3226617-e005-44e0-8310-ede6b38188f8" />
</p>

### Gallery Explorer Page

Apresenta uma navegação guiada  ao usuário. As opções de navegação podem ser acessadas nas seções **Explorer** e **Discover** da página **ExplorerPage**.

Funcionalidades:
- Realiza buscas pré-determinadas de acordo com a opção selecionada.
- Ao clicar no item da galeria, direciona para a página **GalleryDetailsPage** que contem informações detalhadas sobre os itens.
- `Paginação`: Navegação entre as páginas da galeria através dos botões **Previous** e **Next**.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/7d6a6fa8-a4d9-4008-b681-2769e55d8367" />
  <img width="280" src="https://github.com/user-attachments/assets/b89bd9da-2018-4a46-8847-9341d5d34915" />
</p>

#### Validações e Estados
- Loading durante a requisição;
- Tratamento de falhas na comunicação com a API;
- Botão de `Refresh` para fazer uma nova requisição.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/595ac28a-16ac-43e0-85e6-9869aaa94a1a" />
  <img width="280" src="https://github.com/user-attachments/assets/6672dd88-9364-478c-ba6d-528bdd5e73b8" />
</p>

### Image of Day Page

Responsável por consumir a API `APOD` da NASA. **Diariamente busca um registro fotográfico sobre astronomia** junto a metadados como data, descrição e direitos autorais da imagem.

Ao final da página, a seção **Others Images** permite acessar registros de outros dias de forma aleatória.

Funcionalidades:
- Consumo da API **APOD**.
- Exibição do registro fotográfico do dia junto a seus metadados.
- `Discover new Images` - Botão responsável por direcionar para a página **OtherImageOfDayPage** onde podemos visualizar registros fotográficos de datas anteriores.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/4c1b4ba0-8daa-448b-885f-d1378a85a6ea" />
  <img width="280" src="https://github.com/user-attachments/assets/b2214e73-0cdf-4f2b-a800-178f47d97823" />
</p>

#### Validações e Estados
- Loading durante a requisição;
- Tratamento de falhas na comunicação com a API;
- Botão de `Refresh` para fazer uma nova requisição.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/def2c3ff-c675-432f-aa82-f952c0639c77" />
  <img width="280" src="https://github.com/user-attachments/assets/83931321-024f-49ef-b46d-228dd1a22780" />
</p>

### Other Image of Day Page

Responsável por consumir a API `APOD`, buscando registros **a partir de datas geradas de forma aleatória** e seus respectivos metadados. 

Funcionalidades:
- Consumo da API **APOD**.
- Exibição do registro fotográfico de uma data aleatória e seus metadados.
- `Refresh` - Botão responsável por gerar uma data aleatória e buscar um novo registro de acordo com essa data.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/a5894ba2-eb01-4e99-9777-8b1a79dad507" />
  <img width="280" src="https://github.com/user-attachments/assets/5a6e9156-c72e-4eac-b8b8-cb6210300f2e" />
</p>

### Credits Page

Página criada com o objetivo de atribuir os devidos créditos aos artistas das fotografias e às licenças dos ícones utilizados durante o desenvolvimento da aplicação.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/3c5cbd00-8823-49ea-9437-41719f8ce3b4" />
  <img width="280" src="https://github.com/user-attachments/assets/e995c92c-76ac-4754-b43c-690536074268" />
</p>

## 📂 Estrutura do Projeto

O projeto foi organizado em pastas, cada uma com sua respectiva responsabilidade, com o objetivo de facilitar a manutenção, a organização e a escalabilidade da aplicação.

- `constants` - Contém as contantes utilizadas na aplicação, como chave de API e listas de dados.
- `models` - Contém as classes responsáveis pela estruturação dos dados.
- `pages` - Organiza as telas e fluxos de navegação da aplicação.
- `repositories` - Responsável pela comunicação com as APIS e pela obtenção de dados.
- `styles` - Agrupa temas, cores e estilos de fontes utilizadas na interface.
- `utils` - Contém funções utilitárias utilizadas na aplicação.
- `widgets` - Contém Widgets reutilizáveis utilizados na composição das telas.

## 📦 Packages Utilizados

O projeto utiliza alguns packages para auxiliar na comunicação com as APIs e na renderização de recursos visuais.

- `http` - Client HTTP utilizado para realizar a comunicação com serviços web por meio de requisições HTTP, responsável pelo consumo das APIs da NASA.
- `flutter_svg` - Responsável pela renderização de imagens no formato SVG, permitindo a exibição de imagens e ilustrações sem a perda de qualidade.

Dependências:

```yaml
dependencies:

    http: ^1.2.0
    flutter_svg: ^2.0.10+1
