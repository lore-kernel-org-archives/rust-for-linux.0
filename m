Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994364;
	b=KHp5BeGoOEvMSWgashBAl7E3OUMPWlKjnC54S4g18qo/d+eTtPYJJx7BVMludiM9dWNR
	 Fqd++C9eqthqG0xDjadfLW94u9v+laLTuAOwVcwFlhWU+SzK5+NwAw0hrqsB8OecmtOSm
	 ylOYmdiugQDiBtN+DMRA7AJqaqBydKMmArqFkR39knuakAHl2lIhzhlg3hbmnJTfCXgEs
	 cfnpgOviqyTAIbHh9QOw13WnSM64lBYtkXPsdCwsenn1Kzl98KVhmRPIiy/FgFeE5reG3
	 AFHUO00G/TDPacxxegWVPMwgBOjKSus20IGAMGvTn/ycjR1DWQLfDZrnQkl08CcpsXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=txXo6v+mYUljHcay1xm+ajb2yoDEIUPyEk8bur4DdHs=;
	b=hX143u109NbpqtZ/XGIzbpfgdJRXLbQ0AIsXrXsE48eA/ArMExp/DqQsi9EtI9GdPYTM
	 wh+4qwhGRVAEl8S8z3x0wqAjhjJe9beqPs+mYHPzFJAX2LVFmOAqC4KsEKS/aKy07V90k
	 SbvlyMJOzlcqE7wiqYvNbYeBdUVpGDIyxjvkrLDMMXJv4wS4niIspNYiI5Q4XRtqWnfQj
	 VN9IEA5At0uo4QqPS5z4lkYyrPIvXsytCN0pXohHJu7lR7vs9BO9XRdXPGKd5sXeSAJXX
	 xatHWjXhcy0F8FJtQMceQfQ6ynHypiNQQfbXVKvEUTcYsgijZCPqdXWGBW4WIdah71w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeg305pu;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D175B606A31A
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D175B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeg305pu
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1525052a1so302623a12.2
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 05:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994363; x=1797599163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=txXo6v+mYUljHcay1xm+ajb2yoDEIUPyEk8bur4DdHs=;
        b=jeg305puB6p3pR4/L3eSgOH8t3C0r/CafVHKt3FXBC/iT6JzeHZhQud4rYMTo8KswF
         Qk3oDVh2Xdt0UJMwtb9xreJp+h72FV9Xq+hJyyiamo/OWuIFxoK/vvKuL+dnCGLssANM
         CYGMltWNjliMRVTkV+/JhZDyUU6QvM0ZHeFvp+9FU7iqkVpBUPs2lZH0gAuFHPuFYmWN
         uioKIcs/+DCvYtmrRxQ0MSlmJcQjRfRq8+TzlNOwDcG6nh2Yfun2LKT8P1qXkVg1VP32
         cPIilVVhimbeWczssOHY0LKWyW+BaPfSPYFeMi4RWA2uKRZpxUem585pfWNzsrssaea7
         supg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994363; x=1797599163;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=txXo6v+mYUljHcay1xm+ajb2yoDEIUPyEk8bur4DdHs=;
        b=YtEop0CqFzrJISpxidebo+R/a/AtqkcSzLaC2jJFxVGw4xkRVBe9GdnbNjnGdKPxNy
         J8oBxZOUY+SRGzz3P4YSkqOyVH1A2UVsd/j041eJujcsQN26gdNQa5WJzNqMPlJzUvcr
         LMbEszHJkA5lVyp4hhKAdVPzvWO2NNiiJd/gqAcY+nG9s+eCO9U930yXMfGoaMgKRcFJ
         TNepyBt8SZ9FINaqJndSlLIleIPQM3CKE6fb7CkgbZQsMoptHb/uN7B1B1VfTp4MRdDu
         3lcc5Ges2r2queGRMshUvvozacPn/nFQ6rfCcOrM5lq46ae3WyFW6u+JRlL5xGkwBet4
         R+2Q==
