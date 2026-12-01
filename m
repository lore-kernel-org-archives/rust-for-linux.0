Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796132074;
	b=vBsN+KuKViIXmKocP2CbP59M2aqifV1X9OSzjt56aB8hTwIynYB/zy4yhwx5CzpFFgPO
	 70+YSrawNUzRMhvTXHHum4AqNTIOAs7eqlo0HS6hxEXXCm5rr/YoMhbx0EOQUCFcDjf6G
	 isNdYMqM3cW8Cd4PoH7UdRvDqDz07kHoVl7b+EwecLPEDqmdWQWJJsXINPLEtod+/jJcw
	 HEufjVmU0NwB4ZoWE005j9KSEGsyecUyJORzTt3iXItyxw19S/TrlKRJz/4BBaibfKtYN
	 R93ZmpZRW35JRnJmVDrtEpMWs39t0zYFCTPQdSE3xmgfJHXf3vi4hep2ni/2Phwpx+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vVcnD8kZvSbMlwtYrAnicd/2puslLipb/zBCTSQJCB0=;
	b=VHGdDB55witljJv5jBgnx8eShZ8N1cO6J9SFNCLVRrLFJDeaOLqQRnHHSysRIk+K+AaA
	 d02GpBw1oJrdIwu7wS/QoFUosLMwaYAIfM3orKJvdR3cEKsKI6NIOX728CxknTGQZKVPG
	 pQ71wr0so7HzUdHyp8FY1mC2NpWGjYXq72O7ENdAO7F7X/roIb2Lh7DS63kRKdFDuE4II
	 q3u56NB+Oj0nV1Kvr0zYVc7JZrlwfz6SUa3pK928ExhM4TCMZ8il01v2ZOLYaD9G3BySv
	 PDYqGXLnCx6Uo3ZR58z8kK0Ol0htClaD5sfTdnzh6Cn4aOy6+Sny8n8qgqsXoR/cTag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jyY+O2Tz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 730F8606A33C
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 13:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 730F8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jyY+O2Tz
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a9be758734so7497577f8f.1
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 05:34:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132068; cv=none;
        d=google.com; s=arc-20260327;
        b=J+dljGsOkNJGHHXqMEv3L9PEGLlJ7HmrPKDuugEnaAHpDQSCToaYhgC9cBKNFCw3s1
         xfHBbjPzGTgfokXVljx2nyIyckDHaErYjdrVtuqiWoniFYerrY7G05FZf3JqmDYSxFVn
         iDrjzrzS7AQVtstcNwb3GruvHrkBaQQN/f9EwkTyzdYISJdmouDy9+iMYBmBfAJNMFkR
         iWJaKjHKjD5IaplZ3X7B3dJz5C+aVNYZKHHiYnWa/K5hIdpssTo/gPJHqVlctS581hjL
         OcjtLMOJzjy+5MDarbNTICoxmw1zbSSGjFTQWYrmhPvBAaFdYqzY5g5qXRFdmqqQaF45
         vlnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vVcnD8kZvSbMlwtYrAnicd/2puslLipb/zBCTSQJCB0=;
        fh=WoWlhKX/u4aCYUWu8SGVmmnkIWw83hL+35O65uExqQI=;
        b=SYyPN+ezXDl8fXNGW7Ia/mSeXuYz8wgETtsj6dr6qovU7Gw7py23yrNr/9f0BPpgGx
         5P6ickNyTf2ZouAl/DyVxsZ5ZeeviYyoKEel9NHPXfBomnGK/peJ22lvOnhInIf6lEpx
         XIGJNi/THxfg/xJjh03Y1t8/ypSyE5+kSs/ry5UPDCv/nP2QGB2r5a+a98lFspJrwLjP
         nff0K0vc7wV40sjWxfo894Al8O/Gx9hORSwlTl9C7N+tkDGFJy2A5Eqkv8vtbtdr1cnA
         BMZSSFYGMoWD9TQ8altN4TDJVEZY0MOkoGT9BsaLdeh6R4jYo1cJvBGPhuYYmM0lVhGO
         QfVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796132068; x=1796736868; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vVcnD8kZvSbMlwtYrAnicd/2puslLipb/zBCTSQJCB0=;
        b=jyY+O2TzTtA3h1kovz8VzcCCHBmvqR7ACGp8z3docITgZmK1kwyvJ4878Fs/HoZ8S9
         56WcmjP24kdBiLnG2VSyCyTkAXq8cfSpBuZLrqBFaR/67VzkXc62wPo9V4EZnRST28l7
         MGzu0okWKaRaKxLVIBN0gU83IIJwJhFDXJ+WgiOJLboylc7d/UVYQXF+clNv1OC25ggC
         4LLypzpq1BRuoZQlVb4wM03sDEritYRf7RJszu0FfYpUz5gd/9ElrL/4348yw+YjwfaR
         cCzACL2y4W80MwN41wiF2PLGmYFqB9xzZ0MY5gV+pCDmlc1NlALvXEZhIlVMc7O1sNCq
         JP4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132068; x=1796736868;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVcnD8kZvSbMlwtYrAnicd/2puslLipb/zBCTSQJCB0=;
        b=rO1K8/qoJwoagvXKRDpUzu1ShT1XbGYYTiEGTeFKKdI+T/817F6VXDrV+kfmnzP/9g
         gdla8+LZ+F1WjEpUmnXF04TZRV7YpILkvb5pEXJ/wW8l0w2J8Cmrg5uAIKFCBNpU68ds
         xitkZx/+Lbml0a8xUjS1KFx2nTxL1uNnRHx2KW+f2aqpOM/CR7xtWXTnd5q00gSnImQ4
         24wKrft5YghjwrlPqhC6xeOWIynNA9JMCzVOgrrqcIc0SPk9hTve4Ylqa6fdIz2zCGQ8
         sa/nRWQe+TRuxUqf1u6Zu6C8jtRad1bYOwReAS5XZq8l0MZZrwYvfklUIbV/ZL5g+PeZ
         sNJQ==
