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
# package org.allbinary.graphics

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics

class RelativeRelationship
    attr_accessor :typesAllowedList, :x, :y, :z

    def jfields_org_allbinary_graphics_RelativeRelationship
        @typesAllowedList = nil unless instance_variable_defined?(:@typesAllowedList)
        @x = 0 unless instance_variable_defined?(:@x)
        @y = 0 unless instance_variable_defined?(:@y)
        @z = 0 unless instance_variable_defined?(:@z)
    end
    

    def initialize(point, typesAllowedList)
        jfields_org_allbinary_graphics_RelativeRelationship
        @x = point.getX()
        @y = point.getY()
        @z = point.getZ()
        @typesAllowedList = typesAllowedList
    end
    

    def getX()
        return @x
    end
    

    def getY()
        return @y
    end
    

    def getZ()
        return @z
    end
    

    def getTypesAllowedList()
        return @typesAllowedList
    end
    

    def setTypesAllowedList(typesAllowedList)
        @typesAllowedList = typesAllowedList
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NULL_RELATIVE_RELATIONSHIP, RelativeRelationship.new(PointFactory.getInstance().ZERO_ZERO, ::Org::Allbinary::Util::BasicArrayListUtil.getInstance().getImmutableInstance()))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NULL_RELATIVE_RELATIONSHIP].include?(name)
            RelativeRelationship.java_static_fields
            return RelativeRelationship.const_get(name, false) if RelativeRelationship.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListUtil, "org/allbinary/util/BasicArrayListUtil" unless const_defined?(:BasicArrayListUtil, false); end; end; end
autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false)
autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false)

begin
    RelativeRelationship.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

