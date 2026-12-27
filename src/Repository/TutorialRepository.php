<?php

namespace App\Repository;

use App\Entity\Tutorial;
use Doctrine\Bundle\DoctrineBundle\Repository\ServiceEntityRepository;
use Doctrine\ORM\QueryBuilder;
use Doctrine\Persistence\ManagerRegistry;

/**
 * @method Tutorial|null find($id, $lockMode = null, $lockVersion = null)
 * @method Tutorial|null findOneBy(array $criteria, array $orderBy = null)
 * @method Tutorial[]    findAll()
 * @method Tutorial[]    findBy(array $criteria, array $orderBy = null, $limit = null, $offset = null)
 */
class TutorialRepository extends ServiceEntityRepository
{
    public function __construct(ManagerRegistry $registry)
    {
        parent::__construct($registry, Tutorial::class);
    }

    // /**
    //  * @return Tutorial[] Returns an array of Tutorial objects
    //  */
    /*
    public function findByExampleField($value)
    {
        return $this->createQueryBuilder('t')
            ->andWhere('t.exampleField = :val')
            ->setParameter('val', $value)
            ->orderBy('t.id', 'ASC')
            ->setMaxResults(10)
            ->getQuery()
            ->getResult()
        ;
    }
    */

    /**
     * @param array $tutorialIds
     * @param array $tags
     * @param string $search
     * @param int $count
     * @return Tutorial[]|null
     */
    public function findXExcludingIds(array $tutorialIds, array $tags, string $search, int $count) :?array
    {
        $tutorials = $this->createQueryBuilder('t');
        $tags = array_keys($tags, "true");
        if (count($tutorialIds)) {
            $tutorials = $tutorials
                ->where('t.id NOT IN (:tutorialIds)')
                ->setParameter('tutorialIds', $tutorialIds);
        }
        if (count($tags)) {
            $condition = '(';
            foreach ($tags as $tag) {
                $condition .= sprintf('t.%s > 0 OR ', $tag);
            }
            $condition = substr($condition, 0, -3);
            $condition .= ')';
            $tutorials = $tutorials->andWhere($condition);
        }
        $tutorials = $tutorials
            ->andWhere('t.tutorial LIKE :val')
            ->setParameter('val', "%" . $search . "%")
            ->add('orderBy', 't.id ASC')
            ->setMaxResults($count)
            ->getQuery()
            ->getResult();
        return count($tutorials) ? $tutorials : null;
    }

    public function getWithSearchQueryBuilder(?string $term): QueryBuilder
    {
        $qb = $this->createQueryBuilder('t');
        return $qb
            ->orderBy('t.id', 'DESC')
            ;
    }

    /**
     * @param string $value
     * @return mixed
     */
    public function findBySearchOld(string $value)
    {
        return $this->createQueryBuilder('t')
            ->andWhere('t.tutorial LIKE :val')
            ->setParameter('val', "%" . $value . "%")
            ->orderBy('t.id', 'ASC')
            ->setMaxResults(10)
            ->getQuery()
            ->getResult();
    }

    /**
     * @param string $value
     * @param array $tags
     * @return mixed
     */
    public function findBySearch(string $value, array $tags) :?array
    {
        $tags = array_keys($tags, "true");
            if (count($tags)) {
            $tutorials = $this->createQueryBuilder('t');
            foreach ($tags as $tag) {
                $condition = sprintf('t.%s > 0', $tag);
                $tutorials->orWhere($condition);
            }
            $tutorials = $tutorials
                ->andWhere('t.tutorial LIKE :val')
                ->setParameter('val', "%" . $value . "%")
                ->orderBy('t.id', 'ASC')
                ->setMaxResults(10)
                ->getQuery()
                ->getResult();
        } else {
            $tutorials = $this->createQueryBuilder('t')
                ->andWhere('t.tutorial LIKE :val')
                ->setParameter('val', "%" . $value . "%")
                ->orderBy('t.id', 'ASC')
                ->setMaxResults(10)
                ->getQuery()
                ->getResult();
        }
        return $tutorials;
    }
}
