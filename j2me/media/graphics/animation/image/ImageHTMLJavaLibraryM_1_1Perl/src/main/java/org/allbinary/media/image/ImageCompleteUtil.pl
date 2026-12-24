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

package org::allbinary::media::image::ImageCompleteUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::ImageCompleteUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{ISREADY} = "isReady";
    $self->{COMPLETE} = "Image loading complete for: ";
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::ImageCompleteUtil::instance;
}


# throws Exception
sub waitForImage {
    my ($self, $image, $name) = @_;
}


# throws Exception
sub isReady {
    my ($self, $image, $name, $timeDelayHelper) = @_;
        my $playnImage = $image;
        my $playnCoreImage = $playnImage->getImage();
        if (!($playnCoreImage->isReady()) || $playnCoreImage->width() + $playnCoreImage->height() <= 0.0) {
            $self->handleTimeout($name);
            return 0;
        }
        if (!($image->isReady())) {
            $image->init($image->getImage());
            if (!($image->isReady())) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Waiting for Not Ready Image: " . ($image->getName() // 'null'), $self, $self->{ISREADY});
            }
        }
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(($self->{COMPLETE} // 'null') . ($image->getName() // 'null'), $self, $commonStrings->{SUCCESS});
        return 1;
}


# throws Exception
sub handleTimeout {
    my ($self, $name) = @_;
}


# throws Exception
sub waitForAll {
    my ($self) = @_;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::microemu::device::playn::PlaynImage ();
use playn::core::CoreImage ();

1;

