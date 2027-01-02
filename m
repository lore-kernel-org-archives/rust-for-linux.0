Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798920014;
	b=1/vflRmKUJoNFeDyTwn8eYgMfWaQLuInZTpFAQq6Ash1L1UKwmwAP3kYQANFsu9O9Waa
	 VZlknR/pQjCX9V7FhHYnf//3Jt7jMZrt/ktCDTdapV3cz9B/Iqt1zf+kdcGeqyFECYwu5
	 oKesZB2Fc1UvKaoP4E8qUqggiJMEV8Mu1d2sJgDI8ic9/ioQr0tXwebJLTGYKTdKsjmsn
	 /rDUrxlDdrsR7ya0C+BAB6Dxqmr0GlZI63zr2qx6RO7f5ANHMv/DwaNTXsxImF40NM98Y
	 GB2iDijEtOuSbKyulgrSwIhY3AXc7lmz7aQ23KrnpeNjAXvVzkXdTwkgfDfeZJ8iX4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798920014;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vdg/GdA/B4MoeehTHvOKkpLTCXa95hhgq/+1zK7Py3M=;
	b=oL5ISzrIaVfvtAhH+K/bHaASBP+h2W3197R21UfznoHIVyb8FTBUJzFnUgYIN/KpBQV5
	 hUPH9bJVoZiihreszitnk5qHSsb0wafdCaz9Ota0S0kYy6NCpK/6fXMMHT8V1xZqT2WPX
	 m0DNkbGhHnCDS33dkSzn8Yp5mHfe1jwq6uDDx5L0y++hJYKNRUGsl9pGTD+PjVQzCA4gI
	 aecxvxKvcWOoZtLAXfTuVN8+kkbSdnQtUuAu1obzQE4v64JtaHt2yEpxfrIxnHJwFReBS
	 UAYv1Eq6V3GoaoGc0nobrObwGW18AHjJc0Aimb5273Kux54xIvAk5sLbPl47rDW6bWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=offbydefault.org;
	spf=pass smtp.mailfrom=offbydefault.org;
	dkim=pass header.d=offbydefault.org header.i=@offbydefault.org header.a=rsa-sha256 header.s=fm3 header.b=OTG040zg;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uikd7KJb;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CEA606A684
	for <rust-for-linux@vger.kernel.org>; Sat,  2 Jan 2027 20:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42CEA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=offbydefault.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=offbydefault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=offbydefault.org header.i=@offbydefault.org header.a=rsa-sha256 header.s=fm3 header.b=OTG040zg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uikd7KJb
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 801081D0018D
	for <rust-for-linux@vger.kernel.org>; Sat,  2 Jan 2027 15:00:12 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Sat, 02 Jan 2027 15:00:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	offbydefault.org; h=cc:cc:content-transfer-encoding:content-type
	:content-type:date:date:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to; s=fm3; t=
	1798920009; x=1799006409; bh=vdg/GdA/B4MoeehTHvOKkpLTCXa95hhgq/+
	1zK7Py3M=; b=OTG040zgAm/RCa17z3TZI4jrfVuxJwSbkHq5rOQbXVKc4doB5NF
	ojWG7rR8SoMzrn432Jw56eewvbcbAOHek2jQQVvCPJtzTpDhH66on1qvGiT5+jVq
	3wJNF80bX3tAK2m2PIYZqn+NnnMAKXinXY7G0UgOCvA/fdRZVH4j+QusnkBo/aPY
	rvfvQeFfT3JmVL6K7z2S1Xh15lTkFLq26kovl68pPhsn/4EtkeXNH5QMZAib+ZAc
	xOdB2Jq3cuFYrqKXTTCwGyGjkZx1n0YgLHRCrEvftHrR2nKtH8yOVuebb3yZ6up0
	tHciIc78tGGuU9LgGFpA7LLgAhAdQadbH1w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1798920009; x=1799006409; bh=vdg/GdA/B4MoeehTHvOKkpLTCXa9
	5hhgq/+1zK7Py3M=; b=uikd7KJbTsVmBgo70KmCXsMHQaVOwyiTT8v+J3vv4lVQ
	DgDhi/UziuvADc8ck541x+iruSpHGbXdlTZn/Ou+6v0h5MIbbtB1xu000cHcnGgg
	Yoqme+OEGiGLM1pVkUgztC55lldB/Zgk80HetIui0ZFnE+/BvyYXYf1S+1PNIO/C
	+HTZI8b6NPnixt5FHjNucWt/LKMfzz82qimYI+sUGu5K94P74LS1HRy8vjrWq8Jb
	MZ8a7J4ApNzzRLVlqJe8M3e8x/jzj6qt58jjrsoH75ejyKyD/7A9hyjmx2JmKMLq
	orOZrvttVSdB7dQgkLrUmbaVvkDeV+e/f5FlBpQw5g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=offbydefault.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798920009; d=offbydefault.org;
	mf=PHBhdWxAb2ZmYnlkZWZhdWx0Lm9yZz4=;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:cuNAnM209Y6dwapXbjmCfPmfnuE2yD5RX2k6BEYnXU1uZxd
	/Kudyc2wzB6B7mQmq8uSfXcceW/MfvvqskPBwjJrO2gS+G7m7geD9bL5y4bQ+fpc
	zZyEWLJGnp7Rucff8mdnEvwdMZkh+R9vojfMVDqjvzASX19ygNB9/ikR5v01s+t8
	hwOh5ILN+r/O5hlSf++513ckxF7+q1z88OFKZvUenbI8Qrw3+pHB1ofp78Jue6dU
	2ObyaOJiv0BZ8LXV8Ax5vS+Jvbc9d+0J6hznQNStGh0Dms4dVnV6lHz7WFFUNTI9
	Kpa1Bhsh7+qbd/RdgpOCqWYTBQNtRnz0pg5qy9w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:d93i3NXrUwlY4oFyowXtlfgF1QOOdkRdxSxxQQlruIY=:FdUWNTyWZIrdU/cFDkKgIW77TcHN22QecHPEKmIBYP4=;
