Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015269;
	b=eoFYX40rEnMKEEcRofVJjpN4mc+RzzsVA+XMk/T6XdLDiLvupXi9ECnXsBN0aErkaelj
	 VBaseoGjKO0vXCcLZil16uZer+BtWiTan2h55KuOBxMHgSA5xEhsdXwWK71q/nynwg93q
	 KbikFr0D35QmRtQSFSZ6v5sj3hNvHJcT3IofqFVDEt+2g5XsU4r9ubyPLETUcwfpGoAMB
	 JioE6PsyMWxgQmXI+WXEtjEQIlI0sfHLZFZtlJqnpWODeOngXzDHnRUEZX1FJ0aysqIyu
	 QrETfncCm/4bVFg1XwyZleR1P8WM4xYmNiP81cgQ+SLE4GjQu46S10FaOA9yWvw6pOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=I+yuCviAe/8iib145Sh5E9btxbPhqLAuZ3QBXgbxVRQ=;
	b=hJ2DWu0gfMLNcordgN7qmZwam7qSXhio+BmKy6MtPAnPC/hkQIPpbK3y9JoG9sKcIHK0
	 NQnHL/rPKO6sk+DxMaABUNSZ+6InhfWg11UsUpxxsNTEsjCcKo9mNl7h9zv3Or/QtZUXG
	 UVjwdHuczBOkKG56LJ8Z0OlW0vRVWeUe5bwsT25n+c9FEk5MPuipOY9/p3LZRig7f376D
	 6yWPpKgC1a0FHo7YbC+fn7W5ZzU3zebez9GF/D8M902vrp2STzKvfTeIOorkjROWU4uBk
	 zeFZpt0LiOC3csfBzWZU3/z+eBFl2BbiQ/cHYQ9ytG+b/DdPLSEejmzMfGMhnDER27g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlJbiOe1;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A2C9606A325
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 18:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A2C9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlJbiOe1
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so892413a91.0
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 10:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797015268; x=1797620068; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I+yuCviAe/8iib145Sh5E9btxbPhqLAuZ3QBXgbxVRQ=;
        b=WlJbiOe1MtlBBbccyzBU1oCdm+i/64OHrdpAOj7VsyFC9uCKWV/UOPfCfm7xnhNPiR
         FdCO2MOLUVHPJ8eUFqTnJjaJass5OODpMWmwdYKosRDS9D/rWLfzlwRWNQrO3z7V3M/5
         5yCU4ubpqoNdYVaUupfDkcDDxCfVkpRQVPBqv6GOLGeL6SbVW22dlCXoLAHw9p5pm6GK
         /qRwQ4xgxVWhcOKwAWIdvbshDxPgBJBwZOYUGJb6l5xz3M3wsTJfZofeUOTZQ+64X2bW
         hvvL3vTSwdqX8JfaFS3Pecqs5RFK5ri3MJPFetuDy7Noej02Ppjil19TRVmikLOtoSbo
         obBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015268; x=1797620068;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I+yuCviAe/8iib145Sh5E9btxbPhqLAuZ3QBXgbxVRQ=;
        b=CHHp/aHilFD/AFqmPVUU9OBCaWenCDU5GAeQVdKVb90bZ+8wvaEVtTTyvhi1rJE1KL
         UyOZv4sSMFdPBDemIhq+J8lOzZiGWkr1dg0ZdF19LyFd+N+bhmRQtLtqtySprqi1A/R0
         a+Rzc+OgK+0smdcbao/8tbzXcR1E/+P+GQUZ6GtBcybhmMgV3KtV73AtshUdguj+1s0m
         fj0NE6pi4PFCjxnFwyDUdKjTjOBsx7mCRc16UKUyByegTSLfgHhn3l/mp3xyuCIYhgwG
         W3hf5e/lEmZYAuFzerQ55ecgWNSmwPlXbSajiqjfuxdiD4AjTfpRmU5Y4Ibkil5cSTVQ
         Iu8g==
X-Forwarded-Encrypted: i=1; AL+hErGEMUPaWP6gubNPxJRYMpOxHemh90k58qRW+VszXKi4IrYm1Zj5/t0WbAi/781q6RcTMYtnyBl+wIgmnBr+Wg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGfRnrY87GTRufrAlosP4VbADyrQ8ih8a8jt7POvlTjLJhgy+7l
	KY31zBCkGnSP2xeU/Qc+Ck90udc3D/M8x4tiGfK4npb7qdyKPZ6ijeo=
