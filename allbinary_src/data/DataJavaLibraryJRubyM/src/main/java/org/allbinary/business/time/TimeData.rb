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
# package org.allbinary.business.time

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Business; module TimePackage

class TimeData
    attr_accessor :NAME, :START, :END
    alias_method :END_, :END
    alias_method :END_=, :END=

    def jfields_org_allbinary_business_time_TimeData
        @NAME = "TIME_NAME"
        @START = "TIME_START"
        @END = "TIME_END"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_business_time_TimeData_instance
    end
    

    def initialize()
        jfields_org_allbinary_business_time_TimeData
    end

    def self.instance()
        TimeData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_business_time_TimeData_instance) ? @@jfields_org_allbinary_business_time_TimeData_instance : nil
    end

    def self.instance=(value)
        TimeData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_business_time_TimeData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_business_time_TimeData_instance = TimeData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            TimeData.java_static_fields
            return TimeData.const_get(name, false) if TimeData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    TimeData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