X-ME-Sender: <xms:SFc5a9BaPw8QrQB8uwFUMPN-5E2EKuPGewnc6voJ_wCRHcFqxiu6nfo>
    <xme:SFc5a807Ih98WwTwhj3pSx1UCeX_O3fLy3PNIxkRP9mqP0GERGm3DmuEiqgC-2fKQ
    02QKuPvF98ZOphYAPWAa5UEpF6TAgUIN8cCH7GsabUWWkCCYPPif-k>
X-ME-Received: <xmr:SFc5a9OoeIXIvgoanciFeKoVcHI_0JnwcOwazeM4pkwQX0F3xi_W4b8HojIcUlshjHzC>
X-ME-Proxy-Cause: dmFkZTEm5VSwFsUtLP2DycXC/kLjDXm3Rkwj78DbqoDL1nlfkm/6KEpcYS6MlWk6hkuW1L
    FQvm9cVJ8sYB7awvoo5KkA0YAc63Xk0hTEfDvoQFJErj8Srbd7AWSys4yoSJo5mWDOSMoj
    AphGyQzPmr0mnq8ruILE8j6V+CiHAe1KXt1siWfGzbuRkbOxRHSN4h/90L/ywX+WY+HlHa
    /cD/2E42GVoHHLcmM1CVVUqbSIIaUlZiuD5v0mz06i3cKYsRskmjGj2J/o7eGvQXW3NaLR
    j5kO2+gmzNgP4fb7cJV8UvkqRUKXbrnaFCrAmukml8RM/GEagD5DvnKa5kljFdTcegZyT/
    d9oLp7v6lATll5lDqTQEBtdkGn8bTVfXuJHA1eMjMqXbAFDQoKup1YbCh3xVTuj8WC/Gxu
    0w7WZDrEbyIcdMjEKcJsiHY11WuVn4TOOvyhs3jyjSLWzbjW8vPQj9BBx5HsTzmL03JkPg
    kNbFVLAoDZkYuPjQJs58YiaDV0omS0kdBs/8PNhAW3jqygO8D1gamTIyRQlgYz2qSNR1Id
    APCRQMllOv84VMYh5dPCO6PUMwMyWDPu5IuuOdY58mFTGjxWa3Z0SewaBl2VxavWoMK3eX
    37VHjmb9T1zU+mXSuNjLr68H5kgLbDU17JXESGgIEjm7tdb0zfqow2zDHBDA
