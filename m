Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796924344;
	b=It8nndbFPQUSy6CcZn+X6+MkxIHAb94z3sJQVQTLjlyEQQD4eyD1clo6Q5wJsdSiel8h
	 /PIao03BYQP1FvNq4WEpsbFERO4Zl6Aw6wevdPmfjD03g4vL/RA8zzdIbyw1kJ/93rGE1
	 Ahva1X6Naa7tq11NW1W7EliEMphLMi63cp7lMgmHvWxn3PJYLJMBg75xhGj2gHUrXS9jH
	 VNLGlbVSVMMsA8suTTbxQzMmwP5XcNZXFmivIPHepRpvhF3HORPwaNESRPZlZHrQ011UK
	 QLNOdewQSxDjn/qx4ohAE+SN3Wwx5+4UkqYbPJCV0VFwxub1JgZZ6ut3dkH4YPa36uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924344;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp;
	bh=L4OYBypeVzs1x5KKdILpVxeb4R1lMrfR1x1GaDeiAXI=;
	b=VuPj+vbUHY6l/JohxyAg3DmxQFiw0pdiqnh3Tkl5rOMGXqani+M3TKM2v4912OCM7UvU
	 DX7yBNozShH7BQkmInOAp1OdjHH+MuaS6q7cPmCdN0ce0jWvxNqxm2IyJOVQK0sQdDCyv
	 xQ74D3C1RJo/MENEShy+QjPuAxA0HuW6D032Yrqb6YAhaSSYpdz7mcJ8MJKKqU6R91tlj
	 r1ilhPqdfCdreFXtcf4FX77CDnUzXMReKJ4BCy+U96BEoiZCWxX/JbB5eB/HrGIFbQVVz
	 82Pevutgt9INL8mVomno2AHzENNt5nynAMTiDEW8NUufaOCH2B12oJmeBfP/cBxfRHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b="L/eF9qA3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A48B9606A31A;
	Thu, 10 Dec 2026 17:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A48B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=L/eF9qA3
ARC-Seal: i=1; a=rsa-sha256; t=1796924315; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=ijFSGmxfVGDcW6m5mvgE3allW2O+fDIjOkNrmpAt9KMKUvT62kqEacypsQ7yohZuonPm7KxDOfxfC5gcjc8vd8VxRGdQ8HS1a7RdVWmmEYDRLBTuQTxfsbzbKHa6iJlmaWsf5ImHb2Lm4BxmCV/robEqiimqffjoFac8DwRcTws=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796924315; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=L4OYBypeVzs1x5KKdILpVxeb4R1lMrfR1x1GaDeiAXI=; 
	b=Wf51aYGcbBq/G+s2rMRs8FQ6f0a+XgsFGoLL2PSEb7K/Gd3uoF62aqVqZ3yKi7q4I4DqnEYaXCKhR29FqBe9sOR6ZESL08Yx3uOoaIDwmiVL2yP7fV+myIGNKnHivjilmb0kFmXAhPVNZDDoxgSmePoeKIYRHEldfs31dqoe0pU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
	dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256; b=L/eF9qA3j345hcvMvZnYdUVoXgEUVrD9LG6mJI4JnASfhxJPNppTGz8p5J8cGpSk2MEv89feVPED4mj34+IXX3cI0L18sboWGDb/1gimESLqwyS3RJ8JkkUaoLb/d25YOxh0P1pFwnOBRZ6PIE36KkPKQrro/WgcieSajiNWCq8=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=L4OYBypeVzs1x5KKdILpVxeb4R1lMrfR1x1GaDeiAXI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796924313930542.8927015893585;
	Thu, 10 Dec 2026 09:38:33 -0800 (PST)
Date: Thu, 10 Dec 2026 10:38:33 -0700
From: Deborah Brouwer <deborah.brouwer@collabora.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
	llvm@lists.linux.dev
Subject: Re: [PATCH] rust: io: register: assert RegisterArrayLoc index bound
 in offset()
Message-ID: <axrjmbJRNXLSk_2d@um790>
References: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.908.91

