<?php
require __DIR__.'/config.php';
if (customer_logged_in()) redirect('customer/dashboard.php');
$errors=[];
if ($_SERVER['REQUEST_METHOD']==='POST') {
 verify_csrf(); $name=trim($_POST['name']??''); $email=strtolower(trim($_POST['email']??'')); $phone=trim($_POST['phone']??''); $password=$_POST['password']??''; $confirm=$_POST['confirm_password']??'';
 if ($name==='' || mb_strlen($name)>100) $errors[]='Enter your name (maximum 100 characters).';
 if (!filter_var($email,FILTER_VALIDATE_EMAIL)) $errors[]='Enter a valid email address.';
 if (strlen($password)<8) $errors[]='Password must contain at least 8 characters.';
 if ($password!==$confirm) $errors[]='Passwords do not match.';
 if (!$errors) {
  try {$s=$pdo->prepare('INSERT INTO customers(name,email,phone,password_hash) VALUES(?,?,?,?)');$s->execute([$name,$email,$phone?:null,password_hash($password,PASSWORD_DEFAULT)]);$_SESSION['customer_id']=(int)$pdo->lastInsertId();session_regenerate_id(true);redirect('customer/dashboard.php');}
  catch(PDOException $e){$errors[]=$e->getCode()==='23000'?'This email is already registered.':'Could not create account. Please try again.';}
 }
}
?><!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Join Factory Rewards</title><link rel="stylesheet" href="assets/style.css"></head><body class="auth-bg"><main class="auth-card"><a href="index.php">← Home</a><h1>Create account</h1><p class="muted">Join the loyalty club and start collecting points.</p><?php foreach($errors as $x):?><div class="alert error"><?=e($x)?></div><?php endforeach;?>
<form method="post"><?=csrf_field()?><label>Full name</label><input name="name" maxlength="100" required value="<?=e($_POST['name']??'')?>"><label>Email</label><input type="email" name="email" required value="<?=e($_POST['email']??'')?>"><label>Phone (optional)</label><input name="phone" value="<?=e($_POST['phone']??'')?>"><label>Password</label><input type="password" name="password" minlength="8" required><label>Confirm password</label><input type="password" name="confirm_password" minlength="8" required><button class="btn full">Create account</button></form><p class="muted center">Already registered? <a href="login.php">Login</a></p></main></body></html>