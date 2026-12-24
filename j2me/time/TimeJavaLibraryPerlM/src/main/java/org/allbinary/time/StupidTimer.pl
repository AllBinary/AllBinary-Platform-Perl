# Generated Code Do Not Modify

package org::allbinary::time::StupidTimer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance();
    $self->{threadObjectUtil} = ($java::lang::Object::jloaded{'org::allbinary::thread::ThreadObjectUtil'} // java::lang::Object::jload('org::allbinary::thread::ThreadObjectUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub visitBool {
    my ($self, $visitorInterface) = @_;
        my $result = $visitorInterface->visit($self->{nullUtil}->{NULL_OBJECT});
        my $result2 = ($result // java::lang::Object::jnpe());
        return $result2;
}


# throws Exception
sub visit {
    my ($self, $visitorInterface, $timeDelayHelper) = @_;
        my $tookTooLong = 0;
        my $WAITING_FOR = "Waiting for: ";
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($WAITING_FOR)->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($visitorInterface))), $self, $self->{commonStrings}->{VISIT});
        my $index = 0;
        while ($self->visitBool($visitorInterface)) {
            if (do { use integer; $index % 10 } == 0) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($WAITING_FOR)->appendint($index)), $self, $self->{commonStrings}->{VISIT});
            }
            (++$index > 2147483647 && ($index = -2147483648));
            {; # synchronized ($self)
                $self->{threadObjectUtil}->waitObjectFor($self, 1800);
            }
            if ($timeDelayHelper->isTimeTNT()) {
                $tookTooLong = 1;
                last;
            }
        }
        if ($tookTooLong) {
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{VISIT}, java::lang::Throwable::jnew('java::lang::Exception', java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Took Too Long: ")->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($visitorInterface)))));
        } else {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring($timeDelayHelper), $self, $self->{commonStrings}->{VISIT});
        }
}


# throws Exception
sub stopWaiting {
    my ($self) = @_;
        {; # synchronized ($self)
            $self->{threadObjectUtil}->notifyObject($self);
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::util::visitor::Visitor ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::thread::ThreadObjectUtil ();

1;

