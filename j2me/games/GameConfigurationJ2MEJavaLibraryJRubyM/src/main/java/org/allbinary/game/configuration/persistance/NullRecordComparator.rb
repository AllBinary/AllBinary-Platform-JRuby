# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.configuration.persistance

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "javax/microedition/rms/RecordComparator"

module ::Org; module Allbinary; module Game; module Configuration; module Persistance

class NullRecordComparator
    include ::Javax::Microedition::Rms::RecordComparator
    

    def compare(rec1, rec2)
        return 0
    end
    java_overload :compare, 2

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NULL_RECORD_COMPARATOR, NullRecordComparator.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NULL_RECORD_COMPARATOR].include?(name)
            NullRecordComparator.java_static_fields
            return NullRecordComparator.const_get(name, false) if NullRecordComparator.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    NullRecordComparator.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