X-ME-Proxy: <xmx:SFc5a6cbTYOJBOY7bV4Ct4U_ahWbH6E4R26GbkI-xUXkxfKyFEhY1w>
    <xmx:SFc5a5NtxsRe6aaEVEP352KQP6EMkTN5B_DwfReqaVCHk3Q-dfD7gg>
    <xmx:SFc5a8aA36eKM1swh47QoqNKxhdXDgeFBwVbY0oRNPxDMvrGDegqGQ>
    <xmx:SFc5a9v7IYdQ16tyz76O-Q3Awe8MUoRizUxMrwcvnrXPkCVTFKDLKg>
    <xmx:SVc5awL6OQlc4asstYFUHrQPbvnmg7fkZgONU8IDCMEeILxAGnkZ9cvj>
Feedback-ID: ibdbe4ae6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 2 Jan 2027 15:00:06 -0500 (EST)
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
Subject: [RFC PATCH v2] rust_binder: trace Binder page range updates
Date: Sat,  2 Jan 2027 15:00:02 -0500
Message-ID: <20270102200004.90385-1-paul@offbydefault.org>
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

Two Binder buffers can share a page. A buffer release alone says
little about which pages have become available for reclaim. Tracing
the entire page span of every new buffer also counts a shared page
more than once.

Add binder_update_page_range to rust_binder. Have both allocators
return the free byte range selected for a reservation. Report only
the pages touched by the reservation that were wholly free before
it. On release, report the pages that reservation_abort() identifies
as having no remaining users.

Trace both transitions under the process lock. Keep passing the full
buffer span to use_range() after dropping the lock. If page setup
fails, rollback releases the reservation.

Report the owner's TGID and byte offsets relative to the mapping.
These events describe reservations while the allocator is attached.
They don't track physical page allocation or synthesize releases for
outstanding buffers when the mapping is torn down.

Suggested-by: Alice Ryhl <aliceryhl@google.com>
Link: https://github.com/Rust-for-Linux/linux/issues/1226
Link: https://android.googlesource.com/kernel/common/+/bf400013472fa0e6f563704bc87a366eaaf92ab3
Signed-off-by: Paul Ammann <paul@offbydefault.org>
---
Would this range event help distinguish a buffer release from the
last use of a page? In particular, is that distinction worth passing
the free range back from both allocators? This leaves out individual
page allocation, LRU and unmap events.

Changes since RFC v1 [1]

* Sashiko identified duplicate allocation events when two buffers
  share a page. Compute newly occupied pages in reserve_new() and
  trace first use and last release under the same process lock.
  Preserve the existing exclusion of empty ranges.
* Use the group leader already held by Process. Leave the page
  mapping code unchanged.

The Suggested-by tag credits Alice for opening #1226. The Android
implementation [2] traces calls to the page range methods. This
version reports changes in page use and keeps the C event's byte
units.

[1] https://lore.kernel.org/rust-for-linux/20270102182910.74366-1-paul@offbydefault.org/
[2] https://android.googlesource.com/kernel/common/+/b3d5394e6a38b983484493a97b5b407cfc2d2599

On arm64 QEMU, both 4 KiB and 16 KiB kernels reported a single
allocation and a single release for two 64-byte requests sharing a
page. With v1 on 4 KiB, the same test reported two allocations and
one release. Tests also covered both free orders, partial sharing,
reuse between two live neighbors in both allocators, a rejected
reservation and rollback after use_range() failed.

Codex assisted with the allocator changes, review, testing and draft
in response to the shared-page report.

 drivers/android/binder/process.rs           | 18 +++++++++++++++++-
 drivers/android/binder/range_alloc/array.rs |  8 ++++++--
 drivers/android/binder/range_alloc/mod.rs   | 23 +++++++++++++++++++----
 drivers/android/binder/range_alloc/tree.rs  |  4 ++--
 drivers/android/binder/rust_binder_events.h | 20 ++++++++++++++++++++
 drivers/android/binder/trace.rs             | 19 ++++++++++++++++++-
 6 files changed, 82 insertions(+), 10 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 5c28623fcabd9590d60f0b7649b9fbd374575491..f641cdde881c264d44089c29689886be849eaefc 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1085,7 +1085,16 @@ impl Process {
                 .as_mut()
                 .ok_or_else(|| BinderError::new_dead())?;
             let alloc_request = match mapping.alloc.reserve_new(reserve_new_args)? {
-                ReserveNew::Success(new_alloc) => break (new_alloc, mapping.address),
+                ReserveNew::Success(new_alloc) => {
+                    // Serialize first use with last release, even if mapping later fails.
+                    crate::trace::trace_update_page_range(
+                        self.task.tgid(),
+                        true,
+                        new_alloc.new_pages.start,
+                        new_alloc.new_pages.end,
+                    );
+                    break (new_alloc, mapping.address);
+                }
                 ReserveNew::NeedAlloc(request) => request,
             };
             drop(inner);
@@ -1159,6 +1168,13 @@ impl Process {
                 }
             };
 
