function move_towards_zero(number,amount){
	if(number>0){
		return max(number-amount,0);	
	}else{
		return min(number+amount,0);	
	}
}