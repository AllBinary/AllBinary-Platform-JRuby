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
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Business; module User; module Commerce; module Money; module Payment; module Gateway; module Transaction

class PaymentTransactionKeysFactory
    attr_accessor :TRXTYPE, :TENDER, :ACCT, :EXPDATE, :AMT, :AUTHCODE, :MICR, :CHECKNUM, :NAME, :STREET, :CITY, :STATE, :ZIP, :DL, :EMAIL, :COMMENT1, :COMMENT2, :ORIGID, :PONUM, :DESC, :DESC1TO4, :INVNUM, :SHIPTOZIP, :SWIPE, :TAXAMT, :COMMCARD, :DUTYAMT, :FRIEGHTAMT, :ORDERDATE, :TAXEXEMPT, :COUNTRYCODE, :CUSTCODE, :CVV2, :ABA, :ACCTTYPE, :DISCOUNT, :FIRSTNAME, :LASTNAME, :SHIPFROMZIP, :PRENOTE, :CHKTYPE, :DOB, :PHONENUM, :SS, :COMPANYNAME, :COUNTRY, :FREIGHTAMT, :SHIPTOCITY, :SHIPTOFIRSTNAME, :SHIPTOLASTNAME, :SHIPTOSTATE, :SHIPTOSTREET, :SPECIAL1, :SPECIAL2, :SPECIAL3, :PARTNER, :VENDOR, :USER, :PWD, :CHKNUM, :AVSADDR, :AVSZIP, :PNREF, :RESPMSG, :RESULT, :ORIGRESULT, :STATUS, :FRAUDCODE, :FRAUDMSG, :ERRCODE, :SCORE, :REASON1, :REASON2, :REASON3, :EXCEPTION1, :EXCEPTION2, :EXCEPTION3, :EXCEPTION4, :EXCEPTION5, :EXCEPTION6, :EXCEPTION7

    def jfields_org_allbinary_business_user_commerce_money_payment_gateway_transaction_PaymentTransactionKeysFactory
        @TRXTYPE = PaymentTransactionKeys.new("TRXTYPE")
        @TENDER = PaymentTransactionKeys.new("TENDER")
        @ACCT = PaymentTransactionKeys.new("ACCT")
        @EXPDATE = PaymentTransactionKeys.new("EXPDATE")
        @AMT = PaymentTransactionKeys.new("AMT")
        @AUTHCODE = PaymentTransactionKeys.new("AUTHCODE")
        @MICR = PaymentTransactionKeys.new("MICR")
        @CHECKNUM = PaymentTransactionKeys.new("CHECKNUM")
        @NAME = PaymentTransactionKeys.new("NAME")
        @STREET = PaymentTransactionKeys.new("STREET")
        @CITY = PaymentTransactionKeys.new("CITY")
        @STATE = PaymentTransactionKeys.new("STATE")
        @ZIP = PaymentTransactionKeys.new("ZIP")
        @DL = PaymentTransactionKeys.new("DL")
        @EMAIL = PaymentTransactionKeys.new("EMAIL")
        @COMMENT1 = PaymentTransactionKeys.new("COMMENT1")
        @COMMENT2 = PaymentTransactionKeys.new("COMMENT2")
        @ORIGID = PaymentTransactionKeys.new("ORIGID")
        @PONUM = PaymentTransactionKeys.new("PONUM")
        @DESC = PaymentTransactionKeys.new("PaymentTransactionDESC")
        @DESC1TO4 = PaymentTransactionKeys.new("DESC1TO4")
        @INVNUM = PaymentTransactionKeys.new("INVNUM")
        @SHIPTOZIP = PaymentTransactionKeys.new("SHIPTOZIP")
        @SWIPE = PaymentTransactionKeys.new("SWIPE")
        @TAXAMT = PaymentTransactionKeys.new("TAXAMT")
        @COMMCARD = PaymentTransactionKeys.new("COMMCARD")
        @DUTYAMT = PaymentTransactionKeys.new("DUTYAMT")
        @FRIEGHTAMT = PaymentTransactionKeys.new("FRIEGHTAMT")
        @ORDERDATE = PaymentTransactionKeys.new("ORDERDATE")
        @TAXEXEMPT = PaymentTransactionKeys.new("TAXEXEMPT")
        @COUNTRYCODE = PaymentTransactionKeys.new("COUNTRYCODE")
        @CUSTCODE = PaymentTransactionKeys.new("CUSTCODE")
        @CVV2 = PaymentTransactionKeys.new("CVV2")
        @ABA = PaymentTransactionKeys.new("ABA")
        @ACCTTYPE = PaymentTransactionKeys.new("ACCTTYPE")
        @DISCOUNT = PaymentTransactionKeys.new("DISCOUNT")
        @FIRSTNAME = PaymentTransactionKeys.new("FIRSTNAME")
        @LASTNAME = PaymentTransactionKeys.new("LASNAME")
        @SHIPFROMZIP = PaymentTransactionKeys.new("SHIPFROMZIP")
        @PRENOTE = PaymentTransactionKeys.new("PRENOTE")
        @CHKTYPE = PaymentTransactionKeys.new("CHKTYPE")
        @DOB = PaymentTransactionKeys.new("DOB")
        @PHONENUM = PaymentTransactionKeys.new("PHONENUM")
        @SS = PaymentTransactionKeys.new("SS")
        @COMPANYNAME = PaymentTransactionKeys.new("COMPANYNAME")
        @COUNTRY = PaymentTransactionKeys.new("COUNTRY")
        @FREIGHTAMT = PaymentTransactionKeys.new("FREIGHTAMT")
        @SHIPTOCITY = PaymentTransactionKeys.new("SHIPTOCITY")
        @SHIPTOFIRSTNAME = PaymentTransactionKeys.new("SHIPTOFIRSTNAME")
        @SHIPTOLASTNAME = PaymentTransactionKeys.new("SHIPTOLASTNAME")
        @SHIPTOSTATE = PaymentTransactionKeys.new("SHIPTOSTATE")
        @SHIPTOSTREET = PaymentTransactionKeys.new("SHIPTOSTREET")
        @SPECIAL1 = PaymentTransactionKeys.new("SPECIAL1")
        @SPECIAL2 = PaymentTransactionKeys.new("SPECIAL2")
        @SPECIAL3 = PaymentTransactionKeys.new("SPECIAL3")
        @PARTNER = PaymentTransactionKeys.new("PARTNER")
        @VENDOR = PaymentTransactionKeys.new("VENDOR")
        @USER = PaymentTransactionKeys.new("USER")
        @PWD = PaymentTransactionKeys.new("PWD")
        @CHKNUM = PaymentTransactionKeys.new("CHKNUM")
        @AVSADDR = PaymentTransactionKeys.new("AVSADDR")
        @AVSZIP = PaymentTransactionKeys.new("AVSZIP")
        @PNREF = PaymentTransactionKeys.new("PNREF")
        @RESPMSG = PaymentTransactionKeys.new("RESPMSG")
        @RESULT = PaymentTransactionKeys.new("RESULT")
        @ORIGRESULT = PaymentTransactionKeys.new("ORIGRESULT")
        @STATUS = PaymentTransactionKeys.new("STATUS")
        @FRAUDCODE = PaymentTransactionKeys.new("FRAUDCODE")
        @FRAUDMSG = PaymentTransactionKeys.new("FRAUDMSG")
        @ERRCODE = PaymentTransactionKeys.new("ERRCODE")
        @SCORE = PaymentTransactionKeys.new("SCORE")
        @REASON1 = PaymentTransactionKeys.new("REASON1")
        @REASON2 = PaymentTransactionKeys.new("REASON2")
        @REASON3 = PaymentTransactionKeys.new("REASON3")
        @EXCEPTION1 = PaymentTransactionKeys.new("EXCEPTION1")
        @EXCEPTION2 = PaymentTransactionKeys.new("EXCEPTION2")
        @EXCEPTION3 = PaymentTransactionKeys.new("EXCEPTION3")
        @EXCEPTION4 = PaymentTransactionKeys.new("EXCEPTION4")
        @EXCEPTION5 = PaymentTransactionKeys.new("EXCEPTION5")
        @EXCEPTION6 = PaymentTransactionKeys.new("EXCEPTION6")
        @EXCEPTION7 = PaymentTransactionKeys.new("EXCEPTION7")
    end

    def initialize
        jfields_org_allbinary_business_user_commerce_money_payment_gateway_transaction_PaymentTransactionKeysFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_business_user_commerce_money_payment_gateway_transaction_PaymentTransactionKeysFactory_instance
    end

    def self.instance()
        PaymentTransactionKeysFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_business_user_commerce_money_payment_gateway_transaction_PaymentTransactionKeysFactory_instance) ? @@jfields_org_allbinary_business_user_commerce_money_payment_gateway_transaction_PaymentTransactionKeysFactory_instance : nil
    end

    def self.instance=(value)
        PaymentTransactionKeysFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_business_user_commerce_money_payment_gateway_transaction_PaymentTransactionKeysFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_business_user_commerce_money_payment_gateway_transaction_PaymentTransactionKeysFactory_instance = PaymentTransactionKeysFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            PaymentTransactionKeysFactory.java_static_fields
            return PaymentTransactionKeysFactory.const_get(name, false) if PaymentTransactionKeysFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :PaymentTransactionKeys, "org/allbinary/business/user/commerce/money/payment/gateway/transaction/PaymentTransactionKeys" unless const_defined?(:PaymentTransactionKeys, false)

begin
    PaymentTransactionKeysFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end; end; end

