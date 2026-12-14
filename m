Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290538;
	b=vbqs8keG7vYmsIpu4hsfyVSUmG1MSJow4JfYF2fZp+GaEaSYA3SzK0KhSBtlLLmHwoYO
	 7XkUL4zC4JpqsOWcjKRdlPtDPyQ4wkkVhjcfSl+7wRRGXkHUzfyLpcSETsWtWpyfKLch8
	 yJcNmf+PfSYxnP4Qkg7XsUz/8wWG50xHVpxyBYaEwqPWvtWH97JO7lgPMhthreOgXYvlD
	 eEBxY2hRghzXyKInjwu9nyA6orxvSNQE0SOD7Zd9YsT7aLShaa6nF+6Z+wDuQppI6HIQU
	 RNWbvqEREfPA2JfQpZu0IWAddN7sRsLlvjhO3/I2zlHhJIhcrgwToxVlWS0wQ1y35zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290538;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WVzUIbVjPconf6Nfa1yAWRBxYVFKL3XK+FJJRqHepOY=;
	b=UZoPc48RTMeZqz/Wq+s6NHys0v6l2yp++llZtgaxkREnRFteZevKI4PPOquB1j9eWyxn
	 0zrUM6lbHMb49Tn7QdQU/lfnzgvg2ltnp/JuCw3gMn9199Eq13Z3smNARhy8QavDsSxW/
	 veybXm2mTt66SBa9kG/b4tlZID4sPqPlgI24rzAyS9N9LW8S85/k/CFbEIisAYAwMYtWr
	 An3bUBqr69iHtR2uadM/XM4EB/MsHDi4WXMOezOP1pzdPMPXdnTKJYt56uAscueCWrLTw
	 BpVawZeirUu0G0h+FpVxn1q+vhoy3n+BffoDg7msBmB1NPBfmvI8oi4pgRAoegera1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=2DLn+MEp;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UuBexWBj;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328E4606A31D
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 23:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 328E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm3 header.b=2DLn+MEp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UuBexWBj
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 50FA1EC0393
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 18:22:17 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 18:22:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1797290536; x=1797376936; bh=WVzUIbVjPconf6Nfa1yAW
	RBxYVFKL3XK+FJJRqHepOY=; b=2DLn+MEpPxglP0Rvfq4hjGRdNXYHBP6rqY6R2
	/YXa95Bv5XhuFlN16u0/9TtoHwmf1cQxAKVQFsbNCM3UqOfJ3WqdjNU5JSyXtLj9
	IbG8NZxkrB6CZlHzdMdduSYcd6cKWkkJhQ63eyDABF/cBm7EGJaUiY6g3MRZ1Df1
	dtdbd6VyAP12kHvdq94R9CI6In06Rmm5MF8Y3zUsQXFNPtbhev+5laNo3axZoSwF
	FRcXFDkEYYEm4DNCPOCby8ylSdQqx95p8ZXYRnt30MAqJKRfJ42+JTA19MIrUmcV
	O4RBztqY2B9EOYR6xrBBMgXw6UITx3fBQ1SOnMlf4aPQaz93g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797290536; x=1797376936; bh=WVzUIbVjPconf6Nfa1yAWRBxYVFKL3XK+FJ
	JRqHepOY=; b=UuBexWBjaeM8krgVG4UBCJzNoa93BVhE3lnFpFjC7R2DvNuNohF
	VLX1vhb26gdQxKBrOBosduXmt8Ml7iiyYJMoFsD8ND2wxJe5qlTH1kvwaZek72l7
	CfRyHFGZ7WXHio+Sa2Ow8FBrGgPIGHjAOB+iqWdALzUhcqfnaCZk00MS4DUxdQy/
	OmW/6IcK6zMSnDD3lMgehOehZl+WbT7q6ph+9wogZhGvaK9qf0wBP4yoqolGD9m4
	Y+E5xTOlV2MneMQnN21x1br7H4mwCtTdmuMClZeoKgDqZFycbA0CJKCB2k7L7zeu
	Zb3UqA9rixDc+tvCgLlt7EouuT+z4rF7nmQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797290536; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:Q/TXxZpg1u10sJLaGfxfd2U4kC8C4JaHx6ebIWII+xfjg8q
	RrL+m1DONrFCAMCF3KegFFYW1CSOjOmoNhO8f6BLPVY5aZPrZt8i5mB32p6QIwF7
	LL7PSVBiYvzlMT6OknE/XaTlfdFFjwGx6dBD6eUxrDpiFAJJt3lkkuxLERHTIcXP
	mBs8lhXNr3ia/g+HWNPNB4Trc0yY4PMmTFEDZfAf/myxqJKelWQtlRceYnlmyXJO
	cd3cFfNY+AUqfOJryyzKo9sq0MTiJRqEwTkCZtBxnA32cEQKNpWmfCYea8vW9fbJ
	K2vYbaz4qKW+c1m9HxRu49WIxjiZXFoxBFVpebQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:qiyC8AobDVwWTDlVZ88fR5g3kvuYFqOphDYF47osLkA=:VH+lNw7Qd0PC6wuUsSrtA3OM15FbAb2DKZJQXDg3aRk=;
