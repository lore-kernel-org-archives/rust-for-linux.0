Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294586;
	b=2asy/t+Bay04Bed2xJnV6OMK3WAmt/rSPBgyoX1Me0LJHnrL90iV0lVBYBa0dAURRNSv
	 nLOMSTb+sdazUTKsoCqeewK50/CoxpuzKlZVlrK7rshU5exU6Nmjhsp+JX4SrvGEsgwvG
	 v5E9Ih0z21ZShNDWIn2WDRImbtJ9cnef0PIDWw24QVEBYmnZi6iBPkSyjyKWsBvu615K1
	 PsipNZrbokKQN13Ya7P2NBKQjnohxXU6zMTQEvK2ZD8Hxc2HioE8dM/PlaiJi10Uu8Bho
	 qq39nyPvvr5I2nW/NMMr5JCIWwg/1Bi26STKgIRTINaa+90EQBgba0pWGroHWBDccYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hvT/YtVg50iPB9ZwOUsFQB/alyiNqpAg3iplSrbKjuE=;
	b=3oqkA3S51PPCOZFbtBNhP6M+WN8gT5tE97WXKPRxP+PfY+h0I96SkBTDkDIJAGUm1r7Q
	 QpYdZl6kvkQrAjCy5b4vJg9nh7GUFNo0Hb8w+sJFsemhondxhsLJi5Fln41kBP3ON0Gk1
	 sSgZ3r4aZ+3pCdEMGalDVaXk1yNac2golmRGpl7BbPjsYvQIDzdx6mzpXzjMM6JUCa7mV
	 CcrKY6AseQdj7CTgim6qsLMnxWbDDlbT8NJohiMquZwG/mpvUs6BI474SvFbtECLS0m5V
	 SbanTz1RalJlMFOiMcDuYVo8YgpL4UHfSSH4IBTRbUW0flpqBB1sO0zYf11/sNtSy7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8TJl3J+;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6098E606A32C
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 10:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6098E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P8TJl3J+
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso5238740a12.1
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 02:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796294585; x=1796899385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hvT/YtVg50iPB9ZwOUsFQB/alyiNqpAg3iplSrbKjuE=;
        b=P8TJl3J+fBc+u02G/ZVthbNv0P8UPlQrsujQ8HOwgwxC8Kt6aTQ5mZA3ruDCQlh6Wk
         SD5S3X2fRgTZGaH0PDQqC6bt1Ry+/9eJX7uygJSUqi+kLbMy8Rgl3siO+uIRG/DfTgU6
         h/iT/PYTXvHTW0MsgmBxsbSe178mHKhQTTIm7MADxSxlDvA8xiczuVE/C6zGNJnUaHu3
         yzoKR+9fkhuGtkP1lyq2zpNpfydMs3JxSxQEbog7Aqm0QgvcuawmFC5XrU8nQ5JXbTDM
         NmFpv74tQar5UOyCp10ByMOmEHkTymDIMjqfOS0w88iQf4psEuPUw4TaBYtfFKBynwqR
         7B9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294585; x=1796899385;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hvT/YtVg50iPB9ZwOUsFQB/alyiNqpAg3iplSrbKjuE=;
        b=s9KDvEmBLDzevs335j1XHl0ZJvPHNfK9+OLCBoQh5sRYqJMw36+akWVp0O14Sb91Rj
         B+DvDgpCp0kkLFa73QJfyiutM/k8QPbcInZNeP2bBFBxk0c3PgiyxJWyi+OO+0Oikc1b
         wu6Iwqs0mbMuxZoMy8dmTEdlgjoVKm9B1AEl6SerU46pHpJowVL9pSWhPt0ZqqGds1/D
         SIWsQas9ISOMnNn5lMP0ITjA4mTYmjet6+1yenxuG9Rs/KZX7SM1Pb432gGHB+gGWDV4
         M/sNWdOWZ+oA6fuUC+jPwcnnjnFkyIGI9LwtjzGQmak1ktd6y6B2iQjI0avJyjl4CSO5
         LvwA==
X-Forwarded-Encrypted: i=1; AL+hErE170hWwaqsElAKkORCQKdXuyEgJLWWqfycDp6R+kPrsOKqnkZoHOOkIGyW6S5Q4rrX4qVAuvNH4ODhgchy8A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8GbfWcFRThPVOxIVzS71GIj5L+oN5q4nlrssGA6gZXroRpzZbd
	a8znHu/0ayk5ftzURaGQZSVGJHsFf1wWdnt+WGcmQuvpQy1knObAb/5W
