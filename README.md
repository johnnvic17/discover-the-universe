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
  <img width="280" src="https://github.com/user-attachments/assets/812f39c8-3043-436a-8146-0f1b9979649a" />
</p>

### Home Page

Tela principal da aplicação onde podemos escolher entre diferentes fluxos de navegação.

Funcionalidades:
- `BottomNavigationBar` - responsável por controlar a navegação entre as principais seções da aplicação. Podendo navegar entre as abas **Home**, **Explorer**, **Earth real-time** ou **Gallery**

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/546d97e6-c7a5-4c87-8cab-7f3e2ca7f410" />
</p>

### Home Content

Conteúdo principal da aba **Home**, sendo dividida em duas seções. A primeira traz uma apresentação visual com o nome do aplicativo e uma imagem de fundo. Ao deslizar a tela temos a segunda parte apresentando as **principais funcionalidades da aplicação**.

Funcionalidades:
- Introduzir o usuário a aplicação e apresentar suas principais funcionalidades.
- Ao fim da página, na seção **Credits** possui um botão responsável por direcionar para a página **CreditsPage**.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/f621d2ed-109e-4256-856f-9c7663de5b51" />
  <img width="280" src="https://github.com/user-attachments/assets/eca08a1d-c852-4db9-9dcf-2c7dbde8bca2" />
  <img width="280" src="https://github.com/user-attachments/assets/e126f87b-de38-492b-a844-9252b66af5f6" />
</p>

### Explorer Page

Conteúdo principal da aba **Explorer**, responsável por organizar as principais funcionalidades da aplicação em categorias. A página foi dividida em três seções: 

- `Categories` - Permite navegar para as funcionalidades **ImageOfDay**, **Earth Real-Time** e **Gallery**.
- `Explorer` - Exibe uma lista de buscas pré-determinadas para a página **GalleryExplorerPage**
- `Discover` - Realiza uma busca aleatória e direciona o usuário para a página **GalleryExplorerPage**

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/8fe91528-eba4-4b4e-b270-1e47b2906473" />
  <img width="280" src="https://github.com/user-attachments/assets/4daf76f6-8ebd-47d9-8817-7d5f927b0453" />
</p>

### Earth Real-Time Page

Conteúdo principal da aba **Earth Real-Time**, responsável por consumir a API `EPIC` da NASA, buscando os registros mais recentes do planeta Terra.

 A página disponibiliza registros fotográficos feitos pela **NASA's EPIC camera**, informações como coordenadas geográficas, horário e data do registro.

Funcionalidades:
- Consumo da API **EPIC**.
- Exibição de imagens mais recentes do planeta Terra.
- Exibição de metadados, como coordenadas, data e hora do registro.
- `Paginação`: Navegação entre os registro mais recentes e mais antigos através dos botões **Previous** e **Next**.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/64dbefd6-71df-43b7-85e8-8fa14f302e25" />
  <img width="280" src="https://github.com/user-attachments/assets/eebbbb7f-6d4e-4417-83f1-d288ed2527ba" />
</p>

#### Validações e Estados
- Loading durante a requisição;
- Tratamento de falhas na comunicação com a API;
- Botão de `Refresh` para fazer uma nova requisição.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/64ef1ac2-72ac-434b-a142-f6b8636d9000" />
  <img width="280" src="https://github.com/user-attachments/assets/c149e213-10f9-4f9d-8845-f5ac125f4718" />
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
  <img width="280" src="https://github.com/user-attachments/assets/936d4be9-ae14-4c82-b8c4-3ee731bc0acc" />
  <img width="280" src="https://github.com/user-attachments/assets/8286957e-0406-4b9f-ba9e-cd505b471862" />
  <img width="280" src="https://github.com/user-attachments/assets/34bcd2d9-7971-4d21-b65c-67c65a1aca43" />
</p>

#### Validações e Estados
- Loading durante a requisição;
- Tratamento de falhas na comunicação com a API;
- Botão de `Refresh` para fazer uma nova requisição.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/2f229ac1-5b2e-4196-8472-b442c3639bdb" />
</p>

### Gallery Explorer Page

Apresenta uma navegação guiada  ao usuário. As opções de navegação podem ser acessadas nas seções **Explorer** e **Discover** da página **ExplorerPage**.

Funcionalidades:
- Realiza buscas pré-determinadas de acordo com a opção selecionada.
- Ao clicar no item da galeria, direciona para a página **GalleryDetailsPage** que contem informações detalhadas sobre os itens.
- `Paginação`: Navegação entre as páginas da galeria através dos botões **Previous** e **Next**.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/7844d4a4-acc9-45de-834f-1c514a39fb95" />
  <img width="280" src="https://github.com/user-attachments/assets/4f05c974-581b-4355-b8a0-65a18dd664ac" />
</p>

#### Validações e Estados
- Loading durante a requisição;
- Tratamento de falhas na comunicação com a API;
- Botão de `Refresh` para fazer uma nova requisição.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/03657738-7fd9-4dcc-8ed7-bc283e494b66" />
  <img width="280" src="https://github.com/user-attachments/assets/3fa45f43-d2da-489c-997f-4596fd8654d2" />
</p>

### Image of Day Page

Responsável por consumir a API `APOD` da NASA. **Diariamente busca um registro fotográfico sobre astronomia** junto a metadados como data, descrição e direitos autorais da imagem.

Ao final da página, a seção **Others Images** permite acessar registros de outros dias de forma aleatória.

Funcionalidades:
- Consumo da API **APOD**.
- Exibição do registro fotográfico do dia junto a seus metadados.
- `Discover new Images` - Botão responsável por direcionar para a página **OtherImageOfDayPage** onde podemos visualizar registros fotográficos de datas anteriores.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/7cae4b57-292f-4363-b1c8-ad30569c6400" />
  <img width="280" src="https://github.com/user-attachments/assets/5a8a0c51-aa40-43a2-a24e-858bc6e780fe" />
</p>

#### Validações e Estados
- Loading durante a requisição;
- Tratamento de falhas na comunicação com a API;
- Botão de `Refresh` para fazer uma nova requisição.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/f2dfece9-38b5-4d45-b770-e93630a89faa" />
  <img width="280" src="https://github.com/user-attachments/assets/9e046e82-bb23-4f3e-a8de-e408392bb9f6" />
</p>

### Other Image of Day Page

Responsável por consumir a API `APOD`, buscando registros **a partir de datas geradas de forma aleatória** e seus respectivos metadados. 

Funcionalidades:
- Consumo da API **APOD**.
- Exibição do registro fotográfico de uma data aleatória e seus metadados.
- `Refresh` - Botão responsável por gerar uma data aleatória e buscar um novo registro de acordo com essa data.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/6497db69-e630-4a79-a256-6adde4086207" />
  <img width="280" src="https://github.com/user-attachments/assets/7575b9a8-9823-404b-a7b3-aabcb7e84410" />
</p>

### Credits Page

Página criada com o objetivo de atribuir os devidos créditos aos artistas das fotografias e às licenças dos ícones utilizados durante o desenvolvimento da aplicação.

<p align="center">
  <img width="280" src="https://github.com/user-attachments/assets/bc6b1807-3dfa-4b4d-bd94-56b4c9a60f6c" />
  <img width="280" src="https://github.com/user-attachments/assets/80f8288b-916f-43e9-9cba-143b952c1c95" />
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
