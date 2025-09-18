<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Support\Str;
use Illuminate\Database\Eloquent\SoftDeletes;

class CosmeticBenefit extends Model
{
    use SoftDeletes;

    protected $fillable = [
        'name',
        'cosmetic_id',
    ];


}
