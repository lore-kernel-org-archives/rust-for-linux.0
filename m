Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797503836;
	b=db+tyhsHUykJE3GBy1PwtaSpOMrP1i0WD/rMUG0VVcKs6iIpcK6YWV2BWGoGYtEpDvO+
	 aVGI7tQ/fknMWNbpsaQJBuvxQ3CCLvaru8eb3m24gw5ApCoYx2/QH55qOtxg30I2EmpO/
	 nQooT9o6Pri7kL6qK3n1d4KvvNAeECcbrxAoBl6DLTweOn7z8aV7Q23wX7OQNRf+kJQnB
	 KHlLg8rBthBJbChO/SIf26dd9FzTm9b6BLRQ0Edp0x7wqAhoVNTnagcWte1jhKYCJnJtL
	 L+QIl/LHiIbbhcRbxNbMT3s4SXvxzKvdHqdiEpiWtdLGwH/Gt0sGtKJ6Qu8gZ5YL8wA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=KgdphhfOHEhDPzD5V/7TWDgF5Hld1OnM1d0ZScACYdU=;
	b=su/Xpo45pRMbG0w7iaNG+j7ztZRjOcpTpbrUUmC/KiGWkjH5xrAGbt69RU8EPOqj0KmH
	 Xskh37vcAlakBlUYgEKmhFw8hzcV729cDHYFCBIRylks8Ii20rVNdwF9eGDSCfqlSRXsQ
	 jFZf4XbrX5CgvHCv7IfENvZoFwhyLIimk2gl8cddqJFMoC6bSQvBIKxa3zTPejuXJbokv
	 FEGsw9cEDnZm7D8QjytgEsnF4P5Bf9iJ3vN2Ihw1Um2KHdx859E1GJGQ6xsBJsDHRMNA8
	 OadKpguwZLRmTTUZ23amn9aRMrY2IdihVPGiS71yP0wu/IfuuELkUBOU9fbXA0/t/zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+HwdyzJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BE9606A32C
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 10:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BE9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+HwdyzJ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ec2361c706so281296f8f.3
        for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 02:37:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797503834; cv=none;
        d=google.com; s=arc-20260327;
        b=D/HrYLwRt15kvKgBks6jfXxE1EVHm0Af4gxuXGLJaUBtMjHg+BaOSwSx6zXhbLVYjn
         v6/6UiO0PJbfEXRZauIz/igzU9EdTVSD/kSjtBYWLw+hReBXWd8cM51ynAmfM7YWR751
         K4e0YNh8Rk/qbngUcIBB1QN1cuGA4uiw//sFU+9oDeKd7F23Mi5M7T5pL62Cg+LolWL7
         /wmdkA5JJEAxJ+INMIty1o6vDJpZSUWWISCFc5uFVlJGrT1OPOAJPUxPjMJaHy5CeOfi
         n5xGaG3IH8rFyN60wNq+H88h+a8uzA2VhSREFmlFETwOEmlWtmcWYwYQl3l+8KyenqZ4
         LBgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KgdphhfOHEhDPzD5V/7TWDgF5Hld1OnM1d0ZScACYdU=;
        fh=WVwew9AWCShKc67ZkoF0BCoptHKRzOVn96Dq+sPm6KY=;
        b=s/nfoEzsILvpf547xxCF+7v+kqQ01hXwr5DzpJQjnta3WmqH5XFE+VPPJY33u0c9FR
         prDi6fzGbcTtzZpDumNnjFY26HUPWiZuAGdyjdV/RGhHCl/BwH62a2wOuibWViVXGEVf
         hdANzL/fgPXtza2rE0C2CXd93euQOkjnbXu/wKtNOUVrsR86YIBX6PRpk1pEk56Kadeu
         TPcMpORcvHfnehVcKIKSb0bN4h9IT3fh2cSZBe9sI5X3LLCT4BerEaEv8eDjOMwjnrOm
         haerKfOcozMEBsbuiOJHnne1Eu9qcYEqc4OcSA6ZWzqlMAbE/aCfN+pONnljwLfNi1wn
         1zVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503834; x=1798108634; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KgdphhfOHEhDPzD5V/7TWDgF5Hld1OnM1d0ZScACYdU=;
        b=Q+HwdyzJT//U0KjZDuSKUx+bIgONchx0rnNWw3tLZoKND7hu7UjkdUzwrxfmyfCT0s
         Ey62WIo7LgrLqTlSdfpQDPBJWrI2AjKVH4IjQEENnoe0OqAzJLRrRM6Gs4/aVgc4M1Yq
         EeYsYIjL2/WYiwCO0ImUuybYX+xYHTVIvn7Nf88m6wd0ldeEfOYGDwsLv/fYOBF7vru9
         mjDHpxYAi8wG7KIJ9eFLS2XxG9XWJvEKAWyu4cJEjhkAlRZCkQTCfRtrDazP/NALyYGB
         y7ha3Y9DCIGfkcOu5tszoJYpMaC2g+ON91beSzeMhCbfoqlnwMyWEtUqbeBTMBt56ktD
         xb9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503834; x=1798108634;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KgdphhfOHEhDPzD5V/7TWDgF5Hld1OnM1d0ZScACYdU=;
        b=DElEHWtmWNeWIJqnz2FDkHJS+Ns2KNcNlohq+54Gh/StywiwVhBBkRhUzayTaelGAB
         H3oVdgRLKZ7ays+mbFGwcWk1dagUVxai1IA7L+dvqRjY29TIfP2hx+1B4hsqeC2QXKAO
         hNKFWefacSaVSQbazVZ/+kxVuwXoU9r5ULcwrujclIFvE4owgceAmW36R/XsQqUMJKS6
         X6j36mNRZugcWpYA/cEMaNjoysU6/PxZHR9pOemdnRfKkP/YNu9iwBjbgjmBctQwCDoA
         P3kmQSWYcJanTLtUfvJRA/LFk9ZoTmu81Ck8QztVnGoLC1VU782rwJNdbzK8y9tFLVae
         dhXA==
