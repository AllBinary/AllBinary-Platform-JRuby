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
# package org.allbinary.android.input.motion.event

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/logic/util/event/handler/BasicEventHandler"

module ::Org; module Allbinary; module Android; module Input; module Motion; module Event

class AnalogControllerConfigurationEventHandler < ::Org::Allbinary::Logic::Util::Event::Handler::BasicEventHandler
    attr_accessor :list

    def jfields_org_allbinary_android_input_motion_event_AnalogControllerConfigurationEventHandler
        @list = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_android_input_motion_event_AnalogControllerConfigurationEventHandler_instance
    end
    

    def initialize()
        super()
        jfields_org_allbinary_android_input_motion_event_AnalogControllerConfigurationEventHandler
    end
    

    def addListener(analogControllerConfigurationEventListenerInterface)
        if !(@list.contains(analogControllerConfigurationEventListenerInterface))
            @list.add(analogControllerConfigurationEventListenerInterface)
        end
    end
    java_overload :addListener, 1, -> { [AnalogControllerConfigurationEventListenerInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(AnalogControllerConfigurationEventListenerInterface)) end
    

    def removeAllListeners()
        @list.clear()
        AnalogControllerConfigurationEventHandler.superclass.java_super_method(:removeAllListeners, 0).bind(self).call()
    end
    java_overload :removeAllListeners, 0
    

    def removeListener(eventListenerInterface)
        @list.remove(eventListenerInterface)
        AnalogControllerConfigurationEventHandler.superclass.java_super_method(:removeListener, 1).bind(self).call(eventListenerInterface)
    end
    java_overload :removeListener, 1, -> { [::Org::Allbinary::Logic::Util::Event::EventListenerInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::Util::Event::EventListenerInterface)) end
    

    # throws Exception
    def fireEvent(eventObject)
        index = @list.size()
        while (index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= 0
            begin
                playerGameInput = @list.objectArray[index]
                playerGameInput.onAnalogControllerConfigurationEvent(eventObject)
            rescue StandardError => e
                @logUtil.put(@commonStrings.EXCEPTION, self, ::Org::Allbinary::Logic::Util::Event::EventStrings.getInstance().FIRE_EVENT, e)
            end
        end
        AnalogControllerConfigurationEventHandler.superclass.java_super_method(:fireEvent, 1).bind(self).call(eventObject)
    end
    java_overload :fireEvent, 1, -> { [::Org::Allbinary::Logic::Util::Event::AllBinaryEventObject] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::Util::Event::AllBinaryEventObject)) end
    

    # throws Exception
    def process(eventObject, eventListenerInterface)
        analogControllerConfigurationEventListenerInterface = (eventListenerInterface)
        analogControllerConfigurationEventListenerInterface.onAnalogControllerConfigurationEvent(eventObject)
    end
    java_overload :process, 2, -> { [::Org::Allbinary::Logic::Util::Event::AllBinaryEventObject, ::Org::Allbinary::Logic::Util::Event::EventListenerInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::Util::Event::AllBinaryEventObject)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Logic::Util::Event::EventListenerInterface)) end

    def self.instance()
        AnalogControllerConfigurationEventHandler.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_android_input_motion_event_AnalogControllerConfigurationEventHandler_instance) ? @@jfields_org_allbinary_android_input_motion_event_AnalogControllerConfigurationEventHandler_instance : nil
    end

    def self.instance=(value)
        AnalogControllerConfigurationEventHandler.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_android_input_motion_event_AnalogControllerConfigurationEventHandler_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_android_input_motion_event_AnalogControllerConfigurationEventHandler_instance = AnalogControllerConfigurationEventHandler.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AnalogControllerConfigurationEventHandler.java_static_fields
            return AnalogControllerConfigurationEventHandler.const_get(name, false) if AnalogControllerConfigurationEventHandler.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :AllBinaryEventObject, "org/allbinary/logic/util/event/AllBinaryEventObject" unless const_defined?(:AllBinaryEventObject, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :EventListenerInterface, "org/allbinary/logic/util/event/EventListenerInterface" unless const_defined?(:EventListenerInterface, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :EventStrings, "org/allbinary/logic/util/event/EventStrings" unless const_defined?(:EventStrings, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
autoload :AnalogControllerConfigurationEvent, "org/allbinary/android/input/motion/event/AnalogControllerConfigurationEvent" unless const_defined?(:AnalogControllerConfigurationEvent, false)
autoload :AnalogControllerConfigurationEventListenerInterface, "org/allbinary/android/input/motion/event/AnalogControllerConfigurationEventListenerInterface" unless const_defined?(:AnalogControllerConfigurationEventListenerInterface, false)

begin
    AnalogControllerConfigurationEventHandler.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

