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
# package org.allbinary.data.tables

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module DataPackage; module Tables

module TableMappingInterface
    

    # throws Exception
    def getKey()
        return super if defined?(super)
        raise NotImplementedError
    end
    

    # throws Exception
    def toVector()
        return super if defined?(super)
        raise NotImplementedError
    end
    

    # throws Exception
    def toHashMap()
        return super if defined?(super)
        raise NotImplementedError
    end
end

module ::JavaRuntime; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end

end; end; end; end

