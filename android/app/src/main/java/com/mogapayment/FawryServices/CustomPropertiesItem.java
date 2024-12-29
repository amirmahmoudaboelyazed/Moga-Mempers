package com.mogapayment.FawryServices;

public class CustomPropertiesItem {
	private String Key;
	private String Value;


	public CustomPropertiesItem(String key, String value) {
		Key = key;
		Value = value;
	}

	public void setValue(String value){
		this.Value = value;
	}

	public String getValue(){
		return Value;
	}

	public void setKey(String key){
		this.Key = key;
	}

	public String getKey(){
		return Key;
	}

	@Override
 	public String toString(){
		return 
			"CustomPropertiesItem{" + 
			"value = '" + Value + '\'' +
			",key = '" + Key + '\'' +
			"}";
		}
}
