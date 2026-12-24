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
# package org.allbinary.globals

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Globals

class UrlGlobalsData
    

    def initialize()
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:NAME, "URLGLOBALS_NAME")
        const_set(:WEBAPPPATH, "URLGLOBALS_WEBAPPPATH")
        const_set(:TESTINGMODE, "URLGLOBALS_TESTINGMODE")
        const_set(:TESTINGHTMLPATH, "URLGLOBALS_TESTINGHTMLPATH")
        const_set(:MAINPATH, "URLGLOBALS_MAINPATH")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NAME, :WEBAPPPATH, :TESTINGMODE, :TESTINGHTMLPATH, :MAINPATH].include?(name)
            UrlGlobalsData.java_static_fields
            return UrlGlobalsData.const_get(name, false) if UrlGlobalsData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    UrlGlobalsData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

