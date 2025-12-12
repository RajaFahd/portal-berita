<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Favorite;
use App\Models\News;
use Illuminate\Http\Request;

class FavoriteController extends Controller
{
    /**
     * Display a listing of user's favorites.
     */
    public function index(Request $request)
    {
        $favorites = Favorite::with(['news.user', 'news.comments'])
            ->where('user_id', $request->user()->id)
            ->latest()
            ->paginate(10);

        return response()->json([
            'success' => true,
            'data' => $favorites
        ]);
    }

    /**
     * Toggle favorite status for a news.
     */
    public function toggle(Request $request, $newsId)
    {
        $news = News::find($newsId);

        if (!$news) {
            return response()->json([
                'success' => false,
                'message' => 'News not found'
            ], 404);
        }

        $favorite = Favorite::where('user_id', $request->user()->id)
            ->where('news_id', $newsId)
            ->first();

        if ($favorite) {
            // Remove from favorites
            $favorite->delete();
            
            return response()->json([
                'success' => true,
                'message' => 'Removed from favorites',
                'is_favorited' => false
            ]);
        } else {
            // Add to favorites
            Favorite::create([
                'user_id' => $request->user()->id,
                'news_id' => $newsId,
            ]);

            return response()->json([
                'success' => true,
                'message' => 'Added to favorites',
                'is_favorited' => true
            ]);
        }
    }

    /**
     * Check if news is favorited.
     */
    public function check(Request $request, $newsId)
    {
        $isFavorited = Favorite::where('user_id', $request->user()->id)
            ->where('news_id', $newsId)
            ->exists();

        return response()->json([
            'success' => true,
            'is_favorited' => $isFavorited
        ]);
    }
}
