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
# package org.allbinary.graphics.j2me.workarea.canvas.event

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "javax/swing/event/EventListenerList"

module ::Org; module Allbinary; module Graphics; module J2me; module Workarea; module Canvas; module Event

class MyCanvasEventService
    

    def initialize()
    end
    

    def self.addListener(listener)
        java_monitor.synchronize do
        @@listenerList.add((listener.class), listener)
        end
    end
    

    def self.removeListener(listener)
        java_monitor.synchronize do
        @@listenerList.remove((listener.class), listener)
        end
    end
    

    # throws Exception
    def self.fire(evt)
        java_monitor.synchronize do
        listeners = @@listenerList.getListenerList()
        i = 0
        while i < listeners.length
            if listeners[i] == listeners[i + 1].class
                if evt.getCommand().compareTo(MyCanvasEventService::DELETE) == 0
                    (listeners[i + 1]).delete(evt)
                elsif evt.getCommand().compareTo(MyCanvasEventService::DUPLICATE) == 0
                    (listeners[i + 1]).duplicate(evt)
                elsif evt.getCommand().compareTo(MyCanvasEventService::SELECT) == 0
                    (listeners[i + 1]).select(evt)
                elsif evt.getCommand().compareTo(MyCanvasEventService::ROTATE) == 0
                    (listeners[i + 1]).rotate(evt)
                elsif evt.getCommand().compareTo(MyCanvasEventService::EXPLODE) == 0
                    (listeners[i + 1]).explode(evt)
                elsif evt.getCommand().compareTo(MyCanvasEventService::AUTOEXPLODE) == 0
                    (listeners[i + 1]).autoExplode(evt)
                elsif evt.getCommand().compareTo(MyCanvasEventService::CENTER) == 0
                    (listeners[i + 1]).center(evt)
                end
            end
            i = ((((i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        end
    end

    def self.listenerList()
        MyCanvasEventService.java_static_fields unless @java_static_fields_started
        return defined?(@@listenerList) ? @@listenerList : nil
    end

    def self.listenerList=(value)
        MyCanvasEventService.java_static_fields unless @java_static_fields_started
        @@listenerList = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:DELETE, "delete")
        const_set(:DUPLICATE, "duplicate")
        const_set(:SELECT, "select")
        const_set(:ROTATE, "rotate")
        const_set(:EXPLODE, "explode")
        const_set(:AUTOEXPLODE, "autoExplode")
        const_set(:CENTER, "center")
        begin
            @@listenerList = EventListenerList.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:DELETE, :DUPLICATE, :SELECT, :ROTATE, :EXPLODE, :AUTOEXPLODE, :CENTER].include?(name)
            MyCanvasEventService.java_static_fields
            return MyCanvasEventService.const_get(name, false) if MyCanvasEventService.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Util; autoload :EventListener, "java/util/EventListener" unless const_defined?(:EventListener, false); end; end
autoload :MyCanvasEvent, "org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEvent" unless const_defined?(:MyCanvasEvent, false)
autoload :MyCanvasEventListener, "org/allbinary/graphics/j2me/workarea/canvas/event/MyCanvasEventListener" unless const_defined?(:MyCanvasEventListener, false)

begin
    MyCanvasEventService.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end

