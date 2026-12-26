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
# package org.allbinary.game.layer.waypoint

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/layer/building/event/BuildingEventListenerInterface"
require "org/allbinary/game/layer/waypoint/WaypointBase"

module ::Org; module Allbinary; module Game; module Layer; module Waypoint

class Waypoint < WaypointBase
    include ::Org::Allbinary::Game::Layer::Building::Event::BuildingEventListenerInterface
    attr_accessor :logUtil, :basicArrayListUtil, :ownerLayer, :endList, :paths

    def jfields_org_allbinary_game_layer_waypoint_Waypoint
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @basicArrayListUtil = ::Org::Allbinary::Util::BasicArrayListUtil.getInstance()
        @ownerLayer = nil unless instance_variable_defined?(:@ownerLayer)
        @endList = @basicArrayListUtil.getImmutableInstance()
        @paths = @basicArrayListUtil.NULL_ARRAY_OF_ARRAY
    end
    

    def initialize(ownerLayer, sound)
        super(sound)
        jfields_org_allbinary_game_layer_waypoint_Waypoint
        @ownerLayer = ownerLayer
    end
    

    # throws Exception
    def setAllBinaryGameLayerManager(allBinaryGameLayerManager)
        Waypoint.superclass.java_super_method(:setAllBinaryGameLayerManager, 1).bind(self).call(allBinaryGameLayerManager)
        geographicMapCompositeInterface = allBinaryGameLayerManager
        geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        tiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        if !(@paths).equal?(@basicArrayListUtil.NULL_ARRAY_OF_ARRAY)
            raise RuntimeError.new()
        end
        @endList = @ownerLayer.getEndGeographicMapCellPositionList()
        @paths = (java_d1 = tiledLayer.getColumns(); java_d2 = tiledLayer.getRows(); Array.new(java_d1) { Array.new(java_d2, nil) })
        self.clearPaths()
    end
    java_overload :setAllBinaryGameLayerManager, 1, -> { [::Org::Allbinary::Game::Layer::AllBinaryGameLayerManager] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::AllBinaryGameLayerManager)) end
    

    def releaseCachedPaths()
        columnIndex = @paths.length
        while (columnIndex = ((((columnIndex - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= 0
            rowIndex = @paths.length
            while (rowIndex = ((((rowIndex - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= 0
                pathsList = @paths[columnIndex][rowIndex]
                if pathsList != @basicArrayListUtil.getImmutableInstance()
                    ::Org::Allbinary::Media::Graphics::Geography::Pathfinding::BasicGeographicMapExtractedPathsCacheFactory.getInstance().release(pathsList)
                end
            end
        end
    end
    java_overload :releaseCachedPaths, 0
    

    # throws Exception
    def getPathsListFromCacheOnly(geographicMapCellPosition)
        return @paths[geographicMapCellPosition.getColumn()][geographicMapCellPosition.getRow()]
    end
    java_overload :getPathsListFromCacheOnly, 1, -> { [::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition)) end
    

    # throws Exception
    def getPathsListRunnable(geographicMapCellPosition)
        pathsList = @paths[geographicMapCellPosition.getColumn()][geographicMapCellPosition.getRow()]
        if pathsList == @basicArrayListUtil.getImmutableInstance()
            pathsList = self.createPaths(geographicMapCellPosition)
            @paths[geographicMapCellPosition.getColumn()][geographicMapCellPosition.getRow()] = pathsList
        end
        return pathsList
    end
    java_overload :getPathsListRunnable, 1, -> { [::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition)) end
    

    def getEndGeographicMapCellPosition(startGeographicMapCellPosition)
        endGeographicMapCellPosition = @basicArrayListUtil.getRandom(@endList)
        if startGeographicMapCellPosition == endGeographicMapCellPosition
            index = ((((@endList.size() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while index >= 0
                endGeographicMapCellPosition = @endList.get(index)
                if startGeographicMapCellPosition != endGeographicMapCellPosition
                    break
                end
                index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
        end
        return endGeographicMapCellPosition
    end
    java_overload :getEndGeographicMapCellPosition, 1, -> { [::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition)) end
    

    # throws Exception
    def createPaths(startGeographicMapCellPosition)
        if @endList.size() == 0
            return @basicArrayListUtil.getImmutableInstance()
        end
        endGeographicMapCellPosition = self.getEndGeographicMapCellPosition(startGeographicMapCellPosition)
        if endGeographicMapCellPosition == nil
            return @basicArrayListUtil.getImmutableInstance()
        end
        if startGeographicMapCellPosition == endGeographicMapCellPosition
            if @ownerLayer.shouldHandleStartSameAsEnd()
                return @basicArrayListUtil.getImmutableInstance()
            else
                raise StandardError.new("Start should not be End: " + (@endList.size()).to_s)
            end
        end
        geographicMapCompositeInterface = @allBinaryGameLayerManagerP
        geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0]
        raceTrackGeographicMap = geographicMapInterface
        raceTrackGeographicMapCellTypeFactory = raceTrackGeographicMap.getGeographicMapCellTypeFactory()
        customMapGenerator = raceTrackGeographicMap.getCustomMapGenerator()
        customMapGenerator.copyMapIntoCustomMap()
        customMapArray = customMapGenerator.getCustomMapArray()
        (java_aN69156 = customMapArray[startGeographicMapCellPosition.getRow()]; java_iN69156 = startGeographicMapCellPosition.getColumn(); java_aN69156[java_iN69156] = raceTrackGeographicMapCellTypeFactory.getStartType())
        (java_aN69233 = customMapArray[endGeographicMapCellPosition.getRow()]; java_iN69233 = endGeographicMapCellPosition.getColumn(); java_aN69233[java_iN69233] = raceTrackGeographicMapCellTypeFactory.getEndType())
        pathFindingInfo = ::Org::Allbinary::Game::Media::Graphics::Geography::Map::Racetrack::PathFindingInfoFactory.getInstance().getInstancePathFindingInfo(raceTrackGeographicMap, customMapArray)
        list = ::Org::Allbinary::Media::Graphics::Geography::Pathfinding::PathGenerator.getInstance().getInstanceNoCache(geographicMapInterface, pathFindingInfo, 2)
        if list.size() < 1
            raise StandardError.new("Path may have been cleared by clearing caching")
        end
        return list
    end
    java_overload :createPaths, 1, -> { [::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition)) end
    

    def onEvent(eventObject)
        ::Org::Allbinary::Logic::Communication::Log::ForcedLogUtil.log(::Org::Allbinary::Logic::Util::Event::EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
    end
    java_overload :onEvent, 1, -> { [::Org::Allbinary::Logic::Util::Event::AllBinaryEventObject] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::Util::Event::AllBinaryEventObject)) end
    

    # throws Exception
    def onBuildingEvent(event)
        self.clearPaths()
    end
    java_overload :onBuildingEvent, 1, -> { [::Org::Allbinary::Game::Layer::RTSLayerEvent] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::RTSLayerEvent)) end
    

    def clearPaths()
        columnIndex = @paths.length
        while (columnIndex = ((((columnIndex - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= 0
            rowIndex = @paths.length
            while (rowIndex = ((((rowIndex - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= 0
                @paths[columnIndex][rowIndex] = @basicArrayListUtil.getImmutableInstance()
            end
        end
    end
    java_overload :clearPaths, 0
    

    def reset()
        self.getConnectedWaypointList().clear()
        self.releaseCachedPaths()
    end
    java_overload :reset, 0
    

    # throws Exception
    def visit(unitLayer)
        if unitLayer.getGroupInterface()[0] != @ownerLayer.getGroupInterface()[0]
            return
        end
        size = self.getConnectedWaypointList().size()
        if size > 0
            unitWaypointBehavior = unitLayer.getWaypointBehavior()
            while self.getConnectedWaypointList().size() > 0
                rtsLayer = self.getConnectedWaypointList().get(0)
                if rtsLayer.isDestroyed()
                    self.getConnectedWaypointList().remove(rtsLayer)
                else
                    unitLayer.handleCost(@ownerLayer)
                    unitWaypointBehavior.insertWaypoint(0, rtsLayer)
                    break
                end
            end
        end
    end
    java_overload :visit, 1, -> { [::Org::Allbinary::Game::Layer::PathFindingLayerInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::PathFindingLayerInterface)) end
end

module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayerManager, "org/allbinary/game/layer/AllBinaryGameLayerManager" unless const_defined?(:AllBinaryGameLayerManager, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryTiledLayer, "org/allbinary/game/layer/AllBinaryTiledLayer" unless const_defined?(:AllBinaryTiledLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :PathFindingLayerInterface, "org/allbinary/game/layer/PathFindingLayerInterface" unless const_defined?(:PathFindingLayerInterface, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; autoload :RTSLayerEvent, "org/allbinary/game/layer/RTSLayerEvent" unless const_defined?(:RTSLayerEvent, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Special; autoload :CollidableDestroyableDamageableLayer, "org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" unless const_defined?(:CollidableDestroyableDamageableLayer, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Layer; module Unit; autoload :UnitWaypointBehavior, "org/allbinary/game/layer/unit/UnitWaypointBehavior" unless const_defined?(:UnitWaypointBehavior, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Media; module Graphics; module Geography; module Map; module Racetrack; autoload :PathFindingInfoFactory, "org/allbinary/game/media/graphics/geography/map/racetrack/PathFindingInfoFactory" unless const_defined?(:PathFindingInfoFactory, false); end; end; end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :ForcedLogUtil, "org/allbinary/logic/communication/log/ForcedLogUtil" unless const_defined?(:ForcedLogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :AllBinaryEventObject, "org/allbinary/logic/util/event/AllBinaryEventObject" unless const_defined?(:AllBinaryEventObject, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Util; module Event; autoload :EventStrings, "org/allbinary/logic/util/event/EventStrings" unless const_defined?(:EventStrings, false); end; end; end; end; end
module ::Org; module Allbinary; module Media; module Audio; autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false); end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :BasicGeographicMap, "org/allbinary/media/graphics/geography/map/BasicGeographicMap" unless const_defined?(:BasicGeographicMap, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCellPosition, "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" unless const_defined?(:GeographicMapCellPosition, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCellTypeFactory, "org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory" unless const_defined?(:GeographicMapCellTypeFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCompositeInterface, "org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface" unless const_defined?(:GeographicMapCompositeInterface, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; module Racetrack; autoload :CustomMapGenerator, "org/allbinary/media/graphics/geography/map/racetrack/CustomMapGenerator" unless const_defined?(:CustomMapGenerator, false); end; end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; module Racetrack; autoload :RaceTrackGeographicMap, "org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMap" unless const_defined?(:RaceTrackGeographicMap, false); end; end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Pathfinding; autoload :BasicGeographicMapExtractedPathsCacheFactory, "org/allbinary/media/graphics/geography/pathfinding/BasicGeographicMapExtractedPathsCacheFactory" unless const_defined?(:BasicGeographicMapExtractedPathsCacheFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Pathfinding; autoload :PathFindingInfo, "org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo" unless const_defined?(:PathFindingInfo, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Pathfinding; autoload :PathGenerator, "org/allbinary/media/graphics/geography/pathfinding/PathGenerator" unless const_defined?(:PathGenerator, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListUtil, "org/allbinary/util/BasicArrayListUtil" unless const_defined?(:BasicArrayListUtil, false); end; end; end

end; end; end; end; end

