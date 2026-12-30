Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663052;
	b=WKUQ+641NH7Sl0EWRySbgHEzSvZoO+nlO0mqryvuk400IqRMUrOSo535gCSZZEENLyBk
	 IIDqCXd2vVWb9fHutvxhdLAo+ARNbdICR2FJ9CBM/F1dwmuAvmw4B7AVGVOP3QL74I1WF
	 +bB7Kt8pstVqOZ9d+PJisUuCd24e0QKFlnMk7GrmP27b4fg3nNH2H6cw7sw1rLCy0KtpW
	 lc+XSxmLOLUOYIF7HLg7vmmIjTiLGLhFVmftHDEYokmsifz/lCcExg+lzZZM41+bDfjEd
	 EfQ8a7/F8EQBEqAsO+JK9BKDHA5FrZHS6VzJR3nFrrK9wbmDD6U6zbWxKfaCsi9weMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u2K16bisY5Fg0f7JVjYrTbt6dQGog5nKhZXUvbCLetU=;
	b=IqyO/etmad/GUjL0YEFSwms3z6WJX/crx3UbTp+rVaR+vo+dlUVHKekoR4HN4XZodO1u
	 yZwjUXkr8dxPgdS48StKGajdVNnK7Y+TWopBNkuDT2OwGvIlnQcCqsn9ggD3xQ1jxuZjb
	 faddTz991KZiooFeBjJh4XBOmiEliReYF9prthXQNqxrC7hobxYPF+rjCkJNEJbPElLdH
	 TvGBT1/RYI3J5kbKRjoH7X8QsGurziAjDKrkwsSI39hb02TV7Y15Wt3Hz6vmdYi+8ic5S
	 DmkMoQx6uDwXkiw0g8DmVWYvXyPPp/G3X12o/2PCz4yXrUlDWXfV6n0414ky2Q484Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZAH1w18b;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07738606A31F
	for <rust-for-linux@vger.kernel.org>; Wed, 30 Dec 2026 20:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07738606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZAH1w18b
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so54307955e9.0
        for <rust-for-linux@vger.kernel.org>; Wed, 30 Dec 2026 12:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798663050; x=1799267850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u2K16bisY5Fg0f7JVjYrTbt6dQGog5nKhZXUvbCLetU=;
        b=ZAH1w18bHvwdCiAIOXoNNv0QcPzTm5aiHL/jOslLPUYYzpGGQ1wcLZcrZYAPEmzd+n
         1rkXrPh+tCkhilN97a25InOsSpbzdDBwNg+MdQVujyvEEIT51i6Ck+OGIrTq8YZ6eOKW
         TuQZI4fCjtSbGV8Z6F2RkuU3LLDE9D/3/LxmtK9xW/g13muMM3QOBGFI2WVAo3YNKHZy
         HdwDFZjhFoAaiqQiYY7HqavxuKUfPRElXDaHSUFXPrwtiiWPBqVV2AM5yaZiwoffCSKE
         FJWPW6GNdVAIaT70zCZZF171eZNhlrl2IVzozG3PigK0kEUjDXBjQ0sU2Ll1d6TYZLwF
         L6fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798663050; x=1799267850;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u2K16bisY5Fg0f7JVjYrTbt6dQGog5nKhZXUvbCLetU=;
        b=XmJdcOe7nNdo+oIHV1j8c8Tkd79APi4nQfuZox4wRfbYJBdklIq2zcYHjMWOVgIarg
         7LR1Sdhw6Gg4OPgPZQn0TsqVyfd7UzF6Lv90sB97alsVRzGkODVHFl+upoKCaFRFkpkp
         MyX/+fK+bq1ykDDsuuA0v+1yaUDVRjCHAYTNU6mz84YFoqYMg0sJa6NgCppICK1YoOEC
         +dU6QyDnLzd07Io3i7i3jMyQAYCAVdUnhnHlDk30NxikYTRvOfqGznDOE0Je6Khdl1cC
         AydwRrCEMM8vwnM/6UUUFAWJoTvioz1i1L1WrxyFEVm1DCuMHbTKoJlp4hmAi38qqmju
         eFew==
X-Forwarded-Encrypted: i=1; AL+hErH1ErayP+IbhoHS2md1Ih8NwEJBkTgUpVDNB6za1mVfoGk+oi7if9vYcrpDfLBaf5N2mAecq3Ie5vT07LARCw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGSek826V6y+eRAiInDkuj6X00iHwhVAsxwX4xBuCmTJvRzGq98
	3y1u0fl6Jb8tv0g8lFESW0+CIn3A8goFI1ZjRP6RKBvCQTYKMhWiH7FM
