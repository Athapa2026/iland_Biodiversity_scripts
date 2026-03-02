rm(list=ls())

# Your folder
dataroot <- "H:/iLAND_Biodiversity Plots/04_work/2_model_simulations/Test_01/"

# Template XML (correct one)
template_file <- paste0(dataroot,"basic.xml")

# All XML files
files <- list.files(dataroot, pattern="Project_.*\\.xml$", full.names=TRUE)

# Read template
template <- readLines(template_file)

# Create batch file
batfile <- paste0(dataroot,"RUN_ILAND.bat")
write("", batfile)

for(f in files){
  
  name <- basename(f)
  
  # extract plot id
  plot <- sub("Project_CZ_JH1_","",name)
  plot <- sub("_plot.*","",plot)
  
  # simplified plot id
  id <- gsub("XL","_",plot)
  
  xml <- template
  
  # change database name
  xml <- gsub("CZ_JH1_L1XL1_03",paste0("CZ_JH1_",plot),xml)
  
  # change environment file
  xml <- gsub("Environment_CZ_JH1_L1XL1_03.txt",
              paste0("Environment_CZ_JH1_",plot,".txt"),xml)
  
  # change init file
  xml <- gsub("L1_03_init_age_CORR.txt",
              paste0(id,"_init_age_CORR.txt"),xml)
  
  # change ABE script
  xml <- gsub("01_abe_bottoms_up_L1_03.js",
              paste0("01_abe_bottoms_up_",id,".js"),xml)
  
  # change agent file
  xml <- gsub("CZ_stand_types_L1_03.csv",
              paste0("CZ_stand_types_",id,".csv"),xml)
  
  # force batchYears = 60
  xml <- gsub("<batchYears>.*</batchYears>",
              "<batchYears>60</batchYears>", xml)
  
  # fix relational operators
  xml <- gsub("<", "&lt;", xml, fixed=TRUE)
  xml <- gsub(">", "&gt;", xml, fixed=TRUE)
  
  # restore XML brackets
  xml[1] <- "<?xml version=\"1.0\" encoding=\"utf-8\"?>"
  
  # output name
  outfile <- paste0(dataroot,"RUN_",plot,".xml")
  
  writeLines(xml,outfile)
  
  # add to batch file
  write(paste0("ilandc.exe ",basename(outfile)," 100"),
        batfile, append=TRUE)
  
}

cat("DONE. XML files and batch file created.")
