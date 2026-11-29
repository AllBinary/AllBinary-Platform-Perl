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
    $self->{commonStrings} = 'org::allbinary::string::CommonStrings'->getInstance();
    $self->{tsUtil} = 'org::allbinary::TsUtil'->getInstance();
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
        my $gdResources = 'org::allbinary::game::gd::resource::GDResources'->getInstance();
        my $resourceStringArray = $gdResources->{resourceStringArray};
        my $size = scalar(@{$resourceStringArray});
        for (my $index = 0; $index < $size; $index++) {
            if (java::lang::Object::jsame($resourceStringArray->[$index], $key)
            ) {
                return unpack('l', pack('L', ($index) & 0xffffffff));
            }
        }
        $self->{logUtil}->putF(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append("unable to find key: ")->append('org::allbinary::logic::string::StringUtil'->getInstance()->toString($key))), $self, $self->{commonStrings}->{RUN});
        die ("RuntimeException");
}


# throws Exception
sub get {
    my ($self, $caller, $width, $height) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::get');
        my $foundIndex = $self->getIndexWH($width, $height);
        my $image = $self->getFromAvailable($foundIndex, $width, $height);
        if (java::lang::Object::jsame($image, ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE')))
            ) {
            $self->{volume} += $width * $height;
            if ($self->{volume} > 32000) {
                $self->{tsUtil}->gc();
                $self->{volume} = 0;
            }
            $image = $self->createImage($caller, $width, $height);
            my $widths = $self->{widths};
            if ($self->{nextIndex} > scalar(@{$widths}) - 1) {
                if ($foundIndex == -1) {
                    $foundIndex = $self->{nextIndex};
                    $widths->[$self->{nextIndex}] = $width;
                    $self->{heights}->[$self->{nextIndex}] = $height;
                    $self->{nextIndex}++;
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
            my $resourceUtil = 'org::allbinary::data::resource::ResourceUtil'->getInstance();
            my $resourceInputStream = $resourceUtil->getResourceAsStream($key);
            if (!defined($resourceInputStream)) {
                die (java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append("Image resource is not available for key: ")->append('org::allbinary::logic::string::StringUtil'->getInstance()->toString($key))));
            }
            try {
                $image = $self->createImageFromInputStream($key, $resourceInputStream);
            } catch ($e) {
                $self->{logUtil}->put("Exception: Trying Again After GC", $self, $self->{commonStrings}->{GET}, $e);
                $self->{logUtil}->putF(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append("InputStream: ")->append('org::allbinary::logic::string::StringUtil'->getInstance()->toString($resourceInputStream))), $self, $self->{commonStrings}->{GET});
                $self->{tsUtil}->gc();
                $self->{tsUtil}->gc();
                $self->{logUtil}->putF('org::allbinary::system::Memory'->getInfo(), $self, $self->{commonStrings}->{GET});
                'java::lang::Thread'->sleep(100);
                $image = $self->createImageFromInputStream($key, $resourceInputStream);
            }
            if ('org::allbinary::J2MEUtil'->isHTML()) {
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
use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::NullImage ();
use org::allbinary::J2MEUtil ();
use org::allbinary::TsUtil ();
use org::allbinary::data::resource::ResourceUtil ();
use org::allbinary::game::gd::resource::GDResources ();
use org::allbinary::logic::ABSystemWrapper ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::string::CommonStrings ();
use org::allbinary::system::Memory ();
use org::allbinary::image::ImageCacheBase ();
use java::lang::Thread ();

1;