X-ME-Sender: <xms:KHogazVtFq6R_ih7pnZOFPRZFRkr2f4lOFkYkdOaAwA90mWQX9QcIA>
    <xme:KHoga3dsicSO8BaS9X8T4rd7L9c6KkXLS1AcxQ5gZxsjJRu61j7eS-5NsDBmCBMYo
    CQxvS79oOYEeAsDjYi4oClpE7yTJxMc8gZN0qDu4fejtzRA40QNRw54>
X-ME-Received: <xmr:KHoga67_vV4Z5Go_jvyfN-cTvVRnSxlengcL3NO5TdNpo3a89ZO-ZiO47wgZMuhmy-RFxvarPhsB8fHHuck>
X-ME-Proxy-Cause: dmFkZTGXACuX8/v4qN/Mu10dkQLtQimQD5fyk2zba9Cejhyk+HKZHzFF4VdwdjoXrDaHnh
    foQGO7JZehwV5i3i55iBEiWnrI7vOF7/cIsamjxPPgVtfsFw5t51RzzFCvZ6rqpwmlWNhJ
    A1lwEAv30fZwtp1WDH43WOeoAjssGvN5/FeyGqhUa671pn7fOrjRlWLtdMtqJ1BGjhz1Ai
    zBj9KASvhjeiqdxzo4r1BT+k/JLeKelA7byEHMsuGYaugLqucLwoZt+qpOyHZmxoirKvc/
    rQbcfDwUiVgHzgm8HBFalIp2YLsOnJuWXDaKf5rG+nKpQuOIY8Vq8NC2nImEaMBKx4Upe8
    DwDhpBZiUEBo1z7zJHsxG1P9cxe66W8+9TgFjkLuRG9bdRGt6xQx3XIDNP0dMLnFJiZPHe
    se5ZzpsNAVKjPksNQATazTB+vtV6Ej4hiiQIduQtzJlMWZbj/RGhvhNZqXQrOVoC/UxSfv
    nSKvH6oqskzqC+9n/yAJLjj/b/YYbmCYzyeFR7jeVbuzkL8RzC/xa5PHSXpgz+pU1Xilkg
    McF4zmzkyMvJN3D9fRvgaj280w4YNEWeaeSTvCd7hNRzkyjeP2kVVDDr197p8T/Nc5bZld
    fhLu4ZiyMwVV7aYJjmA46gtUXxWeYUlwlZBFu0GMTUdePHZNZmqi90spbQ0Q
X-ME-Proxy: <xmx:KHogayQbd_bjOxMsqzzmBGZHWCvRfN6KKva50bXK6XqVWeYxfDO4Nw>
    <xmx:KHoga1eftKuVwnzNMrhGiZDrUFc2XdJdnox4EwPKWnAa1ef3zs_CQg>
    <xmx:KHoga6SYn3narGXPVso0RY51g4nqjMHkC5wSUs8daJChlbqLgAEZdg>
    <xmx:KHoga2N3ESWGSJBYpzJaJw3IiwQnN98e6ZIBumO4jDZ1iWmc6anRDw>
    <xmx:KHoga0xKOGenBWdFZPUeZ_EmjW1dauOsnvbOorFdrQyQEAOFGEI1FFIz>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 18:22:12 -0500 (EST)
From: FUJITA Tomonori <tomo@flapping.org>
To: a.hindborg@kernel.org,
	ojeda@kernel.org
Cc: acourbot@nvidia.com,
	aliceryhl@google.com,
	anna-maria@linutronix.de,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	frederic@kernel.org,
	gary@garyguo.net,
	jstultz@google.com,
	lossin@kernel.org,
	lyude@redhat.com,
	sboyd@kernel.org,
	tamird@kernel.org,
	tglx@kernel.org,
	tmgross@umich.edu,
	work@onurozkan.dev,
	rust-for-linux@vger.kernel.org,
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Subject: [PATCH v1] rust: time: fix function name in Tai::ktime_get() SAFETY comment
Date: Tue, 15 Dec 2026 08:22:04 +0900
Message-ID: <20261214232204.1214569-1-tomo@flapping.org>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

From: FUJITA Tomonori <fujita.tomonori@gmail.com>

The SAFETY comment in Tai::ktime_get() names ktime_get_tai(), but the
code calls ktime_get_clocktai().

Fixes: cc6d1098b4cc ("rust: time: Add ktime_get() to ClockSource trait")
Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
---
 rust/kernel/time.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/rust/kernel/time.rs b/rust/kernel/time.rs
index c5d3a45cbc65..e7a49cb4f82b 100644
--- a/rust/kernel/time.rs
+++ b/rust/kernel/time.rs
@@ -196,7 +196,7 @@ unsafe impl ClockId for Tai {
     const ID: bindings::clockid_t = bindings::CLOCK_TAI as bindings::clockid_t;
 
     fn ktime_get() -> bindings::ktime_t {
-        // SAFETY: It is always safe to call `ktime_get_tai()` outside of NMI context.
+        // SAFETY: It is always safe to call `ktime_get_clocktai()` outside of NMI context.
         unsafe { bindings::ktime_get_clocktai() }
     }
 

base-commit: 2ec69d94f8c9dc1a56bd29053cbe3918378455c6
-- 
2.43.0