X-Forwarded-Encrypted: i=1; AL+hErEGb8hAZgdDHcKQsF6huDxPrq67HUZC3T1gcCxJxZW61Ijt/mGHpXztcWMk9zmR5ohgtcDsg9QPA4xXgXyWJg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Xz4yz8zygk63SR3+TaAVB1GkNN/qoU1jCG06UcAACzSmYdf5I
	OujUwQ0mVUvr6+PQzaLbo+ghM4idhpYC8Re19Ggaa6sANBFkEzuOycZVrM+M/fIVhpQ5k++8gLg
	ntc/b4S4ErpteNmFMj3+d5pg28UMz1Ibd2LyWzoSw
X-Gm-Gg: AZFdTZfFwWreR5Dvua77t44cQuwvvsV4M7q7B1ZQuMvT3NjjkYG1URmf2lgvoNL3YGl
	Y1gLjsaQQgWAcy1icHRZ3hMQCRXj6K/xyAL6hdiValZWIdMo29vco9C2xPVnRAZYbXDsWwcaE2S
	bulTGacGfUABflceLosvSEjmzV/hQnhWTAA3CDvqcMHpYOJox8ZPlxluYQuOD6ypBMCelprNv1G
	ROszZMPhTGJR63VOrrfGicPDR8cad59giiCrps2GtnJLBh4AgydEqB33X9KhCf8KFzAQNvzOvd9
	lxYBWoQubhSupwSQz1eqxZUqTikkUKBWxQ4VCfK0wLTXSdMJx12E/NKohQ4+698d+G8+BE7CpKr
	nNuzooP/5u0rInXu0lmpUKNgZT0+oq29XOppAtCWIjMdkYrJLtnJbd8Fh4aHgS/Rk9jDRgjvxdO
	7vMRZb6dh8vsf2
X-Received: by 2002:a05:6000:2503:b0:4b7:8178:f7ea with SMTP id
 ffacd0b85a97d-4b78178f825mr50102631f8f.51.1796132067248; Tue, 01 Dec 2026
 05:34:27 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130234307.750295-1-tomo@flapping.org>
In-Reply-To: <20261130234307.750295-1-tomo@flapping.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Tue, 1 Dec 2026 14:34:15 +0100
X-Gm-Features: Aa3M54qNVLC3XFSZsyuYC5Ufnp0tx1EkU2e7d5sOzN-2jPSASPbYovNCaCz9MC8
Message-ID: <CAH5fLggzUw0HfPYBhvXR32VeXDYYN_mLFGTyN5XRrmbtzbNiEw@mail.gmail.com>
Subject: Re: [PATCH v2] docs: rust: add guidelines for Display and Debug
To: FUJITA Tomonori <tomo@flapping.org>
Cc: corbet@lwn.net, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	lossin@kernel.org, rdunlap@infradead.org, skhan@linuxfoundation.org, 
	tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	linux-doc@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:43=E2=80=AFAM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> The kernel crate has no written rule about when a type should implement
> Display and when it should implement only Debug. This came up in the
> review of a patch that adds Display for Delta.
>
> Add a section that follows the usual Rust convention, with one kernel
> specific point about types that correspond to C types. Also say that
> the output of Debug may change, and that a type should provide a
> method when a stable output is needed.
>
> Link: https://lore.kernel.org/rust-for-linux/87se19qgeu.fsf@t14s.mail-hos=
t-address-is-not-set/
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