+            crate::trace::trace_update_page_range(
+                self.task.tgid(),
+                false,
+                freed_range.start_page_idx,
+                freed_range.end_page_idx,
+            );
+
             // No more allocations in this range. Mark them as not in use.
             //
             // Must be done before we release the lock so that `use_range` is not used on these
diff --git a/drivers/android/binder/range_alloc/array.rs b/drivers/android/binder/range_alloc/array.rs
index 71bf49f9db0df688d7c80642f252ff6dfe7f5108..dbd8670c493d214fce3478615f9cabdda1e69619 100644
--- a/drivers/android/binder/range_alloc/array.rs
+++ b/drivers/android/binder/range_alloc/array.rs
@@ -118,7 +118,7 @@ impl<T> ArrayRangeAllocator<T> {
         size: usize,
         is_oneway: bool,
         pid: Pid,
-    ) -> Result<(usize, bool)> {
+    ) -> Result<(core::ops::Range<usize>, bool)> {
         // Compute new value of free_oneway_space, which is set only on success.
         let new_oneway_space = if is_oneway {
             match self.free_oneway_space.checked_sub(size) {
@@ -135,6 +135,10 @@ impl<T> ArrayRangeAllocator<T> {
         } = self.find_empty_range(size).ok_or(ENOSPC)?;
         self.free_oneway_space = new_oneway_space;
 
+        let gap_end = self
+            .ranges
+            .get(insert_at_idx)
+            .map_or(self.size, |r| r.offset);
         let new_range = Range {
             offset: insert_at_offset,
             size,
@@ -155,7 +159,7 @@ impl<T> ArrayRangeAllocator<T> {
         let oneway_spam_detected =
             is_oneway && new_oneway_space < self.size / 10 && self.low_oneway_space(pid);
 
-        Ok((insert_at_offset, oneway_spam_detected))
+        Ok((insert_at_offset..gap_end, oneway_spam_detected))
     }
 
     /// Find the amount and size of buffers allocated by the current caller.
diff --git a/drivers/android/binder/range_alloc/mod.rs b/drivers/android/binder/range_alloc/mod.rs
index bb6e0ec9650e10ed917209b57c11b99a4b5424e0..056bb5fe84db99afe8f0d1d94c8dd2cef2dd9075 100644
--- a/drivers/android/binder/range_alloc/mod.rs
+++ b/drivers/android/binder/range_alloc/mod.rs
@@ -78,6 +78,18 @@ impl<T> Allocation<T> {
 /// ranges.
 const TREE_THRESHOLD: usize = 8;
 
+/// Returns the page indices first occupied by this reservation.
+///
+/// Both allocators reserve from the start of a free byte range. A partial page
+/// at either edge of that range already belongs to a neighboring buffer.
+fn newly_used_pages(gap: core::ops::Range<usize>, size: usize) -> core::ops::Range<usize> {
+    let start = gap.start.div_ceil(PAGE_SIZE);
+    let end = (gap.start + size)
+        .div_ceil(PAGE_SIZE)
+        .min(gap.end / PAGE_SIZE);
+    start..end
+}
+
 /// Represents a range of pages that have just become completely free.
 #[derive(Copy, Clone)]
 pub(crate) struct FreedRange {
@@ -188,10 +200,11 @@ impl<T> RangeAllocator<T> {
                 self.reserve_new(args)
             }
             Impl::Array(array) => {
-                let (offset, oneway_spam_detected) =
+                let (gap, oneway_spam_detected) =
                     array.reserve_new(args.debug_id, args.size, args.is_oneway, args.pid)?;
                 Ok(ReserveNew::Success(ReserveNewSuccess {
-                    offset,
+                    offset: gap.start,
+                    new_pages: newly_used_pages(gap, args.size),
                     oneway_spam_detected,
                     _empty_array_alloc: args.empty_array_alloc,
                     _new_tree_alloc: args.new_tree_alloc,
@@ -210,10 +223,11 @@ impl<T> RangeAllocator<T> {
                         }));
                     }
                 };
-                let (offset, oneway_spam_detected) =
+                let (gap, oneway_spam_detected) =
                     tree.reserve_new(args.debug_id, args.size, args.is_oneway, args.pid, alloc)?;
                 Ok(ReserveNew::Success(ReserveNewSuccess {
-                    offset,
+                    offset: gap.start,
+                    new_pages: newly_used_pages(gap, args.size),
                     oneway_spam_detected,
                     _empty_array_alloc: args.empty_array_alloc,
                     _new_tree_alloc: args.new_tree_alloc,
@@ -294,6 +308,7 @@ pub(crate) enum ReserveNew<T> {
 /// Returned by `reserve_new` when the reservation was successul.
 pub(crate) struct ReserveNewSuccess<T> {
     pub(crate) offset: usize,
+    pub(crate) new_pages: core::ops::Range<usize>,
     pub(crate) oneway_spam_detected: bool,
 
     // If the user supplied an allocation that we did not end up using, then we return it here.
diff --git a/drivers/android/binder/range_alloc/tree.rs b/drivers/android/binder/range_alloc/tree.rs
index ad2b42811a560917978b6e0977cff11b9a35ad9f..6fbb227498afabf6ab2da0f3cc385fbbd5b4151a 100644
--- a/drivers/android/binder/range_alloc/tree.rs
+++ b/drivers/android/binder/range_alloc/tree.rs
@@ -147,7 +147,7 @@ impl<T> TreeRangeAllocator<T> {
         is_oneway: bool,
         pid: Pid,
         alloc: ReserveNewTreeAlloc<T>,
-    ) -> Result<(usize, bool)> {
+    ) -> Result<(core::ops::Range<usize>, bool)> {
         // Compute new value of free_oneway_space, which is set only on success.
         let new_oneway_space = if is_oneway {
             match self.free_oneway_space.checked_sub(size) {
@@ -199,7 +199,7 @@ impl<T> TreeRangeAllocator<T> {
         let oneway_spam_detected =
             is_oneway && new_oneway_space < self.size / 10 && self.low_oneway_space(pid);
 
-        Ok((found_off, oneway_spam_detected))
+        Ok((found_off..found_off + found_size, oneway_spam_detected))
     }
 
     pub(crate) fn reservation_abort(&mut self, offset: usize) -> Result<FreedRange> {
diff --git a/drivers/android/binder/rust_binder_events.h b/drivers/android/binder/rust_binder_events.h
index 045ab77aa44bf806e0c87e16b2015a9c7a663dab..0893e4356644a100b1f16671c9f9dc1bd24e65e5 100644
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
index de2894bcb368ca89a4073f4c58fd25624a6fe064..5beb41f24b60ee1d91cb58516bf700439db1b7a0 100644
--- a/drivers/android/binder/trace.rs
+++ b/drivers/android/binder/trace.rs
@@ -9,10 +9,15 @@ use core::ptr;
 use kernel::bindings::{rust_binder_transaction, task_struct};
 use kernel::error::Result;
 use kernel::ffi::{c_int, c_uint, c_ulong};
-use kernel::task::Task;
+use kernel::page::PAGE_SHIFT;
+use kernel::task::{
+    Pid,
+    Task, //
+};
 use kernel::tracepoint::declare_trace;
 
 declare_trace! {
+    unsafe fn binder_update_page_range(pid: c_int, allocate: bool, start: usize, end: usize);
     unsafe fn binder_ioctl(cmd: c_uint, arg: c_ulong);
     unsafe fn binder_ioctl_done(ret: c_int);
     unsafe fn binder_read_done(ret: c_int);
@@ -142,3 +147,15 @@ pub(crate) fn trace_transaction_update_buffer_release(debug_id: usize) {
     // SAFETY: This function is always safe to call.
     unsafe { binder_transaction_update_buffer_release(debug_id as c_int) }
 }
+
+#[inline]
+pub(crate) fn trace_update_page_range(pid: Pid, allocate: bool, start: usize, end: usize) {
+    if start >= end {
+        return;
+    }
+
+    // The driver uses page indices, but the trace event reports byte offsets.
+    // SAFETY: The tracepoint takes only scalar values and does not
+    // dereference any caller-provided pointers.
+    unsafe { binder_update_page_range(pid, allocate, start << PAGE_SHIFT, end << PAGE_SHIFT) }
+}

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
