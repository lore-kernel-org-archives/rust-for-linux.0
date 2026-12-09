Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815208;
	b=bjViW+mHiwylVyOJ01osWhFh6EgatgpC0NfchwuyIW8bpx3EEpKfFSXSHrVUrosD77Ig
	 7XfaC/Zv4y/USbpK/5UmQLkSF60XsL1bRqNlINm/ucbg67+pbH5e4qP0AjEekX7Te9LEk
	 RI8K7TcUfPgLOcugO2nFReJneIHI2FA9hr+cgH9RK3kg500AhcKYrn0kPB+P91x0l+NLx
	 H/NiHKFMjAERWKPRlG+zX/CfG5h+2emn74SxYK6F1x7OdpOK0KlunVV8XV7A4C5Pw/uVW
	 iwx91CQm/YchCf/ovsG16VkaTyi6R5xzbfGRisGQEZt4fFnPmxNdjubdhMFwxlPe2Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=h6uLUo72KdTSsxJZFJN1n3UA+FnXVx0XVbe+DXTOpBE=;
	b=ncvZFFMXEGoHuKJOglJ6/vqVxiWDGNrjEHqUTZ78dk8WtucBu/1CUn8pCrMTBW1t8lUn
	 EyTpMlFxAM6hyzcTTSuhnBRAuDNvleK5NuX75cDJIlT/zQG38Kfo0ObNxblc9ywxWBMQT
	 z2U8bLjGjP6WJNKTt0kJESVHSZ09Bz8ljNlY7w4057nuMtbPntqBmoBR8WHqAOgbYdYE0
	 qsZr8uDl0ucLs852YF3HO8qdTppwcJxd7/yftPIsSzUSS1tOQTgTbZew/gaVnZsXWBciM
	 5KC9hGrCSY0WvMbgScSnEik27IPrJkHpK5l4fAiTT5+pfr/GFIKsEyG+oZOWbjuhFdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fz7wgspj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC4C606A689
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 11:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fz7wgspj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CF021F0092B;
	Wed,  9 Dec 2026 11:20:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796815208;
	bh=h6uLUo72KdTSsxJZFJN1n3UA+FnXVx0XVbe+DXTOpBE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fz7wgspjX93di3URlruXmVzj77wH7UDbFp2kqQTi8BAe0upCX7ALKIDSU+C2Y5yI8
	 SDTfUsXf675xKHu9XSgBA3FukVgYLm1Rtn7bagxWWlQNTqmKdbAyMWNsaW9Ibp3jnq
	 wLrq5v2LE6S+KRGzAcbf6SIvRjO/ByYb2QINZ4TOBBKj3HvW+4p8Zvpbt5+xOXa8/k
	 8Vtuol7nxwkAPAwIsroaeSo9i5Py+d+S7T7izrhmgsWWyMOtDnMwRHVsVW61e+3hgM
	 dVRcZQLvFDZxmU0QyXTCfJqUDjzHm9sqN7FWhyIRzEWFsxThxGHyRIGksTgD1K0zIW
	 waDkA7RVXUDww==
From: Miguel Ojeda <ojeda@kernel.org>
To: tomo@flapping.org
Cc: a.hindborg@kernel.org,
	acourbot@nvidia.com,
	aliceryhl@google.com,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	fujita.tomonori@gmail.com,
	gary@garyguo.net,
	jpoimboe@kernel.org,
	lossin@kernel.org,
	ojeda@kernel.org,
	rust-for-linux@vger.kernel.org,
	tamird@kernel.org,
	tmgross@umich.edu,
	work@onurozkan.dev
Subject: Re: [PATCH v5] rust: compiler_builtins: Fix silent trap in prohibited intrinsics
Date: Wed,  9 Dec 2026 12:19:57 +0100
Message-ID: <20261209111957.15731-1-ojeda@kernel.org>
In-Reply-To: <20261104231007.1240323-1-tomo@flapping.org>
References: <20261104231007.1240323-1-tomo@flapping.org>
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

