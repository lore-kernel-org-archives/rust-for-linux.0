Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798368503;
	b=FaD9lmfKKsNHAH7qQRuUPFsia7N4F67Jw8v55Dnj9KwGcatowD6urOQVYOilxUPzbJOI
	 qeESB/noAoMPT+/ynXOvEEsWmb+xlhYSc4Pedwec3bZxGUagDV8oHFlDunq2WSbn0Mgni
	 k+NXQJFgLofewDHFdWZ6DhsFsGUlUQ4K65MtE8Kwr3EBAZbYkeWU2QGCezAIk0TM0hjxh
	 flf/I+fFpPTGgfu/85AHtaoSW5Gt71OrD34Jv/3P984DfGTv0MtkcMVynqtcmEoXCBQvZ
	 DYfjh+9N5z6p0xHAkaX56sLVzgKKfWcpifNuvQ6nphJ+SAKoI7CCFIG/izh+xnSObjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798368503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pN5nVKkv/BYv3903nrS5cGJEY4K9aSGTfTs4qYYI2fM=;
	b=YydiFAHFzQlwFEdvG04KzCD65ttzZ30M/hJMl46lWjqYaGrKhFu2ERSvukOHCGPfLSG2
	 PE5aNl6bdwTD+S+ejcj5Xq7eQ244A9hPxVhovV4yrmfWoL6MbKJH5uwEvm64D3aVo5hjV
	 +J297iHf7fL6UOVylwOjLWKyx4gY0ncdPq0YntUo+XF5Qnb39Y43Tj+x43g8cugtwfBMC
	 s3iKf7RMoMuV10ePAih5kFRAe2Q/W9G3Ck/PSebh/Vw6Q8HKIJtf6dHgDSFXFCuelVzqZ
	 56/GZFV06vT4W1R0dhydnR9/K+NxlRH3x1/WKAqN28ogjU+88xScef68korEq9YlhHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z47FRzEU;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9394606A31F
	for <rust-for-linux@vger.kernel.org>; Sun, 27 Dec 2026 10:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9394606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z47FRzEU
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6381422c88.1
        for <rust-for-linux@vger.kernel.org>; Sun, 27 Dec 2026 02:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798368502; x=1798973302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pN5nVKkv/BYv3903nrS5cGJEY4K9aSGTfTs4qYYI2fM=;
        b=z47FRzEU4soGCEHs2Xfy0Nk6EeBG5lJsCuVOBO2unSJO1NDQKYs2rdTZY4JQ1emFZs
         Hafmk3mHi0ZLJyQcN8+BLDvzsPHVgusXgU4qSYtCGXeLsO8gPZZPYyKyE0YiOxUjbspK
         dY70rJTPUFAVLG96OQ9aAaZJi1jIbdVuBSBryzhbWTV7l7y2NLR2lvMUJS6mE0q9uxxR
         OWg5zvsU0HrQOwxYql0yv828gfjG9MQPzLw+6TtCr7poM7OKiTiecB21wT6/cV19vj7T
         78MoMk5gu4uQg8R2vFYlGDMdDoD4APerlxr7R5cz++fzpp9d6LCmXRFMY4UV7yeSkKkT
         Kp2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798368502; x=1798973302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pN5nVKkv/BYv3903nrS5cGJEY4K9aSGTfTs4qYYI2fM=;
        b=fdmW9IszVGI29OhK2J9U13x2GeKfNotC/y3Q6j7Vgj24ihmx7J/EGVplzrP3qskgl2
         pGtmbvA/xkIwYH9j5dg1Lgy7vDY0djGB0jqBfAfsUB3QNbIHiUOAAVRbOI/PNI/rTjjt
         Ib6PkXawEnHlwqMDAfxbv5E6fjmzfpRFL/NH4HO5txTUHSUeVojxtdhuuJaG37iGZG/F
         S73ial3007cNBFvKswiPh8+k/Bayo+S3r1qSP+oPNFg7zhd/GhbYL4ZgmlXS3yBMd9yU
         Yc1jcUcxQJ+sgWxrrBjANU3mBJaMoFIqXd6Us6CGRPXGxh/q0cltzUu7W+ee0XTIVkJr
         MKgg==
X-Forwarded-Encrypted: i=1; AL+hErE/lgXrhmuWh1eQ9SpOQmpmo+ndUU3ZiZYcGWcbt/SMxRitKJ/44pamapeN4CYkmFAEI3DmVnUc7fexKv1Zog==@vger.kernel.org
X-Gm-Message-State: AB4q+uHB5ZD9U5N/YH8WmSDNsmxKjVSzx5N8nYkPFV6qkgfIJqlvFsm1
	ahZ8qziLT+Wr97ZYg9oAcTkI+fbp9PKswQwGd+HWh6hMdobjPSE1nUFP
