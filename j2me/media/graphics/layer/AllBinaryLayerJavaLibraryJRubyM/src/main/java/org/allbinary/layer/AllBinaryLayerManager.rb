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
# package org.allbinary.layer

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/layer/LayerManager"

module ::Org; module Allbinary; module Layer

class AllBinaryLayerManager < LayerManager
    attr_accessor :layerManagerEventHandler, :createLayerManagerEvent, :deleteLayerManagerEvent, :basicLayerProcessorArray

    def jfields_org_allbinary_layer_AllBinaryLayerManager
        @layerManagerEventHandler = ::Org::Allbinary::Layer::Event::LayerManagerEventHandler.getInstance()
        @createLayerManagerEvent = ::Org::Allbinary::Layer::Event::LayerManagerEvent.new(self, @layerManagerEventHandler.CREATE)
        @deleteLayerManagerEvent = ::Org::Allbinary::Layer::Event::LayerManagerEvent.new(self, @layerManagerEventHandler.DELETE)
        @basicLayerProcessorArray = Array.new(0, nil)
    end
    

    def initialize()
        super(LayerManagerNoDebug.getInstance())
        jfields_org_allbinary_layer_AllBinaryLayerManager
    end
    

    def getLayerProcessorArray()
        return @basicLayerProcessorArray
    end
    java_overload :getLayerProcessorArray, 0
    

    def setLayerProcessorArray(layerProcessorArray)
        @basicLayerProcessorArray = layerProcessorArray
    end
    java_overload :setLayerProcessorArray, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) end
    

    def log()
        size = @basicLayerProcessorArray.length
        index = 0
        while index < size
            layerProcessorInterface = @basicLayerProcessorArray[index]
            index += 1
        end
    end
    java_overload :log, 0
    

    # throws Exception
    def append(layerInterface)
        if !(self.contains(layerInterface))
            self.appendProcessors(layerInterface)
            AllBinaryLayerManager.superclass.java_super_method(:append, 1).bind(self).call(layerInterface)
        end
    end
    java_overload :append, 1, -> { [AllBinaryLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(AllBinaryLayer)) end
    

    # throws Exception
    def appendAt(layerInterface, index)
        if !(self.contains(layerInterface))
            self.appendProcessors(layerInterface)
            AllBinaryLayerManager.superclass.java_super_method(:appendAt, 2).bind(self).call(layerInterface, index)
        end
    end
    java_overload :appendAt, 2, -> { [AllBinaryLayer, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(AllBinaryLayer)) && java_overload_args[1].is_a?(::Integer) end
    

    # throws Exception
    def appendProcessors(layerInterface)
        @createLayerManagerEvent.setLayerInterface(layerInterface)
        @layerManagerEventHandler.fireEvent(@createLayerManagerEvent)
        layerProcessorInterface = nil
        index = @basicLayerProcessorArray.length
        while (index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= 0
            layerProcessorInterface = @basicLayerProcessorArray[index]
            if layerProcessorInterface.isProcessorLayer(layerInterface)
                layerProcessorInterface.getLayerManager().append(layerInterface)
            end
        end
    end
    java_overload :appendProcessors, 1, -> { [AllBinaryLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(AllBinaryLayer)) end
    

    # throws Exception
    def remove(layerInterface)
        java_monitor.synchronize do
        @deleteLayerManagerEvent.setLayerInterface(layerInterface)
        @layerManagerEventHandler.fireDeleteEvent(@deleteLayerManagerEvent)
        layerProcessorInterface = nil
        index = @basicLayerProcessorArray.length
        while (index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= 0
            layerProcessorInterface = @basicLayerProcessorArray[index]
            layerProcessorInterface.getLayerManager().remove(layerInterface)
        end
        AllBinaryLayerManager.superclass.java_super_method(:remove, 1).bind(self).call(layerInterface)
        end
    end
    java_overload :remove, 1, -> { [AllBinaryLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(AllBinaryLayer)) end
    

    # throws Exception
    def process()
        layerProcessorInterface = nil
        size = @basicLayerProcessorArray.length
        index = 0
        while index < size
            layerProcessorInterface = @basicLayerProcessorArray[index]
            layerProcessorInterface.process(self)
            index += 1
        end
    end
    java_overload :process, 0
    

    # throws Exception
    def cleanup()
        layerProcessorInterface = nil
        size = @basicLayerProcessorArray.length
        index = 0
        while index < size
            layerProcessorInterface = @basicLayerProcessorArray[index]
            layerProcessorInterface.getLayerManager().cleanup()
            index += 1
        end
        AllBinaryLayerManager.superclass.java_super_method(:cleanup, 0).bind(self).call()
    end
    java_overload :cleanup, 0
end

module ::Org; module Allbinary; module Layer; module Event; autoload :LayerManagerEvent, "org/allbinary/layer/event/LayerManagerEvent" unless const_defined?(:LayerManagerEvent, false); end; end; end; end
module ::Org; module Allbinary; module Layer; module Event; autoload :LayerManagerEventHandler, "org/allbinary/layer/event/LayerManagerEventHandler" unless const_defined?(:LayerManagerEventHandler, false); end; end; end; end
autoload :AllBinaryLayer, "org/allbinary/layer/AllBinaryLayer" unless const_defined?(:AllBinaryLayer, false)
autoload :LayerManagerNoDebug, "org/allbinary/layer/LayerManagerNoDebug" unless const_defined?(:LayerManagerNoDebug, false)
autoload :LayerProcessor, "org/allbinary/layer/LayerProcessor" unless const_defined?(:LayerProcessor, false)

end; end; end

