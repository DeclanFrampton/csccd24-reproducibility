#include <bits/stdc++.h>
using namespace std;
constexpr int V=24,K=5,L=23;
int orb[V][V],shift[V],best=1e9;
mt19937_64 rng;
struct State {array<int,L> s,x;};
int randint(int n){return rng()%n;}
int score(const State& z, bool report=false) {
  int cur[K],last[K],cnt[92]={},occ[K]={},bad=0,c=0;
  fill(last,last+K,-1);
  for(int t=0;t<L;t++) last[z.s[t]]=t;
  for(int j=0;j<K;j++){if(last[j]<0)return 1000;cur[j]=(z.x[last[j]]+16)%V;}
  for(int t=0;t<L;t++){
   int j=z.s[t],x=z.x[t]; if(cur[j]==x) bad++;
   for(int k=0;k<K;k++)if(k!=j){int d=orb[x][cur[k]]; if(d<0)bad++; else {if(cnt[d]++==0)c++;}}
   cur[j]=x;
  }
  return 92-c+12*bad;
}
void save(const State& z,int v,long long steps) {
 ofstream f("best.tmp");f<<v<<" "<<steps<<"\n";for(int t=0;t<L;t++)f<<z.s[t]<<" "<<z.x[t]<<"\n"; f.close();rename("best.tmp","best.txt");
 cerr<<"best "<<v<<" moves "<<steps<<" at "<<time(nullptr)<<endl;
}
int main(int argc,char **argv){
 unsigned long seed=argc>1?stoull(argv[1]):42; int secs=argc>2?stoi(argv[2]):180;
 rng.seed(seed);memset(orb,-1,sizeof orb);int n=0;
 for(int i=0;i<V;i++)for(int j=i+1;j<V;j++)if(orb[i][j]<0){for(int a=0;a<3;a++){int x=(i+8*a)%V,y=(j+8*a)%V;orb[x][y]=orb[y][x]=n;}n++;}
 assert(n==92);auto start=chrono::steady_clock::now();long long steps=0;State bz{};
 while(chrono::duration<double>(chrono::steady_clock::now()-start).count()<secs){
  State z;
  if(best<1000&&randint(4)){z=bz;for(int t=0;t<3+randint(10);t++)z.x[randint(L)]=randint(V);}
  else{for(int t=0;t<L;t++){z.s[t]=t<K?t:randint(K);z.x[t]=randint(V);}shuffle(z.s.begin(),z.s.end(),rng);}
  int q=score(z);
  constexpr int B=500000;
  for(int t=0;t<B;t++){
   State w=z;int a=randint(L),b=randint(L),kind=randint(10);
   if(kind<7) w.x[a]=randint(V);
   else if(kind==7)swap(w.x[a],w.x[b]);
   else if(kind==8){swap(w.s[a],w.s[b]);swap(w.x[a],w.x[b]);}
   else w.s[a]=randint(K);
   int p=score(w);steps++;
   double f=(double)t/B,T=1.6*pow(0.09,f);
   if(p<=q || (p<1000 && generate_canonical<double,53>(rng)<exp((q-p)/T))){z=w;q=p;}
   if(q<best){best=q;bz=z;save(z,q,steps);if(!q)return 0;} else if(q==best&&randint(20)==0){bz=z;if(q<=1){ofstream f("near.txt",ios::app);for(int i=0;i<L;i++)f<<z.s[i]<<","<<z.x[i]<<" ";f<<"\n";}}
  }
  cerr<<"batch "<<steps<<" best "<<best<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
}
