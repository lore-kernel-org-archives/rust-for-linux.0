Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798914576;
	b=JsLnrkwBxcwwHCUC6UT8diHng/Q2lhE3RIMFIJUv+y0HaklINh4djtWNPrScIMzEcwM0
	 sp/ecJ99vEfBW6ooUwwU2dzJTogF3hkrNeIJwtmEU/aLLcEutrJHw08T23tSzce38x3E1
	 L6Zu32bWDqmvuor136zGPwBoubJ8uERyONP7GqeNslDjEKkqXMO6KKIz3qHQA7UyAzHJk
	 KL/DgABol3hmCAmQfkJIQ3H7t+J40sXP0MqCS67T+mtkuo4ukV7XvGF4tvPi/5lFz6KoS
	 +lq5f2yoiEH7dT7Pn2vMMvszwTPUk3rebkAXoEidGc8Q0TsfAUtae44MH5aDC7jfgvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798914576;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=42v7p6ysdVcQ/vK6atZ72F40e/Fy7zoEJOAluLGKQfY=;
	b=fPXhrrvYr6WLpen2/t6whN+D+n2rJnzyMzLAVlfUMa+Nr9polGWITqOwB1sf4A9vO9FE
	 l77BHoq+3jcb9+igl7VJ7zlU4XnoQCCY9EtIqhhhhM7ZiXS/cSAvhyhYftgXWYXToXdYe
	 pPWpiYwz+YjbY9wZo9K6wMfqr5oq+iBxwDix485ghR/dA0jBLbf/V2g5VZmkG8SkNyFbG
	 l2M5yG6ctzGBxgW/llb88j102mHDCZ0OWDAcQGrCeK5fz1xAqQOG3mpFcZmJOZUbbl09y
	 U2Nky8A34qB8Cw0HiDPqmWxS+fvfPYGXCSOcE26MovUWE2RFyECyWPj61zFHbESwx0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=offbydefault.org;
	spf=pass smtp.mailfrom=offbydefault.org;
	dkim=pass header.d=offbydefault.org header.i=@offbydefault.org header.a=rsa-sha256 header.s=fm3 header.b=UA41o1Le;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rktHhifi;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27EF606A683
	for <rust-for-linux@vger.kernel.org>; Sat,  2 Jan 2027 18:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C27EF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=offbydefault.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=offbydefault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=offbydefault.org header.i=@offbydefault.org header.a=rsa-sha256 header.s=fm3 header.b=UA41o1Le;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rktHhifi
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 27DCB7A0122
	for <rust-for-linux@vger.kernel.org>; Sat,  2 Jan 2027 13:29:34 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Sat, 02 Jan 2027 13:29:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	offbydefault.org; h=cc:cc:content-transfer-encoding:content-type
	:content-type:date:date:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to; s=fm3; t=
	1798914570; x=1799000970; bh=42v7p6ysdVcQ/vK6atZ72F40e/Fy7zoEJOA
	luLGKQfY=; b=UA41o1LeIHunnObf8oUYhfHNuHQxg/fmRdSRFg5OF6ts0VhkDdV
	YTaOOaTH6Rpqn+BPZjlBhVdsea1Urystiq5kEO95iOnWojFZaSXrW2HOeQzFUgeH
	knr/yVmtO7b0Dp9/QotQ78j+Qt5GI709FEhJQ8J6kecFixIVGffSruCU433+LEvt
	Rpde+kuWtRLzcpaCB6ZApjKjL9iEyrwPeqqvOuU+tNsafAWlRA53Jwf0YmKMukhh
	wNEATdJC9k1iIkqfcFD7G8RR5dMgZ/4mlyWKm0Hul/ZiwhczR37VijmB/rU/wnEL
	T7P7Beuqj9tIyRD9zcwdCCC0wkGRJSpJwtw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1798914570; x=1799000970; bh=42v7p6ysdVcQ/vK6atZ72F40e/Fy
	7zoEJOAluLGKQfY=; b=rktHhifiJ01K0hQbzzuHF+B14l+IHg8YLYPmXSXwqzb0
	AkAu4K0KDxwRZwTLvED4iuol2Ui59QQxquw3hGcdWA8G3J/hrpXHwpncjk7yewym
	jlPyS1Y85NcWYtOLuQfKtlei+Y/wWQBcrQxurAa2v5iBaLgO+YPPOtbSsiYY3G1X
	KB6nOqt29BeRtH9lec9qAN214QgI2G2CUZaotyUZmFV9PKiNe8eRzH7SBL/VDWAm
	dClxPABtQLd/Ea4BOFMf4l2IVxr+sPhcfBQtZbF+SeDrZiXGeJGAmsj94/KrMRZR
	rCP9d7+okavDMhfwWlJeSLP0T1LwdVNrldraZBhPdQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=offbydefault.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798914570; d=offbydefault.org;
	mf=PHBhdWxAb2ZmYnlkZWZhdWx0Lm9yZz4=;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:Rfd5w9SbfVouYxZIw0dJpfHM6PZdbN+iZtWQMBJC871ba8M
	Tkbtvc4+xidz/vGEgG0KAYunJKZnlsuXPtM/lObKuzKp61U9Vtkrle922FXpbnG/
	rkE2JKVTjjOh8IMpjbr96/kNBgIkDyW1CERjow13E7y0SeYtnRJcfcvnhctP3Cl1
	E3z+0IJO2HnRtH4gCzhVy+cIZ2V0CguqP48sK8YVychJDLX6gqMq3KYqtpxrT/wR
	9G60FyCGzUpH3VixNsivSwTMyHvdpf2Ok7taXvPtiTlhHJMDVlJJg0Gd54nTo/EF
	mgwDZoir+ojhB32EI07BjFKy/knSqPLXYfcI1/Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:4LE12eDDeoE9nOMQHc3mSG2UQ3DCG9whr8SysMf4SWU=:jjO1JQTprEwB/y/p5C3KSxFGLL6VB46S1LNKO07v5G8=;