On Thu, Dec 10, 2026 at 02:30:36PM +0000, Alice Ryhl wrote:
> On 32-bit ARM with Rust 1.85.0 and CLIPPY=1, building Tyr with
> CONFIG_DRM_TYR=y fails to link with an undefined reference to
> rust_build_error in AddressSpaceManager::as_start_update().
> 
>     ld.lld: error: undefined symbol: rust_build_error
>     >>> referenced by address_space.rs:0 (drivers/gpu/drm/tyr/mmu/address_space.rs:0)
>     >>>               drivers/gpu/drm/tyr/tyr.o:(<tyr::mmu::address_space::AddressSpaceManager>::as_start_update) in archive vmlinux.a
> 
> In most other cases where bounds-checks have failed in this
> manner, it was because the index came from the caller, so if the
> function is not marked #[inline(always)] and doesn't get inlined, the
> bounds check is not optimized out. But this isn't the case for
> as_start_update(), as the relevant bounds check occurs within the
> function, rather than in the caller.
> 
> For some reason, marking as_start_update() with #[inline(always)] seems
> to fix it anyway, but as far as I can tell, this is a matter of ordering
> of optimization passes and seems quite fragile.
> 
> However, a much more direct fix is to add the bounds information that
> the compiler needs to optimize this out as an unchecked assertion. Thus,
> add a call to assert_unchecked() to RegisterArrayLoc::offset().
> 
> Reported-by: Miguel Ojeda <ojeda@kernel.org>
> Closes: https://lore.kernel.org/r/20261210082013.12462-1-ojeda@kernel.org
> Fixes: 20ba6a1dbcb9 ("rust: io: add `register!` macro")
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>

I reproduced the build failure on ARM32 with Rust 1.85.1,
CONFIG_DRM_TYR=y and CLIPPY=1. Adding #[inline(always)] to as_start_update() did
fix the failure but it was fragile as you say because adding more inlining
on the other register writes actually made it worse. 

With this patch applied vmlinux builds successfully.

Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>

> ---
>  rust/kernel/io/register.rs | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/rust/kernel/io/register.rs b/rust/kernel/io/register.rs
> index 08129e20698d..ec76a0fc69bf 100644
> --- a/rust/kernel/io/register.rs
> +++ b/rust/kernel/io/register.rs
> @@ -172,6 +172,10 @@ pub trait RegisterArray: Sized {
>  }
>  
>  /// Location of an array register.
> +///
> +/// # Invariants
> +///
> +/// `self.0 < T::SIZE`.
>  pub struct RegisterArrayLoc<T: RegisterArray>(usize, PhantomData<T>);
>  
>  impl<T: RegisterArray> RegisterArrayLoc<T> {
> @@ -180,6 +184,7 @@ impl<T: RegisterArray> RegisterArrayLoc<T> {
>      pub fn new(idx: usize) -> Self {
>          build_assert!(idx < T::SIZE);
>  
> +        // INVARIANT: `idx < T::SIZE` is checked by `build_assert!` above.
>          Self(idx, PhantomData)
>      }
>  
> @@ -187,6 +192,7 @@ pub fn new(idx: usize) -> Self {
>      #[inline(always)]
>      pub fn try_new(idx: usize) -> Option<Self> {
>          if idx < T::SIZE {
> +            // INVARIANT: `idx < T::SIZE` was just checked above.
>              Some(Self(idx, PhantomData))
>          } else {
>              None
> @@ -209,6 +215,9 @@ impl<Base: ?Sized, T> IoLoc<Base, T> for RegisterArrayLoc<T>
>  {
>      #[inline(always)]
>      fn offset(self) -> usize {
> +        // SAFETY: By the type invariants, `self.0 < T::SIZE`.
> +        unsafe { core::hint::assert_unchecked(self.0 < T::SIZE) };
> +
>          T::OFFSET + self.0 * T::STRIDE
>      }
>  }
> 
> ---
> base-commit: 34a06dc40a08a7e85cb1a4cb4325f197a43bc035
> change-id: 20261210-tyr-arm32-build-fix-5e7d0cdc0d33
> 
> Best regards,
> -- 
> Alice Ryhl <aliceryhl@google.com>
> 
