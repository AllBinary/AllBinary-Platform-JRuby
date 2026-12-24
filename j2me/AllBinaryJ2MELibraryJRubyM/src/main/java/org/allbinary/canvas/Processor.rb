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
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Canvas

class Processor
    

    def self.getInstance()
        return SINGLETON
    end
    

    # throws Exception
    def process()
    end
    

    # throws Exception
    def processt(timeDelta)
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:SINGLETON, Processor.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:SINGLETON].include?(name)
            Processor.java_static_fields
            return Processor.const_get(name, false) if Processor.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    Processor.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