X-ME-Sender: <xms:CkI5a42sKiYWYGG-KYufvntddRQQMwCRWdRAVBg0zUeBXCZvXjmrCjE>
    <xme:CkI5a0bX_4yvLxW1dSjkuvtDaG2pKMm_8i19GUeHdFXtow2Keev4m9SBIpcrZ8Fej
    NmETf66-z2edi1kmA6Y91RQO_90GH_imW1Jo1DB_DRICh6fNPmly9Dn>
X-ME-Received: <xmr:CkI5a1iRDqh9s-rEHt_VhWgw0-12-juRgGVV4d_78sNL5h_7f4xUeZT8W99gTNe_TCKi>
X-ME-Proxy-Cause: dmFkZTEiidfmGQsDX2YZocbE52s/rVpErUIQxgQP9oI6X9jqDkl+ysjzIJYbsUJ9QJaWlj
    4gwjZLgfOAA+vtSatUSelh5CfstmZqNMhGeqMuq6QtoxP7a5SVWy+QMrHDl7KWDaT0RRUz
    kxMoehJUxNmZE36sHvWx1lyCFGls7cw0Y9H2eGARcFdrJGR0DrH4pvb42zn8RnvTrxPIN0
    A/N5otHBPRJdzbLvs8kXbusl5VLUXqoGeEvhF0MDG9/wl1emcxTunir5iL9LhlIbiBicb9
    hnkPZbUCBZlI5iECDf0ChRfaBKfzuRiUwWqQpArID7MLtjAtGggAi9QO+CkCcr32gJVGL4
    50BKq6E8UoyaBFdznK3qXcbH7ayQckvX03zLIdCKIYI36SzrRl181BAzvN72e8MpE+E7vm
    EqiefSJx+bJBlUl9932MgDsEQvlQz/9DsXcenIHWHx3EnxVgWJB/7wTUbd1zf2Ww2bj9fU
    aj885ufNQ2uEnbVzH/Ncvv1F+qtBYRYzQRbb4COPy7iAQe5CJeiAkmv2+lpEuaKiOGWhIk
    Bnt7BkVf0mtd/dwS1+S61mz7UD/twhxR7hPgdiQj4c2GJh13tzLLE2vQtaof25XtBVvpfJ
    yqBBMGrEndz3bY2KMWyKzdKMfJCW7fBsgCO74obesupF/ZtA+zF/xOevNOFg