X-Gm-Gg: AZFdTZfQWeD5kOYqhUkYuB3u5YyRxKtcGVZ6UJTxH593gBS2lsIqz5QONB4h+QkQ1Kd
	qGowWFnAhXAoi4c18dvetylI4FfH5TLpjfvUdQcXSgZYRS+mn/SoiEDkb4fTGqF8LJCzPAIO6So
	1ynJtXVJdvKuOHO7sjA09wUIVMzfwiHMuRXuJr6nzDESpysRpjFz5TCbfKmOZ1kglxr9LlyGQ59
	8iVr4lzC5vH/9tKPi6iccGWBtimWF65d8szyNoMmEnCdzLbkmTPpC91ukWV8qmeZ9RoRoYow3W8
	q2vb7zXncZ783BpQSts0iy3g2V697BvV7j9zaG8/4UGOswX0V2e127uThg+FargRKLhIbVH88PT
	BofB6WBF0NXnjRfnJbHXkj6XkQQ2lduGPw3txoNW46cR9jcDDP32BJHNsa9UcQ7EzCG38uDPrK3
	iJUTYUpKmhbAB34ZcU4UkZ8v0KhmEmu16W+8jDUoxRCk+UDQQ7IHbFCWYEjmw2310MsTRwjpD+W
	YbS0fxz5HlnvgbJhuHddSiSkfIPFEp/mH9H/x8FkWx++SRLypCr3VInwrmEhlccLseMLAySFlF/
	8VYUl5i2oNVDI80qDHySFfCpMNQegF712W7TPn7BB9VmvhKx2Ds0+0MUJs4/7DmfslCf8SGRa4U
	3NsIcg8upM01krQvAI5xFm1yODG8tbnVpVIlENaaTU9jTquZ9y7MonwkxV49zmY2Ptn3YD/+Ib+
	nF
X-Received: by 2002:a05:600c:34c3:b0:4bd:bf05:dc7e with SMTP id 5b1f17b1804b1-4bdcf85b852mr430330175e9.2.1798663050244;
        Wed, 30 Dec 2026 12:37:30 -0800 (PST)
Received: from kube-dc-bastion.. (static.47.218.99.88.clients.your-server.de. [88.99.218.47])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm867069815e9.11.2026.12.30.12.37.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:37:29 -0800 (PST)
From: Bohdan Tsap <bohdaq@gmail.com>
To: ojeda@kernel.org
Cc: boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	rust-for-linux@vger.kernel.org
Subject: [PATCH] rust: error: add missing newlines in Result doc examples
Date: Wed, 30 Dec 2026 21:37:27 +0100
Message-ID: <20261230203727.3636943-1-bohdaq@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The pr_err!() calls in the Result documentation examples don't end
their format strings with '\n'. The pr_*!() macros don't add one, so
code that copies these examples leaves each message open until the
next printk.

End the format strings with '\n', as most other examples in rust/kernel
do.

Fixes: dc60dd0c688e ("rust: error: extend the Result documentation")
Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1139
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Bohdan Tsap <bohdaq@gmail.com>
---
 rust/kernel/error.rs | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/rust/kernel/error.rs b/rust/kernel/error.rs
index 9003a1b86da8..60726b21fdb0 100644
--- a/rust/kernel/error.rs
+++ b/rust/kernel/error.rs
@@ -401,7 +401,7 @@ fn from(e: core::convert::Infallible) -> Error {
 ///
 ///     match numbers.push(72, GFP_KERNEL) {
 ///         Err(e) => {
-///             pr_err!("Error pushing 72: {e:?}");
+///             pr_err!("Error pushing 72: {e:?}\n");
 ///             return Err(e.into());
 ///         }
 ///         // Do nothing, continue.
@@ -410,7 +410,7 @@ fn from(e: core::convert::Infallible) -> Error {
 ///
 ///     match numbers.push(108, GFP_KERNEL) {
 ///         Err(e) => {
-///             pr_err!("Error pushing 108: {e:?}");
+///             pr_err!("Error pushing 108: {e:?}\n");
 ///             return Err(e.into());
 ///         }
 ///         // Do nothing, continue.
@@ -419,7 +419,7 @@ fn from(e: core::convert::Infallible) -> Error {
 ///
 ///     match numbers.push(200, GFP_KERNEL) {
 ///         Err(e) => {
-///             pr_err!("Error pushing 200: {e:?}");
+///             pr_err!("Error pushing 200: {e:?}\n");
 ///             return Err(e.into());
 ///         }
 ///         // Do nothing, continue.
@@ -439,17 +439,17 @@ fn from(e: core::convert::Infallible) -> Error {
 ///     let mut numbers = KVec::new();
 ///
 ///     if let Err(e) = numbers.push(72, GFP_KERNEL) {
-///         pr_err!("Error pushing 72: {e:?}");
+///         pr_err!("Error pushing 72: {e:?}\n");
 ///         return Err(e.into());
 ///     }
 ///
 ///     if let Err(e) = numbers.push(108, GFP_KERNEL) {
-///         pr_err!("Error pushing 108: {e:?}");
+///         pr_err!("Error pushing 108: {e:?}\n");
 ///         return Err(e.into());
 ///     }
 ///
 ///     if let Err(e) = numbers.push(200, GFP_KERNEL) {
-///         pr_err!("Error pushing 200: {e:?}");
+///         pr_err!("Error pushing 200: {e:?}\n");
 ///         return Err(e.into());
 ///     }
 ///
-- 
2.43.0