X-Gm-Gg: AZFdTZc7udA96KOJSb9LvEcmLVXmi3nIpugNa0jtjDAMqxuGIvvcbxw8n7ht8xMBzmA
	Ea6wQtg7GLlpdBwZvqwqImJ4cU8bJhS2gbiwwS5Kq5YwO2zZ9ssHjJp2MvnA7RQ/uojZRBI1dXr
	+I0W47Q2e1M/YyoOIOoX/1kDYMYxU+grkWSeYBwbNrgMtqvzwVnpqHi2o71+2noVuTvRQRWek0B
	TME0Rh4nd/nX3Co50ZdWdBvWRlXO9IZEFvO337ydQmDjHM+Ruae4ZwZtRpe+sZTPiPd6xtMe6FU
	8gmmiStq3bPNfCxlF0A+YRvv05hQAe/eo1B7jD2QSgfL5GNZzjjQcj/f3UIJ9iwB6rUxZJS1hWT
	JUUqerhy2TNkEoHCBy75bhPVtrOaQWEhMBRd/WKXiDsrenhFp7tzBUAL1j+4pN14luiLyf9mqqe
	J41FxKJCXWHYpKL2eJuxBx8fUKlvDw25yAltgoBrOAymKcZQICp00OGnRg983GEAFFOSFt9SSA/
	ZiNHUH3JPiAty0VXYuejtskuthflTKTOXvHEfW+nMWcZEgdw/sNoLH374S4WPCafHTXXOvtbq69
	rhbiJV/SFlTlI5eaYx5qi1tHRbCH8ccGlnWRQHSUCf6FJiql5Jxmc05LHvY=
X-Received: by 2002:a17:90b:2f8f:b0:3b0:ad59:7199 with SMTP id 98e67ed59e1d1-3b41c942629mr39418768a91.32.1796294585322;
        Thu, 03 Dec 2026 02:43:05 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7649b90sm3723709a91.4.2026.12.03.02.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:43:04 -0800 (PST)
From: Franklin-Qi <yusq77@gmail.com>
To: Michal Wilczynski <m.wilczynski@samsung.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	linux-pwm@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org,
	Franklin-Qi <yusq77@gmail.com>
Subject: [PATCH] rust: pwm: remove unsound Device::chip helper
Date: Thu,  3 Dec 2026 18:42:41 +0800
Message-ID: <20261203104241.101453-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Device::chip::<T>() is a safe API that forges &Chip<T> for an
arbitrary PwmOps type, after which Chip::drvdata() reinterprets the
chip private allocation as &T. Callers can therefore type-confuse
drvdata from safe Rust; with a larger forged T this is a slab
out-of-bounds read under KASAN.

PwmOps callbacks already receive a correctly typed &Chip<Self>, and
there are no in-tree callers of Device::chip. Remove the helper.

Fixes: d8046cd50879 ("rust: pwm: Add complete abstraction layer")
Cc: stable@vger.kernel.org
Closes: https://github.com/Rust-for-Linux/linux/issues/1274

Signed-off-by: Franklin-Qi <yusq77@gmail.com>
---
 rust/kernel/pwm.rs | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/rust/kernel/pwm.rs b/rust/kernel/pwm.rs
index 8aa47304bec3..4cb5a15d0d8e 100644
--- a/rust/kernel/pwm.rs
+++ b/rust/kernel/pwm.rs
@@ -101,14 +101,6 @@ pub fn hwpwm(&self) -> u32 {
         unsafe { (*self.as_raw()).hwpwm }
     }
 
-    /// Gets a reference to the parent `Chip` that this device belongs to.
-    pub fn chip<T: PwmOps>(&self) -> &Chip<T> {
-        // SAFETY: `self.as_raw()` provides a valid pointer. (*self.as_raw()).chip
-        // is assumed to be a valid pointer to `pwm_chip` managed by the kernel.
-        // Chip::from_raw's safety conditions must be met.
-        unsafe { Chip::<T>::from_raw((*self.as_raw()).chip) }
-    }
-
     /// Gets the label for this PWM device, if any.
     pub fn label(&self) -> Option<&CStr> {
         // SAFETY: self.as_raw() provides a valid pointer.
-- 
2.55.0

