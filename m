Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913050;
	b=c+XxkWulD10WetIVj7s5AvNfc9WggHQTR8YeqS5vZQBonwbevDJOehf0q4kzynIrJPBD
	 PtLCYnfANogoU6Ooz4/D3q5C96BEKTC0XjnL8JM44GS3KK0gyOsr86lk/Fw0/ZAhAWjJ6
	 OalRrGqMWBs9rzs3DxS6MLp8JDqyPXqxVnA5j+1yjhnKa+c3WmlboW2i9y0cQX1y4xM2C
	 IMbThtNCdK0C7Eu0IBMas3STP65q5kawWvuSL97mXhiaDJHm7c6SinDXsK2rEg0fS7hc8
	 ftKbCBsDiC71YGVYt/VcjJ6Pa64aoOjZEogZi9BobwXA66dXX+yXTT7lCgQvvA7LDdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=viQaEtdH117iNxB21PE4ztADohkkaUqrwEV7OSHFDcA=;
	b=UN0+ySrAp/LL7VMgxm0pXCJn+VpIolWB84w48TxoGqpPC7s+/yrfUqAzyAaOm4dFRXsu
	 sN74VpCXzkNJRPcea8MJx4efsxEYNqSvr5qJi2yFfxLsEzaV3RiKXbRM72hA6cSBgbs42
	 nEiFjFtNGcB9D98lcTWI90voCO/nCOGIZuB072otiWcOHuQqAbrkLxL2Wtdk/0M0JZ1dh
	 AMzAeAycQjSgH0MySwwtHvqiy1jztiT+7JgWs0XQ/b0QZiu7DRDSpjj24kWvsQJr6x++R
	 CzFY63GmHzTaVFESYVutIO4HI68I2zrYVr606Kr90nvHgoouE0E3jkWopxk8OBFVdwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HEeVDVsd;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08AED606A31D
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 14:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08AED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HEeVDVsd
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c55c654be69so46206066b.0
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 06:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796913047; x=1797517847; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=viQaEtdH117iNxB21PE4ztADohkkaUqrwEV7OSHFDcA=;
        b=HEeVDVsd0mQMQjMkEuV8MPxZgg7OKLzVjg1WJO+bssO3X3Yh+dagST57IhmEqdAUp6
         6KXCQ77mVggbJOpIZOpWzQP+xXjhchATh3a5v6WdMXiq03PDhFBHRuRIyvzNlesooZa1
         XiMw3Y2HEvG2nMOeDD8t1O2stPEVOl/cCfTQCvVXtB8PTVqJesRTZEGD2MBQX6lARTlW
         NX4+GWHoID8ygQEwi79UxndQhGlcTvVszE0LEIyPAcHMyicI6xY9kaeefmYrCJxRttND
         g/zLjy9BN4maPu3C9y0Ik3TynF/Glxf2bELsbpILGbq/+Nl6CpQImGQ9ENP66QdI5kY7
         BnMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913047; x=1797517847;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=viQaEtdH117iNxB21PE4ztADohkkaUqrwEV7OSHFDcA=;
        b=j38MyiezU6zNjnOn/AbqG/7ISsHTQIblGFaVU0H20Cr9AH3lRHUpd+er64m0Egwl1W
         jttILuMjdPqKiGlboDuyFZNy9wTLuvWteLzN/StG4vgBp+ADME13Q41/8A45V74tTDwA
         LOgMkQYZ88J7JuKOlQdXkpUGXHMBBVGPfYzEr/cXJuSVFbCLUOQCJvYoKih8CiqUJSXp
         Y8T9xs9IyTkPh5VQWfiK5WJVYXloQbTtNe4xTo62yTxdeP5+7hk7gWGr5YFrxtXodWDC
         LNlogneuCg7cC7+OQLuB0iIlqURCDurI0wVWO2k0rD0dokE+qOh2xZNYBWit7W8kmrlV
         MutA==
X-Forwarded-Encrypted: i=1; AL+hErFCT90I27wbMpKaImIZAfoAuIsuerkOe08N5NP2A9h46O9NikSSk45LHz54IPHvYCctZ4qfpqLbJFpGfF+DkQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFwzX76E6AAxok112yBitGRcGq7l07SpUzGMqq+QXT40aTo1G+i
	o5aOO4cEdPuMxTaeKKkpL3QDfW3NjrK0LIYAFPDP4ZlrGMceV5V5Ri17kydtkacS5rLN7AAbmjT
	v0UW3KCGiQgFApwGIgw==
X-Received: from edsw14.prod.google.com ([2002:aa7:da4e:0:b0:6bb:9d61:a5c4])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:7951:b0:c25:5159:6a25 with SMTP id a640c23a62f3a-c55ac46586bmr206379266b.6.1796913046928;
 Thu, 10 Dec 2026 06:30:46 -0800 (PST)
Date: Thu, 10 Dec 2026 14:30:36 +0000
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAIu3GmsC/x2MSQqEQAwAvyI5G+iFUfAr4kE7GQ24kXYGRfrvN
 h6roOqGyCocoSluUP5LlG3NYMsCwtSvI6NQZnDGVdZZg8el2OviHQ4/mQm/cuKHazKBgiHvIZe 7ctbvte1SegCIjEgdZQAAAA==
