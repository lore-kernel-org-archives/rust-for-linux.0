Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335858;
	b=Wu7SoJmTtzsCNzJihOMXxxHKfbqIVRDP2nLAO7tNSPjTowJ3miU+WtF6BSk/tVVRn1BK
	 W5Ym+KhMRpLA4nBLMQkqKnH9q9jJcw+bjK6Q+MJgj9hXMFxsanFcOHVp7MxZbuFPpfkyn
	 aRKY6jY0ZB9LFB0RIK9vyc1tClS4MfU52x7A4VmUUVa5jPuRcKQ7afBjGM6iLy6qqhVT4
	 jZ2/71gMKjyNUOCOb4uqupIqYN1nOCtBHKC6iKiUw5BEvtyKlJEQwRhI5DuSdzFcxPnTa
	 AEwBqn5r0Qj9Q9UECYP248ucZVwbBEl/9kJ4Z/MHxVt+CZ50MrMulns0W2cSDIVKjvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=bt/hH+BT+p/f/yfOebegtB03i1myMg1pkjABJtHI3x0=;
	b=LiryGug55qi1KcbLEAgrAaTRvgebzkFEf1iulw66QViSzdj3v2tiTbF2b+qOoa7QQ7o5
	 Ln6RWRkcXefXf3b4RjJifJQiN1Oe03QEGAbw4zwCDz/1itJJ9Z4a5kQaJ5quWZvj088k3
	 eyMCCY0TiGqqYtB5aTBQE7U1v3EPSOOi/CZE7PkDTgaTRctzX0fNVDNZEDvgG185G86bb
	 2gyUkbO8cLcvQiC4osn4QLsrJmbtg4F/WqMHNFdSs6p/bJfxR0zUz+xWzAbaxO7YXQlq+
	 2om/NKJo0T4x1PVWO8w2Tb/LyjEYx5d1Wt5nvaPECGOx6cgZE6rkdOwOwr6mi8zKMdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gkYuHOno;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A76B606A689
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 11:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A76B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gkYuHOno
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5269b18f50so70857166b.3
        for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 03:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797335857; x=1797940657; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bt/hH+BT+p/f/yfOebegtB03i1myMg1pkjABJtHI3x0=;
        b=gkYuHOnoKEJ2GCDRzclVaKiY8PZB94A0Xm30k9aOwlsgDKretemOd0OelHu9hFZPg+
         d2ug9U84iBlWwcVf4GRWXcAIs8EG740d8qpyoHaZiBoBLb6PIw9YLkniuK/pTOIge9Cu
         UZBncft3y35jk3wwh/GS3soTZBXdJyb8L2H+bWvdqggODh9XfUZYCPc364rb2zFW3XGu
         kOQLAtt0ff42ecBe8XugJGsXaMdYb7f9+eUwOM7vXaWyufNCsR9ydaqihSUyuXO7K3GA
         dMm0E0Vmw28/NgLANQZGT06r+MlEk/uio3K6+z9fy+yuveozSVMbVFC/sin6Rq8sUPRP
         zvYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335857; x=1797940657;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bt/hH+BT+p/f/yfOebegtB03i1myMg1pkjABJtHI3x0=;
        b=UyMpuJatdhYLsGJH8r4KT1J2Uw1gDq2dHHBJiWeqG14iNCfkkgDUzA7iLVEiAiBULD
         Z8eNTcXwnkopUwHUG3TdX1KrLSwVL8ax7LmFB5pxX+uoYNCUHFa2+DkKIe9Ch1+m5rs3
         Q7fqTNjTrM9++Q8IhvnsNJ0cyLskLPJHxnxdZklNjhg9vVq9Fw//4JfE9PsWXIjdHCq9
         D6Wemu8ecMCIiGV0917zZN+cqx8tpys6+yll+mx9tCkZ+KXzz/oB6esvMB9Bn5EuhHwW
         fyzVUfRNekpxuNCpNpjc99cnfWdqUipM2U2c8pgHQa1GlPepf6RMXDy3Ie8JlbZm9RRs
         ix8A==
