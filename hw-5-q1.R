library(mapdata)
library(tidyr)
library(dplyr)
library(ggplot2)
library(maps)
states<-map_data("state")
head(states)
california<-states %>%
  filter(region=="california")
load("wind_turbines.rda")
names(wind_turbines)
head(wind_turbines)
wind_ca<- wind_turbines %>%
  filter(t_state=="CA")
ggplot() +
  geom_polygon(data=california, aes(x = long, y = lat, group = group),
               fill = "#336994", color = "black") +
  geom_point(data=wind_ca,aes(x=xlong,y=ylat),
             color="orange",size=1)+
  coord_fixed(1.3)+
  theme_minimal()+
  guides(fill="none")


#Made for Practice
michigan<-states %>%
  filter(region=="michigan")
wind_mi<-wind_turbines %>%
  filter(t_state=="MI")

ggplot(michigan,aes(x=long,y=lat,group=group))+
  geom_polygon(fill="darkblue",color="yellow")+
  coord_fixed(1.3)+
  theme_minimal()+
  guides(fill="none")

ggplot()+
  geom_polygon(data=michigan,aes(x=long,y=lat,group=group),
               fill="darkblue",color="black")+
  geom_point(data=wind_mi,aes(x=xlong,y=ylat),
             color="yellow",size=1)+
  coord_fixed(1.3)+
  theme_minimal()+
  guides(fill="none")

