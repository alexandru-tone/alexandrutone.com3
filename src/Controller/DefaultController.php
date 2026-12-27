<?php

namespace App\Controller;

use App\Entity\Tutorial;
use App\Repository\TutorialRepository;
use Doctrine\ORM\EntityManagerInterface;
use Knp\Component\Pager\PaginatorInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\JsonResponse;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

class DefaultController extends AbstractController
{
    #[Route('/', name: 'homepage')]
    public function homepage(): Response
    {
        return $this->render('homepage.html.twig');
    }

    #[Route('/contact', name: 'contact')]
    public function contact(): Response
    {
        return $this->render('contact.html.twig');
    }

    #[Route('/tutorials', name: 'tutorials')]
    public function tutorials(Request $request, TutorialRepository $repository): Response
    {
        $tutorials = false;
        if ($request->get('search')) {
            $javascript = $request->get('javascript') ?? false;
            $php = $request->get('php') ?? false;
            $mysql = $request->get('mysql') ?? false;
            $linux = $request->get('linux') ?? false;
            $python = $request->get('python') ?? false;
            $tags = $this->getTags();
            foreach ($tags as $tag => $value) {
                $tags[$tag] = $$tag;
            }
            /** @var Tutorial[]|null $tutorials */
            $tutorials = $repository->findBySearch($request->get('search'), $tags);
        }
        if (!$tutorials) {
            $tags = $this->getTags();
            $excludingIds = [];
            /** @var Tutorial[] $tutorials */
            $tutorials = $repository->findXExcludingIds($excludingIds, $tags, '', 3);
        }
        return $this->render('tutorials.html.twig', [
            'tutorials' => $tutorials
        ]);
    }

    /**
     * @Route("/tutorials1")
     * @param TutorialRepository $repository
     * @param Request $request
     * @param PaginatorInterface $paginator
     * @return Response
     */
//    public function tutorials1(TutorialRepository $repository, Request $request, PaginatorInterface $paginator)
//    {
//        $q = $request->query->get('q');
//        $queryBuilder = $repository->getWithSearchQueryBuilder($q);
//        $pagination = $paginator->paginate(
//            $queryBuilder, /* query NOT result */
//            $request->query->getInt('page', 1),
//            2
//        );
//        return $this->render('tutorials1.html.twig', [
//            'pagination' => $pagination
//        ]);
//    }

    /**
     * @Route("/tutorials2")
     * @return Response
     */
//    public function tutorials2()
//    {
//        $repository = $this->getDoctrine()->getRepository(Tutorial::class);
//        $tutorials = $repository->findAll();
//        return $this->render('tutorials2.html.twig', [
//            'tutorials' => $tutorials
//        ]);
//    }

    #[Route('/getOne', name: 'get_one')]
    public function findOneExcludingIds(Request $request, TutorialRepository $repository): JsonResponse
    {
//        $tags = $request->request->all();
        $tutorialIds = $request->get('tutorialIds') ?? [];
        $tags = $request->get('tags');
        $search = $request->get('search');
        $tutorials = $repository->findXExcludingIds($tutorialIds, $tags, $search, 1);
        $tutorial = [];
        if ($tutorials && count($tutorials)) {
            /** @var Tutorial $tutorial */
            $tutorial = $tutorials[0];
            /** @var array $tutorial */
            $tutorial = $tutorial->toArray();
        }
        return new JsonResponse($tutorial);
    }

    /**
     * @return array
     */
    private function getTags()
    {
        return [
            'javascript' => false,
            'php' => false,
            'mysql' => false,
            'linux' => false,
            'python' => false
        ];
    }
}