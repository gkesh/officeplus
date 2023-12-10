<?php

namespace App\Models;

use App\Interfaces\Badged;
use App\Models\Badge;
use App\Traits\Enumifier;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasOne;

enum Mode: string implements Badged {
    use Enumifier;

    case CASH = 'CASH';
    case MIDTRANS = 'MIDTRANS';
    case CREDIT = 'CREDIT';
    case DEBIT = 'DEBIT';

    public function badge(): Badge {
        return match($this) {
            Mode::CASH => New Badge('green', 'money-bill'),
            Mode::MIDTRANS => new Badge('blue', 'wallet'),
            Mode::CREDIT => new Badge('amber', 'credit-card'),
            Mode::DEBIT => new Badge('red', 'credit-card')
        };
    }
}

enum TransactionState: string implements Badged {
    use Enumifier;

    case PAID = 'PAID';
    case PENDING = 'PENDING';
    case FAILED = 'FAILED';
    case REFUNDED = 'REFUNDED';

    public function badge(): Badge {
        return match($this) {
            TransactionState::PAID => new Badge('green', 'check'),
            TransactionState::PENDING => new Badge('blue', 'arrows-spin'),
            TransactionState::FAILED => new Badge('red', 'xmark'),
            TransactionState::REFUNDED => new Badge('amber', 'rotate-left')
        };
    }

    public function text(): string {
        return match($this) {
            TransactionState::PAID => 'PAID',
            TransactionState::PENDING => 'PENDING',
            TransactionState::FAILED => 'FAILED',
            TransactionState::REFUNDED => 'REFUNDED'
        };
    }
}

class Transaction extends Model
{
    use HasFactory;

    protected $fillable = [
        'subscription_id',
        'state',
        'transaction_code',
        'amount',
        'mode'
    ];

    protected $casts = [
        'mode' => Mode::class,
        'state' => TransactionState::class
    ];

    public function subscription (): HasOne {
        return $this->hasOne(Subscription::class, 'id', 'subscription_id');
    }
}