X-Forwarded-Encrypted: i=1; AL+hErHPYR/uvzbAjoafb1AEB4aspmbV6Xmb+javA1b2TLfgORFUEPZ0yVaPs7xOqRza00uGWghG3jmkwSpyXkJnyw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGiSRF1fEoefbdBYAIAchBB7O9XQ+GCIhpYU9yalfJZHxc9TmO9
	kjUp3ZME28546Y2d+q3ctiVKysu/RnhHYni108ObbBtQ7uYCIINdqhSmUS7aIYDw3CB83q+Aexo
	KTTK8dkC0sKVChpQZAg==
X-Received: from ejde3.prod.google.com ([2002:a17:906:803:b0:c50:adbc:15ed])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:c112:b0:c55:88f8:755 with SMTP id a640c23a62f3a-c564b32d825mr143006066b.42.1797335856332;
 Tue, 15 Dec 2026 03:57:36 -0800 (PST)
Date: Tue, 15 Dec 2026 11:57:23 +0000
In-Reply-To: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215-rust-workqueue-v6-0-9143688862d7@google.com>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=3492; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=SIP02wBdQYIjD8dyOCuz/Of020sHV6qVQPA5CPLAZVE=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrISstIZhChlrpShUN68mGjjMaFkfJ5z/PcCuD9
 3yIVugRWm2JAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCayErLQAKCRAEWL7uWMY5
 RmzqD/90wXFP4Zg8qhNVBOGUJjohGWmOctMz+1NRu58wyVaJEAnll4CxELuz9RFPELv3MIBpYia
 ueEFBmDD2GYUc8BGWWOjGmWF83ziwwVMK+MMsdXBk3hM1kGeiQ8IsWAFCUwAii8AJsLVuL0r4x2
 5HK0xYcgBrVpb0QANsBxODaxuoNLToPuqYAx/jTiGcqCJeeSK78rKb5YG0/jbHW+SYDLQKH8f09
 WHseE6ZkIOJDrwWoDEi3YxZ9p3KhJHWcwKb0XcJHLoPOJoEkG+Wd2BdvvUf2vEM8I0DJXhGk7V6
 ffUk5SBqFqaP41tPxy8y5roeILr2ld6xHgv0w1n0mVxgtxZwalf5ZcSGGLb2jvfMChm3FxrMqAW
 GGkU85m4kziyaKG6KrQhDJF5vfrv5MbWlrR+EmucUfKklJKSJI4qz4SGzSNQ3+8i81NWThaX/mA
 lxsTd2etNFOk+VwSuBfnRLnvCKB2ysYt6w7GzoZjGlBurlwEN+RIRILRcv7+voYnj9yro30EYA2
 eoPfgxZnw7++8m5zzLH6L7m+GoBtvnyJi6KqvfPTuTzWKUkMdEKcz7u8/KvHtUkwlKCBdXnEkbU
 TBfz35zV2JlEyT2y+/0L48rEShufzxvktSlOvy+kAnymqLdXKgWB/+pAHVsCHN+B6JJcywV+ZUD gniTN+Sb/eNKLyw==
X-Mailer: b4 0.14.3
Message-ID: <20261215-rust-workqueue-v6-1-9143688862d7@google.com>
Subject: [PATCH v6 1/5] rust: workqueue: support stack-allocated work items
From: Alice Ryhl <aliceryhl@google.com>
To: Tejun Heo <tj@kernel.org>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Danilo Krummrich <dakr@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, 
	John Hubbard <jhubbard@nvidia.com>, Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
	Alice Ryhl <aliceryhl@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Pass `object_is_on_stack(work)` to `__init_work()` in
