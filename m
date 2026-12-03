Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269697;
	b=fge2CYXy1mT8ccFUSjB1etsqfF0AvRxScr/BtcRMV1R6VVRdvFTPbEM/VtKcBfW13nOp
	 bhj8jki0WCAZaEjJdPAcLQdUhIQASM7brx2CXLz5cGi0Xz03LlefirrIPYHjZz3D5K8U3
	 0CSy+rDG0iNRT0qytmLmJwhLoP7QUPYHaUc7FbpVWwo59djS6bs3igWD3SQohUeT+k82f
	 AufFrwAeoc+CyutkqyvWGszTufN/FX7rz+CBvi4diHNjUUQ0hA4VN0SLwkP0hTQ/R3I9Q
	 1vbDaWkbCJhrX4VqVY61C9T3I0tuuyHB9b3eteRQeRr/1v2sGju7g4SpfOghi82+NsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kmPWFBoiK3tZDn0ebeS4tK2g8ICNSxSUBs7D2bNMNV0=;
	b=owatWVECNfJQbUsxX1ewZCHQtnyf3zp03rncH/shib6l+HZzXvETTbcgbdfMDgyyHvys
	 M7s49GTxSeCeYZvyIH4pzlOHIT6uXFhfUkYvbLPfINSRhkroEyYV/TEEL/wQ1SsdfPkm7
	 WI2hEGUe+81rpYTeijc73AVFR675pVXaJOiTrpBu3N2TVAfDIU1w/8BziYHor1Vqb7MX0
	 daOtKf+iRVcF3XaCw5anxKgohzs7lf3b1gUBO4rgcXR/ssiIc4CA3gZ5Id08IQlp6rbDA
	 O4rRxqmSxlhN7I8UMQZIZ+Xw/1W1YMHkFEe0zLSyhaMd8fq+o0pR2ZPV6gBLfh/VIJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2OJaMrC;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F064606A32C
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 03:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F064606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X2OJaMrC
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f01f296937so104508065ad.3
        for <rust-for-linux@vger.kernel.org>; Wed, 02 Dec 2026 19:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269695; x=1796874495; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kmPWFBoiK3tZDn0ebeS4tK2g8ICNSxSUBs7D2bNMNV0=;
        b=X2OJaMrCBC0Z/qJCrNRxim16vVGlpZ81D4R3l6kxe51ymqb6geWLhWr3dEGseNs0Mv
         udiPxZghgpUel3MlV6BBwQSXcZFoLcQ666i4Imu0DgNDt1MnONV0OopErrmcJ48RGWX6
         MNhE2Ks/HHZ+Hp7QAiJUo1BFHKCTuY8lfBBq1EiZ1t/GyDhG1F7V0fEcA5KnmaLB5hU8
         NdmQKenUmKMpE2nNlEaufyMtVlQrCNG+Ma2UKDyiJzIzYmbes2liuF0qNTCBzT0/1ZVT
         DfvxT6/t0dW04aQRt+5t385YHqiP8RMHj8ZhLioG/sub1jFUX/v9ICbTomZw5iQLcbFD
         J7Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269695; x=1796874495;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kmPWFBoiK3tZDn0ebeS4tK2g8ICNSxSUBs7D2bNMNV0=;
        b=Xijbg0+ogy8CLxkdOlwoi3Ix/7iWHSey7o5CEyfzf3xq8OmorzQp+N/k1z8m/LkEnN
         CbRRj6XSsjSgs711eJveQLrj3Kvg5Yk0vB5od+qvYZ74+OOFoxE4Bw4j1f0WV67XL/kK
         iHP8qvsYxsSP9VsH62pEqSjnpkCzUC1LKb9mL4N+AtBpuLpeqJXiJDJ6wUMjUQzEQ92H
         38EUuGC8qF4hr5tBS3l6N8jbAYlAvk8Z/x86LsYP2bJLPiDoUOFDY3hxIEdI2rj5B924
         gRO/k7DnyaB+txeg5O3S/e/Eq1vfIK/DjvzBmi4t/P37EwMu3KaR7xslkJntqR3d/U/c
         bvVg==
X-Forwarded-Encrypted: i=1; AL+hErES9VIGwgDEULpZwrBa1THe3GHP2Sh4/j2fLcWSVI/0qQ9A27mp0g8jXNfB2pQRamqhO2JXzOkvZur868mFug==@vger.kernel.org
X-Gm-Message-State: APuU4Z9RW6F6Zfk9zzmw1Oz2Z0TwJUCd+FMwWnx71d2BrFrVNifv43FQ
	bvsQlAxFWnspGh0UqTTVXHbWugR1Ed4vuvTxqIFrWWiGCk+pEo/CEPn1
X-Gm-Gg: AZFdTZedF+uxOhKnk4tniSkF4Sza6i3mVTQ9TTeCVjOmcqXdfw/t4aaPQcA0wMYpiTp
	GEwDEXRI1j/DryqskwL4TmXe0pI9wyFCNG1djfIN4W4mfgwTtMKbxSkLK9zSkeqOB2od0QIobHj
	2rDeJBR85cyZDXWNKyrc6+KRpICiX+P4LooY/CW7hhiVKMyq4Onbq5mAohHSpEdjpxDpE6ZQD7D
	ORzowZ6aKoNwS7cCcR7kToBKNCJLFeCyevR33LoCYMwvndbCXYAApTkL40JgUU/cbKqr9mTFLzQ
	CPCIuApvrXkGgW3LN3ly2/2CZtcgzi9lTJ9iagUlkxjVqmE2O4rleujpUnwjcANGoyCtPtNQd29
	d0Cps1PIhDiy/Z3hgfN3dh9AjIe5t++zc6yKgaVt0LCSHvcCqHC9NNKxhZa+qaz8eqoJA7cf5NA
	OVAskybPd94NNjl0413uMpABnXtzfje4VcxSAzdrbaUFdN9tJFN/4t78Ev/ldY+gMWgt7jn6ZTX
	FDga10OwubknSv7kSQDwM3HwwvKZEXk3YR/tXwPHIKFPQUJpHCrNFEBV4XUAYJsNzL5inERokk9
	KTNinBZIKlu9Tjd1mPMbFOcsE5YlWw6L7JgR+3nfVSMqCo+Jb8fDz9D5qQQh7CRcS8Etb18Y36r
	g
