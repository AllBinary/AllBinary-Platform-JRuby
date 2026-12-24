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
# package org.allbinary.logic.system.os

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/logic/system/os/GenericOperatingSystem"

module ::Org; module Allbinary; module Logic; module System; module Os

class NoOperatingSystem < GenericOperatingSystem
    

    def initialize()
        super()
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NO_OPERATING_SYSTEM, GenericOperatingSystem.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NO_OPERATING_SYSTEM].include?(name)
            NoOperatingSystem.java_static_fields
            return NoOperatingSystem.const_get(name, false) if NoOperatingSystem.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    NoOperatingSystem.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

