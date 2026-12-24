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
# frozen_string_literal: false
# package org.allbinary.logic.util.event

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Util; module Event

class EventStrings
    attr_accessor :PERFORMANCE_MESSAGE, :TOTAL_LISTENERS, :LISTENER_LABEL, :FIRE_EVENT

    def jfields_org_allbinary_logic_util_event_EventStrings
        @PERFORMANCE_MESSAGE = "Use Custom onEvent Methods for needed optimization"
        @TOTAL_LISTENERS = "Total Listeners: "
        @LISTENER_LABEL = " Listener: "
        @FIRE_EVENT = "fireEvent"
    end

    def initialize
        jfields_org_allbinary_logic_util_event_EventStrings
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_util_event_EventStrings_instance
    end

    def self.instance()
        EventStrings.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_util_event_EventStrings_instance) ? @@jfields_org_allbinary_logic_util_event_EventStrings_instance : nil
    end

    def self.instance=(value)
        EventStrings.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_util_event_EventStrings_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_util_event_EventStrings_instance = EventStrings.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            EventStrings.java_static_fields
            return EventStrings.const_get(name, false) if EventStrings.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    EventStrings.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

