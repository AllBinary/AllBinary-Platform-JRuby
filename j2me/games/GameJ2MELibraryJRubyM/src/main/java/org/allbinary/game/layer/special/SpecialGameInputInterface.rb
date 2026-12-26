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
# frozen_string_literal: false
# package org.allbinary.game.layer.special

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/graphics/paint/PaintableInterface"

module ::Org; module Allbinary; module Game; module Layer; module Special

module SpecialGameInputInterface
    include ::Org::Allbinary::Graphics::Paint::PaintableInterface
    

    # throws Exception
    def up()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :up, 0
    

    # throws Exception
    def down()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :down, 0
    

    # throws Exception
    def right()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :right, 0
    

    # throws Exception
    def left()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :left, 0
    

    # throws Exception
    def strafeLeft()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :strafeLeft, 0
    

    # throws Exception
    def strafeRight()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :strafeRight, 0
    

    # throws Exception
    def fire(layerManager, gameKeyEvent)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :fire, 2, -> { [::Org::Allbinary::Layer::AllBinaryLayerManager, ::Org::Allbinary::Game::Input::Event::GameKeyEvent] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::AllBinaryLayerManager)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Input::Event::GameKeyEvent)) end
    

    # throws Exception
    def special1(layerManager, gameKeyEvent)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :special1, 2, -> { [::Org::Allbinary::Layer::AllBinaryLayerManager, ::Org::Allbinary::Game::Input::Event::GameKeyEvent] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::AllBinaryLayerManager)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Input::Event::GameKeyEvent)) end
    

    # throws Exception
    def special2(layerManager, gameKeyEvent)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :special2, 2, -> { [::Org::Allbinary::Layer::AllBinaryLayerManager, ::Org::Allbinary::Game::Input::Event::GameKeyEvent] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::AllBinaryLayerManager)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Input::Event::GameKeyEvent)) end
    

    # throws Exception
    def special3(layerManager, gameKeyEvent)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :special3, 2, -> { [::Org::Allbinary::Layer::AllBinaryLayerManager, ::Org::Allbinary::Game::Input::Event::GameKeyEvent] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::AllBinaryLayerManager)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Input::Event::GameKeyEvent)) end
    

    # throws Exception
    def special4(layerManager, gameKeyEvent)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :special4, 2, -> { [::Org::Allbinary::Layer::AllBinaryLayerManager, ::Org::Allbinary::Game::Input::Event::GameKeyEvent] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::AllBinaryLayerManager)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Input::Event::GameKeyEvent)) end
    

    # throws Exception
    def special5(layerManager, gameKeyEvent)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :special5, 2, -> { [::Org::Allbinary::Layer::AllBinaryLayerManager, ::Org::Allbinary::Game::Input::Event::GameKeyEvent] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::AllBinaryLayerManager)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Game::Input::Event::GameKeyEvent)) end
end

module ::Org; module Allbinary; module Game; module Input; module Event; autoload :GameKeyEvent, "org/allbinary/game/input/event/GameKeyEvent" unless const_defined?(:GameKeyEvent, false); end; end; end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayerManager, "org/allbinary/layer/AllBinaryLayerManager" unless const_defined?(:AllBinaryLayerManager, false); end; end; end

end; end; end; end; end

