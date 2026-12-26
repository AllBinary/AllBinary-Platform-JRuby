# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer.capital.event

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer; module Capital; module Event

class CapitalEventHandlerFactory
    

    def self.static_init
        index = ((((@@jfields_org_allbinary_game_layer_capital_event_CapitalEventHandlerFactory_capitalEventHandlerArray.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while index >= 0
            @@jfields_org_allbinary_game_layer_capital_event_CapitalEventHandlerFactory_capitalEventHandlerArray[index] = CapitalEventHandler.new()
            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    

    def self.getInstance(groupInterface)
        groupId = ((groupInterface.getGroupId()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        return @@jfields_org_allbinary_game_layer_capital_event_CapitalEventHandlerFactory_capitalEventHandlerArray[groupId]
    end
    

    def self.removeAll()
        index = ((((@@jfields_org_allbinary_game_layer_capital_event_CapitalEventHandlerFactory_capitalEventHandlerArray.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while index >= 0
            @@jfields_org_allbinary_game_layer_capital_event_CapitalEventHandlerFactory_capitalEventHandlerArray[index].removeAllListeners()
            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end

    def self.capitalEventHandlerArray()
        CapitalEventHandlerFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_capital_event_CapitalEventHandlerFactory_capitalEventHandlerArray) ? @@jfields_org_allbinary_game_layer_capital_event_CapitalEventHandlerFactory_capitalEventHandlerArray : nil
    end

    def self.capitalEventHandlerArray=(value)
        CapitalEventHandlerFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_capital_event_CapitalEventHandlerFactory_capitalEventHandlerArray = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_capital_event_CapitalEventHandlerFactory_capitalEventHandlerArray = Array.new(10, nil)
            static_init
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            CapitalEventHandlerFactory.java_static_fields
            return CapitalEventHandlerFactory.const_get(name, false) if CapitalEventHandlerFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; module Identification; autoload :Group, "org/allbinary/game/identification/Group" unless const_defined?(:Group, false); end; end; end; end
autoload :CapitalEventHandler, "org/allbinary/game/layer/capital/event/CapitalEventHandler" unless const_defined?(:CapitalEventHandler, false)

begin
    CapitalEventHandlerFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

