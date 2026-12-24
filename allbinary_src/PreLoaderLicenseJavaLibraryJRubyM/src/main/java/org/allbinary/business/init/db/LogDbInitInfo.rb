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
# package org.allbinary.business.init.db

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/business/init/db/DbInitInfo"

module ::Org; module Allbinary; module Business; module Init; module Db

class LogDbInitInfo < DbInitInfo

    def initialize(*args)
        case args.length
        when 0 then jnew_org_allbinary_business_init_db_LogDbInitInfo_0(*args)
        when 1 then jnew_org_allbinary_business_init_db_LogDbInitInfo_1(*args)
        else raise ArgumentError, "No constructor of LogDbInitInfo takes #{args.length} arguments"
        end
    end
    

    def jnew_org_allbinary_business_init_db_LogDbInitInfo_0()
        LogDbInitInfo.superclass.instance_method(:initialize).bind(self).call(INITFILE, true)
    end
    

    def jnew_org_allbinary_business_init_db_LogDbInitInfo_1(read)
        LogDbInitInfo.superclass.instance_method(:initialize).bind(self).call(INITFILE, read)
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:INITFILE, "logdbinitdata.dat")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:INITFILE].include?(name)
            LogDbInitInfo.java_static_fields
            return LogDbInitInfo.const_get(name, false) if LogDbInitInfo.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    LogDbInitInfo.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

