# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::thread::ConcurrentImageLoadingProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::thread::BaseImageLoadingProcessor';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{runnable} = undef unless exists $self->{runnable};
}


sub new {
    my ($class, $imageCache) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{runnable} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::thread::ImageCacheRunnable'->new($imageCache) };
    return $self;
}


sub runTask {
    my ($self) = @_;
    return $self->SUPER::runTask(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::runTask');
        if (!($self->{runnable}->isRunning())) {
            ($java::lang::Object::jloaded{'org::allbinary::thread::ImageThreadPool'} // java::lang::Object::jload('org::allbinary::thread::ImageThreadPool'))->getInstance()->runTask($self->{runnable});
        }
}
{
    package org::allbinary::thread::ImageCacheRunnable;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::thread::ABRunnable';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{imageCache} = undef unless exists $self->{imageCache};
    }
    

    sub new {
        my ($class, $imageCache) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            $self->{imageCache} = $imageCache;
        return $self;
    }
    

    sub run {
        my ($self) = @_;
        return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
            my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
            try {
                $self->setRunning(1);
                $self->{imageCache}->waitForLoadNow();
                $self->{imageCache}->loadImages();
                $self->{imageCache}->loadRemainingAnimations();
                $self->setRunning(0);
                my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
                if (!($progressCanvas->{inProgress})) {
                    $progressCanvas->endFromInitialLazyLoadingComplete();
                }
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $self->setRunning(0);
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $logUtil->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{RUN}, $e);
                } else { die $jexception; }}
    }
    }


use java::lang::Object ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvas ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::thread::BaseImageLoadingProcessor ();
use org::allbinary::thread::ABRunnable ();
# lazy: use org::allbinary::thread::ImageThreadPool ();

1;

