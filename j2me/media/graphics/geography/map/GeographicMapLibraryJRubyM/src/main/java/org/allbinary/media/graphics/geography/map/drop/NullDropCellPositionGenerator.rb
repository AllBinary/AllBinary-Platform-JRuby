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
require "org/allbinary/media/graphics/geography/map/drop/BaseDropCellPositionGenerator"

module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map; module Drop

class NullDropCellPositionGenerator < BaseDropCellPositionGenerator
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_graphics_geography_map_drop_NullDropCellPositionGenerator_instance
    end

    def self.instance()
        NullDropCellPositionGenerator.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_graphics_geography_map_drop_NullDropCellPositionGenerator_instance) ? @@jfields_org_allbinary_media_graphics_geography_map_drop_NullDropCellPositionGenerator_instance : nil
    end

    def self.instance=(value)
        NullDropCellPositionGenerator.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_graphics_geography_map_drop_NullDropCellPositionGenerator_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_graphics_geography_map_drop_NullDropCellPositionGenerator_instance = NullDropCellPositionGenerator.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            NullDropCellPositionGenerator.java_static_fields
            return NullDropCellPositionGenerator.const_get(name, false) if NullDropCellPositionGenerator.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    NullDropCellPositionGenerator.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end

