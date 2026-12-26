# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.media.graphics.geography.pathfinding

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/logic/util/cache/BaseBasicArrayListCache"

module ::Org; module Allbinary; module Media; module Graphics; module Geography; module Pathfinding

class BasicGeographicMapExtractedPathCacheFactory < ::Org::Allbinary::Logic::Util::Cache::BaseBasicArrayListCache
    attr_accessor :maxConcurrentPaths, :maxPaths

    def jfields_org_allbinary_media_graphics_geography_pathfinding_BasicGeographicMapExtractedPathCacheFactory
        @maxConcurrentPaths = 0 unless instance_variable_defined?(:@maxConcurrentPaths)
        @maxPaths = 0 unless instance_variable_defined?(:@maxPaths)
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_graphics_geography_pathfinding_BasicGeographicMapExtractedPathCacheFactory_instance
    end
    

    def initialize()
        super()
        jfields_org_allbinary_media_graphics_geography_pathfinding_BasicGeographicMapExtractedPathCacheFactory
    end
    

    def init(maxConcurrentPaths, maxPaths)
        if maxConcurrentPaths != @maxConcurrentPaths
            index = maxConcurrentPaths
            while index >= @maxConcurrentPaths
                @list.add(::Org::Allbinary::Util::BasicArrayListS.new(maxPaths))
                index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            @maxConcurrentPaths = maxConcurrentPaths
        end
        @maxPaths = maxPaths
    end
    java_overload :init, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) end
    

    def getPath()
        if @list.size() > 0
            return @list.removeAt(0)
        else
            return ::Org::Allbinary::Util::BasicArrayListS.new(@maxPaths)
        end
    end
    java_overload :getPath, 0
    

    def release(list)
        list.clear()
        @list.add(list)
    end
    java_overload :release, 1, -> { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end

    def self.instance()
        BasicGeographicMapExtractedPathCacheFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_graphics_geography_pathfinding_BasicGeographicMapExtractedPathCacheFactory_instance) ? @@jfields_org_allbinary_media_graphics_geography_pathfinding_BasicGeographicMapExtractedPathCacheFactory_instance : nil
    end

    def self.instance=(value)
        BasicGeographicMapExtractedPathCacheFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_graphics_geography_pathfinding_BasicGeographicMapExtractedPathCacheFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_graphics_geography_pathfinding_BasicGeographicMapExtractedPathCacheFactory_instance = BasicGeographicMapExtractedPathCacheFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            BasicGeographicMapExtractedPathCacheFactory.java_static_fields
            return BasicGeographicMapExtractedPathCacheFactory.const_get(name, false) if BasicGeographicMapExtractedPathCacheFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListS, "org/allbinary/util/BasicArrayListS" unless const_defined?(:BasicArrayListS, false); end; end; end

begin
    BasicGeographicMapExtractedPathCacheFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

