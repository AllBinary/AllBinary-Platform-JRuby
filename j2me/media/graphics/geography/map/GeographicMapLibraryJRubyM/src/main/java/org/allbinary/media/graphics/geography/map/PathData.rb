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
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Map

class PathData
    attr_accessor :OFFSET

    def jfields_org_allbinary_media_graphics_geography_map_PathData
        @OFFSET = 400
    end

    def initialize
        jfields_org_allbinary_media_graphics_geography_map_PathData
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_graphics_geography_map_PathData_instance
    end

    def self.instance()
        PathData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_graphics_geography_map_PathData_instance) ? @@jfields_org_allbinary_media_graphics_geography_map_PathData_instance : nil
    end

    def self.instance=(value)
        PathData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_graphics_geography_map_PathData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_graphics_geography_map_PathData_instance = PathData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            PathData.java_static_fields
            return PathData.const_get(name, false) if PathData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    PathData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

