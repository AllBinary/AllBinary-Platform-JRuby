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
# package org.allbinary.game.resource

require "java/lang/Object"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Resource

class ResourceLoadingLevelFactory
    attr_accessor :LOAD_EARLY, :LOAD_TOUCH, :LOAD_GAME, :LEVEL, :MAX_LEVEL, :LOAD_ALL, :RESOURCE_LOADING_LEVEL_ARRAY

    def jfields_org_allbinary_game_resource_ResourceLoadingLevelFactory
        @LOAD_EARLY = ResourceLoadingLevel.new("Load Early", 2147483647)
        @LOAD_TOUCH = ResourceLoadingLevel.new("Load Touch", ((((2147483647 - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        @LOAD_GAME = ResourceLoadingLevel.new("Load Game", ((((2147483647 - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        @LEVEL = ResourceLoadingLevel.new("Level", ((((2147483647 - 99) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        @MAX_LEVEL = ResourceLoadingLevel.new("Max Level", ((((2147483647 - 100) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        @LOAD_ALL = ResourceLoadingLevel.new("Load All", -1)
        @RESOURCE_LOADING_LEVEL_ARRAY = [@LOAD_ALL, @MAX_LEVEL, @LEVEL, @LOAD_GAME, @LOAD_TOUCH, @LOAD_EARLY]
    end

    def initialize
        jfields_org_allbinary_game_resource_ResourceLoadingLevelFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_resource_ResourceLoadingLevelFactory_instance
    end
    

    def getLevelString(level)
        index = 0
        while index < @RESOURCE_LOADING_LEVEL_ARRAY.length
            if level == @RESOURCE_LOADING_LEVEL_ARRAY[index].getLevel()
                return @RESOURCE_LOADING_LEVEL_ARRAY[index].getName()
            end
            index += 1
        end
        return (level).to_s
    end

    def self.instance()
        ResourceLoadingLevelFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_resource_ResourceLoadingLevelFactory_instance) ? @@jfields_org_allbinary_game_resource_ResourceLoadingLevelFactory_instance : nil
    end

    def self.instance=(value)
        ResourceLoadingLevelFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_resource_ResourceLoadingLevelFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_resource_ResourceLoadingLevelFactory_instance = ResourceLoadingLevelFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ResourceLoadingLevelFactory.java_static_fields
            return ResourceLoadingLevelFactory.const_get(name, false) if ResourceLoadingLevelFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :ResourceLoadingLevel, "org/allbinary/game/resource/ResourceLoadingLevel" unless const_defined?(:ResourceLoadingLevel, false)

begin
    ResourceLoadingLevelFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

