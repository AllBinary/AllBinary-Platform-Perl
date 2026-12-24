# Generated Code Do Not Modify

package org::allbinary::layer::LayerManager;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{systemWrapper} = ($java::lang::Object::jloaded{'org::allbinary::logic::ABSystemWrapper'} // java::lang::Object::jload('org::allbinary::logic::ABSystemWrapper'))->getInstance();
    $self->{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
    $self->{layerManagerLogging} = undef unless exists $self->{layerManagerLogging};
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{anyType} = ($java::lang::Object::jloaded{'org::allbinary::thread::SynchObject'} // java::lang::Object::jload('org::allbinary::thread::SynchObject'))->new();
}


sub new {
    my ($class, $layerManagerLogging) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->{layerManagerLogging} = $layerManagerLogging;
    return $self;
}


sub contains {
    my ($self, $layerInterface) = @_;
        return $self->{list}->contains($layerInterface);
}


# throws Exception
sub update {
    my ($self, $layerInterface) = @_;
        my $had = $self->{list}->remove($layerInterface);
        if ($had) {
            my $nextLayerInterface = undef;
            my $size = $self->{list}->size();
            for (my $index = 0; $index < $size; $index++) {
                $nextLayerInterface = $self->{list}->get($index);
                if ($layerInterface->getZP() > $nextLayerInterface->getZP()) {
                    $self->{list}->addAt($index, $layerInterface);
                    return;
                }
            }
            $self->{list}->add($layerInterface);
        }
}


# throws Exception
sub insert {
    my ($self, $layerInterface) = @_;
        my $nextLayerInterface = undef;
        my $size = $self->{list}->size();
        for (my $index = 0; $index < $size; $index++) {
            $nextLayerInterface = $self->{list}->get($index);
            if ($layerInterface->getZP() > $nextLayerInterface->getZP()) {
                $self->appendAt($layerInterface, $index);
                return;
            }
        }
        $self->append($layerInterface);
}


# throws Exception
sub append {
    my ($self, $layerInterface) = @_;
        $self->{layerManagerLogging}->append($layerInterface);
        $self->{list}->add($layerInterface);
}


# throws Exception
sub appendAt {
    my ($self, $layerInterface, $index) = @_;
        $self->{layerManagerLogging}->appendAt($layerInterface, $index);
        $self->{list}->addAt($index, $layerInterface);
}


# throws Exception
sub remove {
    my ($self, $layerInterface) = @_;
        {; # synchronized ($self->{anyType})
            $self->{layerManagerLogging}->remove($layerInterface);
            my $result = $self->{list}->remove($layerInterface);
            $self->{layerManagerLogging}->removeResult($self, $layerInterface, $result);
        }
}


sub getLayerAt {
    my ($self, $index) = @_;
        return $self->{list}->{objectArray}->[$index];
}


sub getSize {
    my ($self) = @_;
        return $self->{list}->size();
}


# throws Exception
sub cleanup {
    my ($self) = @_;
        {; # synchronized ($self->{anyType})
            $self->{list}->clear();
            $self->{layerManagerLogging}->clear();
            $self->{tsUtil}->gc();
            $self->{tsUtil}->gc();
        }
}


sub paint {
    my ($self, $g, $x, $y) = @_;
        {; # synchronized ($self->{anyType})
            my $comp = undef;
            for (my $index = $self->{list}->size(); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
                $comp = $self->{list}->{objectArray}->[$index];
                if (defined($comp) && $comp->isVisible()) {
                    $comp->paint($g);
                }
            }
        }
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::thread::SynchObject ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::ABSystemWrapper ();

1;

