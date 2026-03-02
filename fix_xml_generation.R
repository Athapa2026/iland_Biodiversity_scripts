rm(list=ls())

dataroot <- "H:/iLAND_Biodiversity Plots/04_work/2_model_simulations/Test_01/"

template <- readLines(paste0(dataroot,"basic.xml"))

plots <- c(
  "L1XL1_03",
  "L1XL1_07",
  "L1XL1_10",
  "L1XL1_18",
  "L2XL2_27",
  "L3XL3_26",
  "L4XL4_04",
  "L4XL4_20",
  "L4XL4_31",
  "L5XL5_37"
)

batfile <- paste0(dataroot,"RUN_ILAND.bat")
write("",batfile)

for(p in plots){
  
  xml <- template
  
  xml <- gsub("CZ_JH1_L1XL1_03",paste0("CZ_JH1_",p),xml)
  xml <- gsub("Environment_CZ_JH1_L1XL1_03.txt",
              paste0("Environment_CZ_JH1_",p,".txt"),xml)
  
  outfile <- paste0(dataroot,"RUN_",p,".xml")
  
  writeLines(xml,outfile)
  
  write(paste0("ilandc.exe RUN_",p,".xml 100"),
        batfile,append=TRUE)
  
}

cat("Files regenerated successfully")
