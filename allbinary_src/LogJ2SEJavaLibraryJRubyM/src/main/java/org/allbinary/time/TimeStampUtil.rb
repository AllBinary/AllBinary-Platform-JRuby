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
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module TimePackage

#ActualPlatform
class TimeStampUtil
    attr_accessor :simpleDataFormat

    def jfields_org_allbinary_time_TimeStampUtil
        @simpleDataFormat = ::JavaRuntime::Text::SimpleDateFormat.new("yyyy-MM-dd HH:mm:ss.SSS")
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_time_TimeStampUtil_instance
    end
    

    def initialize()
        jfields_org_allbinary_time_TimeStampUtil
    end
    

    def getAsString()
        calendar = ::JavaRuntime::Util::Calendar.getInstance()
        date = calendar.getTime()
        return @simpleDataFormat.format(date)
    end

    def self.instance()
        TimeStampUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_time_TimeStampUtil_instance) ? @@jfields_org_allbinary_time_TimeStampUtil_instance : nil
    end

    def self.instance=(value)
        TimeStampUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_time_TimeStampUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_time_TimeStampUtil_instance = TimeStampUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            TimeStampUtil.java_static_fields
            return TimeStampUtil.const_get(name, false) if TimeStampUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Text; autoload :SimpleDateFormat, "java/text/SimpleDateFormat" unless const_defined?(:SimpleDateFormat, false); end; end
module ::JavaRuntime; module Util; autoload :Calendar, "java/util/Calendar" unless const_defined?(:Calendar, false); end; end
module ::JavaRuntime; module Util; autoload :Date, "java/util/Date" unless const_defined?(:Date, false); end; end

begin
    TimeStampUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

