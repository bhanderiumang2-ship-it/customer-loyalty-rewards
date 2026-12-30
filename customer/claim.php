<?php
require dirname(__DIR__).'/config.php';require_customer();if($_SERVER['REQUEST_METHOD']!=='POST')redirect('dashboard.php');verify_csrf();
$code=strtoupper(trim($_POST['code']??''));if(!preg_match('/^[A-Z0-9-]{8,40}$/',$code)){flash('error','Enter a valid box code format.');redirect('dashboard.php');}
if(($_SESSION['claim_attempts']??0)>=MAX_CODE_ATTEMPTS_PER_SESSION){flash('error','Too many attempts in this session. Please try again later.');redirect('dashboard.php');}
$_SESSION['claim_attempts']=($_SESSION['claim_attempts']??0)+1;
try{$pdo->beginTransaction();$s=$pdo->prepare('SELECT bc.id,bc.status,p.name,p.points_per_box FROM box_codes bc JOIN products p ON p.id=bc.product_id WHERE bc.code_hash=? FOR UPDATE');$s->execute([code_hash($code)]);$box=$s->fetch();
 if(!$box||$box['status']!=='active'){ $pdo->rollBack();flash('error','Code is invalid, already used, or disabled.');redirect('dashboard.php');}
$cid=(int)$_SESSION['customer_id'];$points=(int)$box['points_per_box'];$u=$pdo->prepare("UPDATE box_codes SET status='redeemed',redeemed_by=?,redeemed_at=NOW() WHERE id=? AND status='active'");$u->execute([$cid,$box['id']]);if($u->rowCount()!==1)throw new RuntimeException('This code has already been claimed.');
$pdo->prepare('UPDATE customers SET points_balance=points_balance+? WHERE id=?')->execute([$points,$cid]);$pdo->prepare("INSERT INTO points_ledger(customer_id,points_change,reason,reference_type,reference_id) VALUES(?,?,?,'box_code',?)")->execute([$cid,$points,'Points earned from '.$box['name'],(int)$box['id']]);$pdo->commit();flash('success',"Success! {$points} points have been added to your account.");
}catch(Throwable $e){if($pdo->inTransaction())$pdo->rollBack();flash('error','Unable to claim this code. Please contact support if the issue continues.');}
redirect('dashboard.php');