`rust_helper_init_work_with_key()` instead of taking an explicit
`onstack` parameter, and call `destroy_work_on_stack()` when `Work` is
dropped. This ensures `CONFIG_DEBUG_OBJECTS_WORK` properly tracks and
cleans up stack-allocated work items without requiring separate
constructors.

Fixes: 7324b88975c5 ("rust: workqueue: add helper for defining work_struct =
fields")
Reviewed-by: Gary Guo <gary@garyguo.net>
Reviewed-by: Onur =C3=96zkan <work@onurozkan.dev>
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 rust/helpers/workqueue.c |  5 +++--
 rust/kernel/workqueue.rs | 17 ++++++++++++++---
 2 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/rust/helpers/workqueue.c b/rust/helpers/workqueue.c
index ce1c3a5b2150..c8ac65a2aa06 100644
--- a/rust/helpers/workqueue.c
+++ b/rust/helpers/workqueue.c
@@ -1,14 +1,15 @@
 // SPDX-License-Identifier: GPL-2.0
=20
+#include <linux/sched/task_stack.h>
 #include <linux/workqueue.h>
=20
 __rust_helper void rust_helper_init_work_with_key(struct work_struct *work=
,
 						  work_func_t func,
-						  bool onstack,
 						  const char *name,
 						  struct lock_class_key *key)
 {
-	__init_work(work, onstack);
+	if (IS_ENABLED(CONFIG_DEBUG_OBJECTS_WORK))
+		__init_work(work, object_is_on_stack(work));
 	work->data =3D (atomic_long_t)WORK_DATA_INIT();
 	lockdep_init_map(&work->lockdep_map, name, key, 0);
 	INIT_LIST_HEAD(&work->entry);
diff --git a/rust/kernel/workqueue.rs b/rust/kernel/workqueue.rs
index a872f9fffb90..f7072dbbdf81 100644
--- a/rust/kernel/workqueue.rs
+++ b/rust/kernel/workqueue.rs
@@ -481,7 +481,7 @@ pub trait WorkItem<const ID: u64 =3D 0> {
 /// This is a helper type used to associate a `work_struct` with the [`Wor=
kItem`] that uses it.
 ///
 /// [`run`]: WorkItemPointer::run
-#[pin_data]
+#[pin_data(PinnedDrop)]
 #[repr(transparent)]
 pub struct Work<T: ?Sized, const ID: u64 =3D 0> {
     #[pin]
@@ -513,7 +513,6 @@ pub fn new(name: &'static CStr, key: Pin<&'static LockC=
lassKey>) -> impl PinInit
                     bindings::init_work_with_key(
                         slot,
                         Some(T::Pointer::run),
-                        false,
                         name.as_char_ptr(),
                         key.as_ptr(),
                     )
@@ -539,6 +538,19 @@ pub unsafe fn raw_get(ptr: *const Self) -> *mut bindin=
gs::work_struct {
     }
 }
=20
+#[pinned_drop]
+impl<T: ?Sized, const ID: u64> PinnedDrop for Work<T, ID> {
+    #[inline]
+    fn drop(self: Pin<&mut Self>) {
+        #[cfg(CONFIG_DEBUG_OBJECTS_WORK)]
+        // SAFETY: `self.work.get()` points to a valid `work_struct` initi=
alized in `Work::new`,
+        // and the work item is not currently queued because `Self` is bei=
ng dropped.
+        unsafe {
+            bindings::destroy_work_on_stack(self.work.get())
+        }
+    }
+}
+
 /// Declares that a type contains a [`Work<T, ID>`].
 ///
 /// The intended way of using this trait is via the [`impl_has_work!`] mac=
ro. You can use the macro
@@ -686,7 +698,6 @@ pub fn new(
                     bindings::init_work_with_key(
                         core::ptr::addr_of_mut!((*slot).work),
                         Some(T::Pointer::run),
-                        false,
                         work_name.as_char_ptr(),
                         work_key.as_ptr(),
                     )

--=20
2.56.1.987.g2ec0ab4260-goog

