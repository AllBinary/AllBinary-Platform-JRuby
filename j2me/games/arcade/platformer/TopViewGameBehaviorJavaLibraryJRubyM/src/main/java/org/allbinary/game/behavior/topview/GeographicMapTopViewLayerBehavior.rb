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
# package org.allbinary.game.behavior.topview

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/behavior/topview/TopViewGameLayerBehavior"

module ::Org; module Allbinary; module Game; module Behavior; module Topview

class GeographicMapTopViewLayerBehavior < TopViewGameLayerBehavior
    

    def initialize(maxGravityActionIndex)
        super(maxGravityActionIndex)
    end
    

    # throws Exception
    def getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        return ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION
    end
    java_overload :getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation, 6, -> { [nil, nil, ::Org::Allbinary::Game::Physics::Velocity::VelocityProperties, ::Org::Allbinary::Layer::AllBinaryLayer, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Game::Physics::Velocity::VelocityProperties)) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) && java_overload_args[4].is_a?(::Integer) && java_overload_args[5].is_a?(::Integer) end
    

    # throws Exception
    def getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer)
        return ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION
    end
    java_overload :getGeographicMapCellPositionIfNotSolidBlockOrOffMap, 5, -> { [nil, nil, ::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition, ::Org::Allbinary::Game::Physics::Velocity::VelocityProperties, ::Org::Allbinary::Layer::AllBinaryLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition)) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::Org::Allbinary::Game::Physics::Velocity::VelocityProperties)) && (java_overload_args[4].nil? || java_overload_args[4].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) end
    

    # throws Exception
    def getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer)
        return ::Org::Allbinary::Media::Graphics::Geography::Map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION
    end
    java_overload :getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap, 5, -> { [nil, nil, ::Org::Allbinary::Util::BasicArrayList, ::Org::Allbinary::Game::Physics::Velocity::VelocityProperties, ::Org::Allbinary::Layer::AllBinaryLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Util::BasicArrayList)) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::Org::Allbinary::Game::Physics::Velocity::VelocityProperties)) && (java_overload_args[4].nil? || java_overload_args[4].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) end
    

    # throws Exception
    def gravity(velocityProperties, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
    end
    java_overload :gravity, 4, -> { [::Org::Allbinary::Game::Physics::Velocity::VelocityProperties, nil, nil, ::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Physics::Velocity::VelocityProperties)) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && (java_overload_args[2].nil? || (java_overload_args[2].is_a?(::Array) && (java_overload_args[2].empty? || !(java_overload_args[2][0].is_a?(::Numeric) || java_overload_args[2][0].is_a?(::String) || java_overload_args[2][0] == true || java_overload_args[2][0] == false)))) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition)) end
    

    # throws Exception
    def left(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer)
    end
    java_overload :left, 4, -> { [nil, nil, ::Org::Allbinary::Game::Physics::Velocity::VelocityProperties, ::Org::Allbinary::Layer::AllBinaryLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Game::Physics::Velocity::VelocityProperties)) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) end
    

    # throws Exception
    def move(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        return false
    end
    java_overload :move, 6, -> { [nil, nil, ::Org::Allbinary::Game::Physics::Velocity::VelocityProperties, ::Org::Allbinary::Layer::AllBinaryLayer, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Game::Physics::Velocity::VelocityProperties)) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) && java_overload_args[4].is_a?(::Integer) && java_overload_args[5].is_a?(::Integer) end
    

    # throws Exception
    def moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
    end
    java_overload :moveAndLand, 7, -> { [nil, nil, ::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition, ::Org::Allbinary::Game::Physics::Velocity::VelocityProperties, ::Org::Allbinary::Layer::AllBinaryLayer, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Media::Graphics::Geography::Map::GeographicMapCellPosition)) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::Org::Allbinary::Game::Physics::Velocity::VelocityProperties)) && (java_overload_args[4].nil? || java_overload_args[4].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) && java_overload_args[5].is_a?(::Integer) && java_overload_args[6].is_a?(::Integer) end
    

    # throws Exception
    def right(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer)
    end
    java_overload :right, 4, -> { [nil, nil, ::Org::Allbinary::Game::Physics::Velocity::VelocityProperties, ::Org::Allbinary::Layer::AllBinaryLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) && (java_overload_args[2].nil? || java_overload_args[2].is_a?(::Org::Allbinary::Game::Physics::Velocity::VelocityProperties)) && (java_overload_args[3].nil? || java_overload_args[3].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) end
    

    def hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
        size = geographicMapInterfaceArray.length
        basicTopViewGeographicMapCellTypeFactory = nil
        index = 0
        while index < size
            basicTopViewGeographicMapCellTypeFactory = geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory()
            if basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE.isType(geographicMapCellTypeArray[index])
                return true
            end
            index += 1
        end
        return false
    end
    java_overload :hasSolidBlock, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) end
    

    def isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray)
        size = geographicMapInterfaceArray.length
        basicTopViewGeographicMapCellTypeFactory = nil
        index = 0
        while index < size
            basicTopViewGeographicMapCellTypeFactory = geographicMapInterfaceArray[index].getGeographicMapCellTypeFactory()
            if basicTopViewGeographicMapCellTypeFactory.OFF_MAP_CELL_TYPE.isType(geographicMapCellTypeArray[index])
                return true
            end
            index += 1
        end
        return false
    end
    java_overload :isOffMap, 2, -> { [nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || !(java_overload_args[0][0].is_a?(::Numeric) || java_overload_args[0][0].is_a?(::String) || java_overload_args[0][0] == true || java_overload_args[0][0] == false)))) && (java_overload_args[1].nil? || (java_overload_args[1].is_a?(::Array) && (java_overload_args[1].empty? || !(java_overload_args[1][0].is_a?(::Numeric) || java_overload_args[1][0].is_a?(::String) || java_overload_args[1][0] == true || java_overload_args[1][0] == false)))) end
end

module ::Org; module Allbinary; module Game; module Physics; module Velocity; autoload :VelocityProperties, "org/allbinary/game/physics/velocity/VelocityProperties" unless const_defined?(:VelocityProperties, false); end; end; end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayer, "org/allbinary/layer/AllBinaryLayer" unless const_defined?(:AllBinaryLayer, false); end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :BasicGeographicMap, "org/allbinary/media/graphics/geography/map/BasicGeographicMap" unless const_defined?(:BasicGeographicMap, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCellPosition, "org/allbinary/media/graphics/geography/map/GeographicMapCellPosition" unless const_defined?(:GeographicMapCellPosition, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :GeographicMapCellType, "org/allbinary/media/graphics/geography/map/GeographicMapCellType" unless const_defined?(:GeographicMapCellType, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; autoload :SimpleGeographicMapCellPositionFactory, "org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" unless const_defined?(:SimpleGeographicMapCellPositionFactory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; module Topview; autoload :BasicTopViewGeographicMapCellTypeFactory, "org/allbinary/media/graphics/geography/map/topview/BasicTopViewGeographicMapCellTypeFactory" unless const_defined?(:BasicTopViewGeographicMapCellTypeFactory, false); end; end; end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end

end; end; end; end; end

