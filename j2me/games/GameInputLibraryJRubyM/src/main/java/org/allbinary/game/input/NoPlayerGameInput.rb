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
# package org.allbinary.game.input

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/input/PlayerGameInput"

module ::Org; module Allbinary; module Game; module Input

class NoPlayerGameInput < PlayerGameInput
    

    def self.getInstance()
        return SINGLETON
    end
    

    def initialize()
        super(::Org::Allbinary::Util::BasicArrayListD.new(), ::Org::Allbinary::Util::BasicArrayListD.new(), -1)
    end
    

    def onDownGameKeyEvent(gameKeyEvent)
        java_monitor.synchronize do
        end
    end
    java_overload :onDownGameKeyEvent, 1, -> { [::Org::Allbinary::Game::Input::Event::GameKeyEvent] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Input::Event::GameKeyEvent)) end
    

    def onUpGameKeyEvent(gameKeyEvent)
        java_monitor.synchronize do
        end
    end
    java_overload :onUpGameKeyEvent, 1, -> { [::Org::Allbinary::Game::Input::Event::GameKeyEvent] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Input::Event::GameKeyEvent)) end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:SINGLETON, NoPlayerGameInput.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:SINGLETON].include?(name)
            NoPlayerGameInput.java_static_fields
            return NoPlayerGameInput.const_get(name, false) if NoPlayerGameInput.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; module Input; module Event; autoload :GameKeyEvent, "org/allbinary/game/input/event/GameKeyEvent" unless const_defined?(:GameKeyEvent, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end

begin
    NoPlayerGameInput.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

