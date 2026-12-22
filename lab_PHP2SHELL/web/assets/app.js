document.querySelectorAll('.card').forEach((card,i)=>{
  card.addEventListener('mouseenter',()=>card.style.transform='translateY(-3px)');
  card.addEventListener('mouseleave',()=>card.style.transform='translateY(0)');
});
