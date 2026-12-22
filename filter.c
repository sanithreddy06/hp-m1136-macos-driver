#include <cups/cups.h>
#include <cups/raster.h>
#include <fcntl.h>
#define main encoder_cli
#include "src/foo2xqx.c"
#undef main
int main(int argc,char **argv){
 if(argc!=6 && argc!=7)return 1;
 cups_raster_t *r=cupsRasterOpen(argc==7?open(argv[6],O_RDONLY):0,CUPS_RASTER_READ);
 if(!r)return 1;
 cups_option_t *opts=NULL;
 int n=cupsParseOptions(argv[5],0,&opts);
 const char *quality=cupsGetOption("M1136Quality",n,opts);
 EconoMode=quality&&!strcmp(quality,"Draft");
 PrintDensity=quality&&!strcmp(quality,"Dark")?5:3;
 IsCUPS=Bpp=1;
 cups_page_header2_t hdr;
 while(cupsRasterReadHeader2(r,&hdr)){
  unsigned w=hdr.cupsWidth,h=hdr.cupsHeight,b=hdr.cupsBytesPerLine;
  fprintf(stderr,"DEBUG: %ux%u stride %u color %u bits %u copies %u\n",w,h,b,hdr.cupsColorSpace,hdr.cupsBitsPerPixel,hdr.NumCopies);
  if(w<4500||w>5200||h<6200||h>7100||b<w||b>5400||hdr.cupsBitsPerPixel!=8||hdr.cupsColorSpace!=3||hdr.HWResolution[0]!=600||hdr.HWResolution[1]!=600)return 1;
  PaperCode=h>6700?9:1;
  Copies=hdr.NumCopies?hdr.NumCopies:1;
  if(Copies>999)return 1;
  unsigned stride=((w+127)/128)*16;
  unsigned char row[5400],*page=calloc(h,stride);
  if(!page)return 1;
  static const int d[16]={0,8,2,10,12,4,14,6,3,11,1,9,15,7,13,5};
  for(unsigned y=0;y<h;y++){
   if(cupsRasterReadPixels(r,row,b)!=b)return 1;
   for(unsigned x=0;x<w;x++)if(row[x]>8+16*d[4*(y%4)+x%4])page[y*stride+x/8]|=128>>(x%8);
  }
  if(!PageNum)start_doc(stdout);
  ++PageNum;
  pbm_page(page,w,h,stdout);
  free(page);
 }
 if(!PageNum)return 1;
 end_doc(stdout);
 cupsRasterClose(r);
 return fflush(stdout)||ferror(stdout);
}
