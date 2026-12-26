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
# package org.allbinary.game.input.event

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/input/event/DownGameKeyEventHandlerBase"

module ::Org; module Allbinary; module Game; module Input; module Event

class DownGameKeyEventHandler < DownGameKeyEventHandlerBase
    attr_accessor :playerInputIdFactory

    def jfields_org_allbinary_game_input_event_DownGameKeyEventHandler
        @playerInputIdFactory = ::Org::Allbinary::Game::Input::LocalPlayerInputIdFactory.getInstance()
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_input_event_DownGameKeyEventHandler_instance
    end
    

    def getInstanceForDevice(deviceId)
        playerInputId = @playerInputIdFactory.getPlayerForDevice(deviceId)
        return @@jfields_org_allbinary_game_input_event_DownGameKeyEventHandler_instanceArray[playerInputId]
    end
    java_overload :getInstanceForDevice, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def getInstanceForPlayer(playerInputId)
        return @@jfields_org_allbinary_game_input_event_DownGameKeyEventHandler_instanceArray[playerInputId]
    end
    java_overload :getInstanceForPlayer, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def initialize()
        super()
        jfields_org_allbinary_game_input_event_DownGameKeyEventHandler
    end
    

    def removeAllListeners()
        DownGameKeyEventHandler.superclass.java_super_method(:removeAllListeners, 0).bind(self).call()
        index = ((((@@jfields_org_allbinary_game_input_event_DownGameKeyEventHandler_instanceArray.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while index >= 0
            @@jfields_org_allbinary_game_input_event_DownGameKeyEventHandler_instanceArray[index].removeAllListeners()
            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    java_overload :removeAllListeners, 0
    

    def removeListenerSingleThreaded(eventListenerInterface)
        DownGameKeyEventHandler.superclass.java_super_method(:removeListenerSingleThreaded, 1).bind(self).call(eventListenerInterface)
        index = ((((@@jfields_org_allbinary_game_input_event_DownGameKeyEventHandler_instanceArray.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while index >= 0
            @@jfields_org_allbinary_game_input_event_DownGameKeyEventHandler_instanceArray[index].removeListenerSingleThreaded(eventListenerInterface)
            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    java_overload :removeListenerSingleThreaded, 1, -> { [::Org::Allbinary::Logic::Util::Event::EventListenerInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::Util::Event::EventListenerInterface)) end
    

    def removeListener(eventListenerInterface)
        java_monitor.synchronize do
        DownGameKeyEventHandler.superclass.java_super_method(:removeListener, 1).bind(self).call(eventListenerInterface)
        index = ((((@@jfields_org_allbinary_game_input_event_DownGameKeyEventHandler_instanceArray.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while index >= 0
            @@jfields_org_allbinary_game_input_event_DownGameKeyEventHandler_instanceArray[index].removeListener(eventListenerInterface)
            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        end
    end
    java_overload :removeListener, 1, -> { [::Org::Allbinary::Logic::Util::Event::EventListenerInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::Util::Event::EventListenerInterface)) end

    def self.instance()
        DownGameKeyEventHandler.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_input_event_DownGameKeyEventHandler_instance) ? @@jfields_org_allbinary_game_input_event_DownGameKeyEventHandler_instance : nil
    end

    def self.instance=(value)
        DownGameKeyEventHandler.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_input_event_DownGameKeyEventHandler_instance = value
    end

    def self.instanceArray()
        DownGameKeyEventHandler.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_input_event_DownGameKeyEventHandler_instanceArray) ? @@jfields_org_allbinary_game_input_event_DownGameKeyEventHandler_instanceArray : nil
    end

    def self.instanceArray=(value)
        DownGameKeyEventHandler.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_input_event_DownGameKeyEventHandler_instanceArray = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_input_event_DownGameKeyEventHandler_instance = DownGameKeyEventHandler.new()
            @@jfields_org_allbinary_game_input_event_DownGameKeyEventHandler_instanceArray = [DownGameKeyEventHandlerBase.new(), DownGameKeyEventHandlerBase.new(), DownGameKeyEventHandlerBase.new(), DownGameKeyEventHandlerBase.new(), DownGameKeyEventHandlerBase.new(), DownGameKeyEventHandlerBase.new()]
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            DownGameKeyEventHandler.java_static_fields
            return DownGameKeyEventHandler.const_get(name, false) if DownGameKeyEventHandler.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; module Input; autoload :LocalPlayerInputIdFactory, "org/allbinary/game/input/LocalPlayerInputIdFactory" unless const_defined?(:LocalPlayerInputIdFactory, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :EventListenerInterface, "org/allbinary/logic/util/event/EventListenerInterface" unless const_defined?(:EventListenerInterface, false); end; end; end; end; end

begin
    DownGameKeyEventHandler.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

