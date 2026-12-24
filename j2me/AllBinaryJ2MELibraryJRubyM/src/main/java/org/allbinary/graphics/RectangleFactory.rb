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
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics

class RectangleFactory

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:SINGLETON, Rectangle.new(PointFactory.getInstance().ZERO_ZERO, 0, 0))
            const_set(:ARRAY_OF_ARRAYS, Array.new(0) { Array.new(0, nil) })
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:SINGLETON, :ARRAY_OF_ARRAYS].include?(name)
            RectangleFactory.java_static_fields
            return RectangleFactory.const_get(name, false) if RectangleFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false)
autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false)

begin
    RectangleFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