X-Gm-Gg: AZFdTZfUo4j+uq6vVTG8uEO3BYXOxYliYUrPJt/QcZDeE4ndtp20ETUNWLVEYUribfL
	YLyxRKk9GWcUfEqHL/ltYQ/2ius3qOxndfkOawb0w0yEcKHD5FaeazMu6bETnDC6jkDMmH9XXeU
	x0xAGaTr4lhAVq528v0CvVLijrQJfhvQLGP3c7ls+WYoJ+osR4VYCX/5ami7mROhV8e+qq32pXD
	q/252DjYAhbVSPK5va8XfFtRiH5MM0er69qf9FFnbz71L+YdRH24d33XJaf5T3pPdNwL0kwgA6K
	ENhssWE8QMtwzZg235gofcPDxrGGDiWDyHZIUr7PS8a2vZVz7BGPU4tCI4Z5z6xNitKV5t9cGl0
	nDFqRyk/fRNb2w3i/5FuNFyHeFkHsqOAwPhbCHJBQgnOgB6gQBQxgWIqps9JwxG2d7/57uwTzCu
	Xi5jLuefnVbnMB01cgaFpTy0gxIV7UY6l3BNjVup7nqsU9FOJKGUs1rCqhmZPmbj+BM+q30REWI
	8XqTWR9+S8IQJpdUtCnBVx8t2++jYLKo1F2jWj25bYkRk7IiTZsnuU8dsqurrK1QmrexIo1lrdo
	Rm+RYpwHbjUPwC2eygOQeBMZKniQePhzzfXJbdMC2k0dgDTdkCW4CE1Cn3z1RbVvC+bs0VTX+A8
	lP8xHdsW6JpA2bREtk8lvhjpy+jB9lxTOkXABU3UmA0ai4WFdMytl1N+F/0Y05yWS
X-Received: by 2002:a05:7300:4351:b0:386:a70b:75dc with SMTP id 5a478bee46e88-38b1822e6d3mr27239461eec.11.1798368501255;
        Sun, 27 Dec 2026 02:48:21 -0800 (PST)
Received: from gmail.com ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm32115470eec.11.2026.12.27.02.48.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:48:20 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: Philipp Stanner <phasta@kernel.org>
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Matthew Brost <matthew.brost@intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Lyude Paul <lyude@redhat.com>,
	"Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	rust-for-linux@vger.kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	rcu@vger.kernel.org
Subject: Re: [PATCH v4 1/9] rust: rcu: Add RcuState
Date: Sun, 27 Dec 2026 18:47:57 +0800
Message-ID: <20261227104805.3325220-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222101534.620641-3-phasta@kernel.org>
References: 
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

On Tue, 22 Dec 2026 11:15:27 +0100 Philipp Stanner <phasta@kernel.org> wrote:

> Currently, Rust's RCU abstractions only provide a full
> synchronize_rcu(). Many users, however, only want to wait for one grace
> period if a specific grace period has not already passed.
> 
> Add RcuState, an object identifying a grace period, and implement a
> method to conditionally synchronize for that grace period.
> 
> Signed-off-by: Philipp Stanner <phasta@kernel.org>
> Suggested-by: Gary Guo <gary@garyguo.net>
> Acked-by: Gary Guo <gary@garyguo.net>
> ---
>  rust/helpers/rcu.c      |  5 +++++
>  rust/kernel/sync/rcu.rs | 37 +++++++++++++++++++++++++++++++++++++
>  2 files changed, 42 insertions(+)
> 
> diff --git a/rust/helpers/rcu.c b/rust/helpers/rcu.c
> index 481274c05857..570ee76b7247 100644
> --- a/rust/helpers/rcu.c
> +++ b/rust/helpers/rcu.c
> @@ -11,3 +11,8 @@ __rust_helper void rust_helper_rcu_read_unlock(void)
>  {
>  	rcu_read_unlock();
>  }
> +
> +__rust_helper void rust_helper_cond_synchronize_rcu(unsigned long cookie)
> +{
> +	cond_synchronize_rcu(cookie);
> +}
> diff --git a/rust/kernel/sync/rcu.rs b/rust/kernel/sync/rcu.rs
> index 0daa1ac87d81..ca1bd6e1d6db 100644
> --- a/rust/kernel/sync/rcu.rs
> +++ b/rust/kernel/sync/rcu.rs
> @@ -86,3 +86,40 @@ pub fn synchronize_rcu() {
>      // SAFETY: `synchronize_rcu()` is always safe to be called from process context.
>      unsafe { bindings::synchronize_rcu() };
>  }
> +
> +/// An RCU grace period snapshot.
> +///
> +/// Useful for waiting for said grace period if necessary. If you just drop this
> +/// object, nothing happens.
> +#[derive(Copy, Clone)]
> +pub struct RcuState(usize);
> +
> +impl RcuState {
> +    /// Create a new RcuState. It stores an identifier of the current grace
> +    /// period so that you can later wait on it.


A reader could start after the current GP started but before
new().  That GP needn't wait for this reader, but
cond_synchronize() has to.

I like Gary's wording from v2 [1] here.

    /// Snapshot current RCU state.

I'd also drop "said grace period" from the comment above
RcuState.

Thanks,
Kunwu

[1] https://lore.kernel.org/all/DN4G16NA0JJF.QCQBZ2S4U1GZ@garyguo.net/


> +    #[inline]
> +    pub fn new() -> Self {
> +        // SAFETY: `get_state_synchronize_rcu()` is always safe to be called.
> +        let cookie: usize = unsafe { bindings::get_state_synchronize_rcu() };
> +
> +        Self(cookie)
> +    }
> +
> +    /// Make sure that a full RCU grace period has passed since this RcuState
> +    /// was created.
> +    ///
> +    /// Executes a [`synchronize_rcu()`] if that's not the case. Thus, you must
> +    /// not call this in atomic context.
> +    #[inline]

> +        // SAFETY: This is the right cookie. The function runs in process context.
> +        unsafe { bindings::cond_synchronize_rcu(self.0) };
> +    }
> +}
> +
> +impl Default for RcuState {
> +    #[inline]
> +    fn default() -> Self {
> +        Self::new()
> +    }
> +}
> -- 
> 2.56.0
> 
> 