X-ME-Proxy: <xmx:CkI5a0iapJzIMfiZ23JQ0si0GEW6Ox9XE0QzlUGYIw0O69p2MRys9Q>
    <xmx:CkI5ayD-N4VkQbcOA1T5pPa_vx4exwk45CjfYBWzRLDfxGSs7HjyUQ>
    <xmx:CkI5a8-6FCjqoRedSpKAH8z0XL9TxZNV2jBdHwzHw2hfTDf5yjfv0Q>
    <xmx:CkI5a7DHOz5zlDEFr8Qox41tZmK02VtPRMcsB004_MKoqFMl6nMtPQ>
    <xmx:CkI5aycVe7QxkbWV_7rOtM8lTu2ZUdNTMVCibQ8m8EcCJ01yEON1LYPg>
Feedback-ID: ibdbe4ae6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 2 Jan 2027 13:29:28 -0500 (EST)
From: Paul Ammann <paul@offbydefault.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arve =?utf-8?q?Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?utf-8?q?=C3=96zkan?= <work@onurozkan.dev>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Mohamad Alsadhan <mo@sdhn.cc>,
	Sagar Taunk <sagartaunk@proton.me>
Subject: [RFC PATCH] rust_binder: trace Binder page range updates
Date: Sat,  2 Jan 2027 13:29:08 -0500
Message-ID: <20270102182910.74366-1-paul@offbydefault.org>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="us-ascii"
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

A transaction buffer release doesn't say whether any pages became
available for reclaim. For example, when two buffers share a page,
only the last release can make that page available.

Adapt Alice Ryhl's Android binder_update_page_range event to
report each nonempty range requested by use_range() or passed to
stop_using_range(). Trace before the loop, so an allocation event
describes the request even if a later page operation fails.

Keep the upstream rust_binder trace system and the C driver's field
names and units. Convert page indices to byte offsets and record the
opener's TGID so a worker opening Binder doesn't change the reported
process ID.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Link: https://github.com/Rust-for-Linux/linux/issues/1226
Link: https://android.googlesource.com/kernel/common/+/bf400013472fa0e6f563704bc87a366eaaf92ab3
Signed-off-by: Paul Ammann <paul@offbydefault.org>
---
In March, Alice questioned the need for buffer and page lifecycle
events [1]. Would a single range event be useful for distinguishing buffer
releases from pages becoming reclaimable? This leaves out the per-page
LRU, allocation and unmap hooks.

The Suggested-by tag credits Alice for opening #1226. I'd welcome
feedback on whether this particular event belongs upstream.

Android also has this event [2]. Here the offsets and lengths are in
bytes, and the event stays in the upstream rust_binder subsystem.

[1] https://lore.kernel.org/rust-for-linux/abgPugGZKSCvLjFX@google.com/
[2] https://android.googlesource.com/kernel/common/+/b3d5394e6a38b983484493a97b5b407cfc2d2599

Tested on arm64 QEMU with Rust Binder built in. Two synchronous
transactions shared a page in one test and occupied separate ranges in
another. With tracing enabled, freeing the first shared buffer emitted
no release event. The last free emitted one. The second separate range
started at 4096 bytes on a 4 KiB kernel and 16384 bytes on a 16 KiB
kernel. Both configurations also passed with the event disabled.
Binder IPC passed on the unmodified and tracing-disabled 4 KiB builds.

 drivers/android/binder/page_range.rs        |  6 ++++--
 drivers/android/binder/rust_binder_events.h | 20 ++++++++++++++++++++
 drivers/android/binder/trace.rs             | 12 +++++++++++-
 3 files changed, 35 insertions(+), 3 deletions(-)

