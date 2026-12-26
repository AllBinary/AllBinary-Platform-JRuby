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
# package org.allbinary.business.time.modified

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/business/time/Time"

module ::Org; module Allbinary; module Business; module TimePackage; module Modified

class TimeLastModified < ::Org::Allbinary::Business::TimePackage::Time

    def initialize(*args)
        case args.length
        when 1 then jnew_org_allbinary_business_time_modified_TimeLastModified_1(*args)
        else raise ArgumentError, "No constructor of TimeLastModified takes #{args.length} arguments"
        end
    end

    def jnew_org_allbinary_business_time_modified_TimeLastModified_1(*java_overload_args)
        return jnew_org_allbinary_business_time_modified_TimeLastModified_1_1(*java_overload_args) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String))
        return jnew_org_allbinary_business_time_modified_TimeLastModified_1_2(*java_overload_args)
    end
    

    def jnew_org_allbinary_business_time_modified_TimeLastModified_1_1(time)
        TimeLastModified.superclass.instance_method(:initialize).bind(self).call(JavaSemanticsText.parse_int(time, 10, 64))
    end
    

    def jnew_org_allbinary_business_time_modified_TimeLastModified_1_2(time)
        TimeLastModified.superclass.instance_method(:initialize).bind(self).call(time)
    end
end

end; end; end; end; end

