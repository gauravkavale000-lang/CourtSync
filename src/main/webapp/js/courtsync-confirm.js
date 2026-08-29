(function(){
  function ensureModal(){
    if(document.getElementById('csConfirmModal')) return document.getElementById('csConfirmModal');
    var wrap=document.createElement('div'); wrap.id='csConfirmModal'; wrap.className='cs-confirm-backdrop';
    wrap.innerHTML='<div class="cs-confirm-box" role="dialog" aria-modal="true"><div class="cs-confirm-icon">!</div><div class="cs-confirm-title" id="csConfirmTitle">Are you sure?</div><div class="cs-confirm-text" id="csConfirmText"></div><div class="cs-confirm-actions"><button type="button" class="cs-confirm-cancel" id="csConfirmCancel">Cancel</button><button type="button" class="cs-confirm-ok" id="csConfirmOk">Confirm</button></div></div>';
    document.body.appendChild(wrap); return wrap;
  }
  function ask(title,text,ok,done){
    var m=ensureModal();
    m.querySelector('#csConfirmTitle').textContent=title;
    m.querySelector('#csConfirmText').textContent=text;
    var cancel=m.querySelector('#csConfirmCancel'), yes=m.querySelector('#csConfirmOk');
    m.classList.add('show');
    function close(result){m.classList.remove('show');cancel.onclick=yes.onclick=null; if(done) done(result);}
    cancel.onclick=function(){close(false)}; yes.onclick=function(){close(true)};
    setTimeout(function(){yes.focus()},30);
  }
  window.csConfirm=ask;
  document.addEventListener('click',function(e){
    var logout=e.target.closest && e.target.closest('a[href$="/logout"],a[href*="/logout?"],.cs-logout');
    if(logout){
      e.preventDefault();
      var url=logout.getAttribute('href') || (window.COURTSYNC_CTX||'')+'/logout';
      ask('Logout','Are you sure you want to logout?', 'Logout', function(ok){if(ok) window.location.href=url;});
      return;
    }
    var btn=e.target.closest && e.target.closest('[data-delete-action]');
    if(btn){
      e.preventDefault();
      var form=btn.closest('form'), message=btn.getAttribute('data-delete-message') || 'Are you sure you want to delete this?';
      ask('Delete',message,'Delete',function(ok){if(ok && form) form.submit();});
    }
  },true);
  document.addEventListener('submit',function(e){
    var form=e.target;
    if(!form || !form.matches) return;
    var action=form.getAttribute('action')||'';
    if(/delete/i.test(action) && !form.dataset.csConfirmed){
      e.preventDefault();
      var message=form.getAttribute('data-delete-message') || 'Are you sure you want to delete this?';
      ask('Delete',message,'Delete',function(ok){if(ok){form.dataset.csConfirmed='1';form.submit();}});
    }
  },true);
})();
