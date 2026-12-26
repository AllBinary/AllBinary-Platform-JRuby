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
# package org.allbinary.game.tracking

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/logic/util/event/handler/BasicEventHandler"

module ::Org; module Allbinary; module Game; module Tracking

class TrackingEventHandler < ::Org::Allbinary::Logic::Util::Event::Handler::BasicEventHandler
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_tracking_TrackingEventHandler_instance
    end
    

    def initialize()
        super()
    end
    

    # throws Exception
    def process(eventObject, eventListenerInterface)
        trackingEventListenerInterface = eventListenerInterface
        trackingEventListenerInterface.onMovement(eventObject)
    end
    java_overload :process, 2, -> { [::Org::Allbinary::Logic::Util::Event::AllBinaryEventObject, ::Org::Allbinary::Logic::Util::Event::EventListenerInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::Util::Event::AllBinaryEventObject)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Logic::Util::Event::EventListenerInterface)) end

    def self.instance()
        TrackingEventHandler.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_tracking_TrackingEventHandler_instance) ? @@jfields_org_allbinary_game_tracking_TrackingEventHandler_instance : nil
    end

    def self.instance=(value)
        TrackingEventHandler.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_tracking_TrackingEventHandler_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_tracking_TrackingEventHandler_instance = TrackingEventHandler.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            TrackingEventHandler.java_static_fields
            return TrackingEventHandler.const_get(name, false) if TrackingEventHandler.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :AllBinaryEventObject, "org/allbinary/logic/util/event/AllBinaryEventObject" unless const_defined?(:AllBinaryEventObject, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :EventListenerInterface, "org/allbinary/logic/util/event/EventListenerInterface" unless const_defined?(:EventListenerInterface, false); end; end; end; end; end
autoload :TrackingEvent, "org/allbinary/game/tracking/TrackingEvent" unless const_defined?(:TrackingEvent, false)
autoload :TrackingEventListenerInterface, "org/allbinary/game/tracking/TrackingEventListenerInterface" unless const_defined?(:TrackingEventListenerInterface, false)

begin
    TrackingEventHandler.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

