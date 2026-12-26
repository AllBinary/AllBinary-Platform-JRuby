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
# package org.allbinary.time

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/time/TimeDelayHelper"

module ::Org; module Allbinary; module TimePackage

class NoTimeDelayHelper < TimeDelayHelper
    

    def initialize()
        super(0)
    end
    

    def isTimeTNT()
        return true
    end
    java_overload :isTimeTNT, 0
    

    def isTimeSinceTNT(delay)
        return true
    end
    java_overload :isTimeSinceTNT, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def isTime(currentTime)
        return true
    end
    java_overload :isTime, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def isTimeSince(delay, currentTime)
        return true
    end
    java_overload :isTimeSince, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:SINGLETON, NoTimeDelayHelper.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:SINGLETON].include?(name)
            NoTimeDelayHelper.java_static_fields
            return NoTimeDelayHelper.const_get(name, false) if NoTimeDelayHelper.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    NoTimeDelayHelper.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

