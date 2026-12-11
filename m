Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994355;
	b=Y86ZZ6l+TGwRhKkJA+iU/5GCRXPYWAbDN5mEjm3nfsqhq+/sf0LsLSipPeUybXdage6g
	 +UXvUEdDI2e3sffdeVFy5aP8ooLKjSWfSF7giEO24XzbXB9nHwDBc9UbDy5th3iTWRhtM
	 odpA6HUwAQ85mRlivJzyrqlwAArWDfkjMqBS32Kezmy273RK50B1FHUyo21KJLgrZyZ5k
	 0YCoYVE+FViJIIfqB2qBpXPgDUnK+hpuo8A4V5RXsKffpAkydd4vBgHRO1uaiO7bj1gor
	 NvbvP/8ecGSK/m4W2L49n6XbiXChF2+eeYSZRg2lFur9lsOoTeHDUedpOqgWSzWLINQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=WekJRN7qx9XnUWcu4LPimJRQWsxMnBhDopjcPGwr89Q=;
	b=JYnvIray312ipmUBYQ3oQTB/Vl/3OrGeQ2uyKhcylMn4MDL1HKH1ZKvqhcMms6CN2wtP
	 wluBh/SJvugwiDkvd8smxTHJ6hEvoEevnu+XnuxS8TxnVhUaFW8CVy4dvF/FKu56kT0xy
	 AO/xE8S2GGF0wyI1wHoKzMF+vjWE9oVUil46Hg2xNPpeUiviOf/6i2Pma28dFBrikuCRz
	 DprnwqY5VkKVQSopOplYkZJvTQeOSzipTKm8i7Z64nKNZuZwkXeBvZfYpLJ9HdIEZwQpO
	 X1KD7ATKBrxGjGh51hRUizdjdaFU7tSH3+r18HmlhbZb8vrfTmYJkoQkY0FGv/n9erw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Rvmh/j/0";
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADC7606A31D
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DADC7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rvmh/j/0
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso443262a12.2
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994354; x=1797599154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WekJRN7qx9XnUWcu4LPimJRQWsxMnBhDopjcPGwr89Q=;
        b=Rvmh/j/0km2pZgQdlXDIfNpgsJ/fR5DUPbkO2x0PyXzo8NyeKeTEx0BwB42Txgx3rI
         pWLpI2d2MJn3IiXl1iYwZBhBO3CjFodrc6o95sIEIEZM18Red/fvnD6lNhsL1/dRMffg
         zDJoYfx+Np6Ibiya7LdVQVGWu39BWxjk+BTNinYIIheyr2DLsbjNdJhMkGG5Bov6sb/M
         QG0lnSAZilQCQYkPdX4Vn1plvEDVoRCB8TrFRXNuTlVgoiD8UoH3SwEqdjNTYd5b7ilh
         DaOaiyYFdocGv6eTRfxcG2xc9Jl2WyRkNFkZ8SAsrYQSfAABZBkcCZOsMaeNUEDRsWIE
         89PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994354; x=1797599154;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WekJRN7qx9XnUWcu4LPimJRQWsxMnBhDopjcPGwr89Q=;
        b=cIsG4DXXbDh+ZYRP8g+L/7peZR32W3DMKuuM5B5yvl3Ffd997nUJSi8lylVdzou/1c
         DUDHxFd8OBVsNSE6/LavODFoQBHvIgU6uuwoahgNC9qAoTDAtCj+n3HZHUtI6VgiJaC9
         W+8I79vg43ojjakcgcDweFtmQx38JZZVfG36UEUP6LHNBvGBGd5hjyUuNpCq+EZK/hff
         WIGLYwGAk+XZhREoIvlXAqWkxLMNt7aHsoDfYPaixZClWEij/Ut4YsD3bw/N2tB13eCp
         O572gxp2+aS1kzJ7hivsk0BBADWvZdEysCaW21F+TIsxPbMMP93Z9CrYes8NC8/op/Ao
         N9CA==
X-Forwarded-Encrypted: i=1; AL+hErE49TV2lz9koi5h11UjGy8DRisWbF+eTHDb1a1GI1XaZzfroUlO9+PXn6/1BOVO1vt6Ij+YLD9h3r0A7qn4gA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/iq+Zr1EJxElPc7rLbxd1kJZm/zwDYnI99kkpDc2DhYj4saFxI
	na6r6OtCm7qwweH7KsqhaZrKnYdnHCTh0UXD0JFF79w7eyyAWNdC7O3v