X-Forwarded-Encrypted: i=1; AL+hErHh6hhDDWTVdHmbo7w+sIGs0H1aB8MY3mkDWqOCH0yKVk6k1bEpshjw9DFQgIMK4QF4M17oDBtDQGYmEL0ysg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/KwtGJ/RVL5n91D2vYO+laKzPncG4+g/viupQr+QMrNU5IuVMw
	HVkYf7O55QlmjP8BU/Op0tsZoJne3ybo/eheMFFkgHwRpCfVQfxQrYY+
X-Gm-Gg: AZFdTZeWoyRccy28C+p/fBLc52MseIrkKVrgrmjLf2DtZQvaxiiC/Y/A8xAdgkqNyhq
	1wusG7U/t6J/JudsbvQqeuCH46OFsRdfWzsp3VgUw8o+kAS4D6oLEXOidUbLgIJNXkG9GnFlKPw
	mdw208mX0dK/7ldEvZaX+A9pvOyin9e07kpj95jhY1l5MwNexB46somSurU40sR/ZE33JFC2lrs
	PJfr7YKNNA9TI9+J1wWxIqENAyu5IApAbTFcZ17Uqi0Wvdov4fZN5D2/AodXfPQYvLILX8vu0IE
	d2dyphGv2ilJBPI6UFVUUkp/crppiULS1AaLx1MaXKSOD31MPJrUbFq4thBDjGtDu2RK06G/QWn
	CbWWE10T6wxuOGyhC0BTrHNeNoneyX0Ue7tlOngRFzLqzZpVIYu08nxEd9d2aEfpAWC4hLMFyMP
	2E/VGgRlQ23nxv7Wz2kf4R77O8Al5tml4do+vE4pikCRClF3FbymQEZpOMpfEgsebKeLU9LVqjA
	D0++INeGNCpApxt85fVWB4zHMMRJnUiJbB8nmJ55p2K1ScfY9W/fQgX0DFsxY3ypFIiA55olhqp
	eZlxkdC601s4EkeUJ068aXpOjmc7v0msZGlbyLKmOU4tWj/O6jL1LUpe6vWB5rfuUT7SHZt119B
	Xr4UczQeR40JLSdwQN6eiaQLrXTg2JATRGwgr81WMzTACjzmV
X-Received: by 2002:a05:6a21:e082:b0:3de:7add:653f with SMTP id adf61e73a8af0-41f31c81992mr2591863637.44.1796994363179;
        Fri, 11 Dec 2026 05:06:03 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1603251a12.27.2026.12.11.05.05.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:02 -0800 (PST)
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
Subject: [PATCH 2/2] rust_binder: use same_thread_group() for process membership checks
Date: Fri, 11 Dec 2026 21:05:33 +0800
Message-ID: <20261211-binder-review-14-15-v1-2-668df0091827@gmail.com>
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

The task saved by a Binder process can cease to be its group leader
after a non-leader thread executes a new program. Pointer comparisons
with the current group leader then reject Binder operations from the
same thread group and skip BINDER_TYPE_FDA descriptor cleanup.

Use Task::same_thread_group() for get_current_thread() and the
close-on-free check, matching the mmap authorization check. A different
thread group still fails both checks.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0015
 drivers/android/binder/allocation.rs | 2 +-
 drivers/android/binder/process.rs    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/android/binder/allocation.rs b/drivers/android/binder/allocation.rs
index 927bf47d5d20..b1d2bbbc8659 100644
--- a/drivers/android/binder/allocation.rs
+++ b/drivers/android/binder/allocation.rs
@@ -267,7 +267,7 @@ fn drop(&mut self) {
                 }
             }
 
-            if self.process.task == kernel::current!().group_leader() {
+            if self.process.task.same_thread_group(kernel::current!()) {
                 for &fd in &info.file_list.close_on_free {
                     let closer = match DeferredFdCloser::new(GFP_KERNEL) {
                         Ok(closer) => closer,
diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 36d328865954..40860032baeb 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -708,7 +708,7 @@ pub(crate) fn get_work_or_register<'a>(
     fn get_current_thread(self: ArcBorrow<'_, Self>) -> Result<Arc<Thread>> {
         let id = {
             let current = kernel::current!();
-            if self.task != current.group_leader() {
+            if !self.task.same_thread_group(current) {
                 pr_err_ratelimited!("get_current_thread was called from the wrong process.\n");
                 return Err(EINVAL);
             }

-- 
2.43.0

