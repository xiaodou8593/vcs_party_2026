execute unless score sqsp.palette setting matches 2.. run \
                                            data modify storage : sqsp.palette set value [\
                                                "white",\
                                                "light_gray",\
                                                "gray",\
                                                "black",\
                                                "brown",\
                                                "red",\
                                                "orange",\
                                                "yellow",\
                                                "lime",\
                                                "green",\
                                                "cyan",\
                                                "light_blue",\
                                                "blue",\
                                                "purple",\
                                                "magenta",\
                                                "pink",\
                                            ]
execute if score sqsp.palette setting matches 8 run \
                                            data modify storage : sqsp.palette set value [\
                                                "white",\
                                                "gray",\
                                                "brown",\
                                                "red",\
                                                "yellow",\
                                                "lime",\
                                                "light_blue",\
                                                "purple",\
                                            ]
execute if score sqsp.palette setting matches 4 run \
                                            data modify storage : sqsp.palette set value [\
                                                "red",\
                                                "yellow",\
                                                "lime",\
                                                "light_blue",\
                                            ]