X-Gm-Gg: AZFdTZdi6diMrbgeZS33iHFYYJGxfqwSl8ZtD5MmE/hyGIfdmxXPSV6EFg7+Qs0PN2A
	LFk1VovL5OONaujF9QsbuyZd+biXr7W+990nKZ4jC6smPUFJBlH1W6iLzbG+5yytTmet3FV6oRN
	45aP9rMgdPFI0y1hun0gGLTKQZmuxBY1O5+habNor5EPo4UK8n9Lqucv0kAcQ6en33H+kRN681j
	c7oPm+gaW1LeFqTFUiszjQ3KKeFR5hKi634R74K4X/k1z9EtQOHXr1d7qywDzc5FKv1OgkT5Y9s
	sAthuv6uo7CEN0oKNtBzLN0m+7+lkd+lSOWAd/pKxpO/RzsGv8qX6TfgFO0UajIN125Zi5S53ef
	A5sAD8EMKDWctsXwNnTHByWIH1k5mRXH8iCW10W77umi81QqH5otudm2IXT65wyXN13mROn7VT7
	4X51mM2zOmjRLLw+1SrQgSaE2CcNPjk43sbz1m4J0JIqTl+Z1WMIvRs4jrvvJRYiQdUXlJD7OFO
	b6jm06yrcaeetlgHunWkQ5rqEKiiukzKi3zYNZCEuJSn5TdJqfyOsJCT+6ZWPni+OURDZtyFZdE
	BsD6UWzQKlNy7FMoZ7ttuSkEZ61qnPgzArXEFf6Vkod48MUrt+Ms4FJeADjtoCV+u9LqghyaboC
	M7sFRRc4eRWhTajFURgDgm3VQOA==
X-Received: by 2002:a05:6a20:e290:b0:3e2:2c81:bc6a with SMTP id adf61e73a8af0-41f31f8c958mr2823352637.47.1796994354033;
        Fri, 11 Dec 2026 05:05:54 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1603251a12.27.2026.12.11.05.05.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:05:53 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	Paul Moore <paul@paul-moore.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Oleg Nesterov <oleg@redhat.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] rust_binder: use same_thread_group() in mmap authorization
Date: Fri, 11 Dec 2026 21:05:32 +0800
Message-ID: <20261211-binder-review-14-15-v1-1-668df0091827@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211-binder-review-14-15-v1-0-668df0091827@gmail.com>
References: <20261211-binder-review-14-15-v1-0-668df0091827@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

A Binder process keeps a reference to the group leader that opened the
file. If another thread executes a new program, de_thread() replaces
the group leader, while the saved task remains alive. Comparing that
task with current->group_leader then rejects an mmap from the same
thread group with EINVAL.

Add Task::same_thread_group(), using the shared signal_struct pointer
as the C helper does, and use it for Binder mmap authorization. The
signal pointer is stable across exec and stays valid while a task
reference is held.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0014
 drivers/android/binder/process.rs | 2 +-
 rust/kernel/task.rs               | 8 ++++++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de6..36d328865954 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1779,7 +1779,7 @@ pub(crate) fn mmap(
         vma: &mm::virt::VmaNew,
     ) -> Result {
         // We don't allow mmap to be used in a different process.
-        if this.task != kernel::current!().group_leader() {
+        if !this.task.same_thread_group(kernel::current!()) {
             return Err(EINVAL);
         }
         if vma.start() == 0 {
diff --git a/rust/kernel/task.rs b/rust/kernel/task.rs
index 3336df493dec..81aa5cb33661 100644
--- a/rust/kernel/task.rs
+++ b/rust/kernel/task.rs
@@ -217,6 +217,14 @@ pub fn tgid(&self) -> Pid {
         unsafe { *ptr::addr_of!((*self.as_ptr()).tgid) }
     }
 
+    /// Returns whether `self` and `other` are in the same thread group.
+    #[inline]
+    pub fn same_thread_group(&self, other: &Task) -> bool {
+        // SAFETY: Both tasks are valid by the type invariant. Their `signal` pointers do not
+        // change after initialization, and each task holds a reference to its signal struct.
+        unsafe { (*self.as_ptr()).signal == (*other.as_ptr()).signal }
+    }
+
     /// Returns the objective real UID of the given task.
     #[inline]
     pub fn uid(&self) -> Kuid {

-- 
2.43.0

