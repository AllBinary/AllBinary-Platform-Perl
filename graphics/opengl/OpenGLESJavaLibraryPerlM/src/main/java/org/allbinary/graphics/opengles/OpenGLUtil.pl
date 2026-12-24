# Generated Code Do Not Modify

package org::allbinary::graphics::opengles::OpenGLUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::opengles::OpenGLUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{renderStrings} = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::renderer::RendererStrings'} // java::lang::Object::jload('org::allbinary::graphics::opengles::renderer::RendererStrings'))->getInstance();
    $self->{canvasStrings} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::CanvasStrings'} // java::lang::Object::jload('org::allbinary::graphics::displayable::CanvasStrings'))->getInstance();
    $self->{displayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
    $self->{preResourceImageUtil} = ($java::lang::Object::jloaded{'org::allbinary::image::PreResourceImageUtil'} // java::lang::Object::jload('org::allbinary::image::PreResourceImageUtil'))->getInstance();
    $self->{lockObject} = ($java::lang::Object::jloaded{'org::allbinary::thread::SynchObject'} // java::lang::Object::jload('org::allbinary::thread::SynchObject'))->new();
    $self->{anyType} = ($java::lang::Object::jloaded{'org::allbinary::thread::SynchObject'} // java::lang::Object::jload('org::allbinary::thread::SynchObject'))->new();
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{runnableList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{created} = 0;
    $self->{surfaceCreatedAndInitialized} = 0;
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::opengles::OpenGLUtil::instance;
}


sub onSurfaceCreated_j1 {
    my ($self, $gl) = @_;
        try {
            if (!($self->{created})) {
                $self->{created} = 1;
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put((($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START_LABEL} // 'null') . (java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLCapabilities'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLCapabilities'))->getInstance()) // 'null'), $self, $self->{renderStrings}->{ON_SURFACE_CREATED});
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{renderStrings}->{ON_SURFACE_CREATED}, $e);
            } else { die $jexception; }}
}


sub onSurfaceCreated_j2 {
    my ($self, $gl, $loadTextures) = @_;
        try {
            $loadTextures->load($gl);
            ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLLogUtil'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLLogUtil'))->getInstance()->logError($gl);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{renderStrings}->{ON_SURFACE_CREATED}, $e);
            } else { die $jexception; }}
}

sub onSurfaceCreated {
    my ($invocant, @arguments) = @_;
    return onSurfaceCreated_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return onSurfaceCreated_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method onSurfaceCreated takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub onSurfaceChanged {
    my ($self, $gl, $graphics) = @_;
        if (!($self->{surfaceCreatedAndInitialized})) {
            $graphics->init();
            $self->{surfaceCreatedAndInitialized} = 1;
        }
        $graphics->update();
        my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
        $progressCanvas->update($graphics);
        (($java::lang::Object::jloaded{'org::allbinary::image::opengles::OpenGLImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::opengles::OpenGLImageCacheFactory'))->getInstance())->update($gl);
        $self->processRunnables();
        $self->set($gl);
}


sub addImage {
    my ($self, $image) = @_;
        my $encapsulateImage = $self->{preResourceImageUtil}->encapsulate($image);
        if (!java::lang::Object::jsame($encapsulateImage, $image)
            ) {
            {; # synchronized ($self->{anyType})
                $self->{list}->add($encapsulateImage);
            }
            return $encapsulateImage;
        }
        return $image;
}


sub clear {
    my ($self) = @_;
        {; # synchronized ($self->{anyType})
            $self->{list}->clear();
        }
}


sub addRunnable {
    my ($self, $runnable) = @_;
        {; # synchronized ($self->{lockObject})
            if (!($self->{runnableList}->contains($runnable))) {
                $self->{runnableList}->add($runnable);
                $self->{displayInfoSingleton}->add($self->{canvasStrings}->{SCALED_IMAGES});
            }
        }
}


sub processRunnables {
    my ($self) = @_;
        {; # synchronized ($self->{lockObject})
            my $runnable = undef;
            my $size = $self->{runnableList}->size();
            for (my $index = 0; $index < $size; $index++) {
                $runnable = $self->{runnableList}->get($index);
                $runnable->run();
            }
            $self->{runnableList}->clear();
        }
}


# throws Exception
sub set {
    my ($self, $gl) = @_;
        my $size = $self->{list}->size();
        my $image = undef;
        for (my $index2 = 0; $index2 < $size; $index2++) {
            $image = $self->{list}->get($index2);
            $image->set($gl);
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::khronos::opengles::GL10 ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::device::LoadTextures ();
# lazy: use org::allbinary::device::OpenGLESGraphics ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvas ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::graphics::displayable::CanvasStrings ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::opengles::renderer::RendererStrings ();
# lazy: use org::allbinary::image::PreResourceImageUtil ();
# lazy: use org::allbinary::image::opengles::OpenGLESImage ();
# lazy: use org::allbinary::image::opengles::OpenGLImageCache ();
# lazy: use org::allbinary::image::opengles::OpenGLImageCacheFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::thread::SynchObject ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::graphics::opengles::OpenGLCapabilities ();
# lazy: use org::allbinary::graphics::opengles::OpenGLLogUtil ();

1;

