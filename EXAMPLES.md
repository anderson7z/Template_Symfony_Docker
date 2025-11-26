# 📚 Exemplos de Uso

Este arquivo contém exemplos práticos de como usar o template Symfony + Docker.

## 🎯 Casos de Uso Comuns

### 1. Criar uma API REST

```bash
# 1. Instalar API Platform
./scripts/composer.sh require api

# 2. Criar uma Entity
./scripts/symfony.sh make:entity Product
# name: string
# price: decimal
# description: text

# 3. Criar migration
./scripts/symfony.sh make:migration

# 4. Executar migration
./scripts/symfony.sh doctrine:migrations:migrate

# 5. Acessar a API
# http://localhost:8080/api
```

### 2. Criar um CRUD Completo

```bash
# 1. Criar Entity
./scripts/symfony.sh make:entity Article
# title: string
# content: text
# publishedAt: datetime

# 2. Criar migration e executar
./scripts/symfony.sh make:migration
./scripts/symfony.sh doctrine:migrations:migrate

# 3. Criar CRUD completo (Controller + Templates)
./scripts/symfony.sh make:crud Article

# 4. Acessar
# http://localhost:8080/article
```

### 3. Sistema de Autenticação

```bash
# 1. Criar User entity
./scripts/symfony.sh make:user
# Class name: User
# Store in database: yes
# Property for email: email
# Hash passwords: yes

# 2. Criar migration
./scripts/symfony.sh make:migration
./scripts/symfony.sh doctrine:migrations:migrate

# 3. Criar formulário de login
./scripts/symfony.sh make:auth
# Choose: Login form authenticator

# 4. Criar formulário de registro
./scripts/symfony.sh make:registration-form

# 5. Criar primeiro usuário (via console)
./scripts/symfony.sh make:command app:create-user
```

### 4. Upload de Arquivos

```bash
# 1. Instalar VichUploaderBundle
./scripts/composer.sh require vich/uploader-bundle

# 2. Configurar em config/packages/vich_uploader.yaml
# 3. Adicionar mapeamento na Entity
# 4. Criar form com FileType
```

### 5. Envio de Emails

```bash
# 1. Já está configurado com MailHog!
# 2. Criar um controller para enviar email

# src/Controller/EmailController.php
```

```php
use Symfony\Component\Mailer\MailerInterface;
use Symfony\Component\Mime\Email;

#[Route('/send-email')]
public function sendEmail(MailerInterface $mailer): Response
{
    $email = (new Email())
        ->from('noreply@example.com')
        ->to('user@example.com')
        ->subject('Teste de Email')
        ->text('Conteúdo do email')
        ->html('<p>Conteúdo HTML</p>');

    $mailer->send($email);

    return new Response('Email enviado!');
}
```

```bash
# 3. Acessar http://localhost:8080/send-email
# 4. Ver email em http://localhost:8025
```

### 6. Cache com Redis

```php
// src/Service/CacheService.php
use Symfony\Contracts\Cache\CacheInterface;

class ProductService
{
    public function __construct(private CacheInterface $cache)
    {
    }

    public function getProducts(): array
    {
        return $this->cache->get('products_list', function () {
            // Buscar do banco de dados
            return $this->repository->findAll();
        });
    }
}
```

### 7. Fixtures (Dados de Teste)

```bash
# 1. Instalar DoctrineFixturesBundle
./scripts/composer.sh require --dev orm-fixtures

# 2. Criar fixture
./scripts/symfony.sh make:fixtures ProductFixtures

# 3. Editar src/DataFixtures/ProductFixtures.php
```

```php
public function load(ObjectManager $manager): void
{
    for ($i = 0; $i < 20; $i++) {
        $product = new Product();
        $product->setName('Product ' . $i);
        $product->setPrice(mt_rand(10, 100));
        $manager->persist($product);
    }
    
    $manager->flush();
}
```

```bash
# 4. Carregar fixtures
./scripts/symfony.sh doctrine:fixtures:load
```

### 8. Testes Automatizados

```bash
# 1. Instalar PHPUnit
./scripts/composer.sh require --dev phpunit/phpunit symfony/test-pack

# 2. Criar teste
./scripts/symfony.sh make:test
# Choose: TestCase (for unit tests)
# Name: ProductTest

# 3. Executar testes
./scripts/test.sh

# 4. Com coverage
docker-compose exec php php bin/phpunit --coverage-html var/coverage
```

### 9. Webpack Encore (Assets)

```bash
# 1. Instalar Webpack Encore
./scripts/composer.sh require symfony/webpack-encore-bundle

# 2. Instalar dependências Node
docker-compose exec php npm install

# 3. Compilar assets (dev)
docker-compose exec php npm run dev

# 4. Watch mode (desenvolvimento)
docker-compose exec php npm run watch

# 5. Build para produção
docker-compose exec php npm run build
```

### 10. Migrations Avançadas

```bash
# Criar migration vazia
./scripts/symfony.sh make:migration

# Executar migrations
./scripts/symfony.sh doctrine:migrations:migrate

# Reverter última migration
./scripts/symfony.sh doctrine:migrations:migrate prev

# Ver status
./scripts/symfony.sh doctrine:migrations:status

# Executar migration específica
./scripts/symfony.sh doctrine:migrations:execute --up 20231120120000

# Gerar SQL sem executar
./scripts/symfony.sh doctrine:migrations:migrate --dry-run
```

## 🔧 Comandos Úteis do Dia a Dia

### Desenvolvimento

```bash
# Ver rotas
./scripts/symfony.sh debug:router

# Ver serviços
./scripts/symfony.sh debug:container

# Ver configuração
./scripts/symfony.sh debug:config framework

# Limpar cache
make cc

# Ver logs em tempo real
make logs-php

# Acessar shell do PHP
make shell-php
```

