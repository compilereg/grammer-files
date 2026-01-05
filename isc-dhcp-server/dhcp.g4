grammar dhcp;

/* The ISC DHCP Grammer , part 2 : 18:14*/
/*
	Todo:
		1-Add the correct MAC RegEx		
		2-Add the correct subnet mask RegEx
		3-Add the correct domain name RegEx
		4-Adding opiton arch
			
*/
@header {
	package antlr;
}

//Start the main directives

stmts : (stmt)+ EOF
      ;
stmt  : SINGLEDIRECTIVE
      | dirline      
      | sharednetworkblock
      | subnetblock
      | optionlines
      ;
      
SINGLEDIRECTIVE : 'authoritative' ';'
		;
dirline : updatestaticleases
        | allow
        | defaultleasetime
        | maxleasetime	
        | ddnslines	
        | hostblocklist
        | includelist
        | logfacility
	;
		 	
includelist: (includeline)+
	   ;
includeline : 'include' FILEPATH ';'
	   ;

hostblocklist : (hostblock)+  
     	      ;
hostblock: 'host' RESHOSTNAME '{' hostblockcontent	'}'																																																																																																																																																																																																		
	 ;

hostblockcontent: (hostblockcontentlines)+
		;
hostblockcontentlines: hardwareline
		     | fixedaddressline
		     | optionlines
		     | ddnslines
		     ;
hardwareline : 'hardware' 'ethernet' MAC ';'
	     ;
	     
fixedaddressline : 'fixed-address' IP4 ';'
		 ;
		 
sharednetworkblock : 'shared-network'  RESHOSTNAME  '{'  subnetblocklist  '}'
		  ;
subnetblocklist :
		(subnetblock)+
		;
subnetblock: 'subnet'  IP4  'netmask'  IP4  '{'  subnetblockcontent  '}'
	   ;

ddnslines : ddnsdomainname
	  | ddnsrevdomainname
	  | ddnshostname
	  | ddnsupdatestyle
	  | ddnsupdates
	  ;
	  
optionlines : 'option' optionsdetails
	;
	

subnetblockcontent : (subnetblockcontentline)+
		    ;
subnetblockcontentline : rangeline 
		       | optionlines 
		       | nextserverline
		       ;
rangeline : 'range'  IP4  IP4 ';'		 
      ;

optionsdetails  : 'routers'  IP4 ';'
		| 'domain-name'  DOMAINNAME ';'
		| 'domain-name-servers'  serverslist ';' 
		| 'domain-search' domainlist ';'
		| 'host-name' HOSTNAMESTR ';' 
		;
	
serverslist: IP4(',' serverslist)+ | (IP4)+
	   ; 

domainlist: 	DOMAINNAME(',' domainlist)+ | (DOMAINNAME)+
	  ;

nextserverline : 'next-server'  IP4 ';'
	    ;


	
ddnsupdatestyle : 'ddns-update-style'  ('interim'|'none'|'standard'|'ad-hoc') ';'
		;
ddnsupdates : 'ddns-updates'  ('on'|'off') ';'
	    ;
updatestaticleases : 'update-static-leases'  ('on'|'off') ';'
		  ;
allow : 'allow'  ('booting' | 'bootp') ';'
      ;		
      
defaultleasetime : 'default-lease-time' NUMBER ';'
		 ;
		     
maxleasetime : 'max-lease-time' NUMBER ';'
	     ;
logfacility : 'log-facility' LOGFACILITY ';'
	    ;	
ddnsrevdomainname : 'ddns-rev-domainname' REVDOMAINNAME ';'
		  ; 
ddnsdomainname : 'ddns-domainname' DOMAINNAME ';'
	       ;
ddnshostname : 'ddns-hostname' HOSTNAMESTR ';'
	     ;	
LOGFACILITY : ('warn' | 'crit' | 'err' | 'local'[0-9])+
	    ; 
NUMBER : [0-9]+
	;
RESHOSTNAME : ('a'..'z' | 'A'..'Z' | '0'..'9' | '-' | '_' )+
	    ;			   

MAC : [0-9A-Fa-f:]+
    ;
OCTET : ([0-9] | [0-9][0-9] | [0-1][0-9][0-9] | '2'[0-5][0-5])
      ;
IP4 : OCTET'.'OCTET'.'OCTET'.'OCTET
    ;
NETMASK : '255.255.255.0'
	;

DOMAINNAME: '"' [a-zA-Z][a-zA-Z0-9-_]+('.'[a-zA-Z][a-zA-Z0-9-_]+)+ '"'
	  ;				
REVDOMAINNAME : '"' (OCTET'.')+ 'in-addr.arpa' '"' 
	      ;	
HOSTNAMESTR : '"' RESHOSTNAME '"' 
	    ;	        
FILEPATH : '"' [-_./a-zA-Z0-9]+ '"'	
	  ; 
COMMENT: '#' ~[\r\n]* -> skip
	;      
WS : [ \t\n]+ -> skip 
   ;	