On Thu, 05 Nov 2026 08:10:07 +0900 FUJITA Tomonori <tomo@flapping.org> wrote:
>
> Move the stubs to a new small crate, core_builtins, where panic!() works
> as usual. Add the name of each stub to the panic message, so the stubs
> are no longer merged:

Looks fine -- I will need to add a diff like this which adds the crate
to `rustdoc` and `rust-anaylzer` (and the `<...>`s avoid a warning):

    diff --git a/rust/Makefile b/rust/Makefile
    index a2750a816767..a777e7a2a43d 100644
    --- a/rust/Makefile
    +++ b/rust/Makefile
    @@ -194,7 +194,8 @@ quiet_cmd_rustdoc = RUSTDOC $(if $(rustdoc_host),H, ) $<
     # command-like flags to solve the issue. Meanwhile, we use the non-custom case
     # and then retouch the generated files.
     rustdoc: rustdoc-core rustdoc-macros rustdoc-compiler_builtins \
    -    rustdoc-kernel rustdoc-pin_init rustdoc-zerocopy rustdoc-zerocopy_derive
    +    rustdoc-core_builtins rustdoc-kernel rustdoc-pin_init rustdoc-zerocopy \
    +    rustdoc-zerocopy_derive
        $(Q)grep -Ehro '<a href="srctree/([^"]+)"' $(rustdoc_output) | \
                cut -d'"' -f2 | cut -d/ -f2- | while read f; do \
                        if [ ! -e "$(srctree)/$$f" ]; then \
    @@ -252,6 +253,10 @@ rustdoc-compiler_builtins: private is-kernel-object := y
     rustdoc-compiler_builtins: $(src)/compiler_builtins.rs rustdoc-core FORCE
        +$(call if_changed,rustdoc)

    +rustdoc-core_builtins: private is-kernel-object := y
    +rustdoc-core_builtins: $(src)/core_builtins.rs rustdoc-core FORCE
    +   +$(call if_changed,rustdoc)
    +
     rustdoc-zerocopy: private rustc_target_envs := $(zerocopy-envs)
     rustdoc-zerocopy: private is-kernel-object := y
     rustdoc-zerocopy: private rustc_target_flags = $(zerocopy-flags) \
    diff --git a/rust/core_builtins.rs b/rust/core_builtins.rs
    index 4ca92e69a7f3..5eaabff87601 100644
    --- a/rust/core_builtins.rs
    +++ b/rust/core_builtins.rs
    @@ -12,8 +12,8 @@
     //! The stubs are here and not in `compiler_builtins`, because the compiler
     //! would otherwise decide to convert calls to [`panic!`] into
     //! `core::intrinsics::abort`, i.e. a trap that would print no message -- please
    -//! see https://github.com/rust-lang/rust/pull/122580 and
    -//! https://github.com/rust-lang/rust/issues/165399.
    +//! see <https://github.com/rust-lang/rust/pull/122580> and
    +//! <https://github.com/rust-lang/rust/issues/165399>.
     //!
     //! The stubs are weakened in `rust/Makefile`. Otherwise, when `objtool` checks
     //! `vmlinux.o` (e.g. with `CONFIG_X86_KERNEL_IBT`), it finds that the stubs do
    diff --git a/scripts/generate_rust_analyzer.py b/scripts/generate_rust_analyzer.py
    index dc1219736f77..5ec486d8e700 100755
    --- a/scripts/generate_rust_analyzer.py
    +++ b/scripts/generate_rust_analyzer.py
    @@ -227,6 +227,12 @@ def generate_crates(
             [core],
         )

    +    append_crate(
    +        "core_builtins",
    +        srctree / "rust" / "core_builtins.rs",
    +        [core, compiler_builtins],
    +    )
    +
         proc_macro2 = append_crate(
             "proc_macro2",
             srctree / "rust" / "proc-macro2" / "lib.rs",

I would also add a note to the commit message saying that, since commit
73bdf8773de4 ("kbuild: rust: disable function merging unconditionally"),
the stubs are not merged anymore.

Does that sound OK?

Thanks!

Cheers,
Miguel
