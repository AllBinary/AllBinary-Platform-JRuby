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
# package org.allbinary.media.graphics.geography.map.drop

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; module Drop

class DropCellPositionHistory
    attr_accessor :cellPositionFactory, :positionList, :layerList

    def jfields_org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory
        @cellPositionFactory = ::Org::Allbinary::Graphics::CellPositionFactory.getInstance()
        @positionList = ::Org::Allbinary::Util::BasicArrayListD.new()
        @layerList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end

    def initialize
        jfields_org_allbinary_media_graphics_geography_map_drop_DropCellPositionHistory
    end
    

    def self.getInstance()
        return SINGLETON
    end
    

    def add(cellPosition, layerInterface)
        @positionList.add(cellPosition)
        @layerList.add(layerInterface)
    end
    

    def addAll(list, layerInterface)
        index = ((((list.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while index >= 0
            self.add(list.get(index), layerInterface)
            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    

    def remove(cellPosition)
        index = @positionList.indexOf(cellPosition)
        if index >= 0
            @positionList.removeAt(index)
            @layerList.removeAt(index)
        end
    end
    

    def removeAll(layerInterface)
        index = 0
        while index != -1
            index = @layerList.indexOf(layerInterface)
            if index >= 0
                @positionList.removeAt(index)
                @layerList.removeAt(index)
            end
        end
    end
    

    def clear()
        @positionList.clear()
        @layerList.clear()
    end
    

    def isCellPositionWithDrop(cellPosition)
        return @positionList.contains(cellPosition)
    end
    

    def anyCellPositionWithDrop(list)
        index = ((((list.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while index >= 0
            if self.isCellPositionWithDrop(list.get(index))
                return true
            end
            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return false
    end
    

    def getCellPositionWithDrop(list)
        cellPosition = nil
        index = ((((list.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while index >= 0
            cellPosition = list.get(index)
            if self.isCellPositionWithDrop(cellPosition)
                return cellPosition
            end
            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return @cellPositionFactory.NONE
    end
    

    def getLayerInterface(cellPosition)
        index = @positionList.indexOf(cellPosition)
        if index >= 0
            return @layerList.get(index)
        else
            return ::Org::Allbinary::Layer::AllBinaryLayer::NULL_ALLBINARY_LAYER
        end
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:SINGLETON, DropCellPositionHistory.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:SINGLETON].include?(name)
            DropCellPositionHistory.java_static_fields
            return DropCellPositionHistory.const_get(name, false) if DropCellPositionHistory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :CellPosition, "org/allbinary/graphics/CellPosition" unless const_defined?(:CellPosition, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :CellPositionFactory, "org/allbinary/graphics/CellPositionFactory" unless const_defined?(:CellPositionFactory, false); end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayer, "org/allbinary/layer/AllBinaryLayer" unless const_defined?(:AllBinaryLayer, false); end; end; end

begin
    DropCellPositionHistory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end

