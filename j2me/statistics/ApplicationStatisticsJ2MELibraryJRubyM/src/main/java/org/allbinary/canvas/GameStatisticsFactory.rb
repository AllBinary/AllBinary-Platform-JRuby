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
# package org.allbinary.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/canvas/BaseGameStatistics"

module ::Org; module Allbinary; module Canvas

#ActualPlatform
class GameStatisticsFactory < BaseGameStatistics
    attr_accessor :stringBuffer

    def jfields_org_allbinary_canvas_GameStatisticsFactory
        @stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
    end

    def initialize
        super()
        jfields_org_allbinary_canvas_GameStatisticsFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_canvas_GameStatisticsFactory_instance
    end
    

    def add(string)
        if @stringBuffer.length() > 12000
            @stringBuffer.delete(0, @stringBuffer.length())
            @stringBuffer.append("Old Stats Cleared")
        end
        @stringBuffer.append(string)
    end
    java_overload :add, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def toString()
        return ::Org::Allbinary::Logic::StringPackage::StringMaker.new().append(super.to_s).append(@stringBuffer.to_s).to_s
    end
    java_overload :toString, 0
    alias_method :to_s, :toString

    def self.instance()
        GameStatisticsFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_canvas_GameStatisticsFactory_instance) ? @@jfields_org_allbinary_canvas_GameStatisticsFactory_instance : nil
    end

    def self.instance=(value)
        GameStatisticsFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_canvas_GameStatisticsFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_canvas_GameStatisticsFactory_instance = GameStatisticsFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GameStatisticsFactory.java_static_fields
            return GameStatisticsFactory.const_get(name, false) if GameStatisticsFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end

begin
    GameStatisticsFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