### Banco de Dados

```bash
# Criar banco
make db-create

# Resetar banco (cuidado!)
make db-reset

# Executar SQL
docker-compose exec database mysql -u${DB_USER} -p${DB_PASSWORD} ${DB_NAME} -e "SELECT * FROM users;"

# Backup
make backup

# Restore
make restore file=backups/arquivo.sql.gz
```

### Composer

```bash
# Instalar pacote
./scripts/composer.sh require symfony/mailer

# Remover pacote
./scripts/composer.sh remove symfony/mailer

# Atualizar tudo
./scripts/composer.sh update

# Atualizar pacote específico
./scripts/composer.sh update symfony/framework-bundle

# Verificar vulnerabilidades
./scripts/composer.sh audit
```

## 🎨 Exemplos de Entities

### Entity com Relacionamentos

```php
// src/Entity/Post.php
#[ORM\Entity]
class Post
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\Column(length: 255)]
    private ?string $title = null;

    #[ORM\Column(type: Types::TEXT)]
    private ?string $content = null;

    #[ORM\ManyToOne(inversedBy: 'posts')]
    #[ORM\JoinColumn(nullable: false)]
    private ?User $author = null;

    #[ORM\OneToMany(mappedBy: 'post', targetEntity: Comment::class)]
    private Collection $comments;

    #[ORM\ManyToMany(targetEntity: Tag::class, inversedBy: 'posts')]
    private Collection $tags;

    public function __construct()
    {
        $this->comments = new ArrayCollection();
        $this->tags = new ArrayCollection();
    }
}
```

### Entity com Upload

```php
// src/Entity/Product.php
use Vich\UploaderBundle\Mapping\Annotation as Vich;

#[ORM\Entity]
#[Vich\Uploadable]
class Product
{
    #[ORM\Column(length: 255, nullable: true)]
    private ?string $imageName = null;

    #[Vich\UploadableField(mapping: 'products', fileNameProperty: 'imageName')]
    private ?File $imageFile = null;

    #[ORM\Column(nullable: true)]
    private ?\DateTimeImmutable $updatedAt = null;

    public function setImageFile(?File $imageFile = null): void
    {
        $this->imageFile = $imageFile;

        if (null !== $imageFile) {
            $this->updatedAt = new \DateTimeImmutable();
        }
    }
}
```

## 🌐 Exemplos de Controllers

### Controller REST API

```php
// src/Controller/Api/ProductController.php
namespace App\Controller\Api;

use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\JsonResponse;
use Symfony\Component\Routing\Annotation\Route;

#[Route('/api/products', name: 'api_products_')]
class ProductController extends AbstractController
{
    #[Route('', name: 'index', methods: ['GET'])]
    public function index(ProductRepository $repository): JsonResponse
    {
        $products = $repository->findAll();
        
        return $this->json($products, 200, [], [
            'groups' => ['product:read']
        ]);
    }

    #[Route('/{id}', name: 'show', methods: ['GET'])]
    public function show(Product $product): JsonResponse
    {
        return $this->json($product, 200, [], [
            'groups' => ['product:read', 'product:detail']
        ]);
    }

    #[Route('', name: 'create', methods: ['POST'])]
    public function create(Request $request): JsonResponse
    {
        // Implementar criação
        return $this->json(['message' => 'Created'], 201);
    }
}
```

## 📝 Exemplos de Forms

### Form Complexo

```php
// src/Form/ProductType.php
class ProductType extends AbstractType
{
    public function buildForm(FormBuilderInterface $builder, array $options): void
    {
        $builder
            ->add('name', TextType::class, [
                'label' => 'Nome do Produto',
                'attr' => ['class' => 'form-control']
            ])
            ->add('price', MoneyType::class, [
                'currency' => 'BRL'
            ])
            ->add('category', EntityType::class, [
                'class' => Category::class,
                'choice_label' => 'name',
                'placeholder' => 'Selecione uma categoria'
            ])
            ->add('tags', EntityType::class, [
                'class' => Tag::class,
                'choice_label' => 'name',
                'multiple' => true,
                'expanded' => true
            ])
            ->add('imageFile', FileType::class, [
                'required' => false,
                'mapped' => false
            ])
            ->add('submit', SubmitType::class, [
                'label' => 'Salvar',
                'attr' => ['class' => 'btn btn-primary']
            ]);
    }
}
```

## 🔐 Exemplos de Security

### Voter Personalizado

```php
// src/Security/Voter/PostVoter.php
class PostVoter extends Voter
{
    const EDIT = 'edit';
    const DELETE = 'delete';

    protected function supports(string $attribute, mixed $subject): bool
    {
        return in_array($attribute, [self::EDIT, self::DELETE])
            && $subject instanceof Post;
    }

    protected function voteOnAttribute(string $attribute, mixed $subject, TokenInterface $token): bool
    {
        $user = $token->getUser();

        if (!$user instanceof User) {
            return false;
        }

        /** @var Post $post */
        $post = $subject;

        return match($attribute) {
            self::EDIT => $this->canEdit($post, $user),
            self::DELETE => $this->canDelete($post, $user),
            default => false
        };
    }

    private function canEdit(Post $post, User $user): bool
    {
        return $user === $post->getAuthor();
    }

    private function canDelete(Post $post, User $user): bool
    {
        return $user === $post->getAuthor() || in_array('ROLE_ADMIN', $user->getRoles());
    }
}
```

---

**💡 Dica**: Consulte a [documentação oficial do Symfony](https://symfony.com/doc) para mais exemplos e detalhes!
