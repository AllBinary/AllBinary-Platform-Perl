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

package org::allbinary::image::ImageCache;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'org::allbinary::image::ImageCacheBase';

tie our $NULL_IMAGE_CACHE, 'java::lang::LazyStatic', sub { 'org::allbinary::image::ImageCache'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub addListener {
    my ($self, $renderer) = @_;
    return $self->SUPER::addListener(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addListener');
}


sub getIndex {
    my ($self, $key) = @_;
    return $self->SUPER::getIndex(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getIndex');
        my $gdResources = ($java::lang::Object::jloaded{'org::allbinary::game::gd::resource::GDResources'} // java::lang::Object::jload('org::allbinary::game::gd::resource::GDResources'))->getInstance();
        my $resourceStringArray = $gdResources->{resourceStringArray};
        my $size = scalar(@{$resourceStringArray});
        for (my $index = 0; $index < $size; $index++) {
            if (java::lang::Object::jsame($resourceStringArray->[$index], $key)
            ) {
                return $index;
            }
        }
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("unable to find key: ")->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($key))), $self, $self->{commonStrings}->{RUN});
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub get {
    my ($self, $caller, $width, $height) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::get');
        my $foundIndex = $self->getIndexWH($width, $height);
        my $image = $self->getFromAvailable($foundIndex, $width, $height);
        if (java::lang::Object::jsame($image, ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')))
            ) {
            $self->{volume} = (((($self->{volume} + ((((($width * $height) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
            if ($self->{volume} > 32000) {
                $self->{tsUtil}->gc();
                $self->{volume} = 0;
            }
            $image = $self->createImage($caller, $width, $height);
            my $widths = $self->{widths};
            if ($self->{nextIndex} > ((((scalar(@{$widths}) - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
                if ($foundIndex == -1) {
                    $foundIndex = $self->{nextIndex};
                    $widths->[$self->{nextIndex}] = $width;
                    $self->{heights}->[$self->{nextIndex}] = $height;
                    (++$self->{nextIndex} > 2147483647 && ($self->{nextIndex} = -2147483648));
                }
                $self->{listOfList}->[$foundIndex]->add($image);
            }
        }
        return $image;
}


# throws Exception
sub getWithKey {
    my ($self, $key) = @_;
    return $self->SUPER::getWithKey(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getWithKey');
        my $image = $self->getImage($key);
        if (java::lang::Object::jsame($image, ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')))
            ) {
            my $resourceUtil = ($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance();
            my $resourceInputStream = $resourceUtil->getResourceAsStream($key);
            if (!defined($resourceInputStream)) {
                die java::lang::Throwable::jnew('java::lang::RuntimeException', java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Image resource is not available for key: ")->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($key))));
            }
            try {
                $image = $self->createImageFromInputStream($key, $resourceInputStream);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $self->{logUtil}->put("Exception: Trying Again After GC", $self, $self->{commonStrings}->{GET}, $e);
                $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("InputStream: ")->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($resourceInputStream))), $self, $self->{commonStrings}->{GET});
                $self->{tsUtil}->gc();
                $self->{tsUtil}->gc();
                $self->{logUtil}->putF(($java::lang::Object::jloaded{'org::allbinary::system::Memory'} // java::lang::Object::jload('org::allbinary::system::Memory'))->getInfo(), $self, $self->{commonStrings}->{GET});
                'java::lang::Thread'->sleep(100);
                $image = $self->createImageFromInputStream($key, $resourceInputStream);
                } else { die $jexception; }
        }
            if (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML()) {
            } else {
                $resourceInputStream->close();
            }
            $self->{hashtable}->put($key, $image);
        }
        return $image;
}


# throws Exception
sub loadImageForAnimation {
    my ($self) = @_;
    return $self->SUPER::loadImageForAnimation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::loadImageForAnimation');
}


sub progressEnded {
    my ($self) = @_;
    return $self->SUPER::progressEnded(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::progressEnded');
}


sub runTask {
    my ($self) = @_;
    return $self->SUPER::runTask(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::runTask');
}


sub isLazy {
    my ($self) = @_;
    return $self->SUPER::isLazy(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isLazy');
        return 0;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::InputStream ();
# lazy: use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::NullImage ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::data::resource::ResourceUtil ();
# lazy: use org::allbinary::game::gd::resource::GDResources ();
# lazy: use org::allbinary::logic::ABSystemWrapper ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::system::Memory ();
use org::allbinary::image::ImageCacheBase ();
use java::lang::Thread ();

1;

