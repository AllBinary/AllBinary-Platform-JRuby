# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.waypoint.event

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer; module Waypoint; module Event

class WaypointEventHandlerFactory
    

    def self.getInstance(groupInterface)
        groupId = ((groupInterface.getGroupId()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        return @@jfields_org_allbinary_game_layer_waypoint_event_WaypointEventHandlerFactory_eventHandlerArray[groupId]
    end
    

    def self.removeAll()
        index = ((((@@jfields_org_allbinary_game_layer_waypoint_event_WaypointEventHandlerFactory_eventHandlerArray.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while index >= 0
            @@jfields_org_allbinary_game_layer_waypoint_event_WaypointEventHandlerFactory_eventHandlerArray[index].removeAllListeners()
            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end

    def self.eventHandlerArray()
        WaypointEventHandlerFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_waypoint_event_WaypointEventHandlerFactory_eventHandlerArray) ? @@jfields_org_allbinary_game_layer_waypoint_event_WaypointEventHandlerFactory_eventHandlerArray : nil
    end

    def self.eventHandlerArray=(value)
        WaypointEventHandlerFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_waypoint_event_WaypointEventHandlerFactory_eventHandlerArray = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_waypoint_event_WaypointEventHandlerFactory_eventHandlerArray = [WaypointEventHandler.new(), WaypointEventHandler.new(), WaypointEventHandler.new(), WaypointEventHandler.new(), WaypointEventHandler.new(), WaypointEventHandler.new(), WaypointEventHandler.new(), WaypointEventHandler.new(), WaypointEventHandler.new(), WaypointEventHandler.new()]
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            WaypointEventHandlerFactory.java_static_fields
            return WaypointEventHandlerFactory.const_get(name, false) if WaypointEventHandlerFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; module Identification; autoload :Group, "org/allbinary/game/identification/Group" unless const_defined?(:Group, false); end; end; end; end
autoload :WaypointEventHandler, "org/allbinary/game/layer/waypoint/event/WaypointEventHandler" unless const_defined?(:WaypointEventHandler, false)

begin
    WaypointEventHandlerFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

