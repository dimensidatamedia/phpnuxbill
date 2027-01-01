var myElement = document.getElementById('simple-bar');

if (myElement && typeof SimpleBar !== 'undefined') {
  new SimpleBar(myElement, { autoHide: true });
}