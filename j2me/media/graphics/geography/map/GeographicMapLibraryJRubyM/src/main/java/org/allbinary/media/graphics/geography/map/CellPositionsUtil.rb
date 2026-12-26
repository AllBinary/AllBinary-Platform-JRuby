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
# package org.allbinary.media.graphics.geography.map

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map

class CellPositionsUtil
    attr_accessor :reusableSingleThreadedSurroundingList, :surroundArray

    def jfields_org_allbinary_media_graphics_geography_map_CellPositionsUtil
        @reusableSingleThreadedSurroundingList = ::Org::Allbinary::Util::BasicArrayListS.new(8)
        @surroundArray = [[-1, -1], [0, -1], [1, -1], [-1, 1], [0, 1], [1, 1], [1, 0], [-1, 0]]
    end

    def initialize
        jfields_org_allbinary_media_graphics_geography_map_CellPositionsUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_graphics_geography_map_CellPositionsUtil_instance
    end
    

    # throws Exception
    def getAll(geographicMapInterface, topRightGeographicMapCellPosition, columns, rows, reusableList)
        reusableList.clear()
        geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        lastColumn = topRightGeographicMapCellPosition.getColumn() + columns
        lastRow = topRightGeographicMapCellPosition.getRow() + rows
        if (columns > 1 && lastColumn > geographicMapInterface.getAllBinaryTiledLayer().getColumns()) || (rows > 1 && lastRow > geographicMapInterface.getAllBinaryTiledLayer().getRows())
            return reusableList
        end
        rowIndex = 0
        while rowIndex < rows
            columnIndex = 0
            while columnIndex < columns
                geographicMapCellPosition = geographicMapCellPositionFactory.getAt(topRightGeographicMapCellPosition.getColumn() + columnIndex, topRightGeographicMapCellPosition.getRow() + rowIndex)
                reusableList.add(geographicMapCellPosition)
                columnIndex += 1
            end
            rowIndex += 1
        end
        return reusableList
    end
    

    # throws Exception
    def getAllSurrounding(geographicMapInterface, occupyList, reusableList)
        reusableList.clear()
        index = ((((occupyList.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while index >= 0
            layerGeographicMapCellPosition = occupyList.get(index)
            surroundingGeographicMapCellPositionList = self.getAllSurroundingAt(geographicMapInterface, layerGeographicMapCellPosition, @reusableSingleThreadedSurroundingList)
            index2 = ((((surroundingGeographicMapCellPositionList.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while index2 >= 0
                geographicMapCellPosition = surroundingGeographicMapCellPositionList.get(index2)
                if !(reusableList.contains(geographicMapCellPosition)) && !(occupyList.contains(geographicMapCellPosition))
                    reusableList.add(geographicMapCellPosition)
                end
                index2 = ((((index2 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return reusableList
    end
    

    # throws Exception
    def getAllSurroundingAt(geographicMapInterface, layerGeographicMapCellPosition, reusableSurroundingList)
        reusableSurroundingList.clear()
        geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        tiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        row = 0
        column = 0
        index = 0
        while index < 8
            column = layerGeographicMapCellPosition.getColumn() + @surroundArray[index][0]
            row = layerGeographicMapCellPosition.getRow() + @surroundArray[index][1]
            if tiledLayer.isOnTileLayer(column, row)
                geographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, row)
                reusableSurroundingList.add(geographicMapCellPosition)
            end
            index += 1
        end
        return reusableSurroundingList
    end

    def self.instance()
        CellPositionsUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_graphics_geography_map_CellPositionsUtil_instance) ? @@jfields_org_allbinary_media_graphics_geography_map_CellPositionsUtil_instance : nil
    end

    def self.instance=(value)
        CellPositionsUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_graphics_geography_map_CellPositionsUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_graphics_geography_map_CellPositionsUtil_instance = CellPositionsUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            CellPositionsUtil.java_static_fields
            return CellPositionsUtil.const_get(name, false) if CellPositionsUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryTiledLayer, "org/allbinary/game/layer/AllBinaryTiledLayer" unless const_defined?(:AllBinaryTiledLayer, false); end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListS, "org/allbinary/util/BasicArrayListS" unless const_defined?(:BasicArrayListS, false); end; end; end
autoload :BasicGeographicMap, "org/allbinary/media/graphics/geography/map/BasicGeographicMap" unless const_defined?(:BasicGeographicMap, false)
autoload :BasicGeographicMapCellPositionFactory, "org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory" unless const_defined?(:BasicGeographicMapCellPositionFactory, false)
autoload :GeographicMapCellPosition, "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" unless const_defined?(:GeographicMapCellPosition, false)

begin
    CellPositionsUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

