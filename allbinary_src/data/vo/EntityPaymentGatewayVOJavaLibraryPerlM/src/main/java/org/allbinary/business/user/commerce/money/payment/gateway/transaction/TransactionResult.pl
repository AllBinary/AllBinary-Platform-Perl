#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify

package org::allbinary::business::user::commerce::money::payment::gateway::transaction::TransactionResult;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::user::commerce::money::payment::gateway::transaction::TransactionResultInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{keyValuePairs} = undef unless exists $self->{keyValuePairs};
    $self->{result} = undef unless exists $self->{result};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of TransactionResult takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && !ref($arguments[0]);
    return _new1_2($class, @arguments);
}


sub _new1_1 {
    my ($class, $result) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        try {
            $self->{result} = $result;
            my $tokenizer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::tokens::Tokenizer'} // java::lang::Object::jload('org::allbinary::logic::string::tokens::Tokenizer'))->new(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{AMPERSAND});
            my $tokens = $tokenizer->getTokensFromString($result, ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new());
            my $tokenizer2 = ($java::lang::Object::jloaded{'org::allbinary::logic::string::tokens::Tokenizer'} // java::lang::Object::jload('org::allbinary::logic::string::tokens::Tokenizer'))->new(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{EQUALS});
            my $hashtable = $tokenizer2->getTokens($tokens);
            $self->{keyValuePairs}->putAll($hashtable);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $exceptionMessage = "TransactionResult Constructor Failed";
            $self->{logUtil}->putF($exceptionMessage, $self, $self->{commonStrings}->{CONSTRUCTOR});
            } else { die $jexception; }}
    return $self;
}


sub _new1_2 {
    my ($class, $keyValuePairs) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $keyValuePairs = $keyValuePairs;
        $self->{result} = "Needs to have the hashmap converted to string for other constructor";
    return $self;
}


sub toString {
    my ($self) = @_;
        return $self->{result};
}


sub toHashMap {
    my ($self) = @_;
        return $self->{keyValuePairs};
}


sub getAllPossibleKeys {
    my ($self) = @_;
        my $paymentTransactionKeysFactory = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance();
        my $verisignResponseKeys = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{RESULT}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{PNREF}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{RESPMSG}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{AUTHCODE}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{AVSADDR}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{AVSZIP}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{ORIGRESULT}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{STATUS}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{FRAUDCODE}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{FRAUDMSG}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{ERRCODE}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{SCORE}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{REASON1}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{REASON2}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{REASON3}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{EXCEPTION1}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{EXCEPTION2}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{EXCEPTION3}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{EXCEPTION4}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{EXCEPTION5}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{EXCEPTION6}));
        $verisignResponseKeys->add(java::lang::Object::jstring($paymentTransactionKeysFactory->{EXCEPTION7}));
        return $verisignResponseKeys;
}


sub getValues {
    my ($self) = @_;
        my $keyVector = $self->getAllPossibleKeys();
        my $valueVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $size = $keyVector->size();
        for (my $i = 0; $i < $size; $i++) {
            my $key = $keyVector->get($i);
            if ($self->{keyValuePairs}->containsKey($key)) {
                $valueVector->add($self->{keyValuePairs}->get($key));
            } else {
                my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
                $valueVector->add($stringUtil->{EMPTY_STRING});
            }
        }
        return $valueVector;
}


sub getPnRef {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{PNREF}));
}


sub getRespMsg {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{RESPMSG}));
}


sub getResult {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{RESULT}));
}


sub getScore {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{SCORE}));
}


sub getStatus {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{STATUS}));
}


sub getFraudCode {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{FRAUDCODE}));
}


sub getFraudMsg {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{FRAUDMSG}));
}


sub getOrigResult {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{ORIGRESULT}));
}


sub getAvsAddr {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{AVSADDR}));
}


sub getAvsZip {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{AVSZIP}));
}


sub getErrCode {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{ERRCODE}));
}


sub getException1 {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{EXCEPTION1}));
}


sub getException2 {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{EXCEPTION2}));
}


sub getException3 {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{EXCEPTION3}));
}


sub getException4 {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{EXCEPTION4}));
}


sub getException5 {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{EXCEPTION5}));
}


sub getException6 {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{EXCEPTION6}));
}


sub getException7 {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{EXCEPTION7}));
}


sub getReason1 {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{REASON1}));
}


sub getReason2 {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{REASON2}));
}


sub getReason3 {
    my ($self) = @_;
        return $self->{keyValuePairs}->get(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory'))->getInstance()->{REASON3}));
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::tokens::Tokenizer ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::business::user::commerce::money::payment::gateway::transaction::TransactionResultInterface ();
# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory ();

1;

