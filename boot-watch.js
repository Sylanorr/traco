window.addEventListener('load',()=>{
 if(document.documentElement.dataset.appReady!=='true'){
  const banner=document.getElementById('startupError');
  if(banner){banner.hidden=false;if(!banner.textContent)banner.textContent='Le chargement de l’application a échoué. Recharge la page avec Ctrl + F5. Si ce message reste visible, signale-le pour que nous puissions identifier le blocage.';}
 }
});
