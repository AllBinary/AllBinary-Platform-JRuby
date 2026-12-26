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
# package org.allbinary.input.automation

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/util/Map"

module ::Org; module Allbinary; module Input; module Automation

module RemoteFramework
    

    def connect(host)
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def disconnect(bc)
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def getSystemProperties(bc)
        return super if defined?(super)
        raise NotImplementedError
    end
end

module ::Org; module Osgi; module Framework; autoload :BundleContext, "org/osgi/framework/BundleContext" unless const_defined?(:BundleContext, false); end; end; end

end; end; end; end