X-Received: by 2002:a17:903:2308:b0:2f1:950d:f7df with SMTP id d9443c01a7336-2f1950dff25mr11902875ad.1.1796269695239;
        Wed, 02 Dec 2026 19:48:15 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com ([122.161.48.149])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0c1430b9bsm155020705ad.0.2026.12.02.19.48.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:48:14 -0800 (PST)
Date: Thu, 3 Dec 2026 09:18:05 +0530
From: Mukesh Kumar Chaurasiya <mkchauras@gmail.com>
To: FUJITA Tomonori <tomo@flapping.org>
Cc: ojeda@kernel.org, a.hindborg@kernel.org, acourbot@nvidia.com, 
	aliceryhl@google.com, bjorn3_gh@protonmail.com, boqun@kernel.org, chleroy@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	linkmauve@linkmauve.fr, linuxppc-dev@lists.ozlabs.org, lossin@kernel.org, 
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, ritesh.list@gmail.com, 
	sshegde@linux.ibm.com, tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	rust-for-linux@vger.kernel.org, FUJITA Tomonori <fujita.tomonori@gmail.com>, 
	stable@vger.kernel.org
Subject: Re: [PATCH v1] rust: bug: use the WARN_ON() helper on powerpc
Message-ID: <axDlwxgajnVZkk3X@li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com>
References: <20261202044915.1463133-1-tomo@flapping.org>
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
In-Reply-To: <20261202044915.1463133-1-tomo@flapping.org>

On Wed, Dec 02, 2026 at 01:49:15PM +0900, FUJITA Tomonori wrote:
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
> 
> Commit 73b741adb264 ("rust: Add PowerPC support") allows CONFIG_RUST=y
> on powerpc. But powerpc does not define ARCH_WARN_ASM and
> ARCH_WARN_REACHABLE, which warn_on! needs, so the build fails:
> 
>   error: no rules expected `ARCH_WARN_ASM`
>      --> rust/kernel/generated_arch_warn_asm.rs:1:28
> 
> Until commit 59cf3a5bda61 ("rust: sync: add SRCU abstraction") added
> a user in the kernel crate, only binder used warn_on!, so the default
> build worked. Now every powerpc build with CONFIG_RUST=y fails.
> 
> Use the WARN_ON() helper on powerpc, as LoongArch and ARM already do.
> 
> Fixes: 73b741adb264 ("rust: Add PowerPC support")
> Cc: stable@vger.kernel.org
> Reported-by: Link Mauve <linkmauve@linkmauve.fr>
> Closes: https://lore.kernel.org/all/as08wgiYOGOx5Jzo@desktop/
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> ---
> A patch that adds ARCH_WARN_ASM for powerpc was posted [1], but
> it has not been merged yet. This patch makes the build work until then.
> 
> [1] https://lore.kernel.org/all/20260922054311.906816-1-mkchauras@gmail.com/
> 
This has been picked up for next release. 

Regards,
Mukesh
>  rust/kernel/bug.rs | 18 +++++++++++++++---
>  1 file changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
> index 3b40b0bd37b5..4e4e370237f7 100644
> --- a/rust/kernel/bug.rs
> +++ b/rust/kernel/bug.rs
> @@ -9,7 +9,13 @@
>  #[macro_export]
>  #[doc(hidden)]
>  #[cfg(not(testlib))]
> -#[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG_ARM)))]
> +#[cfg(all(
> +    CONFIG_BUG,
> +    not(CONFIG_UML),
> +    not(CONFIG_LOONGARCH),
> +    not(CONFIG_ARM),
> +    not(CONFIG_PPC)
> +))]
>  #[cfg(CONFIG_DEBUG_BUGVERBOSE)]
>  macro_rules! warn_flags {
>      ($file:expr, $flags:expr) => {
> @@ -49,7 +55,13 @@ macro_rules! warn_flags {
>  #[macro_export]
>  #[doc(hidden)]
>  #[cfg(not(testlib))]
> -#[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG_ARM)))]
> +#[cfg(all(
> +    CONFIG_BUG,
> +    not(CONFIG_UML),
> +    not(CONFIG_LOONGARCH),
> +    not(CONFIG_ARM),
> +    not(CONFIG_PPC)
> +))]
>  #[cfg(not(CONFIG_DEBUG_BUGVERBOSE))]
>  macro_rules! warn_flags {
>      ($file:expr, $flags:expr) => {
> @@ -106,7 +118,7 @@ macro_rules! warn_flags {
>  #[macro_export]
>  #[doc(hidden)]
>  #[cfg(not(testlib))]
> -#[cfg(all(CONFIG_BUG, any(CONFIG_LOONGARCH, CONFIG_ARM)))]
> +#[cfg(all(CONFIG_BUG, any(CONFIG_LOONGARCH, CONFIG_ARM, CONFIG_PPC)))]
>  macro_rules! warn_flags {
>      ($file:expr, $flags:expr) => {
>          if false {
> 
> base-commit: 82d8023ec40420ed61d7a96a173ef862741f1753
> -- 
> 2.43.0
> 
