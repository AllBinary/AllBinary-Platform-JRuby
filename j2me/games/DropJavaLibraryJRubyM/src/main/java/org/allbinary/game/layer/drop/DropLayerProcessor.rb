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
# package org.allbinary.game.layer.drop

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/layer/BasicLayerProcessor"

module ::Org; module Allbinary; module Game; module Layer; module Drop

class DropLayerProcessor < ::Org::Allbinary::Layer::BasicLayerProcessor
    

    def initialize()
        super()
    end
    

    def self.getInstance()
        return LAYER_PROCESSOR
    end
    

    # throws Exception
    def process(allBinaryLayerManager)
        list = self.getList()
        size = list.size()
        layerInterface = nil
        dropLayerInterface = nil
        index = 0
        while index < size
            layerInterface = list.objectArray[index]
            dropLayerInterface = layerInterface
            layerInterface = dropLayerInterface.getDroppedLayer()
            allBinaryLayerManager.append(layerInterface)
            index += 1
        end
        list.clear()
    end
    java_overload :process, 1, -> { [::Org::Allbinary::Layer::AllBinaryLayerManager] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::AllBinaryLayerManager)) end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:LAYER_PROCESSOR, DropLayerProcessor.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:LAYER_PROCESSOR].include?(name)
            DropLayerProcessor.java_static_fields
            return DropLayerProcessor.const_get(name, false) if DropLayerProcessor.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayer, "org/allbinary/layer/AllBinaryLayer" unless const_defined?(:AllBinaryLayer, false); end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayerManager, "org/allbinary/layer/AllBinaryLayerManager" unless const_defined?(:AllBinaryLayerManager, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
autoload :DropLayerInterface, "org/allbinary/game/layer/drop/DropLayerInterface" unless const_defined?(:DropLayerInterface, false)

begin
    DropLayerProcessor.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