X-Forwarded-Encrypted: i=1; AL+hErHncJv2ka7J5e3o2YICynRUO75vquEUVPM5UOQv5KWJJTG+B6a/Naw+N6QSQ1rLGqLzqJ4V3K/Mfndu1AiIrQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEnt8pEK/lkwgwF+R2n7IcKmxqq5c7klqYnAq/luywsE7+hhjD3
	CWGmwETmGKucbyTRVCzlI1Qq9kAI3SEnFLvxZqqnrhJD+SkTuYkqzc6neU+RbLH7cVwokoGyXoi
	3KIDCxIEnFIGyHU1zJF9GbUWwzJPeLvU=
X-Gm-Gg: AZFdTZeQ+gZEKCQwimRwa1UL+BekiN77NMXVOqrGEuXWaP07F1av+sEMHV7Izg1wMw4
	wLzy4XxZh39zQFja3irhgzxpboT/EvMdaOgMeyKlkerqIp0LfXJaK78Fhk2Sc0jdg1h0lKuf7TT
	G1tKYWI/bjPso3wB7EcU+/deIcVrcGzbnu5J22pPQlCgzSfUwZu2CnzI5aYLXO6MTiG8JYcwH/o
	zuikrkw83iQgP0fug6D5TbwSfxQZhbjyigQ3KAGaptcKQbqGkjTNS+ulVm4q2Y4G9O7lKhrtxqZ
	f/53AOuQ5k/tThweLAm8ZIHjFIXoFZxt1Yp2wLktLvkkDzKPsiTpBUteXbLXAuzhvpdRhWiTNw6
	W7Zr6ukR5NI1GVwmaL8uVWceD8/o8W0BCQX/9czFPavq4Ny8U6rd+OYVNTflKJP1+sCxLhTg31U
	4rFoqFUubs1vG73t6BrZlQ+YKmiyR0542gcs6smg==
X-Received: by 2002:a5d:5e8b:0:b0:4e4:c9e4:a45d with SMTP id
 ffacd0b85a97d-4ec1d0dcc05mr2644662f8f.30.1797503833766; Thu, 17 Dec 2026
 02:37:13 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-batch4-work-v2-1-be7e35af9fe2@gmail.com> <179750270610.3443699.15453206292673068815.b4-review@b4>
In-Reply-To: <179750270610.3443699.15453206292673068815.b4-review@b4>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Thu, 17 Dec 2026 18:36:58 +0800
X-Gm-Features: Aa3M54pnKb2REGScb0lPDAlhjPid8GyXIN9SmYj5lvGgJxNffwfoKQ2N36uRUqQ
Message-ID: <CAGdLfDeUmBziKR=Xjxw7AV6RxGZRr0ZWJEMKYUTKw10F2+hrPA@mail.gmail.com>
Subject: Re: [PATCH v2] rust: block: allow configuring DMA alignment in GenDiskBuilder
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, Boqun Feng <boqun@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Vitaly Wool <vitaly.wool@konsulko.se>, linux-block@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 11:18:26AM +0100, Andreas Hindborg wrote:
> Please rate limit your re-submissions. Two versions in a few hours create
> unnecessary noise on the list. Please allow people to have a look before you
> resubmit.

Sorry for the quick turnaround and the extra noise. I'll allow more
time for review before sending future revisions.

> Please also carry over the contract from the comment on
> `queue_limits.dma_alignment` in include/linux/blkdev.h: drivers that
> set a mask below 511 must be prepared to handle individual bvecs that
> are not a multiple of SECTOR_SIZE.

Thanks for pointing this out. I'll document this requirement and the
fact that the block layer may raise the mask, remove the comment in
rnull, and address the other documentation and PAGE_SIZE comments
in v3.

Thanks for the review!

Shengqiang Zeng
