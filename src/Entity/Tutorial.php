<?php

namespace App\Entity;

use App\Repository\TutorialRepository;
use Doctrine\ORM\Mapping as ORM;

#[ORM\Entity(repositoryClass: TutorialRepository::class)]
class Tutorial
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column(type: 'integer')]
    private ?int $id = null;

    #[ORM\Column(type: 'string', length: 50)]
    private ?string $title = null;

    #[ORM\Column(type: 'string', length: 50)]
    private ?string $slug = null;

    #[ORM\Column(type: 'string', length: 50)]
    private ?string $short = null;

    #[ORM\Column(type: 'text')]
    private ?string $tutorial = null;

    #[ORM\Column(type: 'boolean', nullable: true)]
    private ?bool $javascript = null;

    #[ORM\Column(type: 'boolean', nullable: true)]
    private ?bool $php = null;

    #[ORM\Column(type: 'boolean', nullable: true)]
    private ?bool $mysql = null;

    #[ORM\Column(type: 'boolean', nullable: true)]
    private ?bool $linux = null;

    #[ORM\Column(type: 'boolean', nullable: true)]
    private ?bool $python = null;

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getTitle(): ?string
    {
        return $this->title;
    }

    public function setTitle(string $title): self
    {
        $this->title = $title;

        return $this;
    }

    public function getSlug(): ?string
    {
        return $this->slug;
    }

    public function setSlug(string $slug): self
    {
        $this->slug = $slug;

        return $this;
    }

    public function getShort(): ?string
    {
        return $this->short;
    }

    public function setShort(string $short): self
    {
        $this->short = $short;

        return $this;
    }

    /**
     * @return mixed
     */
    public function getTutorial()
    {
        return $this->tutorial;
    }

    /**
     * @param mixed $tutorial
     */
    public function setTutorial($tutorial): void
    {
        $this->tutorial = $tutorial;
    }

    public function getJavascript(): ?bool
    {
        return $this->javascript;
    }

    public function setJavascript(?bool $javascript): self
    {
        $this->javascript = $javascript;

        return $this;
    }

    public function getPhp(): ?bool
    {
        return $this->php;
    }

    public function setPhp(?bool $php): self
    {
        $this->php = $php;

        return $this;
    }

    public function getMysql(): ?bool
    {
        return $this->mysql;
    }

    public function setMysql(?bool $mysql): self
    {
        $this->mysql = $mysql;

        return $this;
    }

    public function getLinux(): ?bool
    {
        return $this->linux;
    }

    public function setLinux(?bool $linux): self
    {
        $this->linux = $linux;

        return $this;
    }

    public function getPython(): ?bool
    {
        return $this->python;
    }

    public function setPython(?bool $python): self
    {
        $this->python = $python;

        return $this;
    }

    public function toArray()
    {
        return [
            'id' => $this->getId(),
            'title' => $this->getTitle(),
            'tutorial' => $this->getTutorial(),
            'javascript' => $this->getJavascript(),
            'php' => $this->getPhp(),
            'mysql' => $this->getMysql(),
            'linux' => $this->getLinux(),
            'python' => $this->getPython()
        ];
    }
}