X-Change-Id: 20261210-tyr-arm32-build-fix-5e7d0cdc0d33
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=3100; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=SeU3lHS6Dtg5APCj//sSZBfBH+FeS1fkuEsSyI8MFIs=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrGreRCma8NmxSTkF00cLTx/h32sNausw1CvwJd
 c7O/QQfpO6JAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaxq3kQAKCRAEWL7uWMY5
 RvJrEACqo/qKXJTXQs3wz7cfOFW2tqvpdPxiJ/P8aGpnxVpO+ydVDv4vzXe4Jt8WAoEusYrmNQ3
 bpGBY/15xVXP15WqhlpQ4uhPxFSbKo2khzHfPa1QTabHZjY5LFWT+fX/khm1W8GzEdGHoUKsCsG
 N/Ps9QZztWiZkCG/e9RU5xZRQeSt6cq7g6azpK/ag4PdmUN4Ps9UjxBqoj136HJ6pM+q0IGCstt
 e9sFJzoBVW9yHopKMr/0a+/4hebNrLwdKZ7wmG0YN/P2I5NbUMAVpXHV4UXb+aY9lBdgut6jrmv
 Op/ohJaFu4HzwAT3+io4ptOpE50C/lY7qBjaxsWz7c7N55ZwI6NUpMOkB5NxLtVmJ9CIh96wqqb
 Ns49Pqt/lxnAP/N22oA6L/Zek+c8n4j9yAY539DMVB4oJNge7pivDDVFBrQ5QtogrR1LP0ChduZ
 FRAf6/AEl1y5sSowxWjWK6wEDuv+KUJupWY1zL+ZtIY8Y9lnv7lDKbfQB06Y7OPPds1Jjqhgtlp
 Q/LXJRlNnUVad7yhTAzUeVUOg2PZbsviC/ewLjEUJ5oQYUAna06s5Ho7mkRPc9e3wUJ5bMhtaGN
 PaVUQnbdjFdiDa+eQKzOFCq960lIpOiMojDMmbucvn1WyqbInHTe7nXrz9pWWba3KVsrEYu8jjp MFOm5mZkkQ3Yi3w==
X-Mailer: b4 0.14.3
Message-ID: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
Subject: [PATCH] rust: io: register: assert RegisterArrayLoc index bound in offset()
From: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Cc: Daniel Almeida <daniel.almeida@collabora.com>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	"=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, dri-devel@lists.freedesktop.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	driver-core@lists.linux.dev, llvm@lists.linux.dev, 
	Alice Ryhl <aliceryhl@google.com>
Content-Type: text/plain; charset="utf-8"

On 32-bit ARM with Rust 1.85.0 and CLIPPY=1, building Tyr with
CONFIG_DRM_TYR=y fails to link with an undefined reference to
rust_build_error in AddressSpaceManager::as_start_update().

    ld.lld: error: undefined symbol: rust_build_error
    >>> referenced by address_space.rs:0 (drivers/gpu/drm/tyr/mmu/address_space.rs:0)
    >>>               drivers/gpu/drm/tyr/tyr.o:(<tyr::mmu::address_space::AddressSpaceManager>::as_start_update) in archive vmlinux.a

In most other cases where bounds-checks have failed in this
manner, it was because the index came from the caller, so if the
function is not marked #[inline(always)] and doesn't get inlined, the
bounds check is not optimized out. But this isn't the case for
as_start_update(), as the relevant bounds check occurs within the
function, rather than in the caller.

For some reason, marking as_start_update() with #[inline(always)] seems
to fix it anyway, but as far as I can tell, this is a matter of ordering
of optimization passes and seems quite fragile.

However, a much more direct fix is to add the bounds information that
the compiler needs to optimize this out as an unchecked assertion. Thus,
add a call to assert_unchecked() to RegisterArrayLoc::offset().

Reported-by: Miguel Ojeda <ojeda@kernel.org>
Closes: https://lore.kernel.org/r/20261210082013.12462-1-ojeda@kernel.org
Fixes: 20ba6a1dbcb9 ("rust: io: add `register!` macro")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 rust/kernel/io/register.rs | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/rust/kernel/io/register.rs b/rust/kernel/io/register.rs
index 08129e20698d..ec76a0fc69bf 100644
--- a/rust/kernel/io/register.rs
+++ b/rust/kernel/io/register.rs
@@ -172,6 +172,10 @@ pub trait RegisterArray: Sized {
 }
 
 /// Location of an array register.
+///
+/// # Invariants
+///
+/// `self.0 < T::SIZE`.
 pub struct RegisterArrayLoc<T: RegisterArray>(usize, PhantomData<T>);
 
 impl<T: RegisterArray> RegisterArrayLoc<T> {
@@ -180,6 +184,7 @@ impl<T: RegisterArray> RegisterArrayLoc<T> {
     pub fn new(idx: usize) -> Self {
         build_assert!(idx < T::SIZE);
 
+        // INVARIANT: `idx < T::SIZE` is checked by `build_assert!` above.
         Self(idx, PhantomData)
     }
 
@@ -187,6 +192,7 @@ pub fn new(idx: usize) -> Self {
     #[inline(always)]
     pub fn try_new(idx: usize) -> Option<Self> {
         if idx < T::SIZE {
+            // INVARIANT: `idx < T::SIZE` was just checked above.
             Some(Self(idx, PhantomData))
         } else {
             None
@@ -209,6 +215,9 @@ impl<Base: ?Sized, T> IoLoc<Base, T> for RegisterArrayLoc<T>
 {
     #[inline(always)]
     fn offset(self) -> usize {
+        // SAFETY: By the type invariants, `self.0 < T::SIZE`.
+        unsafe { core::hint::assert_unchecked(self.0 < T::SIZE) };
+
         T::OFFSET + self.0 * T::STRIDE
     }
 }

---
base-commit: 34a06dc40a08a7e85cb1a4cb4325f197a43bc035
change-id: 20261210-tyr-arm32-build-fix-5e7d0cdc0d33

Best regards,
-- 
Alice Ryhl <aliceryhl@google.com>

