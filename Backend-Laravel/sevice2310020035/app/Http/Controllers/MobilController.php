<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Mobil;

class MobilController extends Controller
{
    public function index()
    {
        return Mobil::all();
    }

    public function store(Request $request)
    {
        $request->validate([
            'noplat_mobil' => 'required|string',
            'merk' => 'required|string',
            'warna' => 'required|string',
        ]);

        return Mobil::create($request->all());
    }

    public function show(string $id)
    {
        return Mobil::findOrFail($id);
    }

    public function update(Request $request, string $id)
    {
        \Log::info('Update Request Data:', $request->all());
        \Log::info('Update ID: ' . $id);

        $mobil = Mobil::find($id);

        if (!$mobil) {
            return response()->json([
                'message' => 'Mobil tidak ditemukan'
            ], 404);
        }

        $validated = $request->validate([
            'noplat_mobil' => 'required|string',
            'merk' => 'required|string',
            'warna' => 'required|string',
        ]);

        $mobil->update($validated);

        return response()->json([
            'message' => 'Mobil berhasil diupdate',
            'data' => $mobil
        ], 200);
    }

    public function destroy(string $id)
    {
        $mobil = Mobil::findOrFail($id);
        $mobil->delete();
        return response()->noContent();
    }
}