X-Gm-Gg: AZFdTZfP/qBQQ3RwsDIBiHkBTW1JX6r3x2TiMk2uUTLNV0HyqNukzK7clh7nwqNakoL
	Wj83snvQVmY+3MJkzS5YN8yfGLAuhQlyzVjRlHmZdB17+KF4SI/H/BfTWOICTMyJJ6gHj4WwhkN
	gMiJjgQPtjoxoQhN9XXKg8cAOFUZBV6RfgZrpDQCzbP60vF4PoqCOBLHuVTnOFr34SCqOcDecs2
	6mXzabJSB8vE1KDEVdpe3fUkaIlW6il9EXQ1cQ+KiopH2ze45UpSFmv2kYj6LBKZ8GO8P5Epb2e
	nGPtbB9F+UrheJ6dG11oxJHR/ai4wiurbEaF04WK0SgFTnlacDDzDxcPYwTvzJrsl5CPtGKqAcc
	/4SakMwOW6etdzJGG7AX/OUEePfO+9d9eb/FiXbUKsLnWoSprbTyrf9YunpMM2BaCO35w2fAvLi
	SYX6Sls70XLee1YIufTX8cL4AMCHlGhNI1B7rXMIqSXsbQz9vRjwBdZHCfZfv1kQwTJMI3LBaUA
	WutcLwZXKmV6EnOQjgMponQ0dRrCLqBFD9HF9CXDkbxhgUm1bqNS5NlU0un+IeePouiCkRXjhNI
	kmHtQtpvfLAjjjSb25vxn8ySEGvyao1ZVS3NKsL5RpFeXd2XZ9FUOlPlRRw8tX/63xZSEk5w86N
	xpFhzIR4P9EgWvHbxzaMwAh2+qQ==
X-Received: by 2002:a17:90b:2887:b0:3b4:889:883a with SMTP id 98e67ed59e1d1-3b8ba831287mr2823806a91.66.1797015268359;
        Fri, 11 Dec 2026 10:54:28 -0800 (PST)
Received: from localhost ([186.158.238.108])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7ee53affbsm2429002b3a.7.2026.12.11.10.54.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:54:27 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 15:54:22 -0300
Message-Id: <DNI4QV0FUTYZ.LUS9X5WHCQF2@gmail.com>
To: "Danilo Krummrich" <dakr@kernel.org>
Cc: "Miguel Ojeda" <ojeda@kernel.org>, "Alexandre Courbot"
 <acourbot@nvidia.com>, "Alice Ryhl" <aliceryhl@google.com>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Benno Lossin" <lossin@kernel.org>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Boqun Feng"
 <boqun@kernel.org>, "Daniel Almeida" <daniel.almeida@collabora.com>, "Gary
 Guo" <gary@garyguo.net>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Tamir Duberstein" <tamird@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 <k@chaosmail.tech>, <asahi@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>
Subject: Re: [RFC PATCH 0/2] add platform device registration abstractions
From: =?utf-8?q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>
X-Mailer: aerc 0.20.0
References: <cover.1796745115.git.nico.antinori.7@gmail.com>
 <DNFJX9J4AOCD.822C29P5VZYQ@kernel.org>
In-Reply-To: <DNFJX9J4AOCD.822C29P5VZYQ@kernel.org>

On Tue Dec 8, 2026 at 3:10 PM -03, Danilo Krummrich wrote:
> On Tue Dec 8, 2026 at 5:09 PM CET, Nicol=C3=A1s Antinori wrote:
>> This patch series implements a safe abstraction for platform device
>> registration (with `platform_device_register_full()`), following the
>> `Registration` pattern used elsewhere where dropping the guard
>> unregisters the device.
>>
>> This would be used by the Asahi Linux AOP (at the moment downstream)
>> driver [1] to register subdevices. The series consists of two patches:
>
> Is there an RFC of this driver? What does it do? Why does it need to regi=
ster
> platform devices? Can't this use auxiliary or mfd?

I thought it was ok to send this with no users in-tree yet because, as
Sasha said in another responese [1], this series is a step on the path
to getting AOP into an upstreamable shape. Would a new submission of
this need a RFC of AOP in the series (since it would be the first user)?=20

>>   - This would allow expanding the implementation to use `Devres`
>
> Please use the Rust lifetime model the kernel has switch to. Please have =
a look
> at auxiliary::Registration for example.

I saw the auxiliary implementation but avoided it because I thought it
was more complex than needed for this case (I have to wrap my head
around it, I don't fully understand it yet, and since there are other
implementations I thought it was ok to go this way) and requires
modifying the C part (adding `registration_data_rust` in
`platform_device`), something I try to avoid if possible.

The registration data would be great to have a safe accessor to
`EPICService` object in the children.

Thank you for guiding me in the right direction, I'll try to rework this
around the new lifetime model for the next revision.

Apologies if this submission was incomplete.

Regards,
Nicol=C3=A1s=20

[1] https://lore.kernel.org/all/4FB8EE79-0D4E-4760-9F8C-FEB6C7C869D7@chaosm=
ail.tech/
