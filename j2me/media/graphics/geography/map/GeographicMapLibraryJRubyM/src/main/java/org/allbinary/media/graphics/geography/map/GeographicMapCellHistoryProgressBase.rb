# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map

class GeographicMapCellHistoryProgressBase
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_graphics_geography_map_GeographicMapCellHistoryProgressBase_instance
    end
    

    def initialize()
    end
    

    def init()
        raise RuntimeError.new()
    end
    

    def isAnyProgress()
        raise RuntimeError.new()
    end

    def self.instance()
        GeographicMapCellHistoryProgressBase.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_graphics_geography_map_GeographicMapCellHistoryProgressBase_instance) ? @@jfields_org_allbinary_media_graphics_geography_map_GeographicMapCellHistoryProgressBase_instance : nil
    end

    def self.instance=(value)
        GeographicMapCellHistoryProgressBase.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_graphics_geography_map_GeographicMapCellHistoryProgressBase_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_graphics_geography_map_GeographicMapCellHistoryProgressBase_instance = GeographicMapCellHistoryProgressBase.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GeographicMapCellHistoryProgressBase.java_static_fields
            return GeographicMapCellHistoryProgressBase.const_get(name, false) if GeographicMapCellHistoryProgressBase.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GeographicMapCellHistoryProgressBase.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