diff --git a/drivers/android/binder/page_range.rs b/drivers/android/binder/page_range.rs
index bbfdb46fb2ff..2ad094b42753 100644
--- a/drivers/android/binder/page_range.rs
+++ b/drivers/android/binder/page_range.rs
@@ -148,7 +148,7 @@ pub(crate) unsafe fn unregister(&'static self) {
 pub(crate) struct ShrinkablePageRange {
     /// Shrinker object registered with the kernel.
     shrinker: &'static Shrinker,
-    /// Pid using this page range. Only used as debugging information.
+    /// Thread group ID of the task that opened Binder.
     pid: Pid,
     /// The mm for the relevant process.
     mm: ARef<Mm>,
@@ -293,7 +293,7 @@ impl ShrinkablePageRange {
     pub(crate) fn new(shrinker: &'static Shrinker) -> impl PinInit<Self, Error> {
         try_pin_init!(Self {
             shrinker,
-            pid: kernel::current!().pid(),
+            pid: kernel::current!().tgid(),
             mm: ARef::from(&**kernel::current!().mm().ok_or(ESRCH)?),
             mm_lock <- new_mutex!((), "ShrinkablePageRange::mm"),
             lock <- new_spinlock!(Inner {
@@ -379,6 +379,7 @@ pub(crate) fn use_range(&self, start: usize, end: usize) -> Result {
         let mut inner = self.lock.lock();
         assert!(end <= inner.size);
 
+        crate::trace::trace_update_page_range(self.pid, true, start, end);
         for i in start..end {
             // SAFETY: This pointer offset is in bounds.
             let page_info = unsafe { inner.pages.add(i) };
@@ -490,6 +491,7 @@ pub(crate) fn stop_using_range(&self, start: usize, end: usize) {
         let inner = self.lock.lock();
         assert!(end <= inner.size);
 
+        crate::trace::trace_update_page_range(self.pid, false, start, end);
         for i in (start..end).rev() {
             // SAFETY: The pointer is in bounds.
             let page_info = unsafe { inner.pages.add(i) };
diff --git a/drivers/android/binder/rust_binder_events.h b/drivers/android/binder/rust_binder_events.h
index 045ab77aa44b..0893e4356644 100644
--- a/drivers/android/binder/rust_binder_events.h
+++ b/drivers/android/binder/rust_binder_events.h
@@ -219,6 +219,26 @@ DEFINE_RBINDER_FUNCTION_BUFFER_EVENT(binder_transaction_buffer_release);
 DEFINE_RBINDER_FUNCTION_BUFFER_EVENT(binder_transaction_failed_buffer_release);
 DEFINE_RBINDER_FUNCTION_BUFFER_EVENT(binder_transaction_update_buffer_release);
 
+TRACE_EVENT(binder_update_page_range,
+	TP_PROTO(int pid, bool allocate, size_t start, size_t end),
+	TP_ARGS(pid, allocate, start, end),
+	TP_STRUCT__entry(
+		__field(int, proc)
+		__field(bool, allocate)
+		__field(size_t, offset)
+		__field(size_t, size)
+	),
+	TP_fast_assign(
+		__entry->proc = pid;
+		__entry->allocate = allocate;
+		__entry->offset = start;
+		__entry->size = end - start;
+	),
+	TP_printk("proc=%d allocate=%d offset=%zu size=%zu",
+		  __entry->proc, __entry->allocate,
+		  __entry->offset, __entry->size)
+);
+
 #endif /* _RUST_BINDER_TRACE_H */
 
 /* This part must be outside protection */
diff --git a/drivers/android/binder/trace.rs b/drivers/android/binder/trace.rs
index de2894bcb368..f28e62ca0e28 100644
--- a/drivers/android/binder/trace.rs
+++ b/drivers/android/binder/trace.rs
@@ -9,10 +9,12 @@
 use kernel::bindings::{rust_binder_transaction, task_struct};
 use kernel::error::Result;
 use kernel::ffi::{c_int, c_uint, c_ulong};
-use kernel::task::Task;
+use kernel::page::PAGE_SHIFT;
+use kernel::task::{Pid, Task};
 use kernel::tracepoint::declare_trace;
 
 declare_trace! {
+    unsafe fn binder_update_page_range(pid: c_int, allocate: bool, start: usize, end: usize);
     unsafe fn binder_ioctl(cmd: c_uint, arg: c_ulong);
     unsafe fn binder_ioctl_done(ret: c_int);
     unsafe fn binder_read_done(ret: c_int);
@@ -142,3 +144,11 @@ pub(crate) fn trace_transaction_update_buffer_release(debug_id: usize) {
     // SAFETY: This function is always safe to call.
     unsafe { binder_transaction_update_buffer_release(debug_id as c_int) }
 }
+
+#[inline]
+pub(crate) fn trace_update_page_range(pid: Pid, allocate: bool, start: usize, end: usize) {
+    // The driver uses page indices, but the trace event reports byte offsets.
+    // SAFETY: The tracepoint takes only scalar values and does not
+    // dereference any caller-provided pointers.
+    unsafe { binder_update_page_range(pid, allocate, start << PAGE_SHIFT, end << PAGE_SHIFT) }
+}
