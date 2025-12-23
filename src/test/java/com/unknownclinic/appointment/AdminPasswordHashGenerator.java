package com.unknownclinic.appointment;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

/**
 * 管理者パスワードのBCryptハッシュを生成するユーティリティクラス
 * 
 * 使用方法:
 * 1. このクラスを実行
 * 2. 生成されたハッシュをコピー
 * 3. update_admin_password.sqlのハッシュ値を更新
 * 4. SQLを実行してパスワードを更新
 */
public class AdminPasswordHashGenerator {
	
	public static void main(String[] args) {
		BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
		
		// パスワード: admin
		String password = "admin";
		String hashedPassword = encoder.encode(password);
		
		System.out.println("========================================");
		System.out.println("管理者パスワードハッシュ生成");
		System.out.println("========================================");
		System.out.println("パスワード: " + password);
		System.out.println("ハッシュ: " + hashedPassword);
		System.out.println("========================================");
		System.out.println();
		System.out.println("既存のハッシュとの比較:");
		String existingHash = "$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy";
		boolean matches = encoder.matches(password, existingHash);
		System.out.println("既存ハッシュが正しいか: " + matches);
		System.out.println();
		System.out.println("SQL更新コマンド:");
		System.out.println("UPDATE admins SET password = '" + hashedPassword + "' WHERE login_id = 'admin';");
	}
}

