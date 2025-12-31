<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use App\Models\Penyewaan;

class PenyewaanController extends Controller
{
    public function index()
    {
        return response()->json([
            'status' => 'success',
            'data' => Penyewaan::all()
        ], 200);
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'noplat_mobil'    => 'required|exists:mobil,noplat_mobil',
            'tanggal_sewa'    => 'required|date',
            'tanggal_kembali' => 'required|date|after_or_equal:tanggal_sewa',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'status' => 'error',
                'message' => 'Validasi gagal',
                'errors' => $validator->errors()
            ], 422);
        }

        $penyewaan = Penyewaan::create($validator->validated());

        return response()->json([
            'status' => 'success',
            'message' => 'Data penyewaan berhasil disimpan',
            'data' => $penyewaan
        ], 201);
    }

    public function show($id)
    {
        $penyewaan = Penyewaan::findOrFail($id);

        return response()->json([
            'status' => 'success',
            'data' => $penyewaan
        ], 200);
    }

    public function update(Request $request, $id)
    {
        $penyewaan = Penyewaan::find($id);

        if (!$penyewaan) {
            return response()->json([
                'status' => 'error',
                'message' => 'Data penyewaan tidak ditemukan'
            ], 404);
        }

        $validator = Validator::make($request->all(), [
            'noplat_mobil'    => 'required|exists:mobil,noplat_mobil',
            'tanggal_sewa'    => 'required|date',
            'tanggal_kembali' => 'required|date|after_or_equal:tanggal_sewa',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'status' => 'error',
                'message' => 'Validasi gagal',
                'errors' => $validator->errors()
            ], 422);
        }

        $penyewaan->update($validator->validated());

        return response()->json([
            'status' => 'success',
            'message' => 'Data penyewaan berhasil diupdate',
            'data' => $penyewaan
        ], 200);
    }

    public function destroy($id)
    {
        $penyewaan = Penyewaan::findOrFail($id);
        $penyewaan->delete();

        return response()->json([
            'status' => 'success',
            'message' => 'Data penyewaan berhasil dihapus'
        ], 200);
    }
}
