// ******* Variables to define/modify *******
// For each slice, take the min and max of the line and set all values of the line
// inferior to this percentageForThreshold (default = 10)
percentageForThreshold = 10; 

// Boundaries (min/max) for the graph (default: display between -30 and 30)
windowMin = -20;
windowMax = 20;

// the difference in size is based on the size of the capillary in the first
// images. Here, we define this number of images (default = 3)
valuesForMean = 3; 
///****************************************

diff = newArray( nSlices );
xAxis = newArray( nSlices);
percChanges = newArray(nSlices);
percChanges[0] = 0;

// Start the view from the first image
setSlice(1);


// Get the percentage of changes for each image (slice)
for (i=1;i<=nSlices; i++){
//for (i=1;i<=60; i++){

	profile = getProfile();
	Array.getStatistics( profile, minP, maxP, meanP, sdP );
	
	diff[i-1] = 0;
	
	for (j=0; j<profile.length; j++) { 
	
		thr = ((maxP - minP)*(percentageForThreshold/100));
		diff[i-1] = (diff[i-1] + (profile[j] > thr));

		if( j==0) {
			if( (profile[j] > thr) == 1 ){
				exit( "Please check in all images that the segment is starting outside of the capillary" );
			}
		}
		
		if(j == (profile.length-1)){
			if( (profile[j] > thr) == 1 ){
				exit( "Please check in all images that the segment is finishing outside of the capillary");
			}
			
		}
			
	}

	// Define xAxis (=0 to nSlices)
	xAxis[i-1] = i;


	//print(percChanges[i-1]);
	//wait(500);
	
	// Go to next Slice
	run("Next Slice [>]");
	

}

// Compute the mean (for the difference between each images)
// based on the value defined by the user in the variable "valuesForMean"
meanVal = 0;
for( k=1; k<=valuesForMean; k++ ){
	 meanVal = meanVal + diff[k];
}
meanVal = meanVal / valuesForMean;

// Get the percentage of changes between each size of the capillary (line)
// and the mean value with defined (based on the first images)
for (i=1;i<=nSlices; i++){
	// if we are not in the first image, calculate the percentage of changes
	// between the current image and the previous one
	if(i!=1){
		percChanges[i-1] = (((diff[i-1] - meanVal)/meanVal)*100);

	}
}


// Draw the result/graph
//Array.getStatistics( diff, minDiff, maxDiff, meanDiff, SDDiff );
Plot.create("Percentage of changes between each image", "image number", "percentage of changes");
Plot.setColor ("red");
Plot.setLimits(0, nSlices, windowMin, windowMax );
Plot.add("line", xAxis, percChanges);
Plot.update();
//idPlot = getImageID();



