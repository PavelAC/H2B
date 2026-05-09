Unrecognized argument <../sims/vigo.ppm>
spec_jpeg - prototype JPEG benchmark for SPEC95
arguments:
    -GO
    	actually perform a JPEG compression and decompression cycle,
    	evaluating results, using parameters specified to the left
    -GO.compress
    -GO.decompress
    	execute compression and decompression independently,
    	e.g. when benchmarking, to balance weightings

    -image_file	<filename>
    -subimage ulx uly rlx rly
    	4 FP values specifying coordinates of upper left (UL)
    	and lower right (LR) corners of subimage,
    	where (0,0) is UL and (1,1) are UL and LR corners
    	of original image.

    -compression.quality <0-100>
    	lowest..highest quality
    -compression.optimize_coding <0/1>
    	do not/do compute optimum Huffman coding tables
    -compression.smoothing_factor <0-100>
    	minimal..maximal smoothing

    -decompression.quantize_colors <0/1>
    -decompression.do_fancy_upsampling <0/1>
    -decompression.desired_number_of_colors <n>
    	number of colours to quantize to
    -decompression.two_pass_quantize <0/1>
    -decompression.dither_mode <mode>
    	NONE, ORDERED, or FS

    -difference.image <0/1>
    	calculate the difference of the original and decompressed images
    -difference.histogram <0/1>
    	print a histogram of RGB differences
    -difference.L1_norm <0/1>
    	calculate an L1 norm (sum of absolute values of differences)
    -difference.L2_norm <0/1>
    	calculate an L2 norm (sum of squares of differences)
    -difference.row_stride <n>
    -difference.row_stride <n>
    	only look at ever Nth row or column
    	as a quick and dirty check

    -checksum <0/1>
    	calculate simple XOR  checksum of the image
    	using row and column strides defined above

    Miscellaneous options:
	-help
	-usage
	    print this message
	-verbose <0/1>
    	-comment <comment-token>
    	-comment.begin ... -comment.end
    	-end
    	    stop command line parsing
    	-debug <0/1>
    	    enables debugging (if program was compiled with it)

